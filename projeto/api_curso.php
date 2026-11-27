<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';

/**
 * API usada pelo courses.html e pelo assessment.html.
 *
 *  GET  api_curso.php                -> { csrf, progresso: { <slug ou uuid da etapa>: status } }
 *  POST acao=progresso               -> grava início/conclusão de uma etapa
 *  POST acao=tentativa               -> grava uma tentativa de quiz/prova
 *
 * Sem login, exigirUsuario() redireciona para o login: o JavaScript detecta
 * o redirecionamento (resposta que não é JSON) e apenas não salva nada.
 */

function curso_responder(array $dados, int $status = 200): void
{
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    header('Cache-Control: no-store');
    echo json_encode($dados, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

function curso_registrar_progresso(PDO $banco, string $usuarioId, string $moduloId, string $submoduloId, string $acao): array
{
    $status = $acao === 'concluir' ? 'concluido' : 'em_andamento';
    $percentual = $acao === 'concluir' ? 100 : 0;

    // "iniciar" nunca rebaixa uma etapa que já está concluída.
    $upsert = $banco->prepare(
        "INSERT INTO progresso (usuario_id, modulo_id, submodulo_id, status, percentual_concluido, iniciado_em, concluido_em)
         VALUES (:usuario_id, :modulo_id, :submodulo_id, :status, :percentual, NOW(),
                 CASE WHEN :concluido THEN NOW() ELSE NULL END)
         ON CONFLICT (usuario_id, submodulo_id)
           WHERE usuario_id IS NOT NULL AND submodulo_id IS NOT NULL
         DO UPDATE SET
             status = CASE WHEN progresso.status = 'concluido' AND EXCLUDED.status <> 'concluido'
                           THEN progresso.status ELSE EXCLUDED.status END,
             percentual_concluido = CASE WHEN progresso.status = 'concluido' AND EXCLUDED.status <> 'concluido'
                           THEN progresso.percentual_concluido ELSE EXCLUDED.percentual_concluido END,
             iniciado_em = COALESCE(progresso.iniciado_em, NOW()),
             concluido_em = CASE WHEN progresso.status = 'concluido' AND EXCLUDED.status <> 'concluido'
                           THEN progresso.concluido_em ELSE EXCLUDED.concluido_em END,
             atualizado_em = NOW()
         RETURNING status"
    );
    $upsert->bindValue(':usuario_id', $usuarioId);
    $upsert->bindValue(':modulo_id', $moduloId);
    $upsert->bindValue(':submodulo_id', $submoduloId);
    $upsert->bindValue(':status', $status);
    $upsert->bindValue(':percentual', $percentual);
    $upsert->bindValue(':concluido', $acao === 'concluir', PDO::PARAM_BOOL);
    $upsert->execute();
    $statusEtapa = (string) $upsert->fetchColumn();

    // Recalcula o progresso do módulo (mesma regra do modulo.php).
    $resumo = $banco->prepare(
        "SELECT COUNT(*) AS total,
                COUNT(*) FILTER (WHERE p.status = 'concluido') AS concluidos
           FROM submodulo sm
           LEFT JOIN progresso p ON p.submodulo_id = sm.id AND p.usuario_id = :usuario_id
          WHERE sm.modulo_id = :modulo_id AND sm.ativo = TRUE"
    );
    $resumo->execute(['usuario_id' => $usuarioId, 'modulo_id' => $moduloId]);
    $dadosResumo = $resumo->fetch();
    $total = (int) $dadosResumo['total'];
    $concluidos = (int) $dadosResumo['concluidos'];
    $statusModulo = $total > 0 && $concluidos === $total ? 'concluido' : 'em_andamento';
    $percentualModulo = $total > 0 ? (int) round($concluidos * 100 / $total) : 0;

    $atualizaModulo = $banco->prepare(
        "INSERT INTO progresso (usuario_id, modulo_id, submodulo_id, status, percentual_concluido, iniciado_em, concluido_em)
         VALUES (:usuario_id, :modulo_id, NULL, :status, :percentual, NOW(),
                 CASE WHEN :concluido THEN NOW() ELSE NULL END)
         ON CONFLICT (usuario_id, modulo_id)
           WHERE usuario_id IS NOT NULL AND submodulo_id IS NULL
         DO UPDATE SET status = EXCLUDED.status,
                       percentual_concluido = EXCLUDED.percentual_concluido,
                       iniciado_em = COALESCE(progresso.iniciado_em, NOW()),
                       concluido_em = EXCLUDED.concluido_em,
                       atualizado_em = NOW()"
    );
    $atualizaModulo->bindValue(':usuario_id', $usuarioId);
    $atualizaModulo->bindValue(':modulo_id', $moduloId);
    $atualizaModulo->bindValue(':status', $statusModulo);
    $atualizaModulo->bindValue(':percentual', $percentualModulo);
    $atualizaModulo->bindValue(':concluido', $statusModulo === 'concluido', PDO::PARAM_BOOL);
    $atualizaModulo->execute();

    return ['status' => $statusEtapa, 'statusModulo' => $statusModulo, 'percentualModulo' => $percentualModulo];
}

$banco = conectarBanco();
$usuario = exigirUsuario($banco);
$usuarioId = (string) $usuario['id'];

// ------------------------------------------------------------------ GET
if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $consulta = $banco->prepare(
        'SELECT COALESCE(sm.slug, sm.id::text) AS chave, p.status FROM progresso p '
        . 'JOIN submodulo sm ON sm.id = p.submodulo_id '
        . 'WHERE p.usuario_id = :usuario_id'
    );
    $consulta->execute(['usuario_id' => $usuarioId]);
    $progresso = [];
    foreach ($consulta->fetchAll() as $linha) {
        $progresso[(string) $linha['chave']] = (string) $linha['status'];
    }
    curso_responder(['logado' => true, 'csrf' => tokenCsrf(), 'progresso' => (object) $progresso]);
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    curso_responder(['erro' => 'Método não permitido.'], 405);
}
if (!validarCsrf()) {
    curso_responder(['erro' => 'Sua sessão expirou. Atualize a página e tente novamente.'], 403);
}

$acao = valorPost('acao');

// ------------------------------------------------------------ PROGRESSO
if ($acao === 'progresso') {
    $moduloSlug = valorPost('modulo');
    $submoduloSlug = valorPost('submodulo');
    $tipo = valorPost('status');
    if ($moduloSlug === '' || $submoduloSlug === '' || !in_array($tipo, ['iniciar', 'concluir'], true)) {
        curso_responder(['erro' => 'Dados de progresso inválidos.'], 422);
    }

    $busca = $banco->prepare(
        'SELECT sm.id, sm.modulo_id FROM submodulo sm JOIN modulo m ON m.id = sm.modulo_id '
        . 'WHERE (sm.slug = :submodulo_slug OR sm.id::text = :submodulo_uuid) '
        . 'AND (m.slug = :modulo_slug OR m.id::text = :modulo_uuid) AND sm.ativo = TRUE AND m.ativo = TRUE'
    );
    // Parâmetros com nomes distintos: o PDO não aceita repetir o mesmo nome.
    $busca->execute([
        'submodulo_slug' => $submoduloSlug,
        'submodulo_uuid' => $submoduloSlug,
        'modulo_slug' => $moduloSlug,
        'modulo_uuid' => $moduloSlug,
    ]);
    $etapa = $busca->fetch();
    if (!$etapa) {
        curso_responder(['erro' => 'Etapa não encontrada.'], 404);
    }

    try {
        $banco->beginTransaction();
        $resultado = curso_registrar_progresso($banco, $usuarioId, (string) $etapa['modulo_id'], (string) $etapa['id'], $tipo);
        $banco->commit();
    } catch (Throwable $excecao) {
        if ($banco->inTransaction()) {
            $banco->rollBack();
        }
        error_log('api_curso progresso: ' . $excecao->getMessage());
        curso_responder(['erro' => 'Não foi possível salvar o progresso.'], 500);
    }
    curso_responder($resultado);
}

// ------------------------------------------------------------ TENTATIVA
if ($acao === 'tentativa') {
    $avaliacaoSlug = valorPost('avaliacao');
    $respostas = json_decode(is_string($_POST['respostas'] ?? null) ? $_POST['respostas'] : '', true);
    if ($avaliacaoSlug === '' || !is_array($respostas)) {
        curso_responder(['erro' => 'Dados da avaliação inválidos.'], 422);
    }

    $buscaAvaliacao = $banco->prepare(
        'SELECT av.id, av.nota_minima, av.limite_tentativas FROM avaliacao av '
        . 'JOIN modulo m ON m.id = av.modulo_id '
        . 'LEFT JOIN submodulo sm ON sm.id = av.submodulo_id '
        . 'WHERE av.slug = :slug AND av.ativo = TRUE AND m.ativo = TRUE '
        . 'AND (av.submodulo_id IS NULL OR sm.ativo = TRUE)'
    );
    $buscaAvaliacao->execute(['slug' => $avaliacaoSlug]);
    $avaliacao = $buscaAvaliacao->fetch();
    if (!$avaliacao) {
        curso_responder(['erro' => 'Avaliação não encontrada.'], 404);
    }
    $avaliacaoId = (string) $avaliacao['id'];

    $buscaPerguntas = $banco->prepare(
        'SELECT id, tipo, pontos FROM pergunta WHERE avaliacao_id = :id ORDER BY ordem, id'
    );
    $buscaPerguntas->execute(['id' => $avaliacaoId]);
    $perguntas = $buscaPerguntas->fetchAll();
    if ($perguntas === [] || count($perguntas) !== count($respostas)) {
        curso_responder(['erro' => 'As respostas não correspondem às perguntas desta avaliação.'], 422);
    }

    $buscaAlternativas = $banco->prepare(
        'SELECT id, correta FROM alternativa WHERE pergunta_id = :id ORDER BY ordem, id'
    );

    // Valida tudo antes de abrir a transação.
    $linhas = [];
    foreach ($perguntas as $posicao => $pergunta) {
        if (!in_array($pergunta['tipo'], ['multipla_escolha', 'verdadeiro_falso'], true)) {
            curso_responder(['erro' => 'Esta avaliação contém perguntas que não podem ser gravadas por aqui.'], 422);
        }
        $escolha = $respostas[$posicao] ?? null;
        $buscaAlternativas->execute(['id' => $pergunta['id']]);
        $alternativas = $buscaAlternativas->fetchAll();
        if (!is_int($escolha) || $escolha < 0 || $escolha >= count($alternativas)) {
            curso_responder(['erro' => 'Uma das respostas não é válida.'], 422);
        }
        $alternativa = $alternativas[$escolha];
        $correta = booleanoBanco($alternativa['correta']);
        $linhas[] = [
            'pergunta_id' => (string) $pergunta['id'],
            'alternativa_id' => (string) $alternativa['id'],
            'correta' => $correta,
            'pontos' => $correta ? (float) $pergunta['pontos'] : 0.0,
        ];
    }

    try {
        $banco->beginTransaction();

        // Reaproveita uma tentativa em aberto (só pode existir uma por avaliação).
        $aberta = $banco->prepare(
            'SELECT id FROM tentativa_avaliacao '
            . 'WHERE avaliacao_id = :avaliacao_id AND usuario_id = :usuario_id AND concluida = FALSE FOR UPDATE'
        );
        $aberta->execute(['avaliacao_id' => $avaliacaoId, 'usuario_id' => $usuarioId]);
        $tentativaId = $aberta->fetchColumn();

        if ($tentativaId) {
            $limpa = $banco->prepare('DELETE FROM resposta_usuario WHERE tentativa_id = :id');
            $limpa->execute(['id' => $tentativaId]);
        } else {
            $numero = $banco->prepare(
                'SELECT COALESCE(MAX(numero_tentativa), 0) + 1 FROM tentativa_avaliacao '
                . 'WHERE avaliacao_id = :avaliacao_id AND usuario_id = :usuario_id'
            );
            $numero->execute(['avaliacao_id' => $avaliacaoId, 'usuario_id' => $usuarioId]);
            $numeroTentativa = (int) $numero->fetchColumn();
            $limite = $avaliacao['limite_tentativas'] === null ? null : (int) $avaliacao['limite_tentativas'];
            if ($limite !== null && $numeroTentativa > $limite) {
                $banco->rollBack();
                curso_responder(['erro' => 'Você já utilizou o limite de tentativas desta avaliação.'], 409);
            }
            $nova = $banco->prepare(
                'INSERT INTO tentativa_avaliacao (avaliacao_id, usuario_id, numero_tentativa) '
                . 'VALUES (:avaliacao_id, :usuario_id, :numero) RETURNING id'
            );
            $nova->execute([
                'avaliacao_id' => $avaliacaoId,
                'usuario_id' => $usuarioId,
                'numero' => $numeroTentativa,
            ]);
            $tentativaId = $nova->fetchColumn();
        }

        $inserir = $banco->prepare(
            'INSERT INTO resposta_usuario (tentativa_id, pergunta_id, alternativa_id, correta, pontos_obtidos) '
            . 'VALUES (:tentativa_id, :pergunta_id, :alternativa_id, :correta, :pontos)'
        );
        $acertos = 0;
        foreach ($linhas as $linha) {
            $inserir->bindValue(':tentativa_id', $tentativaId);
            $inserir->bindValue(':pergunta_id', $linha['pergunta_id']);
            $inserir->bindValue(':alternativa_id', $linha['alternativa_id']);
            $inserir->bindValue(':correta', $linha['correta'], PDO::PARAM_BOOL);
            $inserir->bindValue(':pontos', $linha['pontos']);
            $inserir->execute();
            $acertos += $linha['correta'] ? 1 : 0;
        }

        $finalizar = $banco->prepare('SELECT finalizar_tentativa(CAST(:id AS UUID))');
        $finalizar->execute(['id' => $tentativaId]);
        $nota = (float) $finalizar->fetchColumn();
        $aprovacao = $banco->prepare('SELECT aprovada FROM tentativa_avaliacao WHERE id = :id');
        $aprovacao->execute(['id' => $tentativaId]);
        $aprovada = booleanoBanco($aprovacao->fetchColumn());
        $banco->commit();
    } catch (Throwable $excecao) {
        if ($banco->inTransaction()) {
            $banco->rollBack();
        }
        error_log('api_curso tentativa: ' . $excecao->getMessage());
        curso_responder(['erro' => 'Não foi possível salvar o resultado agora.'], 500);
    }

    curso_responder([
        'nota' => $nota,
        'aprovada' => $aprovada,
        'acertos' => $acertos,
        'total' => count($linhas),
        'notaMinima' => (float) $avaliacao['nota_minima'],
    ]);
}

curso_responder(['erro' => 'Ação desconhecida.'], 400);