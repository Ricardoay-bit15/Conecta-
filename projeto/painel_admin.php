<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$admin = exigirAdmin($banco);
$resumo = [
    'usuarios' => (int) $banco->query("SELECT COUNT(*) FROM usuario WHERE email IS NOT NULL AND status = 'ativo'")->fetchColumn(),
    'modulos' => (int) $banco->query('SELECT COUNT(*) FROM modulo WHERE ativo = TRUE')->fetchColumn(),
    'avaliacoes' => (int) $banco->query('SELECT COUNT(*) FROM avaliacao WHERE ativo = TRUE')->fetchColumn(),
    'pendencias' => (int) $banco->query("SELECT COUNT(*) FROM contato WHERE status <> 'respondido'")->fetchColumn(),
];

renderPortalStart('Painel administrativo', 'admin', $admin['nome']);
?>
<p>Área administrativa do Conecta+. Acesse apenas os dados necessários à sua função.</p>
<div class="row g-3 mb-4">
  <?php foreach (['Usuários ativos' => $resumo['usuarios'], 'Módulos publicados' => $resumo['modulos'], 'Avaliações publicadas' => $resumo['avaliacoes'], 'Relatos pendentes' => $resumo['pendencias']] as $rotulo => $valor): ?>
    <div class="col-sm-6 col-xl-3"><div class="card card-body h-100"><p class="mb-1"><?= escapar($rotulo) ?></p><p class="display-6 mb-0"><?= $valor ?></p></div></div>
  <?php endforeach; ?>
</div>
<div class="row g-3">
  <div class="col-md-6"><a class="card card-body h-100 text-decoration-none" href="admin_usuarios.php"><h2 class="h5">Usuários</h2><p class="mb-0">Consulte status e progresso sem acessar dados desnecessários.</p></a></div>
  <?php if (in_array($admin['permissao'], ['superadmin', 'editor'], true)): ?>
    <div class="col-md-6"><a class="card card-body h-100 text-decoration-none" href="admin_conteudo.php"><h2 class="h5">Módulos e materiais</h2><p class="mb-0">Publique e atualize módulos, submódulos, PDFs e links de vídeo.</p></a></div>
    <div class="col-md-6"><a class="card card-body h-100 text-decoration-none" href="admin_avaliacoes.php"><h2 class="h5">Avaliações</h2><p class="mb-0">Crie e atualize avaliações, perguntas e alternativas.</p></a></div>
  <?php endif; ?>
  <div class="col-md-6"><a class="card card-body h-100 text-decoration-none" href="admin_relatorios.php"><h2 class="h5">Suporte e relatos</h2><p class="mb-0">Revise problemas reportados e mensagens de suporte.</p></a></div>
  <div class="col-md-6"><a class="card card-body h-100 text-decoration-none" href="about.html"><h2 class="h5">Páginas públicas</h2><p class="mb-0">Sobre, cursos, recursos e contato do Conecta+.</p></a></div>

  <script src="js/theme.js"></script>
  <script src="js/main.js"></script>
  <?php include __DIR__ . '/ajuda_partial.php'; ?>
  <script src="js/ajuda.js"></script>
</div>
<?php renderPortalEnd(); ?>
