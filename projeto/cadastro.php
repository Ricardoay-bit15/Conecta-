<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';

if (($_SESSION['papel'] ?? null) === 'admin') {
    redirecionar('painel_admin.php');
}
if (($_SESSION['papel'] ?? null) === 'usuario') {
    redirecionar('painel_usuario.php');
}

$erro = '';
$nome = '';
$email = '';
$banco = conectarBanco();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nome = valorPost('nome');
    $email = strtolower(valorPost('email'));
    $senha = isset($_POST['senha']) && is_string($_POST['senha']) ? $_POST['senha'] : '';

    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } elseif (valorPost('acao') !== 'cadastrar') {
        $erro = 'Não foi possível entender esta solicitação.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 150) {
        $erro = 'Informe um e-mail válido.';
    } elseif (strlen($senha) < 12 || strlen($senha) > 72) {
        $erro = 'A senha precisa ter entre 12 e 72 bytes.';
    } else {
        $tamanhoNome = preg_match_all('/./us', $nome);

        if ($nome === '' || $tamanhoNome === false || $tamanhoNome > 150) {
            $erro = 'Informe seu nome (até 150 caracteres).';
        } else {
            $adminExistente = $banco->prepare(
                'SELECT 1 FROM admin WHERE LOWER(email) = :email LIMIT 1'
            );
            $adminExistente->execute(['email' => $email]);

            if ($adminExistente->fetchColumn()) {
                $erro = 'Já existe uma conta com esse e-mail ou não foi possível usá-lo.';
            } else {
                try {
                    $consulta = $banco->prepare(
                        'INSERT INTO usuario (nome, email, senha_hash) '
                        . 'VALUES (:nome, :email, :senha_hash) RETURNING id, nome'
                    );
                    $consulta->execute([
                        'nome' => $nome,
                        'email' => $email,
                        'senha_hash' => password_hash($senha, PASSWORD_DEFAULT),
                    ]);
                    $usuario = $consulta->fetch();
                    autenticar('usuario', $usuario['id'], $usuario['nome']);
                } catch (PDOException $excecao) {
                    if ($excecao->getCode() === '23505') {
                        $erro = 'Já existe uma conta com esse e-mail.';
                    } else {
                        throw $excecao;
                    }
                }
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
    <title>Crie sua conta | Conecta+</title>
    <link href="img/tech.png" rel="icon" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet" />
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
    <link href="css/custom.css" rel="stylesheet" />
  </head>
  <body class="auth-page">
    <main class="auth-shell" id="main-content">
      <div class="auth-topbar">
        <a class="auth-brand" href="index.html" aria-label="Conecta+, início">Conecta<span>+</span></a>
        <button class="btn btn-outline-dark theme-toggle" type="button" data-theme-toggle aria-label="Ativar tema escuro" aria-pressed="false"><span aria-hidden="true">☾</span></button>
      </div>
      <span id="theme-status" class="visually-hidden" role="status" aria-live="polite"></span>
      <div class="auth-card">
        <aside class="auth-aside">
          <span class="auth-kicker">Seu próximo passo começa aqui</span>
          <h1>Aprenda no seu ritmo.</h1>
          <p>Crie sua conta para acompanhar seus módulos, avaliações e progresso em um só lugar.</p>
          <div class="auth-aside-note">
            <span aria-hidden="true">✓</span>
            <span>Uma jornada de aprendizado feita para você.</span>
          </div>
        </aside>
        <section class="auth-content" aria-labelledby="cadastro-title">
          <p class="auth-eyebrow">Comece gratuitamente</p>
          <h2 id="cadastro-title">Crie sua conta</h2>
          <p class="auth-description">Preencha seus dados para começar a aprender com o Conecta+.</p>
          <?php if ($erro !== ''): ?>
            <div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div>
          <?php endif; ?>
          <form action="cadastro.php" method="post">
            <input type="hidden" name="csrf_token" value="<?= $csrf ?>" />
            <input type="hidden" name="acao" value="cadastrar" />
            <div class="mb-3">
              <label class="form-label" for="cadastro-nome">Nome completo</label>
              <input class="form-control auth-input" id="cadastro-nome" name="nome" type="text" autocomplete="name" maxlength="150" value="<?= escapar($nome) ?>" required />
            </div>
            <div class="mb-3">
              <label class="form-label" for="cadastro-email">E-mail</label>
              <input class="form-control auth-input" id="cadastro-email" name="email" type="email" autocomplete="email" maxlength="150" value="<?= escapar($email) ?>" required />
            </div>
            <div class="mb-3">
              <label class="form-label" for="cadastro-senha">Senha</label>
              <input class="form-control auth-input" id="cadastro-senha" name="senha" type="password" autocomplete="new-password" minlength="12" maxlength="72" aria-describedby="senha-ajuda" required />
              <div class="form-text" id="senha-ajuda">Use pelo menos 12 caracteres.</div>
            </div>
            <button class="btn btn-primary auth-submit" type="submit">Criar minha conta</button>
          </form>
          <p class="auth-switch">Já tem cadastro? <a href="login.php">Entre na sua conta.</a></p>
        </section>
      </div>
      <p class="auth-footnote">Ao criar sua conta, você terá acesso à área de aprendizado do Conecta+.</p>
    </main>
    <script src="js/theme.js"></script>
     <script src="js/main.js"></script>
      <?php include __DIR__ . '/ajuda_partial.php'; ?>
    <script src="js/ajuda.js"></script>
    <script>
      document.addEventListener("DOMContentLoaded", function () {
        const parametros = new URLSearchParams(window.location.search);
        if (parametros.get("ajuda") === "criar-conta") {
          iniciarTourAjuda([
            {
              seletor: "#cadastro-nome",
              texto: "Comece digitando seu nome completo aqui.",
            },
            {
              seletor: "#cadastro-email",
              texto: "Depois, informe um e-mail válido — ele será usado pra entrar na sua conta.",
            },
            {
              seletor: "#cadastro-senha",
              texto: "Crie uma senha com pelo menos 12 caracteres.",
            },
            {
              seletor: ".auth-submit",
              texto: "Por fim, clique aqui para criar sua conta. Boa sorte nos estudos!",
            },
          ]);
        }
      });
    </script>
  </body>
</html>
