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
$banco = conectarBanco();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } elseif (valorPost('acao') === 'sair') {
        $_SESSION = [];
        session_regenerate_id(true);
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
        redirecionar('login.php');
    } else {
        $acao = valorPost('acao');
        $email = strtolower(valorPost('email'));
        $senha = isset($_POST['senha']) && is_string($_POST['senha']) ? $_POST['senha'] : '';

        if (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 150) {
            $erro = 'Informe um e-mail válido.';
        } elseif ($senha === '' || strlen($senha) > 72) {
            $erro = 'Informe sua senha (até 72 bytes).';
        } elseif (!in_array($acao, ['entrar', 'cadastrar'], true)) {
            $erro = 'Não foi possível entender esta solicitação.';
        } elseif ($acao === 'cadastrar') {
            $nome = valorPost('nome');
            $tamanhoNome = preg_match_all('/./us', $nome);

            if ($nome === '' || $tamanhoNome === false || $tamanhoNome > 150) {
                $erro = 'Informe seu nome (até 150 caracteres).';
            } elseif (strlen($senha) < 12) {
                $erro = 'A senha precisa ter pelo menos 12 caracteres.';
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
                    'SELECT id, nome, senha_hash, status '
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
                    autenticar('usuario', $usuario['id'], $usuario['nome']);
                }
            }
        }
    }
}

function autenticar(string $papel, string $id, string $nome, ?string $permissao = null): never
{
    session_regenerate_id(true);
    $_SESSION = [
        'papel' => $papel,
        $papel === 'admin' ? 'admin_id' : 'usuario_id' => $id,
        'usuario_nome' => $nome,
        'csrf_token' => bin2hex(random_bytes(32)),
    ];
    if ($papel === 'admin') {
        $_SESSION['permissao_admin'] = $permissao;
    }

    redirecionar($papel === 'admin' ? 'painel_admin.php' : 'painel_usuario.php');
}

$csrf = escapar(tokenCsrf());
?>
<!doctype html>
<html lang="pt-BR">
  <head>
    <meta charset="utf-8" />
    <meta content="width=device-width, initial-scale=1" name="viewport" />
    <title>Entrar ou criar conta | Conecta+</title>
    <link href="img/tech.png" rel="icon" />
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
    <link href="css/custom.css" rel="stylesheet" />
  </head>
  <body>
    <main class="container py-5" id="main-content">
      <div class="mx-auto" style="max-width: 62rem">
        <a class="text-decoration-none" href="index.html">Conecta+</a>
        <h1 class="my-4">Acesse sua conta</h1>
        <p>Entre para continuar seus estudos ou crie sua conta de estudante.</p>
        <?php if ($erro !== ''): ?>
          <div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div>
        <?php endif; ?>
        <div class="row g-4">
          <section class="col-md-6" aria-labelledby="entrar-title">
            <div class="border rounded p-4 h-100">
              <h2 class="h4 mb-3" id="entrar-title">Já tenho uma conta</h2>
              <form action="login.php" method="post">
                <input type="hidden" name="csrf_token" value="<?= $csrf ?>" />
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
                <p class="mt-3 mb-0">
                  Esqueceu a senha?
                  <a href="suporte.php?tipo=suporte">Fale com o suporte</a>
                  para recuperar o acesso.
                </p>
              </form>
            </div>
          </section>
          <section class="col-md-6" aria-labelledby="cadastro-title">
            <div class="border rounded p-4 h-100">
              <h2 class="h4 mb-3" id="cadastro-title">Quero criar uma conta</h2>
              <form action="login.php" method="post">
                <input type="hidden" name="csrf_token" value="<?= $csrf ?>" />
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
                <p class="small text-muted mt-3 mb-0">O cadastro cria somente uma conta de estudante.</p>
              </form>
            </div>
          </section>
        </div>
        <p class="small text-muted mt-4">Administradores entram pelo mesmo formulário usando uma conta provisionada pela equipe.</p>
      </div>
    </main>
  </body>
</html>
