<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

/**
 * Verifica se o usuário concluiu 100% de todos os módulos publicados e, se
 * sim, exibe o certificado. Usa a mesma lógica de progresso do
 * painel_usuario.php, então os dois ficam sempre consistentes.
 *
 * Módulo sem nenhuma etapa publicada é ignorado no cálculo (não bloqueia
 * nem conta a favor), do mesmo jeito que api_modulos.php faz ao montar o
 * catálogo.
 */

$banco = conectarBanco();
$usuario = exigirUsuario($banco);

$consulta = $banco->prepare(
    "SELECT m.titulo,
            COALESCE(s.total, 0) AS total_submodulos,
            COALESCE(s.concluidos, 0) AS submodulos_concluidos
       FROM modulo m
       LEFT JOIN (
            SELECT sm.modulo_id, COUNT(*) AS total,
                   COUNT(*) FILTER (WHERE p.status = 'concluido') AS concluidos
              FROM submodulo sm
              LEFT JOIN progresso p ON p.submodulo_id = sm.id AND p.usuario_id = :usuario_id
             WHERE sm.ativo = TRUE
             GROUP BY sm.modulo_id
       ) s ON s.modulo_id = m.id
      WHERE m.ativo = TRUE
      ORDER BY m.ordem, m.titulo"
);
$consulta->execute(['usuario_id' => $usuario['id']]);
$modulos = $consulta->fetchAll();

$modulosComEtapas = 0;
$pendentes = [];
foreach ($modulos as $modulo) {
    $total = (int) $modulo['total_submodulos'];
    if ($total === 0) {
        continue; // módulo ainda sem conteúdo publicado: não entra na conta
    }
    $modulosComEtapas++;
    if ((int) $modulo['submodulos_concluidos'] < $total) {
        $pendentes[] = (string) $modulo['titulo'];
    }
}
$elegivel = $modulosComEtapas > 0 && $pendentes === [];

renderPortalStart('Certificado', 'usuario', $usuario['nome']);

if (!$elegivel):
?>
  <div class="card card-body">
    <h2 class="h4">Seu certificado ainda não está disponível</h2>
    <?php if ($modulosComEtapas === 0): ?>
      <p>Ainda não há módulos publicados para concluir.</p>
    <?php else: ?>
      <p>O certificado é liberado quando você conclui <strong>todos</strong> os módulos disponíveis na plataforma. Falta concluir:</p>
      <ul>
        <?php foreach ($pendentes as $titulo): ?>
          <li><?= escapar($titulo) ?></li>
        <?php endforeach; ?>
      </ul>
    <?php endif; ?>
    <a class="btn btn-primary" href="painel_usuario.php">Continuar meus módulos</a>
  </div>
<?php
else:
?>
  <div class="card card-body text-center">
    <h2 class="h4">Parabéns, <?= escapar($usuario['nome']) ?>!</h2>
    <p>Você concluiu todos os <?= $modulosComEtapas ?> módulos disponíveis na plataforma.</p>
    <p class="text-muted">Emitido em <?= escapar(date('d/m/Y')) ?></p>
    <button class="btn btn-primary" type="button" onclick="window.print()">Imprimir / salvar como PDF</button>
  </div>
<?php
endif;
renderPortalEnd();