<?php
declare(strict_types=1);

function renderPortalStart(string $titulo, ?string $papel = null, string $nome = ''): void
{
    $tituloSeguro = escapar($titulo);
    $csrf = escapar(tokenCsrf());
    $menuAdmin = [
        ['painel_admin.php', 'Visão geral'],
        ['admin_usuarios.php', 'Usuários'],
    ];
    if (in_array($_SESSION['permissao_admin'] ?? '', ['superadmin', 'editor'], true)) {
        $menuAdmin[] = ['admin_conteudo.php', 'Módulos e materiais'];
        $menuAdmin[] = ['admin_avaliacoes.php', 'Avaliações'];
    }
    $menuAdmin[] = ['admin_relatorios.php', 'Suporte e relatos'];
    $paginaAtual = basename($_SERVER['SCRIPT_NAME'] ?? '');
    ?>
    <!doctype html>
    <html lang="pt-BR">
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title><?= $tituloSeguro ?> | Conecta+</title>
        <link href="img/tech.png" rel="icon" />
        <link href="css/bootstrap.min.css" rel="stylesheet" />
        <link href="css/style.css" rel="stylesheet" />
        <link href="css/custom.css" rel="stylesheet" />
      </head>
      <body class="<?= $papel === 'admin' ? 'admin-body' : '' ?>">
        <a class="sr-only sr-only-focusable" href="#main-content">Ir para o conteúdo principal</a>
        <?php if ($papel === 'admin'): ?>
          <header class="admin-topbar">
            <a class="admin-brand" href="painel_admin.php">Conecta<span>+</span><small>Administração</small></a>
            <div class="admin-account">
              <span><?= escapar($nome) ?></span>
              <form action="login.php" method="post">
                <input type="hidden" name="csrf_token" value="<?= $csrf ?>" />
                <input type="hidden" name="acao" value="sair" />
                <button class="btn btn-outline-primary btn-sm" type="submit">Sair</button>
              </form>
            </div>
          </header>
          <div class="admin-layout">
            <aside class="admin-sidebar" aria-label="Menu administrativo">
              <details class="admin-menu" open>
                <summary>Menu administrativo</summary>
                <nav class="admin-nav" aria-label="Administração">
                  <?php foreach ($menuAdmin as [$href, $rotulo]): ?>
                    <a class="admin-nav-link<?= $paginaAtual === $href ? ' active' : '' ?>" href="<?= escapar($href) ?>"<?= $paginaAtual === $href ? ' aria-current="page"' : '' ?>>
                      <span class="admin-nav-mark" aria-hidden="true"></span>
                      <?= escapar($rotulo) ?>
                    </a>
                  <?php endforeach; ?>
                </nav>
              </details>
              <div class="admin-public-links">
                <p>Site público</p>
                <a href="index.html">Início</a>
                <a href="courses.html">Cursos</a>
                <a href="resources.html">Recursos</a>
                <a href="about.html">Sobre</a>
                <a href="contact.html">Contato</a>
              </div>
            </aside>
            <main class="admin-main" id="main-content">
              <div class="admin-page-heading">
                <p class="admin-eyebrow">Conecta+ / Administração</p>
                <h1><?= $tituloSeguro ?></h1>
              </div>
        <?php else: ?>
          <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm" aria-label="Navegação principal">
            <div class="container">
              <a class="navbar-brand fw-bold" href="index.html">Conecta+</a>
              <div class="navbar-nav flex-row flex-wrap me-auto">
                <?php if ($papel === 'usuario'): ?>
                  <a class="nav-link" href="painel_usuario.php">Meu aprendizado</a>
                  <a class="nav-link" href="courses.html">Cursos</a>
                  <a class="nav-link" href="resources.html">Recursos</a>
                  <a class="nav-link" href="avaliacoes.php">Avaliações</a>
                  <a class="nav-link" href="perfil.php">Meu progresso</a>
                  <a class="nav-link" href="about.html">Sobre</a>
                  <a class="nav-link" href="contact.html">Contato</a>
                <?php elseif ($papel === 'admin'): ?>
                  <a class="nav-link" href="painel_admin.php">Painel</a>
                  <a class="nav-link" href="admin_usuarios.php">Usuários</a>
                  <?php if (in_array($_SESSION['permissao_admin'] ?? '', ['superadmin', 'editor'], true)): ?>
                    <a class="nav-link" href="admin_conteudo.php">Conteúdo</a>
                    <a class="nav-link" href="admin_avaliacoes.php">Avaliações</a>
                  <?php endif; ?>
                  <a class="nav-link" href="admin_relatorios.php">Suporte e relatos</a>
                  <a class="nav-link" href="index.html">Início</a>
                  <a class="nav-link" href="courses.html">Cursos públicos</a>
                  <a class="nav-link" href="resources.html">Recursos</a>
                  <a class="nav-link" href="about.html">Sobre</a>
                  <a class="nav-link" href="contact.html">Contato</a>
                <?php else: ?>
                  <a class="nav-link" href="index.html">Início</a>
                  <a class="nav-link" href="courses.html">Cursos</a>
                  <a class="nav-link" href="resources.html">Recursos</a>
                  <a class="nav-link" href="about.html">Sobre</a>
                  <a class="nav-link" href="contact.html">Contato</a>
                <?php endif; ?>
                <?php if ($papel !== null): ?>
                  <span class="navbar-text me-3"><?= escapar($nome) ?></span>
                  <form action="login.php" method="post">
                    <input type="hidden" name="csrf_token" value="<?= $csrf ?>" />
                    <input type="hidden" name="acao" value="sair" />
                    <button class="btn btn-outline-primary btn-sm" type="submit">Sair</button>
                  </form>
                <?php else: ?>
                  <a class="btn btn-outline-primary btn-sm" href="login.php">Entrar</a>
                <?php endif; ?>
              </div>
            </div>
          </nav>
          <main class="container py-4" id="main-content">
            <h1 class="mb-4"><?= $tituloSeguro ?></h1>
        <?php endif; ?>
    <?php
}

function renderPortalEnd(): void
{
    $ehAdmin = ($_SESSION['papel'] ?? null) === 'admin';
    ?>
        </main>
        <?php if ($ehAdmin): ?></div><?php endif; ?>
      </body>
    </html>
    <?php
}
