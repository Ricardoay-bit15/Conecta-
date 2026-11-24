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
    $tema = $papel === 'usuario' ? ($_SESSION['preferencia_tema'] ?? 'claro') : 'claro';
    $origemTema = $papel === 'usuario' ? 'database' : 'local';
    $nomeMenu = $papel === 'usuario'
        ? (string) ($_SESSION['usuario_nome_exibicao'] ?? $nome)
        : $nome;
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
      <body class="<?= trim(($papel === 'admin' ? 'admin-body ' : '') . ($tema === 'escuro' ? 'dark-theme' : '')) ?>"
            data-theme="<?= escapar($tema) ?>" data-theme-source="<?= escapar($origemTema) ?>">
        <a class="sr-only sr-only-focusable" href="#main-content">Ir para o conteúdo principal</a>
        <?php if ($papel === 'admin'): ?>
          <header class="admin-topbar">
            <a class="admin-brand" href="painel_admin.php">Conecta<span>+</span><small>Administração</small></a>
            <div class="admin-account">
              <span><?= escapar($nome) ?></span>
              <button class="btn btn-outline-dark btn-sm theme-toggle" type="button" data-theme-toggle aria-label="Ativar tema escuro" aria-pressed="false">
                <span aria-hidden="true">☾</span>
              </button>
              <span id="theme-status" class="visually-hidden" role="status" aria-live="polite"></span>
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
          <nav class="navbar navbar-expand-xl navbar-light bg-white shadow sticky-top portal-navbar<?= $papel === 'usuario' ? ' portal-navbar-user' : '' ?>" aria-label="Navegação principal">
            <a class="navbar-brand d-flex align-items-center px-4" href="index.html">
              <span class="portal-brand-mark" aria-hidden="true">C+</span>
              <span>Conecta+</span>
            </a>
            <button class="navbar-toggler me-3" type="button" data-bs-toggle="collapse" data-bs-target="#portalNavbar" aria-controls="portalNavbar" aria-expanded="false" aria-label="Abrir menu">
              <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="portalNavbar">
              <div class="navbar-nav ms-auto p-3 p-lg-0">
                <?php if ($papel === 'usuario'): ?>
                  <?php foreach ([
                      'painel_usuario.php' => 'Meu aprendizado',
                      'courses.html' => 'Cursos',
                      'resources.html' => 'Recursos',
                      'avaliacoes.php' => 'Avaliações',
                      'perfil.php' => 'Meu progresso',
                      'personalizacao.php' => 'Personalização',
                      'about.html' => 'Sobre',
                      'contact.html' => 'Contato',
                  ] as $href => $rotulo): ?>
                    <a class="nav-item nav-link<?= $paginaAtual === $href ? ' active' : '' ?>" href="<?= escapar($href) ?>"<?= $paginaAtual === $href ? ' aria-current="page"' : '' ?>><?= escapar($rotulo) ?></a>
                  <?php endforeach; ?>
                <?php elseif ($papel === 'admin'): ?>
                  <a class="nav-item nav-link" href="painel_admin.php">Painel</a>
                  <a class="nav-item nav-link" href="admin_usuarios.php">Usuários</a>
                  <?php if (in_array($_SESSION['permissao_admin'] ?? '', ['superadmin', 'editor'], true)): ?>
                    <a class="nav-item nav-link" href="admin_conteudo.php">Conteúdo</a>
                    <a class="nav-item nav-link" href="admin_avaliacoes.php">Avaliações</a>
                  <?php endif; ?>
                  <a class="nav-item nav-link" href="admin_relatorios.php">Suporte e relatos</a>
                <?php else: ?>
                  <a class="nav-item nav-link" href="index.html">Início</a>
                  <a class="nav-item nav-link" href="courses.html">Cursos</a>
                  <a class="nav-item nav-link" href="resources.html">Recursos</a>
                  <a class="nav-item nav-link" href="about.html">Sobre</a>
                  <a class="nav-item nav-link" href="contact.html">Contato</a>
                <?php endif; ?>
              </div>
              <div class="portal-navbar-actions px-3 px-lg-2 pb-3 pb-lg-0">
                <button class="btn btn-outline-dark theme-toggle" type="button" data-theme-toggle
                        data-persist="<?= $papel === 'usuario' ? 'database' : 'local' ?>"
                        <?= $papel === 'usuario' ? 'data-csrf="' . $csrf . '"' : '' ?>
                        aria-label="Ativar tema escuro" aria-pressed="false">
                  <span aria-hidden="true">☾</span>
                </button>
                <span id="theme-status" class="visually-hidden" role="status" aria-live="polite"></span>
                <?php if ($papel === 'usuario'): ?>
                  <a class="portal-account-name" href="perfil.php" title="Abrir perfil"><?= escapar($nomeMenu) ?></a>
                  <form action="login.php" method="post">
                    <input type="hidden" name="csrf_token" value="<?= $csrf ?>" />
                    <input type="hidden" name="acao" value="sair" />
                    <button class="btn btn-outline-primary btn-sm" type="submit">Sair</button>
                  </form>
                <?php elseif ($papel !== null): ?>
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
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="js/theme.js" defer></script>
      </body>
    </html>
    <?php
}
