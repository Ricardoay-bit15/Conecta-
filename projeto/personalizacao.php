<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$usuario = exigirUsuario($banco);
$erro = '';
$salvo = isset($_GET['salvo']) && $_GET['salvo'] === '1';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $tema = valorPost('preferencia_tema');
    $preferenciaNome = valorPost('preferencia_nome');

    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } elseif (!in_array($tema, ['claro', 'escuro'], true) || !in_array($preferenciaNome, ['completo', 'inicial'], true)) {
        $erro = 'Escolha opções válidas de tema e exibição do nome.';
    } else {
        $atualizar = $banco->prepare(
            'UPDATE usuario SET preferencia_tema = :tema, preferencia_nome = :preferencia_nome WHERE id = :id'
        );
        $atualizar->execute([
            'tema' => $tema,
            'preferencia_nome' => $preferenciaNome,
            'id' => $usuario['id'],
        ]);
        $_SESSION['preferencia_tema'] = $tema;
        $_SESSION['preferencia_nome'] = $preferenciaNome;
        $_SESSION['usuario_nome_exibicao'] = nomeExibicaoUsuario(
            $usuario['nome'],
            $usuario['email'],
            $preferenciaNome
        );
        redirecionar('personalizacao.php?salvo=1');
    }
}

renderPortalStart('Personalização', 'usuario', $usuario['nome']);
?>
<?php if ($salvo): ?><div class="alert alert-success" role="status">Suas preferências foram salvas.</div><?php endif; ?>
<?php if ($erro !== ''): ?><div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div><?php endif; ?>
<section class="card card-body portal-settings-card" aria-labelledby="preferencias-title">
  <h2 class="h4" id="preferencias-title">Preferências da sua conta</h2>
  <p>Essas opções afetam apenas a forma como você vê o Conecta+. Seu nome cadastrado permanece inalterado.</p>
  <form method="post" class="row g-4">
    <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
    <fieldset class="col-12">
      <legend class="form-label">Tema</legend>
      <div class="form-check">
        <input class="form-check-input" type="radio" name="preferencia_tema" id="tema-claro" value="claro" <?= $usuario['preferencia_tema'] === 'claro' ? 'checked' : '' ?> />
        <label class="form-check-label" for="tema-claro">Claro</label>
      </div>
      <div class="form-check">
        <input class="form-check-input" type="radio" name="preferencia_tema" id="tema-escuro" value="escuro" <?= $usuario['preferencia_tema'] === 'escuro' ? 'checked' : '' ?> />
        <label class="form-check-label" for="tema-escuro">Escuro</label>
      </div>
    </fieldset>
    <fieldset class="col-12">
      <legend class="form-label">Nome na barra de navegação</legend>
      <div class="form-check">
        <input class="form-check-input" type="radio" name="preferencia_nome" id="nome-completo" value="completo" <?= $usuario['preferencia_nome'] === 'completo' ? 'checked' : '' ?> />
        <label class="form-check-label" for="nome-completo">Mostrar nome completo</label>
      </div>
      <div class="form-check">
        <input class="form-check-input" type="radio" name="preferencia_nome" id="nome-inicial" value="inicial" <?= $usuario['preferencia_nome'] === 'inicial' ? 'checked' : '' ?> />
        <label class="form-check-label" for="nome-inicial">Mostrar apenas a inicial</label>
      </div>
    </fieldset>
    <div class="col-12">
      <button class="btn btn-primary" type="submit">Salvar preferências</button>
    </div>
  </form>
</section>
<?php renderPortalEnd(); ?>
