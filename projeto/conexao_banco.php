<?php
declare(strict_types=1);

// Em ambiente local, carrega as variáveis de um arquivo que NÃO vai pro GitHub
if (file_exists(__DIR__ . '/config.local.php')) {
	require __DIR__ . '/config.local.php';
}

function conectarBanco(): PDO
{
	static $conexao = null;

	if ($conexao instanceof PDO) {
		return $conexao;
	}

	$host = getenv('DB_HOST');
	$porta = getenv('DB_PORT') ?: '5432';
	$nome = getenv('DB_NAME');
	$usuario = getenv('DB_USER');
	$senha = getenv('DB_PASSWORD');

	if (!$host || !$nome || !$usuario || !$senha) {
		throw new RuntimeException('Configure DB_HOST, DB_NAME, DB_USER e DB_PASSWORD.');
	}

	if (!ctype_digit($porta) || (int) $porta < 1 || (int) $porta > 65535) {
		throw new RuntimeException('DB_PORT deve ser uma porta válida.');
	}

	$dsn = sprintf('pgsql:host=%s;port=%s;dbname=%s;sslmode=require', $host, $porta, $nome);
	$conexao = new PDO($dsn, $usuario, $senha, [
		PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
		PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
		PDO::ATTR_EMULATE_PREPARES => false,
	]);

	return $conexao;
}