<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$admin = exigirAdmin($banco, ['superadmin', 'editor']);
$erro = '';
$modulos = $banco->query('SELECT id, titulo FROM modulo WHERE ativo = TRUE ORDER BY ordem, titulo')->fetchAll();
$submodulos = $banco->query(
    'SELECT sm.id, sm.modulo_id, sm.titulo, m.titulo AS modulo '
    . 'FROM submodulo sm JOIN modulo m ON m.id = sm.modulo_id '
    . 'WHERE sm.ativo = TRUE AND m.ativo = TRUE ORDER BY m.ordem, sm.ordem, sm.titulo'
)->fetchAll();
$avaliacaoEdicao = null;
$perguntaEdicao = null;
$editarAvaliacaoId = is_string($_GET['editar'] ?? null) ? $_GET['editar'] : '';
$editarPerguntaId = is_string($_GET['editar_pergunta'] ?? null) ? $_GET['editar_pergunta'] : '';

if ($editarAvaliacaoId !== '') {
    if (!preg_match('/^[0-9a-f-]{36}$/i', $editarAvaliacaoId)) {
        mostrarErroAplicacao(404);
    }
    $buscar = $banco->prepare('SELECT * FROM avaliacao WHERE id = :id');
    $buscar->execute(['id' => $editarAvaliacaoId]);
    $avaliacaoEdicao = $buscar->fetch();
    if (!$avaliacaoEdicao) {
        mostrarErroAplicacao(404);
    }
}
if ($editarPerguntaId !== '') {
    if (!preg_match('/^[0-9a-f-]{36}$/i', $editarPerguntaId)) {
        mostrarErroAplicacao(404);
    }
    $buscar = $banco->prepare('SELECT p.* FROM pergunta p WHERE p.id = :id');
    $buscar->execute(['id' => $editarPerguntaId]);
    $perguntaEdicao = $buscar->fetch();
    if (!$perguntaEdicao) {
        mostrarErroAplicacao(404);
    }
    $buscarOpcoes = $banco->prepare(
        'SELECT id, texto, correta FROM alternativa WHERE pergunta_id = :id ORDER BY ordem'
    );
    $buscarOpcoes->execute(['id' => $editarPerguntaId]);
    $perguntaEdicao['alternativas'] = $buscarOpcoes->fetchAll();
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } else {
        $acao = valorPost('acao');
        if ($acao === 'salvar_avaliacao') {
            $id = valorPost('avaliacao_id');
            $nome = valorPost('nome');
            $tipo = valorPost('tipo');
            $descricao = valorPost('descricao');
            $moduloId = valorPost('modulo_id');
            $submoduloId = valorPost('submodulo_id');
            $notaMinima = filter_var($_POST['nota_minima'] ?? null, FILTER_VALIDATE_FLOAT);
            $limiteRaw = valorPost('limite_tentativas');
            $limite = $limiteRaw === '' ? null : filter_var($limiteRaw, FILTER_VALIDATE_INT);
            if (($id !== '' && !preg_match('/^[0-9a-f-]{36}$/i', $id)) || !preg_match('/^[0-9a-f-]{36}$/i', $moduloId)) {
                $erro = 'Selecione um módulo válido.';
            } elseif ($nome === '' || strlen($nome) > 180 || !in_array($tipo, ['quiz', 'prova'], true)) {
                $erro = 'Informe um nome e um tipo válidos.';
            } elseif ($tipo === 'quiz' && !preg_match('/^[0-9a-f-]{36}$/i', $submoduloId)) {
                $erro = 'Selecione o submódulo ao qual este quiz pertence.';
            } elseif ($tipo === 'prova' && $submoduloId !== '') {
                $erro = 'Provas gerais devem ficar vinculadas somente ao módulo.';
            } elseif ($notaMinima === false || $notaMinima < 0 || $notaMinima > 100 || ($limiteRaw !== '' && ($limite === false || $limite < 1))) {
                $erro = 'Confira a nota mínima e o limite de tentativas.';
            } elseif (strlen($descricao) > 5000) {
                $erro = 'A descrição deve ter até 5.000 bytes.';
            } else {
                $submoduloValido = null;
                if ($tipo === 'quiz') {
                    $validarSubmodulo = $banco->prepare(
                        'SELECT id FROM submodulo WHERE id = :id AND modulo_id = :modulo_id AND ativo = TRUE'
                    );
                    $validarSubmodulo->execute(['id' => $submoduloId, 'modulo_id' => $moduloId]);
                    $submoduloValido = $validarSubmodulo->fetchColumn();
                    if (!$submoduloValido) {
                        $erro = 'O submódulo selecionado não pertence ao módulo escolhido.';
                    }
                }

                if ($erro !== '') {
                    $guardar = null;
                } elseif ($id === '') {
                    $guardar = $banco->prepare(
                        'INSERT INTO avaliacao (nome, tipo, descricao, modulo_id, submodulo_id, nota_minima, limite_tentativas) '
                        . 'VALUES (:nome, :tipo, :descricao, :modulo_id, :submodulo_id, :nota_minima, :limite_tentativas)'
                    );
                } else {
                    $guardar = $banco->prepare(
                        'UPDATE avaliacao SET nome = :nome, tipo = :tipo, descricao = :descricao, modulo_id = :modulo_id, submodulo_id = :submodulo_id, '
                        . 'nota_minima = :nota_minima, limite_tentativas = :limite_tentativas, atualizado_em = NOW() WHERE id = :id'
                    );
                    $guardar->bindValue(':id', $id);
                }
                if ($guardar !== null) {
                    $guardar->bindValue(':nome', $nome);
                    $guardar->bindValue(':tipo', $tipo);
                    $guardar->bindValue(':descricao', $descricao !== '' ? $descricao : null, $descricao !== '' ? PDO::PARAM_STR : PDO::PARAM_NULL);
                    $guardar->bindValue(':modulo_id', $moduloId);
                    $guardar->bindValue(':submodulo_id', $submoduloValido ?: null, $submoduloValido ? PDO::PARAM_STR : PDO::PARAM_NULL);
                    $guardar->bindValue(':nota_minima', $notaMinima);
                    $guardar->bindValue(':limite_tentativas', $limite, $limite === null ? PDO::PARAM_NULL : PDO::PARAM_INT);
                    $guardar->execute();
                    redirecionar('admin_avaliacoes.php');
                }
            }
        } elseif ($acao === 'status_avaliacao') {
            $id = valorPost('id');
            if (!preg_match('/^[0-9a-f-]{36}$/i', $id)) {
                $erro = 'A avaliação selecionada não é válida.';
            } else {
                $atualizar = $banco->prepare('UPDATE avaliacao SET ativo = :ativo WHERE id = :id');
                $atualizar->bindValue(':ativo', valorPost('ativo') === '1', PDO::PARAM_BOOL);
                $atualizar->bindValue(':id', $id);
                $atualizar->execute();
                redirecionar('admin_avaliacoes.php');
            }
        } elseif ($acao === 'salvar_pergunta') {
            $id = valorPost('pergunta_id');
            $avaliacaoId = valorPost('avaliacao_id');
            $enunciado = valorPost('enunciado');
            $tipo = valorPost('tipo_pergunta');
            $pontos = filter_var($_POST['pontos'] ?? null, FILTER_VALIDATE_FLOAT);
            $obrigatoria = valorPost('obrigatoria') === '1';
            $opcoesRaw = $_POST['alternativas'] ?? [];
            $corretasRaw = $_POST['corretas'] ?? [];
            $opcoes = [];
            if (is_array($opcoesRaw)) {
                foreach (array_slice($opcoesRaw, 0, 6, true) as $indice => $opcao) {
                    if (is_string($opcao) && trim($opcao) !== '') {
                        $opcoes[(string) $indice] = trim($opcao);
                    }
                }
            }
            $corretas = is_array($corretasRaw) ? array_values(array_unique(array_filter($corretasRaw, 'is_string'))) : [];
            if (($id !== '' && !preg_match('/^[0-9a-f-]{36}$/i', $id)) || !preg_match('/^[0-9a-f-]{36}$/i', $avaliacaoId)) {
                $erro = 'Selecione uma avaliação válida.';
            } elseif ($enunciado === '' || strlen($enunciado) > 3000 || !in_array($tipo, ['multipla_escolha', 'multipla_selecao', 'verdadeiro_falso'], true)) {
                $erro = 'Informe o enunciado e um tipo de pergunta compatível.';
            } elseif ($pontos === false || $pontos <= 0 || $pontos > 100) {
                $erro = 'Os pontos precisam ser maiores que zero e no máximo 100.';
            } elseif (count($opcoes) < 2 || count($opcoes) > 6) {
                $erro = 'Informe entre 2 e 6 alternativas.';
            } elseif ($tipo === 'verdadeiro_falso' && count($opcoes) !== 2) {
                $erro = 'Perguntas de verdadeiro ou falso precisam de exatamente duas alternativas.';
            } elseif ($tipo !== 'multipla_selecao' && count($corretas) !== 1) {
                $erro = 'Marque exatamente uma alternativa correta.';
            } elseif ($tipo === 'multipla_selecao' && $corretas === []) {
                $erro = 'Marque pelo menos uma alternativa correta.';
            } else {
                $indicesValidos = array_keys($opcoes);
                if (array_diff($corretas, $indicesValidos) !== []) {
                    $erro = 'As alternativas corretas selecionadas não são válidas.';
                } else {
                    $avaliacaoValida = $banco->prepare('SELECT id FROM avaliacao WHERE id = :id');
                    $avaliacaoValida->execute(['id' => $avaliacaoId]);
                    if (!$avaliacaoValida->fetchColumn()) {
                        $erro = 'A avaliação selecionada não existe.';
                    } elseif ($id !== '') {
                        $tentativas = $banco->prepare(
                            'SELECT EXISTS (SELECT 1 FROM tentativa_avaliacao t JOIN pergunta p ON p.avaliacao_id = t.avaliacao_id WHERE p.id = :id)'
                        );
                        $tentativas->execute(['id' => $id]);
                        if (booleanoBanco($tentativas->fetchColumn())) {
                            $erro = 'Esta pergunta já faz parte de uma tentativa. Para preservar o histórico, não é possível alterá-la.';
                        }
                    }

                    if ($erro === '') {
                        $banco->beginTransaction();
                        try {
                            if ($id === '') {
                                $ordemQuery = $banco->prepare('SELECT COALESCE(MAX(ordem), -1) + 1 FROM pergunta WHERE avaliacao_id = :avaliacao_id');
                                $ordemQuery->execute(['avaliacao_id' => $avaliacaoId]);
                                $ordem = (int) $ordemQuery->fetchColumn();
                                $guardarPergunta = $banco->prepare(
                                    'INSERT INTO pergunta (avaliacao_id, enunciado, tipo, pontos, ordem, obrigatoria) '
                                    . 'VALUES (:avaliacao_id, :enunciado, :tipo, :pontos, :ordem, :obrigatoria) RETURNING id'
                                );
                                $guardarPergunta->bindValue(':avaliacao_id', $avaliacaoId);
                                $guardarPergunta->bindValue(':enunciado', $enunciado);
                                $guardarPergunta->bindValue(':tipo', $tipo);
                                $guardarPergunta->bindValue(':pontos', $pontos);
                                $guardarPergunta->bindValue(':ordem', $ordem, PDO::PARAM_INT);
                                $guardarPergunta->bindValue(':obrigatoria', $obrigatoria, PDO::PARAM_BOOL);
                                $guardarPergunta->execute();
                                $id = (string) $guardarPergunta->fetchColumn();
                            } else {
                                $guardarPergunta = $banco->prepare(
                                    'UPDATE pergunta SET avaliacao_id = :avaliacao_id, enunciado = :enunciado, tipo = :tipo, '
                                    . 'pontos = :pontos, obrigatoria = :obrigatoria, atualizado_em = NOW() WHERE id = :id'
                                );
                                $guardarPergunta->bindValue(':avaliacao_id', $avaliacaoId);
                                $guardarPergunta->bindValue(':enunciado', $enunciado);
                                $guardarPergunta->bindValue(':tipo', $tipo);
                                $guardarPergunta->bindValue(':pontos', $pontos);
                                $guardarPergunta->bindValue(':obrigatoria', $obrigatoria, PDO::PARAM_BOOL);
                                $guardarPergunta->bindValue(':id', $id);
                                $guardarPergunta->execute();
                                $removerAlternativas = $banco->prepare('DELETE FROM alternativa WHERE pergunta_id = :id');
                                $removerAlternativas->execute(['id' => $id]);
                            }
                            $inserirOpcao = $banco->prepare(
                                'INSERT INTO alternativa (pergunta_id, texto, correta, ordem) '
                                . 'VALUES (:pergunta_id, :texto, :correta, :ordem)'
                            );
                            $ordemAlternativa = 0;
                            foreach ($opcoes as $indice => $texto) {
                                $inserirOpcao->bindValue(':pergunta_id', $id);
                                $inserirOpcao->bindValue(':texto', $texto);
                                $inserirOpcao->bindValue(':correta', in_array((string) $indice, $corretas, true), PDO::PARAM_BOOL);
                                $inserirOpcao->bindValue(':ordem', $ordemAlternativa++, PDO::PARAM_INT);
                                $inserirOpcao->execute();
                            }
                            $banco->commit();
                        } catch (Throwable $excecao) {
                            if ($banco->inTransaction()) {
                                $banco->rollBack();
                            }
                            throw $excecao;
                        }
                        redirecionar('admin_avaliacoes.php');
                    }
                }
            }
        }
    }
}

