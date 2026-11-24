<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';

header('Content-Type: application/json; charset=UTF-8');
header('Cache-Control: no-store, private');

$papel = $_SESSION['papel'] ?? null;
if (!in_array($papel, ['usuario', 'admin'], true)) {
    echo json_encode(['autenticado' => false]);
    exit;
}

$nome = $_SESSION['usuario_nome_exibicao'] ?? $_SESSION['usuario_nome'] ?? '';
$destino = $papel === 'admin' ? 'painel_admin.php' : 'painel_usuario.php';
$resposta = [
    'autenticado' => true,
    'nome' => is_string($nome) ? $nome : '',
    'destino' => $destino,
];
if ($papel === 'usuario') {
    $resposta['tema'] = $_SESSION['preferencia_tema'] ?? 'claro';
    $resposta['csrf_token'] = $_SESSION['csrf_token'] ?? '';
}
echo json_encode($resposta);
