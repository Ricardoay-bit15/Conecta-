<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$tipo = valorPost('tipo') ?: (is_string($_GET['tipo'] ?? null) ? $_GET['tipo'] : 'suporte');
$tipo = in_array($tipo, ['erro', 'suporte'], true) ? $tipo : 'suporte';
$erro = '';
$sucesso = '';
$referencia = '';
$relatoEnviado = $_SESSION['relato_enviado'] ?? null;
unset($_SESSION['relato_enviado']);
if (is_string($relatoEnviado)) {
    $sucesso = 'Sua mensagem foi recebida pela equipe.';
    $referencia = $relatoEnviado;
}
$usuario = null;

if (($_SESSION['papel'] ?? null) === 'usuario') {
    $usuario = exigirUsuario($banco);
} elseif (($_SESSION['papel'] ?? null) === 'admin') {
    $usuario = exigirAdmin($banco);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } elseif (valorPost('website') !== '') {
        $erro = 'Não foi possível enviar sua mensagem.';
    } else {
        $tipo = valorPost('tipo');
        $tipo = in_array($tipo, ['erro', 'suporte'], true) ? $tipo : 'suporte';
        $nome = $usuario ? $usuario['nome'] : valorPost('nome');
        $email = $usuario ? $usuario['email'] : strtolower(valorPost('email'));
        $assunto = valorPost('assunto');
        $mensagem = valorPost('mensagem');
        $comprimento = preg_match_all('/./us', $mensagem);

        if ($nome === '' || strlen($nome) > 150) {
            $erro = 'Informe seu nome.';
        } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 150) {
            $erro = 'Informe um e-mail válido para que possamos responder.';
        } elseif ($assunto === '' || strlen($assunto) > 150) {
            $erro = 'Informe um assunto com até 150 caracteres.';
        } elseif ($comprimento === false || $comprimento < 10 || $comprimento > 5000) {
            $erro = 'Descreva o que aconteceu (entre 10 e 5.000 caracteres).';
        } elseif (!preg_match('/^[\p{L}\p{N}\s._,!?():;\/#-]+$/u', $assunto)) {
            $erro = 'O assunto contém caracteres não permitidos.';
        } else {
            $usuarioId = ($_SESSION['papel'] ?? null) === 'usuario' ? $usuario['id'] : null;
            $sql = 'INSERT INTO contato (usuario_id, nome, email, assunto, mensagem, tipo) '
                . 'VALUES (:usuario_id, :nome, :email, :assunto, :mensagem, :tipo) RETURNING id';
            $consulta = $banco->prepare($sql);
            $consulta->bindValue(':usuario_id', $usuarioId, $usuarioId === null ? PDO::PARAM_NULL : PDO::PARAM_STR);
            $consulta->bindValue(':nome', $nome);
            $consulta->bindValue(':email', $email);
            $consulta->bindValue(':assunto', $assunto);
            $consulta->bindValue(':mensagem', $mensagem);
            $consulta->bindValue(':tipo', $tipo);
            $consulta->execute();
            $_SESSION['relato_enviado'] = (string) $consulta->fetchColumn();
            redirecionar('suporte.php?tipo=' . rawurlencode($tipo));
        }
    }
}

renderPortalStart($tipo === 'erro' ? 'Relatar um problema' : 'Fale com o suporte', $usuario ? ($_SESSION['papel'] ?? null) : null, $usuario['nome'] ?? '');
?>
<?php if ($sucesso !== ''): ?>
  <div class="alert alert-success" role="status">
    <p class="mb-1"><?= escapar($sucesso) ?></p>
    <p class="mb-0">Número de referência: <strong><?= escapar($referencia) ?></strong>. Não inclua senhas ou informações bancárias em mensagens.</p>
  </div>
<?php endif; ?>
<?php if ($erro !== ''): ?>
  <div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div>
<?php endif; ?>
<p>Conte para nossa equipe o que aconteceu. Evite enviar senha, dados bancários ou outras informações sensíveis.</p>
<form method="post" action="suporte.php" class="card card-body" style="max-width: 46rem">
  <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
  <input type="hidden" name="tipo" value="<?= escapar($tipo) ?>" />
  <div class="position-absolute" aria-hidden="true" style="left:-10000px">
    <label for="website">Deixe este campo vazio</label>
    <input id="website" name="website" type="text" tabindex="-1" autocomplete="off" />
  </div>
  <?php if (!$usuario): ?>
    <div class="mb-3">
      <label class="form-label" for="nome">Seu nome</label>
      <input class="form-control" id="nome" name="nome" maxlength="150" autocomplete="name" required />
    </div>
    <div class="mb-3">
      <label class="form-label" for="email">E-mail para resposta</label>
      <input class="form-control" id="email" name="email" type="email" maxlength="150" autocomplete="email" required />
    </div>
  <?php else: ?>
    <p>Enviaremos sua resposta para o e-mail cadastrado na conta.</p>
  <?php endif; ?>
  <div class="mb-3">
    <label class="form-label" for="assunto">Assunto</label>
    <input class="form-control" id="assunto" name="assunto" maxlength="150" required />
  </div>
  <div class="mb-3">
    <label class="form-label" for="mensagem">O que aconteceu?</label>
    <textarea class="form-control" id="mensagem" name="mensagem" rows="6" minlength="10" maxlength="5000" required></textarea>
  </div>
  <button class="btn btn-primary align-self-start" type="submit">Enviar para o suporte</button>
</form>
<?php renderPortalEnd(); ?>