$avaliacoes = $banco->query(
    'SELECT av.id, av.nome, av.tipo, av.ativo, av.nota_minima, av.limite_tentativas, av.modulo_id, '
    . 'av.submodulo_id, m.titulo AS modulo, sm.titulo AS submodulo '
    . 'FROM avaliacao av JOIN modulo m ON m.id = av.modulo_id '
    . 'LEFT JOIN submodulo sm ON sm.id = av.submodulo_id '
    . 'ORDER BY m.ordem, m.titulo, sm.ordem NULLS FIRST, av.criado_em DESC'
)->fetchAll();
$perguntas = $banco->query(
    'SELECT p.id, p.avaliacao_id, p.enunciado, p.tipo, p.pontos, p.obrigatoria, a.nome AS avaliacao '
    . 'FROM pergunta p JOIN avaliacao a ON a.id = p.avaliacao_id ORDER BY a.criado_em DESC, p.ordem'
)->fetchAll();

renderPortalStart('Gerenciar avaliações e quizzes', 'admin', $admin['nome']);
?>
<?php if ($erro !== ''): ?><div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div><?php endif; ?>
<section class="card card-body mb-4" aria-labelledby="form-avaliacao">
  <h2 class="h4" id="form-avaliacao"><?= $avaliacaoEdicao ? 'Editar avaliação' : 'Nova avaliação' ?></h2>
  <?php if ($modulos === []): ?><p>Crie um módulo antes de adicionar uma avaliação.</p><?php else: ?>
    <form method="post" class="row g-3">
      <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" /><input type="hidden" name="acao" value="salvar_avaliacao" /><input type="hidden" name="avaliacao_id" value="<?= escapar((string) ($avaliacaoEdicao['id'] ?? '')) ?>" />
      <div class="col-md-5"><label class="form-label" for="av-nome">Nome</label><input class="form-control" id="av-nome" name="nome" maxlength="180" value="<?= escapar($avaliacaoEdicao['nome'] ?? '') ?>" required /></div>
      <div class="col-md-3"><label class="form-label" for="av-modulo">Módulo</label><select class="form-select" id="av-modulo" name="modulo_id" required><?php foreach ($modulos as $modulo): ?><option value="<?= escapar((string) $modulo['id']) ?>" <?= ($avaliacaoEdicao['modulo_id'] ?? '') === $modulo['id'] ? 'selected' : '' ?>><?= escapar($modulo['titulo']) ?></option><?php endforeach; ?></select></div>
      <div class="col-md-3"><label class="form-label" for="av-submodulo">Submódulo do quiz</label><select class="form-select" id="av-submodulo" name="submodulo_id"><option value="">Prova geral (sem submódulo)</option><?php foreach ($submodulos as $submodulo): ?><option value="<?= escapar((string) $submodulo['id']) ?>" <?= ($avaliacaoEdicao['submodulo_id'] ?? '') === $submodulo['id'] ? 'selected' : '' ?>><?= escapar($submodulo['modulo'] . ' — ' . $submodulo['titulo']) ?></option><?php endforeach; ?></select><small class="form-text">Obrigatório para quizzes; deixe vazio para uma prova geral.</small></div>
      <div class="col-md-2"><label class="form-label" for="av-tipo">Tipo</label><select class="form-select" id="av-tipo" name="tipo"><option value="quiz" <?= ($avaliacaoEdicao['tipo'] ?? '') === 'quiz' ? 'selected' : '' ?>>Quiz</option><option value="prova" <?= ($avaliacaoEdicao['tipo'] ?? '') === 'prova' ? 'selected' : '' ?>>Prova</option></select></div>
      <div class="col-md-2"><label class="form-label" for="nota-minima">Nota mínima (%)</label><input class="form-control" id="nota-minima" name="nota_minima" type="number" min="0" max="100" step="0.01" value="<?= escapar((string) ($avaliacaoEdicao['nota_minima'] ?? '70')) ?>" required /></div>
      <div class="col-md-3"><label class="form-label" for="limite">Limite de tentativas (vazio = sem limite)</label><input class="form-control" id="limite" name="limite_tentativas" type="number" min="1" value="<?= escapar((string) ($avaliacaoEdicao['limite_tentativas'] ?? '')) ?>" /></div>
      <div class="col-md-9"><label class="form-label" for="av-descricao">Descrição</label><textarea class="form-control" id="av-descricao" name="descricao" rows="2" maxlength="5000"><?= escapar($avaliacaoEdicao['descricao'] ?? '') ?></textarea></div>
      <div class="col-12"><button class="btn btn-primary" type="submit"><?= $avaliacaoEdicao ? 'Salvar avaliação' : 'Criar avaliação' ?></button><?php if ($avaliacaoEdicao): ?> <a class="btn btn-link" href="admin_avaliacoes.php">Cancelar</a><?php endif; ?></div>
    </form>
  <?php endif; ?>
