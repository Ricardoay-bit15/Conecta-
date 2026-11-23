<?php
declare(strict_types=1);

$uri = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH);
$caminho = is_string($uri) ? rawurldecode($uri) : '/';
$raiz = realpath(__DIR__);
$caminhoLocal = ltrim(str_replace(['/', '\\'], DIRECTORY_SEPARATOR, $caminho), DIRECTORY_SEPARATOR);
$arquivo = realpath(__DIR__ . DIRECTORY_SEPARATOR . $caminhoLocal);

if (
    $raiz !== false
    && $arquivo !== false
    && ($arquivo === $raiz || str_starts_with($arquivo, $raiz . DIRECTORY_SEPARATOR))
) {
    $nomeArquivo = basename($arquivo);
    $extensao = strtolower(pathinfo($arquivo, PATHINFO_EXTENSION));
    if ($nomeArquivo[0] !== '.' && !in_array($extensao, ['md', 'sql'], true) && is_file($arquivo)) {
        return false;
    }

    if (is_dir($arquivo) && is_file($arquivo . DIRECTORY_SEPARATOR . 'index.html')) {
        return false;
    }
}

http_response_code(404);
header('Content-Type: text/html; charset=UTF-8');
readfile(__DIR__ . '/404.html');
