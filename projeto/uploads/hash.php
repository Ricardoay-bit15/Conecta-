<?php
declare(strict_types=1);

echo "Digite a senha do admin: ";
// Em CLI, isso esconde a digitação no Linux/Mac. No Windows, a senha aparece visível.
if (stripos(PHP_OS, 'WIN') === 0) {
    $senha = trim(fgets(STDIN));
} else {
    system('stty -echo');
    $senha = trim(fgets(STDIN));
    system('stty echo');
    echo "\n";
}

if (strlen($senha) > 72) {
    echo "ERRO: senha excede 72 bytes (limite do bcrypt).\n";
    exit(1);
}

$hash = password_hash($senha, PASSWORD_DEFAULT);
echo "\nHash gerado (copie a linha abaixo):\n";
echo $hash . "\n";