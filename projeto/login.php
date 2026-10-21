<?php
declare(strict_types=1);

ini_set('session.use_strict_mode', '1');
session_set_cookie_params([
    'httponly' => true,
    'secure' => isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
    'samesite' => 'Lax',
    'path' => '/',
]);
session_start();

require_once __DIR__ . '/conexao_banco.php';

function campoPost(string $nome): string
{
    $valor = $_POST[$nome] ?? '';
    return is_string($valor) ? trim($valor) : '';
}

function senhaPost(): string
{
  $valor = $_POST['senha'] ?? '';
  return is_string($valor) ? $valor : '';
}

function tamanhoTexto(string $valor): int
{
    $tamanho = preg_match_all('/./us', $valor);
    return $tamanho === false ? strlen($valor) : $tamanho;
}

function escapar(string $valor): string
{
    return htmlspecialchars($valor, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

$_SESSION['csrf_token'] ??= bin2hex(random_bytes(32));
$tokenCsrf = $_SESSION['csrf_token'];
$erro = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $tokenEnviado = campoPost('csrf_token');

    if (!hash_equals($tokenCsrf, $tokenEnviado)) {
        $erro = 'A sessão expirou. Atualize a página e tente novamente.';
    } else {
        $acao = campoPost('acao');

        if ($acao === 'sair') {
            $_SESSION = [];
            session_regenerate_id(true);
            $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
            $tokenCsrf = $_SESSION['csrf_token'];
        } else {
            $email = strtolower(campoPost('email'));
            $senha = senhaPost();

            if (!filter_var($email, FILTER_VALIDATE_EMAIL) || tamanhoTexto($email) > 150) {
                $erro = 'Informe um e-mail válido.';
            } elseif ($senha === '') {
              $erro = 'Informe uma senha.';
            } elseif (strlen($senha) > 72) {
              $erro = 'A senha pode ter no máximo 72 bytes.';
            } else {
                try {
                    $banco = conectarBanco();

                    if ($acao === 'cadastrar') {
                        $nome = campoPost('nome');

                        if ($nome === '' || tamanhoTexto($nome) > 150) {
                            $erro = 'Informe seu nome (até 150 caracteres).';
                        } elseif (tamanhoTexto($senha) < 12) {
                            $erro = 'A senha precisa ter pelo menos 12 caracteres.';
                        } else {
                            $hashSenha = password_hash($senha, PASSWORD_DEFAULT);
                            $consulta = $banco->prepare(
                                'INSERT INTO usuario (nome, email, senha_hash) '
                                . 'VALUES (:nome, :email, :senha_hash) '
                                . 'RETURNING id, nome'
                            );
                            $consulta->execute([
                                'nome' => $nome,
                                'email' => $email,
                                'senha_hash' => $hashSenha,
                            ]);
                            $usuario = $consulta->fetch();
                        }
                    } elseif ($acao === 'entrar') {
                        $consulta = $banco->prepare(
                            'SELECT id, nome, senha_hash, status '
                            . 'FROM usuario WHERE LOWER(email) = :email LIMIT 1'
                        );
                        $consulta->execute(['email' => $email]);
                        $usuario = $consulta->fetch();

                        if (!$usuario || !password_verify($senha, $usuario['senha_hash'])) {
                            $erro = 'E-mail ou senha incorretos.';
                        } elseif ($usuario['status'] !== 'ativo') {
                            $erro = 'Esta conta não está disponível.';
                        } elseif (password_needs_rehash($usuario['senha_hash'], PASSWORD_DEFAULT)) {
                            $hashNovo = password_hash($senha, PASSWORD_DEFAULT);
                            $atualizar = $banco->prepare(
                                'UPDATE usuario SET senha_hash = :senha_hash WHERE id = :id'
                            );
                            $atualizar->execute([
                                'senha_hash' => $hashNovo,
                                'id' => $usuario['id'],
                            ]);
                        }
                    } else {
                        $erro = 'Ação inválida.';
                    }

                    if ($erro === '' && isset($usuario['id'], $usuario['nome'])) {
                        session_regenerate_id(true);
                        $_SESSION['usuario_id'] = $usuario['id'];
                        $_SESSION['usuario_nome'] = $usuario['nome'];
                        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
                        header('Location: index.html', true, 303);
                        exit;
                    }
                } catch (PDOException $excecao) {
                    if ($acao === 'cadastrar' && $excecao->getCode() === '23505') {
                        $erro = 'Já existe uma conta com esse e-mail.';
                    } else {
                        error_log('Falha de banco na autenticação; SQLSTATE ' . $excecao->getCode());
                        $erro = 'Não foi possível acessar sua conta agora. Tente novamente mais tarde.';
                    }
                } catch (Throwable $excecao) {
                    error_log('Falha de configuração na autenticação; tipo ' . get_class($excecao));
                    $erro = 'Não foi possível acessar sua conta agora. Tente novamente mais tarde.';
                }
            }
        }
    }
}

$usuarioLogado = isset($_SESSION['usuario_id'], $_SESSION['usuario_nome']);
?>
<!doctype html>
<html lang="pt-BR">
  <head>
    <meta charset="utf-8" />
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <title>Entrar | Conecta+</title>
    <link href="img/tech.png" rel="icon" />
    <link href="https://fonts.googleapis.com" rel="preconnect" />
    <link href="https://fonts.gstatic.com" rel="preconnect" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600&family=Nunito:wght@600;700;800&display=swap"
      rel="stylesheet"
    />
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
    <link href="css/custom.css" rel="stylesheet" />
  </head>
  <body>
    <main class="container py-5" id="main-content">
      <div class="row justify-content-center">
        <div class="col-lg-10">
          <a class="text-decoration-none" href="index.html">Conecta+</a>
          <h1 class="my-4">Acesse sua conta</h1>

          <?php if ($erro !== ''): ?>
            <div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div>
          <?php endif; ?>

          <?php if ($usuarioLogado): ?>
            <section aria-labelledby="conta-title" class="border rounded p-4">
              <h2 class="h4" id="conta-title">Olá, <?= escapar($_SESSION['usuario_nome']) ?></h2>
              <p>Você está conectado à sua conta.</p>
              <form action="login.php" method="post">
                <input type="hidden" name="csrf_token" value="<?= escapar($tokenCsrf) ?>" />
                <input type="hidden" name="acao" value="sair" />
                <button class="btn btn-outline-primary" type="submit">Sair</button>
              </form>
            </section>
          <?php else: ?>
            <div class="row g-4">
              <section class="col-md-6" aria-labelledby="entrar-title">
                <div class="border rounded p-4 h-100">
                  <h2 class="h4 mb-3" id="entrar-title">Entrar</h2>
                  <form action="login.php" method="post">
                    <input type="hidden" name="csrf_token" value="<?= escapar($tokenCsrf) ?>" />
                    <input type="hidden" name="acao" value="entrar" />
                    <div class="mb-3">
                      <label class="form-label" for="entrar-email">E-mail</label>
                      <input class="form-control" id="entrar-email" name="email" type="email" autocomplete="email" maxlength="150" required />
                    </div>
                    <div class="mb-3">
                      <label class="form-label" for="entrar-senha">Senha</label>
                      <input class="form-control" id="entrar-senha" name="senha" type="password" autocomplete="current-password" maxlength="72" required />
                    </div>
                    <button class="btn btn-primary" type="submit">Entrar</button>
                  </form>
                </div>
              </section>
              <section class="col-md-6" aria-labelledby="cadastro-title">
                <div class="border rounded p-4 h-100">
                  <h2 class="h4 mb-3" id="cadastro-title">Criar conta</h2>
                  <form action="login.php" method="post">
                    <input type="hidden" name="csrf_token" value="<?= escapar($tokenCsrf) ?>" />
                    <input type="hidden" name="acao" value="cadastrar" />
                    <div class="mb-3">
                      <label class="form-label" for="cadastro-nome">Nome</label>
                      <input class="form-control" id="cadastro-nome" name="nome" type="text" autocomplete="name" maxlength="150" required />
                    </div>
                    <div class="mb-3">
                      <label class="form-label" for="cadastro-email">E-mail</label>
                      <input class="form-control" id="cadastro-email" name="email" type="email" autocomplete="email" maxlength="150" required />
                    </div>
                    <div class="mb-3">
                      <label class="form-label" for="cadastro-senha">Senha (mínimo de 12 caracteres)</label>
                      <input class="form-control" id="cadastro-senha" name="senha" type="password" autocomplete="new-password" minlength="12" maxlength="72" required />
                    </div>
                    <button class="btn btn-primary" type="submit">Criar conta</button>
                  </form>
                </div>
              </section>
            </div>
          <?php endif; ?>
        </div>
      </div>
    </main>
  </body>
</html>