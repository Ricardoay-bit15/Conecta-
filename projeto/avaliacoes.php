<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$usuario = exigirUsuario($banco);
$consulta = $banco->prepare(
    'SELECT av.id, av.nome, av.tipo, av.descricao, av.limite_tentativas, m.titulo AS modulo '
    . 'FROM avaliacao av JOIN modulo m ON m.id = av.modulo_id '
    . 'WHERE av.ativo = TRUE AND m.ativo = TRUE ORDER BY m.ordem, av.nome'
);
$consulta->execute();
$avaliacoes = $consulta->fetchAll();

renderPortalStart('Avaliações e quizzes', 'usuario', $usuario['nome']);
?>
<?php if ($avaliacoes === []): ?>
  <p>Ainda não há avaliações publicadas.</p>
<?php else: ?>
  <div class="list-group">
    <?php foreach ($avaliacoes as $avaliacao): ?>
      <article class="list-group-item">
        <h2 class="h5"><?= escapar($avaliacao['nome']) ?></h2>
        <p><?= escapar($avaliacao['descricao'] ?? '') ?></p>
        <p class="text-muted"><?= escapar($avaliacao['modulo']) ?> · <?= escapar($avaliacao['tipo']) ?></p>
        <a class="btn btn-primary" href="avaliacao.php?id=<?= rawurlencode((string) $avaliacao['id']) ?>">Abrir avaliação</a>
      </article>
    <?php endforeach; ?>
  </div>
<?php endif; ?>
<?php renderPortalEnd(); ?>
