<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$usuario = exigirUsuario($banco);
$id = is_string($_GET['id'] ?? null) ? $_GET['id'] : '';
if (!preg_match('/^[0-9a-f-]{36}$/i', $id)) {
    mostrarErroAplicacao(404);
}

$consulta = $banco->prepare(
    'SELECT id, slug, titulo, descricao, categoria FROM modulo WHERE id = :id AND ativo = TRUE'
);
$consulta->execute(['id' => $id]);
$modulo = $consulta->fetch();
if (!$modulo) {
    mostrarErroAplicacao(404);
}

$erro = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } else {
        $submoduloId = valorPost('submodulo_id');
        $acao = valorPost('acao');
        if (!preg_match('/^[0-9a-f-]{36}$/i', $submoduloId) || !in_array($acao, ['iniciar', 'concluir'], true)) {
            $erro = 'Não foi possível atualizar o progresso.';
        } else {
            $validaSubmodulo = $banco->prepare(
                'SELECT id FROM submodulo WHERE id = :submodulo_id AND modulo_id = :modulo_id AND ativo = TRUE'
            );
            $validaSubmodulo->execute(['submodulo_id' => $submoduloId, 'modulo_id' => $id]);
            if (!$validaSubmodulo->fetchColumn()) {
                mostrarErroAplicacao(404);
            }

            $status = $acao === 'concluir' ? 'concluido' : 'em_andamento';
            $percentual = $acao === 'concluir' ? 100 : 0;
            $upsert = $banco->prepare(
                "INSERT INTO progresso (usuario_id, modulo_id, submodulo_id, status, percentual_concluido, iniciado_em, concluido_em)
                 VALUES (:usuario_id, :modulo_id, :submodulo_id, :status, :percentual, NOW(),
                         CASE WHEN :concluido THEN NOW() ELSE NULL END)
                 ON CONFLICT (usuario_id, submodulo_id)
                   WHERE usuario_id IS NOT NULL AND submodulo_id IS NOT NULL
                 DO UPDATE SET status = EXCLUDED.status,
                               percentual_concluido = EXCLUDED.percentual_concluido,
                               iniciado_em = COALESCE(progresso.iniciado_em, NOW()),
                               concluido_em = EXCLUDED.concluido_em,
                               atualizado_em = NOW()"
            );
            $upsert->bindValue(':usuario_id', $usuario['id']);
            $upsert->bindValue(':modulo_id', $id);
            $upsert->bindValue(':submodulo_id', $submoduloId);
            $upsert->bindValue(':status', $status);
            $upsert->bindValue(':percentual', $percentual);
            $upsert->bindValue(':concluido', $acao === 'concluir', PDO::PARAM_BOOL);
            $upsert->execute();

            $resumo = $banco->prepare(
                "SELECT COUNT(*) AS total,
                        COUNT(*) FILTER (WHERE p.status = 'concluido') AS concluidos
                   FROM submodulo sm
                   LEFT JOIN progresso p ON p.submodulo_id = sm.id AND p.usuario_id = :usuario_id
                  WHERE sm.modulo_id = :modulo_id AND sm.ativo = TRUE"
            );
            $resumo->execute(['usuario_id' => $usuario['id'], 'modulo_id' => $id]);
            $dadosResumo = $resumo->fetch();
            $total = (int) $dadosResumo['total'];
            $concluidos = (int) $dadosResumo['concluidos'];
            $statusModulo = $total > 0 && $concluidos === $total ? 'concluido' : 'em_andamento';
            $percentualModulo = $total > 0 ? (int) round($concluidos * 100 / $total) : 0;
            $atualizaModulo = $banco->prepare(
                "INSERT INTO progresso (usuario_id, modulo_id, submodulo_id, status, percentual_concluido, iniciado_em, concluido_em)
                 VALUES (:usuario_id, :modulo_id, NULL, :status, :percentual, NOW(),
                         CASE WHEN :concluido THEN NOW() ELSE NULL END)
                 ON CONFLICT (usuario_id, modulo_id)
                   WHERE usuario_id IS NOT NULL AND submodulo_id IS NULL
                 DO UPDATE SET status = EXCLUDED.status,
                               percentual_concluido = EXCLUDED.percentual_concluido,
                               iniciado_em = COALESCE(progresso.iniciado_em, NOW()),
                               concluido_em = EXCLUDED.concluido_em,
                               atualizado_em = NOW()"
            );
            $atualizaModulo->bindValue(':usuario_id', $usuario['id']);
            $atualizaModulo->bindValue(':modulo_id', $id);
            $atualizaModulo->bindValue(':status', $statusModulo);
            $atualizaModulo->bindValue(':percentual', $percentualModulo);
            $atualizaModulo->bindValue(':concluido', $statusModulo === 'concluido', PDO::PARAM_BOOL);
            $atualizaModulo->execute();
            redirecionar('modulo.php?id=' . rawurlencode($id));
        }
    }
}

