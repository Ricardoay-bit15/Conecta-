<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/layout.php';

$banco = conectarBanco();
$admin = exigirAdmin($banco, ['superadmin', 'editor']);
$erro = '';
$mensagem = '';
$categorias = ['aparelho', 'comunicacao', 'seguranca'];
$editarModuloId = is_string($_GET['editar_modulo'] ?? null) ? $_GET['editar_modulo'] : '';
$editarSubmoduloId = is_string($_GET['editar_submodulo'] ?? null) ? $_GET['editar_submodulo'] : '';
$moduloEdicao = null;
$submoduloEdicao = null;

if ($editarModuloId !== '') {
    if (!preg_match('/^[0-9a-f-]{36}$/i', $editarModuloId)) {
        mostrarErroAplicacao(404);
    }
    $buscar = $banco->prepare('SELECT * FROM modulo WHERE id = :id');
    $buscar->execute(['id' => $editarModuloId]);
    $moduloEdicao = $buscar->fetch();
    if (!$moduloEdicao) {
        mostrarErroAplicacao(404);
    }
}
if ($editarSubmoduloId !== '') {
    if (!preg_match('/^[0-9a-f-]{36}$/i', $editarSubmoduloId)) {
        mostrarErroAplicacao(404);
    }
    $buscar = $banco->prepare('SELECT * FROM submodulo WHERE id = :id');
    $buscar->execute(['id' => $editarSubmoduloId]);
    $submoduloEdicao = $buscar->fetch();
    if (!$submoduloEdicao) {
        mostrarErroAplicacao(404);
    }
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!validarCsrf()) {
        $erro = 'Sua sessão expirou. Atualize a página e tente novamente.';
    } else {
        $acao = valorPost('acao');
        if ($acao === 'salvar_modulo') {
            $id = valorPost('modulo_id');
            $titulo = valorPost('titulo');
            $descricao = valorPost('descricao');
            $categoria = valorPost('categoria');
            $ordem = filter_var($_POST['ordem'] ?? null, FILTER_VALIDATE_INT);
            $tituloTamanho = preg_match_all('/./us', $titulo);
            if (($id !== '' && !preg_match('/^[0-9a-f-]{36}$/i', $id)) || $titulo === '' || $tituloTamanho === false || $tituloTamanho > 150) {
                $erro = 'Informe um título válido para o módulo.';
            } elseif (!in_array($categoria, $categorias, true) || $ordem === false || $ordem < 0) {
                $erro = 'Escolha uma categoria e uma ordem válidas.';
            } elseif (strlen($descricao) > 5000) {
                $erro = 'A descrição deve ter até 5.000 bytes.';
            } else {
                if ($id === '') {
                    $guardar = $banco->prepare(
                        'INSERT INTO modulo (titulo, descricao, categoria, ordem, admin_id) '
                        . 'VALUES (:titulo, :descricao, :categoria, :ordem, :admin_id)'
                    );
                    $guardar->bindValue(':titulo', $titulo);
                    $guardar->bindValue(':descricao', $descricao !== '' ? $descricao : null, $descricao !== '' ? PDO::PARAM_STR : PDO::PARAM_NULL);
                    $guardar->bindValue(':categoria', $categoria);
                    $guardar->bindValue(':ordem', $ordem, PDO::PARAM_INT);
                    $guardar->bindValue(':admin_id', $admin['id']);
                    $guardar->execute();
                } else {
                    $guardar = $banco->prepare(
                        'UPDATE modulo SET titulo = :titulo, descricao = :descricao, categoria = :categoria, '
                        . 'ordem = :ordem, admin_id = :admin_id, atualizado_em = NOW() WHERE id = :id'
                    );
                    $guardar->bindValue(':titulo', $titulo);
                    $guardar->bindValue(':descricao', $descricao !== '' ? $descricao : null, $descricao !== '' ? PDO::PARAM_STR : PDO::PARAM_NULL);
                    $guardar->bindValue(':categoria', $categoria);
                    $guardar->bindValue(':ordem', $ordem, PDO::PARAM_INT);
                    $guardar->bindValue(':admin_id', $admin['id']);
                    $guardar->bindValue(':id', $id);
                    $guardar->execute();
                }
                redirecionar('admin_conteudo.php');
            }
        } elseif ($acao === 'status_modulo' || $acao === 'status_submodulo') {
            $tipo = $acao === 'status_modulo' ? 'modulo' : 'submodulo';
            $id = valorPost('id');
            $ativo = valorPost('ativo') === '1';
            if (!preg_match('/^[0-9a-f-]{36}$/i', $id)) {
                $erro = 'O identificador do conteúdo não é válido.';
            } else {
                $guardar = $banco->prepare("UPDATE {$tipo} SET ativo = :ativo WHERE id = :id");
                $guardar->bindValue(':ativo', $ativo, PDO::PARAM_BOOL);
                $guardar->bindValue(':id', $id);
                $guardar->execute();
                redirecionar('admin_conteudo.php');
            }
        } elseif ($acao === 'salvar_submodulo') {
            $id = valorPost('submodulo_id');
            $moduloId = valorPost('modulo_id');
            $titulo = valorPost('titulo');
            $video = valorPost('url_video');
            $ordem = filter_var($_POST['ordem'] ?? null, FILTER_VALIDATE_INT);
            $tituloTamanho = preg_match_all('/./us', $titulo);
            if (($id !== '' && !preg_match('/^[0-9a-f-]{36}$/i', $id)) || !preg_match('/^[0-9a-f-]{36}$/i', $moduloId)) {
                $erro = 'Selecione um módulo válido.';
            } elseif ($titulo === '' || $tituloTamanho === false || $tituloTamanho > 150 || $ordem === false || $ordem < 0) {
                $erro = 'Informe um título e uma ordem válidos.';
            } elseif ($video !== '' && !urlHttpsValida($video)) {
                $erro = 'O vídeo deve usar um endereço HTTPS válido.';
            } else {
                $validaModulo = $banco->prepare('SELECT id FROM modulo WHERE id = :id AND ativo = TRUE');
                $validaModulo->execute(['id' => $moduloId]);
                if (!$validaModulo->fetchColumn()) {
                    $erro = 'O módulo selecionado não está disponível.';
                } else {
                    $pdfAtual = null;
                    if ($id !== '') {
                        $buscar = $banco->prepare('SELECT url_pdf FROM submodulo WHERE id = :id');
                        $buscar->execute(['id' => $id]);
                        $pdfAtual = $buscar->fetchColumn();
                        if ($pdfAtual === false) {
                            $erro = 'O submódulo não foi encontrado.';
                        }
                    }

                    $novoArquivo = null;
                    $arquivo = $_FILES['pdf'] ?? null;
                    if ($erro === '' && is_array($arquivo) && ($arquivo['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_NO_FILE) {
                        $codigoUpload = $arquivo['error'] ?? UPLOAD_ERR_NO_FILE;
                        if ($codigoUpload !== UPLOAD_ERR_OK) {
                            $erro = match ($codigoUpload) {
                                UPLOAD_ERR_INI_SIZE, UPLOAD_ERR_FORM_SIZE => 'O PDF excede o limite permitido.',
                                UPLOAD_ERR_PARTIAL => 'O envio do PDF foi interrompido. Tente novamente.',
                                default => 'Não foi possível receber o PDF.',
                            };
                        } elseif (($arquivo['size'] ?? 0) < 8 || ($arquivo['size'] ?? 0) > 12 * 1024 * 1024) {
                            $erro = 'Envie um PDF com até 12 MB.';
                        } elseif (!isset($arquivo['tmp_name']) || !is_uploaded_file($arquivo['tmp_name'])) {
                            $erro = 'O arquivo enviado não pôde ser validado.';
                        } else {
                            $arquivoTemporario = fopen($arquivo['tmp_name'], 'rb');
                            if ($arquivoTemporario === false) {
                                $erro = 'Não foi possível ler o PDF enviado.';
                            } else {
                                $assinatura = fread($arquivoTemporario, 5);
                                fclose($arquivoTemporario);
                                if ($assinatura !== '%PDF-') {
                                    $erro = 'O arquivo precisa ser um PDF válido.';
                                } else {
                                    $diretorio = __DIR__ . '/uploads/pdfs';
                                    if (!is_dir($diretorio) && !mkdir($diretorio, 0750, true) && !is_dir($diretorio)) {
                                        throw new RuntimeException('Não foi possível preparar o armazenamento dos PDFs.');
                                    }
                                    $nomeArquivo = bin2hex(random_bytes(20)) . '.pdf';
                                    $caminhoArquivo = $diretorio . '/' . $nomeArquivo;
                                    if (!move_uploaded_file($arquivo['tmp_name'], $caminhoArquivo)) {
                                        throw new RuntimeException('Não foi possível salvar o PDF enviado.');
                                    }
                                    $novoArquivo = $caminhoArquivo;
                                    $pdfAtual = 'uploads/pdfs/' . $nomeArquivo;
                                }
                            }
                        }
                    }

                    if ($erro === '') {
                        try {
                            if ($id === '') {
                                $guardar = $banco->prepare(
                                    'INSERT INTO submodulo (modulo_id, titulo, url_video, url_pdf, ordem) '
                                    . 'VALUES (:modulo_id, :titulo, :url_video, :url_pdf, :ordem)'
                                );
                                $guardar->bindValue(':modulo_id', $moduloId);
                                $guardar->bindValue(':titulo', $titulo);
                                $guardar->bindValue(':url_video', $video !== '' ? $video : null, $video !== '' ? PDO::PARAM_STR : PDO::PARAM_NULL);
                                $guardar->bindValue(':url_pdf', $pdfAtual, is_string($pdfAtual) ? PDO::PARAM_STR : PDO::PARAM_NULL);
                                $guardar->bindValue(':ordem', $ordem, PDO::PARAM_INT);
                                $guardar->execute();
                            } else {
                                $guardar = $banco->prepare(
                                    'UPDATE submodulo SET modulo_id = :modulo_id, titulo = :titulo, url_video = :url_video, '
                                    . 'url_pdf = :url_pdf, ordem = :ordem, atualizado_em = NOW() WHERE id = :id'
                                );
                                $guardar->bindValue(':modulo_id', $moduloId);
                                $guardar->bindValue(':titulo', $titulo);
                                $guardar->bindValue(':url_video', $video !== '' ? $video : null, $video !== '' ? PDO::PARAM_STR : PDO::PARAM_NULL);
                                $guardar->bindValue(':url_pdf', $pdfAtual, is_string($pdfAtual) ? PDO::PARAM_STR : PDO::PARAM_NULL);
                                $guardar->bindValue(':ordem', $ordem, PDO::PARAM_INT);
                                $guardar->bindValue(':id', $id);
                                $guardar->execute();
                            }
                        } catch (Throwable $excecao) {
                            if ($novoArquivo !== null && is_file($novoArquivo) && !unlink($novoArquivo)) {
                                error_log('Não foi possível remover um PDF órfão após falha ao salvar o submódulo.');
                            }
                            throw $excecao;
                        }
                        redirecionar('admin_conteudo.php');
                    }
                }
            }
        } else {
            $erro = 'Não foi possível entender esta solicitação.';
        }
    }
}

$modulos = $banco->query('SELECT id, titulo, categoria, descricao, ativo FROM modulo ORDER BY ordem, titulo')->fetchAll();
$submodulosQuery = $banco->query(
    'SELECT sm.id, sm.modulo_id, sm.titulo, sm.url_video, sm.url_pdf, sm.ordem, sm.ativo, m.titulo AS modulo '
    . 'FROM submodulo sm JOIN modulo m ON m.id = sm.modulo_id ORDER BY m.ordem, sm.ordem, sm.titulo'
);
$submodulos = $submodulosQuery->fetchAll();

renderPortalStart('Gerenciar módulos e materiais', 'admin', $admin['nome']);
?>
<?php if ($erro !== ''): ?><div class="alert alert-danger" role="alert"><?= escapar($erro) ?></div><?php endif; ?>
<section class="card card-body mb-4" aria-labelledby="form-modulo">
  <h2 class="h4" id="form-modulo"><?= $moduloEdicao ? 'Editar módulo' : 'Novo módulo' ?></h2>
  <form method="post" class="row g-3">
    <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
    <input type="hidden" name="acao" value="salvar_modulo" />
    <input type="hidden" name="modulo_id" value="<?= escapar((string) ($moduloEdicao['id'] ?? '')) ?>" />
    <div class="col-md-6"><label class="form-label" for="modulo-titulo">Título</label><input class="form-control" id="modulo-titulo" name="titulo" maxlength="150" value="<?= escapar($moduloEdicao['titulo'] ?? '') ?>" required /></div>
    <div class="col-md-3"><label class="form-label" for="categoria">Categoria</label><select class="form-select" id="categoria" name="categoria" required><?php foreach ($categorias as $categoria): ?><option value="<?= $categoria ?>" <?= ($moduloEdicao['categoria'] ?? '') === $categoria ? 'selected' : '' ?>><?= escapar(ucfirst($categoria)) ?></option><?php endforeach; ?></select></div>
    <div class="col-md-3"><label class="form-label" for="modulo-ordem">Ordem</label><input class="form-control" id="modulo-ordem" name="ordem" type="number" min="0" value="<?= (int) ($moduloEdicao['ordem'] ?? 0) ?>" required /></div>
    <div class="col-12"><label class="form-label" for="descricao">Descrição</label><textarea class="form-control" id="descricao" name="descricao" maxlength="5000" rows="3"><?= escapar($moduloEdicao['descricao'] ?? '') ?></textarea></div>
    <div class="col-12"><button class="btn btn-primary" type="submit"><?= $moduloEdicao ? 'Salvar módulo' : 'Criar módulo' ?></button><?php if ($moduloEdicao): ?> <a class="btn btn-link" href="admin_conteudo.php">Cancelar</a><?php endif; ?></div>
  </form>
</section>
<section class="card card-body mb-4" aria-labelledby="form-submodulo">
  <h2 class="h4" id="form-submodulo"><?= $submoduloEdicao ? 'Editar submódulo' : 'Novo submódulo' ?></h2>
  <?php if ($modulos === []): ?>
    <p>Crie um módulo antes de adicionar submódulos.</p>
  <?php else: ?>
    <form method="post" enctype="multipart/form-data" class="row g-3">
      <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" />
      <input type="hidden" name="acao" value="salvar_submodulo" />
      <input type="hidden" name="submodulo_id" value="<?= escapar((string) ($submoduloEdicao['id'] ?? '')) ?>" />
      <div class="col-md-6"><label class="form-label" for="sub-modulo">Módulo</label><select class="form-select" id="sub-modulo" name="modulo_id" required><?php foreach ($modulos as $modulo): if (!booleanoBanco($modulo['ativo'])) { continue; } ?><option value="<?= escapar((string) $modulo['id']) ?>" <?= ($submoduloEdicao['modulo_id'] ?? '') === $modulo['id'] ? 'selected' : '' ?>><?= escapar($modulo['titulo']) ?></option><?php endforeach; ?></select></div>
      <div class="col-md-4"><label class="form-label" for="sub-titulo">Título do submódulo</label><input class="form-control" id="sub-titulo" name="titulo" maxlength="150" value="<?= escapar($submoduloEdicao['titulo'] ?? '') ?>" required /></div>
      <div class="col-md-2"><label class="form-label" for="sub-ordem">Ordem</label><input class="form-control" id="sub-ordem" name="ordem" type="number" min="0" value="<?= (int) ($submoduloEdicao['ordem'] ?? 0) ?>" required /></div>
      <div class="col-md-7"><label class="form-label" for="url-video">Link HTTPS do vídeo</label><input class="form-control" id="url-video" name="url_video" type="url" value="<?= escapar($submoduloEdicao['url_video'] ?? '') ?>" placeholder="https://..." /></div>
      <div class="col-md-5"><label class="form-label" for="pdf">PDF (máximo 12 MB)</label><input class="form-control" id="pdf" name="pdf" type="file" accept="application/pdf,.pdf" /><?php if (!empty($submoduloEdicao['url_pdf']) && urlPdfValida((string) $submoduloEdicao['url_pdf'])): ?><small class="form-text">PDF atual: <a href="<?= escapar($submoduloEdicao['url_pdf']) ?>" target="_blank" rel="noopener noreferrer">abrir arquivo</a></small><?php endif; ?></div>
      <div class="col-12"><button class="btn btn-primary" type="submit"><?= $submoduloEdicao ? 'Salvar submódulo' : 'Criar submódulo' ?></button><?php if ($submoduloEdicao): ?> <a class="btn btn-link" href="admin_conteudo.php">Cancelar</a><?php endif; ?></div>
    </form>
  <?php endif; ?>
</section>
<h2 class="h4">Módulos cadastrados</h2>
<?php foreach ($modulos as $modulo): ?>
  <article class="card card-body mb-3">
    <div class="d-flex justify-content-between flex-wrap gap-2">
      <div><h3 class="h5 mb-1"><?= escapar($modulo['titulo']) ?></h3><p class="mb-1"><?= escapar($modulo['categoria']) ?> · <?= booleanoBanco($modulo['ativo']) ? 'Publicado' : 'Inativo' ?></p><p><?= escapar($modulo['descricao'] ?? '') ?></p></div>
      <div class="d-flex gap-2 align-items-start"><a class="btn btn-sm btn-outline-primary" href="?editar_modulo=<?= rawurlencode((string) $modulo['id']) ?>">Editar</a>
        <form method="post"><input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" /><input type="hidden" name="acao" value="status_modulo" /><input type="hidden" name="id" value="<?= escapar((string) $modulo['id']) ?>" /><input type="hidden" name="ativo" value="<?= booleanoBanco($modulo['ativo']) ? '0' : '1' ?>" /><button class="btn btn-sm btn-outline-secondary" type="submit"><?= booleanoBanco($modulo['ativo']) ? 'Desativar' : 'Publicar' ?></button></form>
      </div>
    </div>
    <ul class="mb-0">
      <?php foreach ($submodulos as $submodulo): if ($submodulo['modulo_id'] !== $modulo['id']) { continue; } ?>
        <li class="mb-2">
          <?= escapar($submodulo['titulo']) ?> · <?= booleanoBanco($submodulo['ativo']) ? 'Ativo' : 'Inativo' ?>
          <a class="ms-2" href="?editar_submodulo=<?= rawurlencode((string) $submodulo['id']) ?>">Editar</a>
          <form method="post" class="d-inline">
            <input type="hidden" name="csrf_token" value="<?= escapar(tokenCsrf()) ?>" /><input type="hidden" name="acao" value="status_submodulo" /><input type="hidden" name="id" value="<?= escapar((string) $submodulo['id']) ?>" /><input type="hidden" name="ativo" value="<?= booleanoBanco($submodulo['ativo']) ? '0' : '1' ?>" />
            <button class="btn btn-sm btn-link" type="submit"><?= booleanoBanco($submodulo['ativo']) ? 'Desativar' : 'Ativar' ?></button>
          </form>
          <?php if ($submodulo['url_video'] && urlHttpsValida((string) $submodulo['url_video'])): ?><a href="<?= escapar($submodulo['url_video']) ?>" target="_blank" rel="noopener noreferrer">Vídeo</a><?php endif; ?>
          <?php if ($submodulo['url_pdf'] && urlPdfValida((string) $submodulo['url_pdf'])): ?><a class="ms-2" href="<?= escapar($submodulo['url_pdf']) ?>" target="_blank" rel="noopener noreferrer">PDF</a><?php endif; ?>
        </li>
      <?php endforeach; ?>
    </ul>
  </article>
<?php endforeach; ?>
<?php renderPortalEnd(); ?>
