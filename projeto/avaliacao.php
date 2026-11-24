<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$usuario = exigirUsuario($banco);
$avaliacaoId = is_string($_GET['id'] ?? null) ? $_GET['id'] : '';
if (!preg_match('/^[0-9a-f-]{36}$/i', $avaliacaoId)) {
    mostrarErroAplicacao(404);
}

$consultaAvaliacao = $banco->prepare(
    'SELECT av.id, av.nome, av.tipo, av.descricao, av.limite_tentativas, av.nota_minima, '
    . 'm.titulo AS modulo, sm.titulo AS submodulo '
    . 'FROM avaliacao av JOIN modulo m ON m.id = av.modulo_id '
    . 'LEFT JOIN submodulo sm ON sm.id = av.submodulo_id '
    . 'WHERE av.id = :id AND ((av.ativo = TRUE AND m.ativo = TRUE '
    . 'AND (av.submodulo_id IS NULL OR sm.ativo = TRUE)) OR EXISTS ('
    . 'SELECT 1 FROM tentativa_avaliacao t WHERE t.avaliacao_id = av.id '
    . 'AND t.usuario_id = :usuario_id AND t.concluida = FALSE))'
);
$consultaAvaliacao->execute(['id' => $avaliacaoId, 'usuario_id' => $usuario['id']]);
$avaliacao = $consultaAvaliacao->fetch();
if (!$avaliacao) {
    mostrarErroAplicacao(404);
}

$consultaPerguntas = $banco->prepare(
    'SELECT id, enunciado, tipo, obrigatoria, pontos, ordem FROM pergunta '
    . 'WHERE avaliacao_id = :avaliacao_id ORDER BY ordem, id'
);
$consultaPerguntas->execute(['avaliacao_id' => $avaliacaoId]);
$perguntas = $consultaPerguntas->fetchAll();
$alternativas = [];
if ($perguntas !== []) {
    $consultaAlternativas = $banco->prepare(
        'SELECT id, pergunta_id, texto, ordem FROM alternativa '
        . 'WHERE pergunta_id = :pergunta_id ORDER BY ordem, id'
    );
    foreach ($perguntas as $pergunta) {
        $consultaAlternativas->execute(['pergunta_id' => $pergunta['id']]);
        $alternativas[(string) $pergunta['id']] = $consultaAlternativas->fetchAll();
    }
}

$consultaAberta = $banco->prepare(
    'SELECT id, numero_tentativa FROM tentativa_avaliacao '
    . 'WHERE avaliacao_id = :avaliacao_id AND usuario_id = :usuario_id AND concluida = FALSE LIMIT 1'
);
$consultaAberta->execute(['avaliacao_id' => $avaliacaoId, 'usuario_id' => $usuario['id']]);
$tentativaAberta = $consultaAberta->fetch();
$consultaNumero = $banco->prepare(
    'SELECT COALESCE(MAX(numero_tentativa), 0) FROM tentativa_avaliacao '
    . 'WHERE avaliacao_id = :avaliacao_id AND usuario_id = :usuario_id'
);
$consultaNumero->execute(['avaliacao_id' => $avaliacaoId, 'usuario_id' => $usuario['id']]);
$numeroTentativa = (int) $consultaNumero->fetchColumn() + 1;
$limite = $avaliacao['limite_tentativas'] === null ? null : (int) $avaliacao['limite_tentativas'];
$erro = '';
$resultado = null;

