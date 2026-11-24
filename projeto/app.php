<?php
declare(strict_types=1);

ini_set('display_errors', '0');
ini_set('log_errors', '1');
ini_set('session.use_strict_mode', '1');
session_set_cookie_params([
    'httponly' => true,
    'secure' => isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
    'samesite' => 'Lax',
    'path' => '/',
]);

ob_start();
session_start();

require_once __DIR__ . '/conexao_banco.php';

function escapar(string $valor): string
{
    return htmlspecialchars($valor, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

function nomeExibicaoUsuario(string $nome, ?string $email, string $preferencia): string
{
    if ($preferencia !== 'inicial') {
        return $nome;
    }

    $identidade = trim($nome) !== '' ? trim($nome) : trim((string) $email);
    if ($identidade === '') {
        return '';
    }

    preg_match('/^\X/u', $identidade, $inicial);
    return $inicial[0] ?? substr($identidade, 0, 1);
}

function valorPost(string $nome): string
{
    $valor = $_POST[$nome] ?? '';
    return is_string($valor) ? trim($valor) : '';
}

function booleanoBanco(mixed $valor): bool
{
    return $valor === true || $valor === 1 || $valor === '1' || $valor === 't' || $valor === 'true';
}

function urlHttpsValida(string $url): bool
{
    return filter_var($url, FILTER_VALIDATE_URL) !== false
        && strtolower((string) parse_url($url, PHP_URL_SCHEME)) === 'https';
}

function urlPdfValida(string $url): bool
{
    if (urlHttpsValida($url)) {
        return true;
    }

    return preg_match('/^(?:documents\/[A-Za-z0-9._-]+\.pdf|uploads\/pdfs\/[a-f0-9]{40}\.pdf)$/iD', $url) === 1;
}

function tokenCsrf(): string
{
    if (!isset($_SESSION['csrf_token']) || !is_string($_SESSION['csrf_token'])) {
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    }

    return $_SESSION['csrf_token'];
}

function validarCsrf(): bool
{
    $enviado = valorPost('csrf_token');
    $esperado = $_SESSION['csrf_token'] ?? '';

    return is_string($esperado) && $esperado !== '' && hash_equals($esperado, $enviado);
}

function redirecionar(string $destino): never
{
    header('Location: ' . $destino, true, 303);
    exit;
}

function autenticar(
    string $papel,
    string $id,
    string $nome,
    ?string $permissao = null,
    string $preferenciaNome = 'completo',
    string $preferenciaTema = 'claro'
): never
{
    session_regenerate_id(true);
    $_SESSION = [
        'papel' => $papel,
        $papel === 'admin' ? 'admin_id' : 'usuario_id' => $id,
        'usuario_nome' => $nome,
        'usuario_nome_exibicao' => $papel === 'usuario'
            ? nomeExibicaoUsuario($nome, null, $preferenciaNome)
            : $nome,
        'preferencia_nome' => $preferenciaNome,
        'preferencia_tema' => $preferenciaTema,
        'csrf_token' => bin2hex(random_bytes(32)),
    ];
    if ($papel === 'admin') {
        $_SESSION['permissao_admin'] = $permissao;
    }

    redirecionar($papel === 'admin' ? 'painel_admin.php' : 'painel_usuario.php');
}

function mostrarErroAplicacao(int $status): never
{
    if (!headers_sent()) {
        http_response_code($status);
        header('Content-Type: text/html; charset=UTF-8');
    }

    while (ob_get_level() > 0) {
        ob_end_clean();
    }

    $titulo = match ($status) {
        403 => 'Acesso não permitido',
        404 => 'Página não encontrada',
        default => 'Não foi possível concluir',
    };
    $mensagem = match ($status) {
        403 => 'Você não tem permissão para acessar este conteúdo.',
        404 => 'Não encontramos esta página. Confira o endereço ou volte para o início.',
        default => 'Ocorreu um problema inesperado. Tente novamente ou conte para nossa equipe.',
    };
    ?>
    <!doctype html>
    <html lang="pt-BR">
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title><?= escapar($titulo) ?> | Conecta+</title>
        <link href="css/bootstrap.min.css" rel="stylesheet" />
        <link href="css/style.css" rel="stylesheet" />
        <link href="css/custom.css" rel="stylesheet" />
      </head>
      <body data-theme="claro" data-theme-source="local">
        <main class="container py-5" id="main-content">
          <div class="mx-auto text-center" style="max-width: 42rem">
            <p class="display-1 fw-bold text-primary"><?= $status ?></p>
            <h1 class="mb-3"><?= escapar($titulo) ?></h1>
            <p class="lead"><?= escapar($mensagem) ?></p>
            <a class="btn btn-primary me-2" href="index.html">Voltar ao início</a>
            <a class="btn btn-outline-primary" href="suporte.php?tipo=erro">Relatar um problema</a>
            <div class="mt-4"><button class="btn btn-outline-dark theme-toggle" type="button" data-theme-toggle aria-label="Ativar tema escuro" aria-pressed="false"><span aria-hidden="true">☾</span> Alterar tema</button></div>
            <span id="theme-status" class="visually-hidden" role="status" aria-live="polite"></span>
          </div>
        </main>
        <script src="js/theme.js"></script>
      </body>
    </html>
    <?php
    exit;
}

set_exception_handler(static function (Throwable $erro): void {
    error_log(
        'Falha não tratada na aplicação (' . get_class($erro)
        . ', código ' . $erro->getCode() . '): ' . $erro->getMessage()
    );
    mostrarErroAplicacao(500);
});

set_error_handler(static function (int $nivel, string $mensagem, string $arquivo, int $linha): bool {
    if (!(error_reporting() & $nivel)) {
        return false;
    }

    throw new ErrorException($mensagem, 0, $nivel, $arquivo, $linha);
});

register_shutdown_function(static function (): void {
    $erro = error_get_last();
    $errosFatais = [E_ERROR, E_PARSE, E_CORE_ERROR, E_COMPILE_ERROR, E_USER_ERROR];

    if ($erro !== null && in_array($erro['type'], $errosFatais, true)) {
        error_log('Falha fatal na aplicação: ' . $erro['type']);
        mostrarErroAplicacao(500);
    }
});

function exigirUsuario(PDO $banco): array
{
    if (($_SESSION['papel'] ?? null) !== 'usuario' || !isset($_SESSION['usuario_id'])) {
        if (($_SESSION['papel'] ?? null) === 'admin') {
            redirecionar('painel_admin.php');
        }
        redirecionar('login.php');
    }

    $consulta = $banco->prepare(
        'SELECT id, nome, email, status, preferencia_tema, preferencia_nome '
        . 'FROM usuario WHERE id = :id LIMIT 1'
    );
    $consulta->execute(['id' => $_SESSION['usuario_id']]);
    $usuario = $consulta->fetch();

    if (!$usuario || $usuario['status'] !== 'ativo') {
        $_SESSION = [];
        session_regenerate_id(true);
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
        redirecionar('login.php');
    }

    $_SESSION['preferencia_tema'] = $usuario['preferencia_tema'];
    $_SESSION['preferencia_nome'] = $usuario['preferencia_nome'];
    $_SESSION['usuario_nome_exibicao'] = nomeExibicaoUsuario(
        $usuario['nome'],
        $usuario['email'],
        $usuario['preferencia_nome']
    );

    return $usuario;
}

function exigirAdmin(PDO $banco, array $permissoes = []): array
{
    if (($_SESSION['papel'] ?? null) !== 'admin' || !isset($_SESSION['admin_id'])) {
        if (($_SESSION['papel'] ?? null) === 'usuario') {
            redirecionar('painel_usuario.php');
        }
        redirecionar('login.php');
    }

    $consulta = $banco->prepare(
        'SELECT id, nome, email, permissao FROM admin WHERE id = :id AND ativo = TRUE LIMIT 1'
    );
    $consulta->execute(['id' => $_SESSION['admin_id']]);
    $admin = $consulta->fetch();

    if (!$admin) {
        $_SESSION = [];
        session_regenerate_id(true);
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
        redirecionar('login.php');
    }

    $_SESSION['permissao_admin'] = $admin['permissao'];
    if ($permissoes !== [] && !in_array($admin['permissao'], $permissoes, true)) {
        mostrarErroAplicacao(403);
    }

    return $admin;
}
