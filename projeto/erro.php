<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';

$codigo = filter_input(INPUT_GET, 'codigo', FILTER_VALIDATE_INT);
$status = in_array($codigo, [403, 404, 500], true) ? $codigo : 500;
mostrarErroAplicacao($status);
