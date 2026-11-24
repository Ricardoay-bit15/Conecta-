<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$usuario = exigirUsuario($banco);
$consulta = $banco->prepare(
    'SELECT av.id, av.nome, av.tipo, av.descricao, av.limite_tentativas, '
    . 'm.titulo AS modulo, sm.titulo AS submodulo '
    . 'FROM avaliacao av JOIN modulo m ON m.id = av.modulo_id '
    . 'LEFT JOIN submodulo sm ON sm.id = av.submodulo_id AND sm.ativo = TRUE '
    . 'WHERE av.ativo = TRUE AND m.ativo = TRUE '
    . 'AND (av.submodulo_id IS NULL OR sm.id IS NOT NULL) '
    . 'ORDER BY m.ordem, m.titulo, sm.ordem NULLS FIRST, av.nome'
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
        <p class="text-muted"><?= escapar($avaliacao['modulo']) ?><?= $avaliacao['submodulo'] ? ' · ' . escapar($avaliacao['submodulo']) : '' ?> · <?= escapar($avaliacao['tipo']) ?><?= $avaliacao['tipo'] === 'quiz' && $avaliacao['submodulo'] === null ? ' · quiz sem submódulo associado' : '' ?></p>
        <a class="btn btn-primary" href="avaliacao.php?id=<?= rawurlencode((string) $avaliacao['id']) ?>">Abrir avaliação</a>
      </article>
    <?php endforeach; ?>
  </div>
<?php endif; ?>
<?php renderPortalEnd(); ?>
