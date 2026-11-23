<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$admin = exigirAdmin($banco);
$erro = '';
$pagina = filter_input(INPUT_GET, 'pagina', FILTER_VALIDATE_INT);
$pagina = $pagina !== false && $pagina !== null ? max(1, $pagina) : 1;
$porPagina = 25;
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } else {
        $id = valorPost('contato_id');
        $status = valorPost('status');
        $resposta = valorPost('resposta');
        if (!preg_match('/^[0-9a-f-]{36}$/i', $id) || !in_array($status, ['pendente', 'em_analise', 'respondido'], true)) {
            $erro = 'Não foi possível atualizar este relato.';
        } elseif ($status === 'respondido' && $resposta === '') {
            $erro = 'Escreva uma resposta antes de marcar como respondido.';
        } elseif (strlen($resposta) > 5000) {
            $erro = 'A resposta deve ter até 5.000 caracteres.';
        } else {
            $atualizar = $banco->prepare(
                'UPDATE contato SET status = :status, admin_id = :admin_id, resposta = :resposta, '
                . 'respondido_em = CASE WHEN :respondido THEN NOW() ELSE NULL END '
                . 'WHERE id = :id'
            );
            $atualizar->bindValue(':status', $status);
            $atualizar->bindValue(':admin_id', $admin['id']);
            $atualizar->bindValue(':resposta', $resposta !== '' ? $resposta : null, $resposta !== '' ? PDO::PARAM_STR : PDO::PARAM_NULL);
            $atualizar->bindValue(':respondido', $status === 'respondido', PDO::PARAM_BOOL);
            $atualizar->bindValue(':id', $id);
            $atualizar->execute();
            redirecionar('admin_relatorios.php');
        }
    }
}

$filtro = is_string($_GET['status'] ?? null) ? $_GET['status'] : '';
$parametros = [];
$filtroValido = in_array($filtro, ['pendente', 'em_analise', 'respondido'], true);
$sqlContagem = 'SELECT COUNT(*) FROM contato';
$sql = 'SELECT c.id, c.tipo, c.nome, c.email, c.assunto, c.mensagem, c.status, '
    . 'c.resposta, c.criado_em, c.respondido_em, u.id IS NOT NULL AS conta_conhecida '
    . 'FROM contato c LEFT JOIN usuario u ON u.id = c.usuario_id ';
if ($filtroValido) {
    $sqlContagem .= ' WHERE status = :status';
    $sql .= 'WHERE c.status = :status ';
    $parametros['status'] = $filtro;
}
$contagem = $banco->prepare($sqlContagem);
$contagem->execute($parametros);
$total = (int) $contagem->fetchColumn();
$sql .= 'ORDER BY CASE WHEN c.status = \'respondido\' THEN 1 ELSE 0 END, c.criado_em DESC LIMIT :limite OFFSET :offset';
$consulta = $banco->prepare($sql);
$consulta->bindValue(':limite', $porPagina, PDO::PARAM_INT);
$consulta->bindValue(':offset', ($pagina - 1) * $porPagina, PDO::PARAM_INT);
foreach ($parametros as $nome => $valor) {
    $consulta->bindValue(':' . $nome, $valor);
}
$consulta->execute();
$relatos = $consulta->fetchAll();

renderPortalStart('Suporte e problemas relatados', 'admin', $admin['nome']);
?>
<p>Os relatos são privados para a equipe. Respostas ficam registradas no painel; o projeto ainda não envia e-mails automaticamente.</p>
<?php if ($erro !== ''): ?><div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div><?php endif; ?>
<nav class="mb-3" aria-label="Filtrar relatos">
  <a class="btn btn-sm btn-outline-primary" href="admin_relatorios.php">Todos</a>
  <a class="btn btn-sm btn-outline-primary" href="?status=pendente">Pendentes</a>
  <a class="btn btn-sm btn-outline-primary" href="?status=em_analise">Em análise</a>
  <a class="btn btn-sm btn-outline-primary" href="?status=respondido">Respondidos</a>
</nav>
<?php if ($relatos === []): ?>
  <p>Não há relatos nesta lista.</p>
<?php else: ?>
  <div class="d-grid gap-3">
    <?php foreach ($relatos as $relato): ?>
      <article class="card card-body">
        <div class="d-flex justify-content-between flex-wrap gap-2">
          <h2 class="h5"><?= escapar($relato['assunto'] ?? 'Sem assunto') ?></h2>
          <span class="badge <?= $relato['tipo'] === 'erro' ? 'bg-danger' : 'bg-secondary' ?> align-self-start"><?= $relato['tipo'] === 'erro' ? 'Problema reportado' : 'Suporte' ?></span>
        </div>
        <p class="mb-1"><strong><?= escapar($relato['nome']) ?></strong> · <a href="mailto:<?= rawurlencode((string) $relato['email']) ?>"><?= escapar($relato['email']) ?></a></p>
        <p class="small text-muted">Recebido <?= escapar((string) $relato['criado_em']) ?> · <?= booleanoBanco($relato['conta_conhecida']) ? 'conta registrada' : 'sem conta associada' ?> · <?= escapar($relato['status']) ?></p>
        <p><?= nl2br(escapar($relato['mensagem'])) ?></p>
        <?php if ($relato['resposta']): ?><div class="alert alert-light"><strong>Resposta anterior:</strong><br /><?= nl2br(escapar($relato['resposta'])) ?></div><?php endif; ?>
        <form method="post" class="row g-2">
          <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
          <input type="hidden" name="contato_id" value="<?= escapar((string) $relato['id']) ?>" />
          <div class="col-md-3">
            <label class="form-label" for="status-<?= escapar((string) $relato['id']) ?>">Status</label>
            <select class="form-select" id="status-<?= escapar((string) $relato['id']) ?>" name="status">
              <?php foreach (['pendente' => 'Pendente', 'em_analise' => 'Em análise', 'respondido' => 'Respondido'] as $valor => $rotulo): ?>
                <option value="<?= $valor ?>" <?= $relato['status'] === $valor ? 'selected' : '' ?>><?= $rotulo ?></option>
              <?php endforeach; ?>
            </select>
          </div>
          <div class="col-md-9">
            <label class="form-label" for="resposta-<?= escapar((string) $relato['id']) ?>">Resposta sugerida (copie para responder pelo canal de contato)</label>
            <textarea class="form-control" id="resposta-<?= escapar((string) $relato['id']) ?>" name="resposta" rows="2" maxlength="5000"><?= escapar($relato['resposta'] ?? '') ?></textarea>
          </div>
          <div class="col-12"><button class="btn btn-primary btn-sm" type="submit">Salvar atendimento</button></div>
        </form>
      </article>
    <?php endforeach; ?>
  </div>
<?php endif; ?>
<?php if ($total > $porPagina): ?>
  <p class="text-muted mt-3">Página <?= $pagina ?> de <?= (int) ceil($total / $porPagina) ?> · <?= $total ?> relatos</p>
  <nav aria-label="Paginação de relatos" class="d-flex gap-2">
    <?php if ($pagina > 1): ?><a class="btn btn-outline-primary" href="?<?= $filtroValido ? 'status=' . rawurlencode($filtro) . '&' : '' ?>pagina=<?= $pagina - 1 ?>">Anterior</a><?php endif; ?>
    <?php if ($pagina * $porPagina < $total): ?><a class="btn btn-outline-primary" href="?<?= $filtroValido ? 'status=' . rawurlencode($filtro) . '&' : '' ?>pagina=<?= $pagina + 1 ?>">Próxima</a><?php endif; ?>
  </nav>
<?php endif; ?>
<?php renderPortalEnd(); ?>