$submodulosQuery = $banco->prepare(
    'SELECT sm.id, sm.slug, sm.titulo, sm.url_video, sm.url_pdf, sm.ordem, '
    . "COALESCE(p.status, 'nao_iniciado') AS status "
    . 'FROM submodulo sm LEFT JOIN progresso p '
    . 'ON p.submodulo_id = sm.id AND p.usuario_id = :usuario_id '
    . 'WHERE sm.modulo_id = :modulo_id AND sm.ativo = TRUE ORDER BY sm.ordem, sm.titulo'
);
$submodulosQuery->execute(['usuario_id' => $usuario['id'], 'modulo_id' => $id]);
$submodulos = $submodulosQuery->fetchAll();

$avaliacoesQuery = $banco->prepare(
    'SELECT a.id, a.nome, a.tipo, a.descricao, a.submodulo_id FROM avaliacao a '
    . 'WHERE modulo_id = :modulo_id AND (ativo = TRUE OR EXISTS ('
    . 'SELECT 1 FROM tentativa_avaliacao t WHERE t.avaliacao_id = a.id '
    . 'AND t.usuario_id = :usuario_id AND t.concluida = FALSE)) ORDER BY criado_em'
);
$avaliacoesQuery->execute(['modulo_id' => $id, 'usuario_id' => $usuario['id']]);
$avaliacoes = $avaliacoesQuery->fetchAll();
$quizzesPorSubmodulo = [];
$avaliacoesGerais = [];
foreach ($avaliacoes as $avaliacao) {
    if ($avaliacao['tipo'] === 'quiz' && $avaliacao['submodulo_id'] !== null) {
        $quizzesPorSubmodulo[$avaliacao['submodulo_id']][] = $avaliacao;
    } else {
        $avaliacoesGerais[] = $avaliacao;
    }
}

renderPortalStart($modulo['titulo'], 'usuario', $usuario['nome']);
?>
<p><?= escapar($modulo['descricao'] ?? '') ?></p>
<p class="text-muted"><?= escapar($modulo['categoria']) ?></p>
<?php if ($erro !== ''): ?><div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div><?php endif; ?>
<h2 class="h4 mt-4" id="etapas-do-modulo">Etapas do módulo</h2>
<?php if ($submodulos === []): ?>
  <p>Este módulo ainda não tem etapas publicadas.</p>