</section>
<section class="card card-body mb-4" aria-labelledby="form-pergunta">
  <h2 class="h4" id="form-pergunta"><?= $perguntaEdicao ? 'Editar pergunta' : 'Adicionar pergunta' ?></h2>
  <?php if ($avaliacoes === []): ?><p>Crie uma avaliação antes de adicionar perguntas.</p><?php else: ?>
    <form method="post" class="row g-3">
      <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" /><input type="hidden" name="acao" value="salvar_pergunta" /><input type="hidden" name="pergunta_id" value="<?= escapar((string) ($perguntaEdicao['id'] ?? '')) ?>" />
      <div class="col-md-5"><label class="form-label" for="pergunta-avaliacao">Avaliação</label><select class="form-select" id="pergunta-avaliacao" name="avaliacao_id" required><?php foreach ($avaliacoes as $avaliacao): ?><option value="<?= escapar((string) $avaliacao['id']) ?>" <?= ($perguntaEdicao['avaliacao_id'] ?? '') === $avaliacao['id'] ? 'selected' : '' ?>><?= escapar($avaliacao['nome']) ?></option><?php endforeach; ?></select></div>
      <div class="col-md-4"><label class="form-label" for="pergunta-tipo">Tipo de pergunta</label><select class="form-select" id="pergunta-tipo" name="tipo_pergunta"><option value="multipla_escolha" <?= ($perguntaEdicao['tipo'] ?? '') === 'multipla_escolha' ? 'selected' : '' ?>>Uma alternativa correta</option><option value="multipla_selecao" <?= ($perguntaEdicao['tipo'] ?? '') === 'multipla_selecao' ? 'selected' : '' ?>>Mais de uma alternativa correta</option><option value="verdadeiro_falso" <?= ($perguntaEdicao['tipo'] ?? '') === 'verdadeiro_falso' ? 'selected' : '' ?>>Verdadeiro ou falso</option></select></div>
      <div class="col-md-3"><label class="form-label" for="pontos">Pontos</label><input class="form-control" id="pontos" name="pontos" type="number" min="0.01" max="100" step="0.01" value="<?= escapar((string) ($perguntaEdicao['pontos'] ?? '1')) ?>" required /></div>
      <div class="col-12"><label class="form-label" for="enunciado">Enunciado</label><textarea class="form-control" id="enunciado" name="enunciado" rows="2" maxlength="3000" required><?= escapar($perguntaEdicao['enunciado'] ?? '') ?></textarea></div>
      <div class="col-12"><span class="form-label d-block">Alternativas e gabarito</span><p class="small text-muted">Preencha até seis alternativas e marque as corretas. Perguntas verdadeiro/falso devem ter duas opções.</p></div>
      <?php for ($indice = 0; $indice < 6; $indice++): $alternativa = $perguntaEdicao['alternativas'][$indice] ?? null; ?>
        <div class="col-md-6">
          <label class="form-label" for="alternativa-<?= $indice ?>">Alternativa <?= $indice + 1 ?></label>
          <div class="input-group">
            <input class="form-control" id="alternativa-<?= $indice ?>" name="alternativas[]" maxlength="500" value="<?= escapar($alternativa['texto'] ?? '') ?>" />
            <span class="input-group-text"><input class="form-check-input mt-0" type="checkbox" name="corretas[]" value="<?= $indice ?>" aria-label="Marcar alternativa <?= $indice + 1 ?> como correta" <?= isset($alternativa) && booleanoBanco($alternativa['correta']) ? 'checked' : '' ?> /></span>
          </div>
        </div>
      <?php endfor; ?>
      <div class="col-12"><input type="hidden" name="obrigatoria" value="0" /><label><input class="form-check-input me-2" type="checkbox" name="obrigatoria" value="1" <?= !isset($perguntaEdicao) || booleanoBanco($perguntaEdicao['obrigatoria']) ? 'checked' : '' ?> />Resposta obrigatória</label></div>
      <div class="col-12"><button class="btn btn-primary" type="submit"><?= $perguntaEdicao ? 'Salvar pergunta' : 'Adicionar pergunta' ?></button><?php if ($perguntaEdicao): ?> <a class="btn btn-link" href="admin_avaliacoes.php">Cancelar</a><?php endif; ?></div>
    </form>
  <?php endif; ?>
