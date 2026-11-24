<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';

$erro = '';
$email = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && valorPost('acao') === 'sair') {
    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } else {
        $_SESSION = [];
        session_regenerate_id(true);
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
        redirecionar('login.php');
    }
}

if (($_SESSION['papel'] ?? null) === 'admin') {
    redirecionar('painel_admin.php');
}
if (($_SESSION['papel'] ?? null) === 'usuario') {
    redirecionar('painel_usuario.php');
}

$banco = conectarBanco();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = strtolower(valorPost('email'));
    $senha = isset($_POST['senha']) && is_string($_POST['senha']) ? $_POST['senha'] : '';

    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } elseif (valorPost('acao') !== 'entrar') {
        $erro = 'Não foi possível entender esta solicitação.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 150) {
        $erro = 'Informe um e-mail válido.';
    } elseif ($senha === '' || strlen($senha) > 72) {
        $erro = 'Informe sua senha (até 72 bytes).';
    } else {
        $consultaAdmin = $banco->prepare(
            'SELECT id, nome, senha_hash, permissao, ativo '
            . 'FROM admin WHERE LOWER(email) = :email LIMIT 1'
        );
        $consultaAdmin->execute(['email' => $email]);
        $admin = $consultaAdmin->fetch();

        if ($admin) {
            if (!password_verify($senha, $admin['senha_hash']) || !$admin['ativo']) {
                $erro = 'E-mail ou senha incorretos.';
            } else {
                if (password_needs_rehash($admin['senha_hash'], PASSWORD_DEFAULT)) {
                    $atualizar = $banco->prepare(
                        'UPDATE admin SET senha_hash = :hash WHERE id = :id'
                    );
                    $atualizar->execute([
                        'hash' => password_hash($senha, PASSWORD_DEFAULT),
                        'id' => $admin['id'],
                    ]);
                }
                $banco->prepare('UPDATE admin SET ultimo_acesso = NOW() WHERE id = :id')
                    ->execute(['id' => $admin['id']]);
                autenticar('admin', $admin['id'], $admin['nome'], $admin['permissao']);
            }
        } else {
            $consultaUsuario = $banco->prepare(
                'SELECT id, nome, senha_hash, status, preferencia_nome, preferencia_tema '
                . 'FROM usuario WHERE LOWER(email) = :email LIMIT 1'
            );
            $consultaUsuario->execute(['email' => $email]);
            $usuario = $consultaUsuario->fetch();

            if (
                !$usuario
                || !is_string($usuario['senha_hash'])
                || !password_verify($senha, $usuario['senha_hash'])
            ) {
                $erro = 'E-mail ou senha incorretos.';
            } elseif ($usuario['status'] !== 'ativo') {
                $erro = 'Esta conta não está disponível. Fale com o suporte.';
            } else {
                if (password_needs_rehash($usuario['senha_hash'], PASSWORD_DEFAULT)) {
                    $atualizar = $banco->prepare(
                        'UPDATE usuario SET senha_hash = :hash WHERE id = :id'
                    );
                    $atualizar->execute([
                        'hash' => password_hash($senha, PASSWORD_DEFAULT),
                        'id' => $usuario['id'],
                    ]);
                }
                autenticar(
                    'usuario',
                    $usuario['id'],
                    $usuario['nome'],
                    null,
                    $usuario['preferencia_nome'],
                    $usuario['preferencia_tema']
                );
            }
        }
    }
}

$csrf = escapar(tokenCsrf());
?>
<!doctype html>
<html lang="pt-BR">
  <head>
    <meta charset="utf-8" />
    <meta content="width=device-width, initial-scale=1" name="viewport" />
    <title>Entre na sua conta | Conecta+</title>
    <link href="img/tech.png" rel="icon" />
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
    <link href="css/custom.css" rel="stylesheet" />
  </head>
  <body class="auth-page" data-theme="claro" data-theme-source="local">
    <main class="auth-shell" id="main-content">
      <div class="auth-topbar">
        <a class="auth-brand" href="index.html" aria-label="Conecta+, início">Conecta<span>+</span></a>
        <button class="btn btn-outline-dark theme-toggle" type="button" data-theme-toggle aria-label="Ativar tema escuro" aria-pressed="false"><span aria-hidden="true">☾</span></button>
      </div>
      <span id="theme-status" class="visually-hidden" role="status" aria-live="polite"></span>
      <div class="auth-card">
        <aside class="auth-aside">
          <span class="auth-kicker">Bem-vindo de volta</span>
          <h1>Continue de onde parou.</h1>
          <p>Acesse seu espaço e siga acompanhando seu aprendizado no Conecta+.</p>
          <div class="auth-aside-note">
            <span aria-hidden="true">✓</span>
            <span>Seu progresso espera por você.</span>
          </div>
        </aside>
        <section class="auth-content" aria-labelledby="login-title">
          <p class="auth-eyebrow">Acesse sua conta</p>
          <h2 id="login-title">Entrar</h2>
          <p class="auth-description">Informe seu e-mail e sua senha para continuar.</p>
          <?php if ($erro !== ''): ?>
            <div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div>
          <?php endif; ?>
          <form action="login.php" method="post">
            <input type="hidden" name="csrf_token" value="<?= $csrf ?>" />
            <input type="hidden" name="acao" value="entrar" />
            <div class="mb-3">
              <label class="form-label" for="login-email">E-mail</label>
              <input class="form-control auth-input" id="login-email" name="email" type="email" autocomplete="email" maxlength="150" value="<?= escapar($email) ?>" required />
            </div>
            <div class="mb-3">
              <label class="form-label" for="login-senha">Senha</label>
              <input class="form-control auth-input" id="login-senha" name="senha" type="password" autocomplete="current-password" maxlength="72" required />
            </div>
            <button class="btn btn-primary auth-submit" type="submit">Entrar na minha conta</button>
            <p class="small text-muted mt-3 mb-0">
              Esqueceu a senha?
              <a href="suporte.php?tipo=suporte">Fale com o suporte</a>
              para recuperar o acesso.
            </p>
          </form>
          <p class="auth-switch">Ainda não tem cadastro? <a href="cadastro.php">Crie sua conta.</a></p>
          <p class="small text-muted mt-3 mb-0">Administradores também entram por esta página com uma conta provisionada pela equipe.</p>
        </section>
      </div>
    </main>
    <script src="js/theme.js"></script>
  </body>
</html>
