<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$usuario = exigirUsuario($banco);
$paginaProgresso = filter_input(INPUT_GET, 'pagina_progresso', FILTER_VALIDATE_INT);
$paginaProgresso = $paginaProgresso !== false && $paginaProgresso !== null ? max(1, $paginaProgresso) : 1;
$paginaAvaliacoes = filter_input(INPUT_GET, 'pagina_avaliacoes', FILTER_VALIDATE_INT);
$paginaAvaliacoes = $paginaAvaliacoes !== false && $paginaAvaliacoes !== null ? max(1, $paginaAvaliacoes) : 1;
$porPagina = 25;

$contarProgresso = $banco->prepare('SELECT COUNT(*) FROM progresso WHERE usuario_id = :usuario_id');
$contarProgresso->execute(['usuario_id' => $usuario['id']]);
$totalProgresso = (int) $contarProgresso->fetchColumn();
$consultaProgresso = $banco->prepare(
    "SELECT m.titulo, p.status, p.percentual_concluido, p.atualizado_em,
            sm.titulo AS submodulo
       FROM progresso p
       JOIN modulo m ON m.id = p.modulo_id
       LEFT JOIN submodulo sm ON sm.id = p.submodulo_id
      WHERE p.usuario_id = :usuario_id
      ORDER BY p.atualizado_em DESC, m.ordem
      LIMIT :limite OFFSET :offset"
);
$consultaProgresso->bindValue(':usuario_id', $usuario['id']);
$consultaProgresso->bindValue(':limite', $porPagina, PDO::PARAM_INT);
$consultaProgresso->bindValue(':offset', ($paginaProgresso - 1) * $porPagina, PDO::PARAM_INT);
$consultaProgresso->execute();
$progresso = $consultaProgresso->fetchAll();

$contarAvaliacoes = $banco->prepare(
    'SELECT COUNT(*) FROM tentativa_avaliacao WHERE usuario_id = :usuario_id AND concluida = TRUE'
);
$contarAvaliacoes->execute(['usuario_id' => $usuario['id']]);
$totalAvaliacoes = (int) $contarAvaliacoes->fetchColumn();
$consultaAvaliacoes = $banco->prepare(
    'SELECT av.nome, av.tipo, t.numero_tentativa, t.nota, t.aprovada, t.concluida_em '
    . 'FROM tentativa_avaliacao t JOIN avaliacao av ON av.id = t.avaliacao_id '
    . 'WHERE t.usuario_id = :usuario_id AND t.concluida = TRUE '
    . 'ORDER BY t.concluida_em DESC LIMIT :limite OFFSET :offset'
);
$consultaAvaliacoes->bindValue(':usuario_id', $usuario['id']);
$consultaAvaliacoes->bindValue(':limite', $porPagina, PDO::PARAM_INT);
$consultaAvaliacoes->bindValue(':offset', ($paginaAvaliacoes - 1) * $porPagina, PDO::PARAM_INT);
$consultaAvaliacoes->execute();
$avaliacoes = $consultaAvaliacoes->fetchAll();

renderPortalStart('Meu perfil e progresso', 'usuario', $usuario['nome']);
?>
<section class="card card-body mb-4" aria-labelledby="dados-conta">
  <h2 class="h4" id="dados-conta">Dados da conta</h2>
  <dl class="row mb-0">
    <dt class="col-sm-3">Nome</dt><dd class="col-sm-9"><?= escapar($usuario['nome']) ?></dd>
    <dt class="col-sm-3">E-mail</dt><dd class="col-sm-9"><?= escapar($usuario['email'] ?? '') ?></dd>
  </dl>
