<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$admin = exigirAdmin($banco);
$erro = '';
$consultaTexto = is_string($_GET['q'] ?? null) ? trim($_GET['q']) : '';
$pagina = filter_input(INPUT_GET, 'pagina', FILTER_VALIDATE_INT);
$pagina = $pagina !== false && $pagina !== null ? max(1, $pagina) : 1;
$porPagina = 25;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } elseif ($admin['permissao'] !== 'superadmin') {
        mostrarErroAplicacao(403);
    } else {
        $acao = valorPost('acao');
        $id = valorPost('usuario_id');
        if (!preg_match('/^[0-9a-f-]{36}$/i', $id) || !in_array($acao, ['inativar', 'reativar'], true)) {
            $erro = 'Não foi possível atualizar o usuário.';
        } else {
            $funcao = $acao === 'inativar' ? 'inativar_usuario' : 'reativar_usuario';
            $atualizar = $banco->prepare("SELECT {$funcao}(CAST(:id AS UUID))");
            $atualizar->execute(['id' => $id]);
            redirecionar('admin_usuarios.php');
        }
    }
}

$filtro = '%' . $consultaTexto . '%';
$contagem = $banco->prepare(
    'SELECT COUNT(*) FROM usuario '
    . 'WHERE email IS NOT NULL AND (nome ILIKE :filtro_nome OR email ILIKE :filtro_email)'
);
$contagem->execute(['filtro_nome' => $filtro, 'filtro_email' => $filtro]);
$total = (int) $contagem->fetchColumn();
$consulta = $banco->prepare(
    "SELECT u.id, u.nome, u.email, u.status, u.criado_em,
            COUNT(p.id) FILTER (WHERE p.status = 'concluido') AS etapas_concluidas,
            COUNT(p.id) FILTER (WHERE p.status = 'em_andamento') AS etapas_em_andamento
       FROM usuario u
       LEFT JOIN progresso p ON p.usuario_id = u.id
      WHERE u.email IS NOT NULL AND (u.nome ILIKE :filtro_nome OR u.email ILIKE :filtro_email)
      GROUP BY u.id
      ORDER BY u.criado_em DESC
      LIMIT :limite OFFSET :offset"
);
$consulta->bindValue(':filtro_nome', $filtro);
$consulta->bindValue(':filtro_email', $filtro);
$consulta->bindValue(':limite', $porPagina, PDO::PARAM_INT);
$consulta->bindValue(':offset', ($pagina - 1) * $porPagina, PDO::PARAM_INT);
$consulta->execute();
$usuarios = $consulta->fetchAll();

renderPortalStart('Usuários registrados', 'admin', $admin['nome']);
?>
<p>Exibimos apenas nome, e-mail, status e resumo de progresso. Não são mostrados telefone, data de nascimento ou credenciais.</p>
<?php if ($erro !== ''): ?><div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div><?php endif; ?>
<form method="get" class="row g-2 mb-4">
  <div class="col-sm-8"><label class="visually-hidden" for="busca">Buscar usuário</label><input class="form-control" id="busca" name="q" value="<?= escapar($consultaTexto) ?>" placeholder="Buscar por nome ou e-mail" /></div>
  <div class="col-sm-auto"><button class="btn btn-primary" type="submit">Buscar</button></div>
</form>
<?php if ($usuarios === []): ?>
  <p>Nenhum usuário registrado foi encontrado.</p>
<?php else: ?>
  <div class="table-responsive">
    <table class="table table-striped align-middle">
      <thead><tr><th>Nome</th><th>E-mail</th><th>Status</th><th>Etapas concluídas</th><th>Em andamento</th><?php if ($admin['permissao'] === 'superadmin'): ?><th>Ação</th><?php endif; ?></tr></thead>
      <tbody>
      <?php foreach ($usuarios as $item): ?>
        <tr>
          <td><?= escapar($item['nome']) ?></td>
          <td><?= escapar($item['email']) ?></td>
          <td><?= escapar($item['status']) ?></td>
          <td><?= (int) $item['etapas_concluidas'] ?></td>
          <td><?= (int) $item['etapas_em_andamento'] ?></td>
          <?php if ($admin['permissao'] === 'superadmin'): ?>
            <td>
              <form method="post">
                <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
                <input type="hidden" name="usuario_id" value="<?= escapar((string) $item['id']) ?>" />
                <button class="btn btn-sm btn-outline-primary" name="acao" value="<?= $item['status'] === 'ativo' ? 'inativar' : 'reativar' ?>" type="submit">
                  <?= $item['status'] === 'ativo' ? 'Inativar conta' : 'Reativar conta' ?>
                </button>
              </form>
            </td>
          <?php endif; ?>
        </tr>
      <?php endforeach; ?>
      </tbody>
    </table>
  </div>
  <p class="text-muted">Página <?= $pagina ?> de <?= max(1, (int) ceil($total / $porPagina)) ?> · <?= $total ?> usuários</p>
  <nav aria-label="Paginação de usuários" class="d-flex gap-2">
    <?php if ($pagina > 1): ?><a class="btn btn-outline-primary" href="?q=<?= rawurlencode($consultaTexto) ?>&pagina=<?= $pagina - 1 ?>">Anterior</a><?php endif; ?>
    <?php if ($pagina * $porPagina < $total): ?><a class="btn btn-outline-primary" href="?q=<?= rawurlencode($consultaTexto) ?>&pagina=<?= $pagina + 1 ?>">Próxima</a><?php endif; ?>
  </nav>
<?php endif; ?>
<?php renderPortalEnd(); ?>