</section>
<h2 class="h4">Avaliações cadastradas</h2>
<?php foreach ($avaliacoes as $avaliacao): ?>
  <article class="card card-body mb-3">
    <div class="d-flex justify-content-between flex-wrap gap-2">
      <div><h3 class="h5"><?= escapar($avaliacao['nome']) ?></h3><p><?= escapar($avaliacao['modulo']) ?><?= $avaliacao['submodulo'] ? ' · ' . escapar($avaliacao['submodulo']) : '' ?> · <?= escapar($avaliacao['tipo']) ?><?= $avaliacao['tipo'] === 'quiz' && $avaliacao['submodulo_id'] === null ? ' · Quiz sem submódulo' : '' ?> · <?= booleanoBanco($avaliacao['ativo']) ? 'Publicada' : 'Inativa' ?></p></div>
      <div class="d-flex gap-2 align-items-start"><a class="btn btn-sm btn-outline-primary" href="?editar=<?= rawurlencode((string) $avaliacao['id']) ?>">Editar</a>
        <form method="post"><input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" /><input type="hidden" name="acao" value="status_avaliacao" /><input type="hidden" name="id" value="<?= escapar((string) $avaliacao['id']) ?>" /><input type="hidden" name="ativo" value="<?= booleanoBanco($avaliacao['ativo']) ? '0' : '1' ?>" /><button class="btn btn-sm btn-outline-secondary" type="submit"><?= booleanoBanco($avaliacao['ativo']) ? 'Desativar' : 'Publicar' ?></button></form>
      </div>
    </div>
    <ul class="mb-0"><?php foreach ($perguntas as $pergunta): if ($pergunta['avaliacao_id'] !== $avaliacao['id']) { continue; } ?><li><?= escapar($pergunta['enunciado']) ?> (<?= escapar($pergunta['tipo']) ?> · <?= escapar((string) $pergunta['pontos']) ?> pts) <a href="?editar_pergunta=<?= rawurlencode((string) $pergunta['id']) ?>">Editar pergunta</a></li><?php endforeach; ?></ul>
  </article>
<?php endforeach; ?>
<?php renderPortalEnd(); ?>