</section>
<section class="mb-5" aria-labelledby="historico-progresso">
  <h2 class="h4" id="historico-progresso">Módulos e submódulos</h2>
  <?php if ($progresso === []): ?>
    <p>Você ainda não iniciou nenhum módulo. <a href="painel_usuario.php">Escolha um para começar.</a></p>
  <?php else: ?>
    <div class="table-responsive">
      <table class="table table-striped">
        <thead><tr><th>Módulo</th><th>Etapa</th><th>Situação</th><th>Progresso</th></tr></thead>
        <tbody>
          <?php foreach ($progresso as $item): ?>
            <tr>
              <td><?= escapar($item['titulo']) ?></td>
              <td><?= escapar($item['submodulo'] ?? 'Módulo completo') ?></td>
              <td><?= escapar(str_replace('_', ' ', $item['status'])) ?></td>
              <td><?= escapar((string) $item['percentual_concluido']) ?>%</td>
            </tr>
          <?php endforeach; ?>
        </tbody>
      </table>
    </div>
    <?php if ($totalProgresso > $porPagina): ?>
      <nav aria-label="Paginação do progresso" class="d-flex gap-2">
        <?php if ($paginaProgresso > 1): ?><a class="btn btn-sm btn-outline-primary" href="?pagina_progresso=<?= $paginaProgresso - 1 ?>&pagina_avaliacoes=<?= $paginaAvaliacoes ?>">Anterior</a><?php endif; ?>
        <?php if ($paginaProgresso * $porPagina < $totalProgresso): ?><a class="btn btn-sm btn-outline-primary" href="?pagina_progresso=<?= $paginaProgresso + 1 ?>&pagina_avaliacoes=<?= $paginaAvaliacoes ?>">Próxima</a><?php endif; ?>
      </nav>
    <?php endif; ?>
  <?php endif; ?>
</section>
<section aria-labelledby="historico-avaliacoes">
  <h2 class="h4" id="historico-avaliacoes">Avaliações e quizzes concluídos</h2>
  <?php if ($avaliacoes === []): ?>
    <p>Você ainda não concluiu avaliações.</p>
  <?php else: ?>
    <div class="table-responsive">
      <table class="table table-striped">
        <thead><tr><th>Avaliação</th><th>Tipo</th><th>Tentativa</th><th>Nota</th><th>Resultado</th><th>Concluída</th></tr></thead>
        <tbody>
          <?php foreach ($avaliacoes as $item): ?>
            <tr>
              <td><?= escapar($item['nome']) ?></td>
              <td><?= escapar($item['tipo']) ?></td>
              <td><?= (int) $item['numero_tentativa'] ?></td>
              <td><?= escapar((string) $item['nota']) ?>%</td>
              <td><?= $item['aprovada'] === null ? 'Aguardando correção' : (booleanoBanco($item['aprovada']) ? 'Aprovada' : 'Não aprovada') ?></td>
              <td><?= escapar((string) $item['concluida_em']) ?></td>
            </tr>
          <?php endforeach; ?>
        </tbody>
      </table>
    </div>
    <?php if ($totalAvaliacoes > $porPagina): ?>
      <nav aria-label="Paginação das avaliações" class="d-flex gap-2">
        <?php if ($paginaAvaliacoes > 1): ?><a class="btn btn-sm btn-outline-primary" href="?pagina_progresso=<?= $paginaProgresso ?>&pagina_avaliacoes=<?= $paginaAvaliacoes - 1 ?>">Anterior</a><?php endif; ?>
        <?php if ($paginaAvaliacoes * $porPagina < $totalAvaliacoes): ?><a class="btn btn-sm btn-outline-primary" href="?pagina_progresso=<?= $paginaProgresso ?>&pagina_avaliacoes=<?= $paginaAvaliacoes + 1 ?>">Próxima</a><?php endif; ?>
      </nav>
    <?php endif; ?>
  <?php endif; ?>
</section>
<?php include __DIR__ . '/ajuda_partial.php'; ?>
<script src="js/ajuda.js"></script>
<script>
  document.addEventListener("DOMContentLoaded", function () {
    const parametros = new URLSearchParams(window.location.search);
    if (parametros.get("ajuda") === "progresso") {
      iniciarTourAjuda([
        {
          seletor: "#dados-conta",
          texto: "Aqui ficam os dados da sua conta: nome e e-mail cadastrados.",
        },
        {
          seletor: "#historico-progresso",
          texto: "Nesta seção você acompanha o andamento de cada módulo e submódulo que já iniciou.",
        },
        <?php if ($progresso !== []): ?>
        {
          seletor: "#historico-progresso ~ .table-responsive",
          texto: "Cada linha mostra o módulo, a etapa e o quanto você já concluiu dela.",
        },
        <?php endif; ?>
        {
          seletor: "#historico-avaliacoes",
          texto: "Aqui ficam as avaliações e quizzes que você já concluiu.",
        },
        <?php if ($avaliacoes !== []): ?>
        {
          seletor: "#historico-avaliacoes ~ .table-responsive",
          texto: "Veja sua nota, se foi aprovado e a data de conclusão de cada avaliação.",
        },
        <?php endif; ?>
      ]);
    }
  });
</script>
<?php renderPortalEnd(); ?>
