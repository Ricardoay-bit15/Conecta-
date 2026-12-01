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
<div class="user-dashboard">
  <section class="dashboard-welcome" aria-labelledby="dashboard-welcome-title">
    <div class="dashboard-welcome-copy">
      <p class="dashboard-eyebrow">Área do estudante</p>
      <h2 id="dashboard-welcome-title">Olá, <?= escapar($usuario['nome']) ?>!</h2>
      <p>Continue seu aprendizado e acompanhe seus módulos, avaliações e progresso em um só lugar.</p>
    </div>
    <nav class="dashboard-quick-links" aria-label="Ações rápidas">
      <a class="btn btn-primary" href="courses.html">Ver cursos</a>
      <a class="btn btn-outline-primary" href="perfil.php">Meu progresso</a>
      <a class="btn btn-outline-primary" href="certificado.php">Meu certificado</a>
      <a class="btn btn-outline-primary" href="suporte.php?tipo=suporte">Preciso de ajuda</a>
    </nav>
  </section>

  <section aria-labelledby="dashboard-modules-title">
    <div class="dashboard-section-heading">
      <div>
        <p class="dashboard-eyebrow">Continue aprendendo</p>
        <h2 class="h4" id="dashboard-modules-title">Seus módulos</h2>
      </div>
      <span class="dashboard-section-count"><?= count($modulos) ?> <?= count($modulos) === 1 ? 'módulo' : 'módulos' ?></span>
    </div>
    <?php if ($modulos === []): ?>
      <div class="dashboard-empty-state">
        <p>Ainda não há módulos publicados. Volte em breve para continuar aprendendo.</p>
      </div>
    <?php else: ?>
      <div class="row g-4">
        <?php foreach ($modulos as $modulo): ?>
          <?php
          $statusModulo = (string) $modulo['status'];
          $rotulosStatus = [
              'concluido' => 'Concluído',
              'em_andamento' => 'Em andamento',
              'nao_iniciado' => 'Não iniciado',
          ];
          $rotuloStatus = $rotulosStatus[$statusModulo] ?? 'Não iniciado';
          ?>
          <article class="col-md-6 col-xl-4">
            <div class="card dashboard-module-card h-100">
              <div class="card-body">
                <div class="dashboard-module-topline">
                  <p class="dashboard-module-category"><?= escapar($modulo['categoria']) ?></p>
                  <span class="dashboard-module-status status-<?= escapar($statusModulo) ?>"><?= escapar($rotuloStatus) ?></span>
                </div>
                <h3><?= escapar($modulo['titulo']) ?></h3>
                <p class="dashboard-module-description"><?= escapar($modulo['descricao'] ?? '') ?></p>
                <div class="dashboard-progress-label">
                  <span>Progresso</span>
                  <strong><?= (int) $modulo['percentual'] ?>%</strong>
                </div>
                <div class="progress" role="progressbar" aria-label="Progresso de <?= escapar($modulo['titulo']) ?>" aria-valuenow="<?= (int) $modulo['percentual'] ?>" aria-valuemin="0" aria-valuemax="100">
                  <div class="progress-bar" style="width: <?= (int) $modulo['percentual'] ?>%"></div>
                </div>
                <a class="btn btn-sm btn-primary dashboard-open-module" href="modulo.php?id=<?= rawurlencode((string) $modulo['id']) ?>">Abrir módulo</a>
              </div>
            </div>
          </article>
        <?php endforeach; ?>
      </div>
    <?php endif; ?>
  </section>

  <section class="dashboard-results" aria-labelledby="ultimos-resultados">
    <div class="dashboard-section-heading">
      <div>
        <p class="dashboard-eyebrow">Seu desempenho</p>
        <h2 class="h4" id="ultimos-resultados">Últimas avaliações</h2>
      </div>
    </div>
    <?php if ($tentativas === []): ?>
      <div class="dashboard-empty-state">
        <p>Quando você concluir uma avaliação, seu resultado aparecerá aqui.</p>
      </div>
    <?php else: ?>
      <ul class="list-unstyled dashboard-results-list mb-0">
        <?php foreach ($tentativas as $tentativa): ?>
          <li class="dashboard-result-item">
            <span><?= escapar($tentativa['nome']) ?> · <?= escapar($tentativa['tipo']) ?></span>
            <span class="dashboard-result-grade"><?= escapar((string) $tentativa['nota']) ?>%<?= booleanoBanco($tentativa['aprovada']) ? ' · Aprovada' : '' ?></span>
          </li>
        <?php endforeach; ?>
      </ul>
    <?php endif; ?>
  </section>


          <script src="js/main.js"></script>
  <?php include __DIR__ . '/ajuda_partial.php'; ?>
  <script src="js/ajuda.js"></script>
  <script>
    document.addEventListener("DOMContentLoaded", function () {
      const parametros = new URLSearchParams(window.location.search);
      if (parametros.get("ajuda") === "cursos") {
        iniciarTourAjuda([
          <?php if ($modulos !== []): ?>
          {
            seletor: ".dashboard-open-module",
            texto: "Clique em \"Abrir módulo\" para começar ou continuar uma aula.",
          },
          <?php endif; ?>
          {
            seletor: ".dashboard-quick-links a[href='courses.html']",
            texto: "Aqui você vê o catálogo completo de cursos disponíveis na plataforma.",
          },
          {
            seletor: "#dashboard-modules-title",
            texto: "Aqui ficam os módulos que você já começou ou pode continuar estudando.",
          },
        ]);
      } else if (parametros.get("ajuda") === "certificado") {
        iniciarTourAjuda([
          {
            seletor: "#dashboard-modules-title",
            texto: "O certificado é liberado quando todos os módulos abaixo chegam a 100% de progresso.",
          },
          <?php if ($modulos !== []): ?>
          {
            seletor: ".dashboard-module-card .progress",
            texto: "Essa barra mostra o quanto falta em cada módulo. Continue até todas chegarem a 100%.",
          },
          <?php endif; ?>
          {
            seletor: ".dashboard-quick-links a[href='certificado.php']",
            texto: "Quando concluir todos os módulos, volte aqui e clique em \"Meu certificado\" para emiti-lo.",
          },
        ]);
      }
    });
  </script>
</div>
<?php renderPortalEnd(); ?>