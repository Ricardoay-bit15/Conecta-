<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    header('Allow: POST');
    header('Content-Type: application/json; charset=UTF-8');
    echo json_encode(['erro' => 'Método não permitido.']);
    exit;
}

$banco = conectarBanco();
$usuario = exigirUsuario($banco);
header('Content-Type: application/json; charset=UTF-8');

if (!validarCsrf()) {
    http_response_code(403);
    echo json_encode(['erro' => 'Sua sessão expirou. Atualize a página e tente novamente.']);
    exit;
}

$tema = valorPost('tema');
if (!in_array($tema, ['claro', 'escuro'], true)) {
    http_response_code(422);
    echo json_encode(['erro' => 'Selecione um tema válido.']);
    exit;
}

$atualizar = $banco->prepare('UPDATE usuario SET preferencia_tema = :tema WHERE id = :id');
$atualizar->execute(['tema' => $tema, 'id' => $usuario['id']]);
$_SESSION['preferencia_tema'] = $tema;

http_response_code(204);
