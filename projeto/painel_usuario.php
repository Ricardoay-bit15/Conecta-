<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$usuario = exigirUsuario($banco);
$consulta = $banco->prepare(
    "SELECT m.id, m.titulo, m.descricao, m.categoria,
            COALESCE(s.total, 0) AS total_submodulos,
            COALESCE(s.concluidos, 0) AS submodulos_concluidos,
            CASE
                WHEN COALESCE(s.total, 0) > 0
                    THEN ROUND(s.concluidos * 100.0 / s.total)::INT
                ELSE COALESCE(pm.percentual_concluido, 0)::INT
            END AS percentual,
            CASE
                WHEN COALESCE(s.total, 0) > 0 AND s.concluidos = s.total THEN 'concluido'
                WHEN COALESCE(s.concluidos, 0) > 0 OR pm.status = 'em_andamento' THEN 'em_andamento'
                ELSE 'nao_iniciado'
            END AS status
       FROM modulo m
       LEFT JOIN (
            SELECT sm.modulo_id, COUNT(*) AS total,
                   COUNT(*) FILTER (WHERE p.status = 'concluido') AS concluidos
              FROM submodulo sm
              LEFT JOIN progresso p ON p.submodulo_id = sm.id AND p.usuario_id = :usuario_id_submodulos
             WHERE sm.ativo = TRUE
             GROUP BY sm.modulo_id
       ) s ON s.modulo_id = m.id
       LEFT JOIN progresso pm
         ON pm.modulo_id = m.id AND pm.usuario_id = :usuario_id_modulo AND pm.submodulo_id IS NULL
      WHERE m.ativo = TRUE
      ORDER BY m.destaque DESC, m.ordem, m.titulo"
);
$consulta->execute([
    'usuario_id_submodulos' => $usuario['id'],
    'usuario_id_modulo' => $usuario['id'],
]);
$modulos = $consulta->fetchAll();

$consultaTentativas = $banco->prepare(
    'SELECT av.nome, av.tipo, t.nota, t.aprovada, t.concluida_em '
    . 'FROM tentativa_avaliacao t JOIN avaliacao av ON av.id = t.avaliacao_id '
    . 'WHERE t.usuario_id = :usuario_id AND t.concluida = TRUE '
    . 'ORDER BY t.concluida_em DESC LIMIT 5'
);
$consultaTentativas->execute(['usuario_id' => $usuario['id']]);
$tentativas = $consultaTentativas->fetchAll();

renderPortalStart('Meu aprendizado', 'usuario', $usuario['nome']);
?>
<p class="lead">Olá, <?= escapar($usuario['nome']) ?>. Continue de onde parou.</p>
<div class="d-flex flex-wrap gap-2 mb-4">
  <a class="btn btn-primary" href="courses.html">Ver cursos</a>
  <a class="btn btn-outline-primary" href="perfil.php">Meu progresso e avaliações</a>
  <a class="btn btn-outline-primary" href="suporte.php?tipo=suporte">Preciso de ajuda</a>
</div>
<h2 class="h4">Seus módulos</h2>
<?php if ($modulos === []): ?>
  <div class="alert alert-info">Ainda não há módulos publicados. Volte em breve.</div>
<?php else: ?>
  <div class="row g-3">
    <?php foreach ($modulos as $modulo): ?>
      <article class="col-md-6 col-xl-4">
        <div class="card h-100">
          <div class="card-body">
            <p class="text-muted mb-1"><?= escapar($modulo['categoria']) ?></p>
            <h3 class="h5"><?= escapar($modulo['titulo']) ?></h3>
            <p><?= escapar($modulo['descricao'] ?? '') ?></p>
            <p class="mb-1"><?= (int) $modulo['percentual'] ?>% concluído</p>
            <div class="progress mb-3" role="progressbar" aria-label="Progresso do módulo" aria-valuenow="<?= (int) $modulo['percentual'] ?>" aria-valuemin="0" aria-valuemax="100">
              <div class="progress-bar" style="width: <?= (int) $modulo['percentual'] ?>%"></div>
            </div>
            <a class="btn btn-sm btn-primary" href="modulo.php?id=<?= rawurlencode((string) $modulo['id']) ?>">Abrir módulo</a>
          </div>
        </div>
      </article>
    <?php endforeach; ?>
  </div>
<?php endif; ?>
<section class="mt-5" aria-labelledby="ultimos-resultados">
  <h2 class="h4" id="ultimos-resultados">Últimas avaliações</h2>
  <?php if ($tentativas === []): ?>
    <p>Quando você concluir uma avaliação, seu resultado aparecerá aqui.</p>
  <?php else: ?>
    <ul class="list-group">
      <?php foreach ($tentativas as $tentativa): ?>
        <li class="list-group-item d-flex justify-content-between flex-wrap gap-2">
          <span><?= escapar($tentativa['nome']) ?> · <?= escapar($tentativa['tipo']) ?></span>
          <span><?= escapar((string) $tentativa['nota']) ?>%<?= booleanoBanco($tentativa['aprovada']) ? ' · Aprovada' : '' ?></span>
        </li>
      <?php endforeach; ?>
    </ul>
  <?php endif; ?>
</section>
<?php renderPortalEnd(); ?>