if (isset($_SESSION['resultado_avaliacao']) && is_array($_SESSION['resultado_avaliacao'])) {
    if (($_SESSION['resultado_avaliacao']['id'] ?? null) === $avaliacaoId) {
        $resultado = $_SESSION['resultado_avaliacao'];
    }
    unset($_SESSION['resultado_avaliacao']);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } elseif (valorPost('acao') === 'iniciar') {
        if ($perguntas === []) {
            $erro = 'Esta avaliação ainda não tem perguntas.';
        } elseif (array_filter($perguntas, static fn(array $p): bool => $p['tipo'] === 'discursiva') !== []) {
            $erro = 'Esta avaliação contém uma pergunta que precisa de correção manual e ainda não está disponível online.';
        } elseif ($tentativaAberta) {
            redirecionar('avaliacao.php?id=' . rawurlencode($avaliacaoId));
        } elseif ($limite !== null && $numeroTentativa > $limite) {
            $erro = 'Você já utilizou o limite de tentativas desta avaliação.';
        } else {
            try {
                $iniciar = $banco->prepare(
                    'INSERT INTO tentativa_avaliacao (avaliacao_id, usuario_id, numero_tentativa) '
                    . 'VALUES (:avaliacao_id, :usuario_id, :numero_tentativa)'
                );
                $iniciar->execute([
                    'avaliacao_id' => $avaliacaoId,
                    'usuario_id' => $usuario['id'],
                    'numero_tentativa' => $numeroTentativa,
                ]);
                redirecionar('avaliacao.php?id=' . rawurlencode($avaliacaoId));
            } catch (PDOException $excecao) {
                if ($excecao->getCode() === '23505') {
                    $erro = 'Já existe uma tentativa em andamento. Atualize a página para continuar.';
                } else {
                    throw $excecao;
                }
            }
        }
    } elseif (valorPost('acao') === 'enviar') {
        if (!$tentativaAberta) {
            $erro = 'Não há uma tentativa em andamento. Inicie a avaliação novamente.';
        } else {
            $respostas = $_POST['resposta'] ?? [];
            if (!is_array($respostas)) {
                $erro = 'As respostas enviadas não são válidas.';
            } else {
                $banco->beginTransaction();
                try {
                    $travar = $banco->prepare(
                        'SELECT id, concluida FROM tentativa_avaliacao '
                        . 'WHERE id = :id AND usuario_id = :usuario_id FOR UPDATE'
                    );
                    $travar->execute(['id' => $tentativaAberta['id'], 'usuario_id' => $usuario['id']]);
                    $tentativa = $travar->fetch();
                    if (!$tentativa || $tentativa['concluida']) {
                        $erro = 'Esta tentativa já foi enviada. Atualize a página.';
                    }

                    foreach ($perguntas as $pergunta) {
                        if ($erro !== '') {
                            break;
                        }
                        $perguntaId = (string) $pergunta['id'];
                        $resposta = $respostas[$perguntaId] ?? null;
                        $opcoes = $alternativas[$perguntaId] ?? [];
                        $obrigatoria = booleanoBanco($pergunta['obrigatoria']);

                        if ($pergunta['tipo'] === 'multipla_selecao') {
                            if (!is_array($resposta)) {
                                $resposta = [];
                            }
                            $resposta = array_values(array_unique(array_filter($resposta, 'is_string')));
                            if ($obrigatoria && $resposta === []) {
                                $erro = 'Responda todas as perguntas obrigatórias.';
                                break;
                            }
                            if ($resposta === []) {
                                continue;
                            }
                            $validas = array_map(static fn(array $opcao): string => (string) $opcao['id'], $opcoes);
                            if (array_diff($resposta, $validas) !== []) {
                                $erro = 'Uma das respostas não pertence a esta pergunta.';
                                break;
                            }
                            $corretas = [];
                            $buscarCorretas = $banco->prepare(
                                'SELECT id FROM alternativa WHERE pergunta_id = :pergunta_id AND correta = TRUE'
                            );
                            $buscarCorretas->execute(['pergunta_id' => $perguntaId]);
                            $corretas = $buscarCorretas->fetchAll(PDO::FETCH_COLUMN);
                            sort($corretas);
                            sort($resposta);
                            $correta = $corretas !== [] && $corretas === $resposta;
                            $pontos = $correta ? (float) $pergunta['pontos'] : 0;
                            $inserirResposta = $banco->prepare(
                                'INSERT INTO resposta_usuario (tentativa_id, pergunta_id, correta, pontos_obtidos) '
                                . 'VALUES (:tentativa_id, :pergunta_id, :correta, :pontos) RETURNING id'
                            );
                            $inserirResposta->bindValue(':tentativa_id', $tentativa['id']);
                            $inserirResposta->bindValue(':pergunta_id', $perguntaId);
                            $inserirResposta->bindValue(':correta', $correta, PDO::PARAM_BOOL);
                            $inserirResposta->bindValue(':pontos', $pontos);
                            $inserirResposta->execute();
                            $respostaId = $inserirResposta->fetchColumn();
                            $inserirOpcao = $banco->prepare(
                                'INSERT INTO resposta_alternativa (resposta_id, alternativa_id) VALUES (:resposta_id, :alternativa_id)'
                            );
                            foreach ($resposta as $alternativaId) {
                                $inserirOpcao->execute(['resposta_id' => $respostaId, 'alternativa_id' => $alternativaId]);
                            }
                            continue;
                        }

                        if (!is_string($resposta) || $resposta === '') {
                            if ($obrigatoria) {
                                $erro = 'Responda todas as perguntas obrigatórias.';
                                break;
                            }
                            continue;
                        }

                        $opcaoSelecionada = null;
                        foreach ($opcoes as $opcao) {
                            if ((string) $opcao['id'] === $resposta) {
                                $opcaoSelecionada = $opcao;
                                break;
                            }
                        }
                        if (!$opcaoSelecionada) {
                            $erro = 'Uma das respostas não pertence a esta pergunta.';
                            break;
                        }
                        $buscarCorreta = $banco->prepare(
                            'SELECT correta FROM alternativa WHERE id = :id AND pergunta_id = :pergunta_id'
                        );
                        $buscarCorreta->execute(['id' => $resposta, 'pergunta_id' => $perguntaId]);
                        $correta = booleanoBanco($buscarCorreta->fetchColumn());
                        $inserirResposta = $banco->prepare(
                            'INSERT INTO resposta_usuario (tentativa_id, pergunta_id, alternativa_id, correta, pontos_obtidos) '
                            . 'VALUES (:tentativa_id, :pergunta_id, :alternativa_id, :correta, :pontos)'
                        );
                        $inserirResposta->bindValue(':tentativa_id', $tentativa['id']);
                        $inserirResposta->bindValue(':pergunta_id', $perguntaId);
                        $inserirResposta->bindValue(':alternativa_id', $resposta);
                        $inserirResposta->bindValue(':correta', $correta, PDO::PARAM_BOOL);
                        $inserirResposta->bindValue(':pontos', $correta ? (float) $pergunta['pontos'] : 0);
                        $inserirResposta->execute();
                    }

                    if ($erro === '') {
                        $finalizar = $banco->prepare('SELECT finalizar_tentativa(CAST(:id AS UUID))');
                        $finalizar->execute(['id' => $tentativa['id']]);
                        $nota = (float) $finalizar->fetchColumn();
                        $aprovacao = $banco->prepare(
                            'SELECT aprovada FROM tentativa_avaliacao WHERE id = :id'
                        );
                        $aprovacao->execute(['id' => $tentativa['id']]);
                        $aprovada = $aprovacao->fetchColumn();
                        $banco->commit();
                        $_SESSION['resultado_avaliacao'] = [
                            'id' => $avaliacaoId,
                            'nota' => $nota,
                            'aprovada' => booleanoBanco($aprovada),
                        ];
                        redirecionar('avaliacao.php?id=' . rawurlencode($avaliacaoId));
                    } else {
                        $banco->rollBack();
                    }
                } catch (Throwable $excecao) {
                    if ($banco->inTransaction()) {
                        $banco->rollBack();
                    }
                    throw $excecao;
                }
            }
        }
    } else {
        $erro = 'Não foi possível entender esta solicitação.';
    }
}