<?php else: ?>
  <div class="db-submodule-list">
    <?php foreach ($submodulos as $submodulo): ?>
      <article class="db-submodule-card">
        <div class="row g-4 align-items-stretch">
          <div class="col-lg-4">
            <div class="db-submodule-activities">
              <div class="db-submodule-heading">
                <h3 class="h5"><?= escapar($submodulo['titulo']) ?></h3>
                <span class="db-submodule-status"><?= escapar(str_replace('_', ' ', $submodulo['status'])) ?></span>
              </div>
              <section aria-labelledby="quizzes-<?= escapar((string) $submodulo['id']) ?>">
                <h4 class="h6" id="quizzes-<?= escapar((string) $submodulo['id']) ?>">Quiz da etapa</h4>
                <?php if (!empty($quizzesPorSubmodulo[$submodulo['id']])): ?>
                  <ul class="db-submodule-quiz-list">
                    <?php foreach ($quizzesPorSubmodulo[$submodulo['id']] as $quiz): ?>
                      <li>
                        <a class="btn btn-sm db-assessment-link" href="avaliacao.php?id=<?= rawurlencode((string) $quiz['id']) ?>">Fazer quiz: <?= escapar($quiz['nome']) ?></a>
                      </li>
                    <?php endforeach; ?>
                  </ul>
                <?php else: ?>
                  <p class="text-muted mb-0">Nenhum quiz publicado para esta etapa.</p>
                <?php endif; ?>
              </section>
              <form method="post" class="db-submodule-progress">
                <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
                <input type="hidden" name="submodulo_id" value="<?= escapar((string) $submodulo['id']) ?>" />
                <button class="btn btn-sm db-assessment-link" name="acao" value="iniciar" type="submit">Marcar em andamento</button>
                <button class="btn btn-sm btn-primary" name="acao" value="concluir" type="submit">Concluir etapa</button>
              </form>
            </div>
          </div>
          <div class="col-lg-8">
            <?php
            $linkCurso = 'courses.html?modulo=' . rawurlencode((string) ($modulo['slug'] ?: $modulo['id']))
                . '&submodulo=' . rawurlencode((string) ($submodulo['slug'] ?: $submodulo['id']))
                . '&mid=' . rawurlencode((string) $modulo['id']);
            ?>
            <section class="db-submodule-materials" aria-labelledby="materiais-<?= escapar((string) $submodulo['id']) ?>">
              <h4 id="materiais-<?= escapar((string) $submodulo['id']) ?>">Vídeos e materiais</h4>
              <?php if ($linkCurso !== null): ?>
                <p>Assista ao vídeo e acesse os PDFs desta etapa sem sair da plataforma.</p>
                <div class="db-submodule-material-links">
                  <a class="btn db-material-link" href="<?= escapar($linkCurso) ?>">Estudar esta etapa</a>
                </div>
              <?php else: ?>
                <div class="db-submodule-material-links">
                  <?php if ($submodulo['url_video'] && urlHttpsValida((string) $submodulo['url_video'])): ?>
                    <a class="btn db-material-link" href="<?= escapar($submodulo['url_video']) ?>" target="_blank" rel="noopener noreferrer">Assistir ao vídeo</a>
                  <?php endif; ?>
                  <?php if ($submodulo['url_pdf'] && urlPdfValida((string) $submodulo['url_pdf'])): ?>
                    <a class="btn db-material-link" href="<?= escapar($submodulo['url_pdf']) ?>" target="_blank" rel="noopener noreferrer">Visualizar PDF</a>
                    <a class="btn db-material-link" href="<?= escapar($submodulo['url_pdf']) ?>" download>Baixar PDF</a>
                  <?php endif; ?>
                </div>
                <?php if ((!$submodulo['url_video'] || !urlHttpsValida((string) $submodulo['url_video'])) && (!$submodulo['url_pdf'] || !urlPdfValida((string) $submodulo['url_pdf']))): ?>
                  <p class="text-muted mb-0">Ainda não há materiais publicados para esta etapa.</p>
                <?php endif; ?>
              <?php endif; ?>
            </section>
          </div>
        </div>
      </article>
    <?php endforeach; ?>
  </div>
<?php endif; ?>
<section class="db-module-assessments" aria-labelledby="avaliacoes-do-modulo">
  <h2 class="h4" id="avaliacoes-do-modulo">Avaliações do módulo</h2>
  <?php if ($avaliacoesGerais === []): ?>
    <p class="text-muted">Ainda não há avaliações gerais publicadas. Os quizzes das etapas aparecem na coluna de atividades.</p>
  <?php else: ?>
    <div class="row g-3">
      <?php foreach ($avaliacoesGerais as $avaliacao): ?>
        <article class="col-md-6">
          <div class="db-module-assessment-card">
            <h3><?= escapar($avaliacao['nome']) ?></h3>
            <?php if ($avaliacao['descricao'] !== null && $avaliacao['descricao'] !== ''): ?>
              <p><?= escapar($avaliacao['descricao']) ?></p>
            <?php endif; ?>
            <p class="small">Avaliação geral · <?= escapar($avaliacao['tipo']) ?><?= $avaliacao['tipo'] === 'quiz' ? ' · quiz sem etapa associada' : '' ?></p>
            <a class="btn db-assessment-link" href="avaliacao.php?id=<?= rawurlencode((string) $avaliacao['id']) ?>">Iniciar avaliação</a>
          </div>
        </article>
      <?php endforeach; ?>
    </div>
  <?php endif; ?>
</section>
<?php renderPortalEnd(); ?>