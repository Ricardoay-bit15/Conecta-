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

// Quando o aluno chega pelo courses.html, o "Voltar" retorna ao curso.
$origemCurso = ($_GET['origem'] ?? '') === 'curso';
$moduloOrigem = is_string($_GET['mid'] ?? null) && preg_match('/^[0-9a-f-]{36}$/i', $_GET['mid']) === 1
    ? $_GET['mid'] : null;
$parametrosUrl = ['id' => $avaliacaoId];
if ($origemCurso) {
    $parametrosUrl['origem'] = 'curso';
    if ($moduloOrigem !== null) {
        $parametrosUrl['mid'] = $moduloOrigem;
    }
}
$urlAvaliacao = 'avaliacao.php?' . http_build_query($parametrosUrl);

$consultaAvaliacao = $banco->prepare(
    'SELECT av.id, av.nome, av.tipo, av.descricao, av.limite_tentativas, av.nota_minima, '
    . 'av.modulo_id, av.submodulo_id, m.slug AS modulo_slug, sm.slug AS submodulo_slug, '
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
            redirecionar($urlAvaliacao);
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
                redirecionar($urlAvaliacao);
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
                        redirecionar($urlAvaliacao);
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

$chaveModulo = (string) ($avaliacao['modulo_slug'] ?: $avaliacao['modulo_id']);
$chaveEtapa = $avaliacao['submodulo_id'] !== null
    ? (string) ($avaliacao['submodulo_slug'] ?: $avaliacao['submodulo_id'])
    : null;
if ($origemCurso) {
    $voltarHref = 'courses.html?modulo=' . rawurlencode($chaveModulo)
        . ($chaveEtapa !== null ? '&submodulo=' . rawurlencode($chaveEtapa) : '')
        . ($moduloOrigem !== null ? '&mid=' . rawurlencode($moduloOrigem) : '');
    $voltarTexto = 'Voltar ao curso';
} else {
    $voltarHref = 'modulo.php?id=' . rawurlencode((string) $avaliacao['modulo_id']);
    $voltarTexto = 'Voltar ao módulo';
}
$temDiscursiva = array_filter($perguntas, static fn(array $p): bool => $p['tipo'] === 'discursiva') !== [];
$notaMinimaTexto = rtrim(rtrim(number_format((float) $avaliacao['nota_minima'], 2, ',', ''), '0'), ',');
?>
<!doctype html>
<html lang="pt-BR">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="theme-color" content="#f4f7fc" />
    <title><?= escapar($avaliacao['nome']) ?> | Conecta+</title>
    <link rel="stylesheet" href="css/assessment.css" />
  </head>
  <body>
    <a class="skip-link" href="#assessment-root">Pular para as questões</a>
    <main class="page-shell" id="main-content">
      <header class="page-header">
        <a class="back-link" href="<?= escapar($voltarHref) ?>"><?= escapar($voltarTexto) ?></a>
        <p class="eyebrow">Conecta+ · avaliação de aprendizagem</p>
        <h1 id="assessment-title"><?= escapar($avaliacao['nome']) ?></h1>
        <p class="module-title"><?= escapar($avaliacao['modulo']) ?><?= $avaliacao['submodulo'] ? ' · ' . escapar($avaliacao['submodulo']) : '' ?></p>
        <span class="assessment-meta"><?= count($perguntas) ?> <?= count($perguntas) === 1 ? 'questão' : 'questões' ?> · nota mínima <?= escapar($notaMinimaTexto) ?>%<?= $limite !== null ? ' · até ' . $limite . ($limite === 1 ? ' tentativa' : ' tentativas') : '' ?></span>
      </header>
      <?php if (($avaliacao['descricao'] ?? '') !== ''): ?>
        <p class="assessment-notice"><?= escapar($avaliacao['descricao']) ?></p>
      <?php endif; ?>
      <div id="assessment-root" role="region" aria-label="Questões da avaliação">
        <?php if ($resultado !== null): ?>
          <p class="result-message result-visible" role="status">
            Resultado: <?= escapar(number_format((float) $resultado['nota'], 2, ',', '.')) ?>%.
            <?= $resultado['aprovada'] ? 'Parabéns, você foi aprovado(a)!' : 'Continue estudando e tente novamente se ainda houver tentativas.' ?>
          </p>
          <div class="form-actions">
            <a class="button button-secondary" href="<?= escapar($voltarHref) ?>"><?= escapar($voltarTexto) ?></a>
          </div>
        <?php endif; ?>
        <?php if ($erro !== ''): ?>
          <p class="result-message result-visible" role="alert"><?= escapar($erro) ?></p>
        <?php endif; ?>
        <?php if ($perguntas === []): ?>
          <p class="assessment-notice">Esta avaliação ainda não tem perguntas.</p>
        <?php elseif ($temDiscursiva): ?>
          <p class="assessment-notice">Esta avaliação contém uma questão discursiva e ainda não está disponível para resposta online.</p>
        <?php elseif ($tentativaAberta): ?>
          <p class="assessment-notice">Tentativa <?= (int) $tentativaAberta['numero_tentativa'] ?>. Responda com atenção; suas respostas serão registradas ao enviar.</p>
          <form method="post">
            <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
            <input type="hidden" name="acao" value="enviar" />
            <div class="question-list">
              <?php foreach ($perguntas as $indice => $pergunta): ?>
                <?php
                $multipla = $pergunta['tipo'] === 'multipla_selecao';
                $obrigatoria = booleanoBanco($pergunta['obrigatoria']);
                ?>
                <fieldset class="question">
                  <legend>
                    <span class="question-number"><?= $indice + 1 ?></span>
                    <span><?= escapar($pergunta['enunciado']) ?><?= $obrigatoria ? ' *' : '' ?><?= $multipla ? ' (marque todas as corretas)' : '' ?></span>
                  </legend>
                  <div class="options">
                    <?php foreach (($alternativas[(string) $pergunta['id']] ?? []) as $posicao => $opcao): ?>
                      <label class="option">
                        <input
                          name="resposta[<?= escapar((string) $pergunta['id']) ?>]<?= $multipla ? '[]' : '' ?>"
                          type="<?= $multipla ? 'checkbox' : 'radio' ?>"
                          value="<?= escapar((string) $opcao['id']) ?>"
                          <?= $obrigatoria && !$multipla ? 'required' : '' ?>
                        />
                        <span class="option-marker"><?= chr(65 + ($posicao % 26)) ?>.</span>
                        <span><?= escapar($opcao['texto']) ?></span>
                      </label>
                    <?php endforeach; ?>
                  </div>
                </fieldset>
              <?php endforeach; ?>
            </div>
            <div class="form-actions">
              <button class="button button-primary" type="submit">Enviar respostas</button>
            </div>
          </form>
        <?php elseif ($limite !== null && $numeroTentativa > $limite): ?>
          <p class="assessment-notice">Você já utilizou o limite de tentativas desta avaliação.</p>
        <?php else: ?>
          <p class="assessment-notice">Ao iniciar, será registrada uma tentativa. As perguntas obrigatórias precisam ser respondidas antes do envio.</p>
          <form method="post">
            <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
            <input type="hidden" name="acao" value="iniciar" />
            <div class="form-actions">
              <button class="button button-primary" type="submit"><?= $resultado !== null ? 'Fazer novamente' : 'Iniciar avaliação' ?></button>
            </div>
          </form>
        <?php endif; ?>
      </div>
    </main>
  </body>
</html>