renderPortalStart($avaliacao['nome'], 'usuario', $usuario['nome']);
?>
<p><?= escapar($avaliacao['descricao'] ?? '') ?></p>
<p class="text-muted"><?= escapar($avaliacao['modulo']) ?><?= $avaliacao['submodulo'] ? ' · ' . escapar($avaliacao['submodulo']) : '' ?> · <?= escapar($avaliacao['tipo']) ?> · Nota mínima: <?= escapar((string) $avaliacao['nota_minima']) ?>%</p>
<?php if ($resultado !== null): ?>
  <div class="alert <?= $resultado['aprovada'] ? 'alert-success' : 'alert-info' ?>" role="status">
    Resultado: <?= escapar(number_format((float) $resultado['nota'], 2, ',', '.')) ?>%.
    <?= $resultado['aprovada'] ? 'Parabéns, você foi aprovado(a)!' : 'Continue estudando e tente novamente se ainda houver tentativas.' ?>
  </div>
<?php endif; ?>
<?php if ($erro !== ''): ?><div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div><?php endif; ?>
<?php if ($perguntas === []): ?>
  <p>Esta avaliação ainda não tem perguntas.</p>
<?php elseif (array_filter($perguntas, static fn(array $p): bool => $p['tipo'] === 'discursiva') !== []): ?>
  <div class="alert alert-info">Esta avaliação contém uma questão discursiva e ainda não está disponível para resposta online.</div>
<?php elseif ($tentativaAberta): ?>
  <p>Tentativa <?= (int) $tentativaAberta['numero_tentativa'] ?>. Responda com atenção; suas respostas serão registradas ao enviar.</p>
  <form method="post">
    <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
    <input type="hidden" name="acao" value="enviar" />
    <?php foreach ($perguntas as $indice => $pergunta): ?>
      <fieldset class="card card-body mb-3">
        <legend class="h5"><?= ($indice + 1) ?>. <?= escapar($pergunta['enunciado']) ?><?= booleanoBanco($pergunta['obrigatoria']) ? ' *' : '' ?></legend>
        <?php foreach (($alternativas[(string) $pergunta['id']] ?? []) as $opcao): ?>
          <?php $multipla = $pergunta['tipo'] === 'multipla_selecao'; ?>
          <div class="form-check">
            <input class="form-check-input" id="opcao-<?= escapar((string) $opcao['id']) ?>" name="resposta[<?= escapar((string) $pergunta['id']) ?>]<?= $multipla ? '[]' : '' ?>" type="<?= $multipla ? 'checkbox' : 'radio' ?>" value="<?= escapar((string) $opcao['id']) ?>" <?= booleanoBanco($pergunta['obrigatoria']) && !$multipla ? 'required' : '' ?> />
            <label class="form-check-label" for="opcao-<?= escapar((string) $opcao['id']) ?>"><?= escapar($opcao['texto']) ?></label>
          </div>
        <?php endforeach; ?>
      </fieldset>
    <?php endforeach; ?>
    <button class="btn btn-primary" type="submit">Enviar respostas</button>
  </form>
<?php elseif ($limite !== null && $numeroTentativa > $limite): ?>
  <p>Você já utilizou o limite de tentativas desta avaliação.</p>
<?php else: ?>
  <p>Ao iniciar, será registrada uma tentativa. As perguntas obrigatórias precisam ser respondidas antes do envio.</p>
  <form method="post">
    <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
    <input type="hidden" name="acao" value="iniciar" />
    <button class="btn btn-primary" type="submit">Iniciar avaliação</button>
  </form>
<?php endif; ?>
<?php renderPortalEnd(); ?>
