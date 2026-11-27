<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';

/**
 * Conteúdo publicado (módulos, etapas, quizzes e provas), no formato que o
 * courses.html usa. É público, como o próprio catálogo de cursos.
 *
 * O "id" de módulos e etapas é o slug (conteúdo importado) ou o UUID
 * (conteúdo criado pelo painel administrativo).
 */

function modulos_responder(array $dados, int $status = 200): void
{
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    header('Cache-Control: no-cache');
    echo json_encode($dados, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

function modulos_chave(mixed $slug, mixed $uuid): string
{
    $slug = is_string($slug) ? $slug : '';
    return preg_match('/^[A-Za-z0-9_-]{1,80}$/', $slug) === 1 ? $slug : (string) $uuid;
}

/** Devolve o ID de 11 caracteres de um link do YouTube, ou null. */
function modulos_youtube_id(string $url): ?string
{
    $partes = parse_url($url);
    if (!is_array($partes) || strtolower((string) ($partes['scheme'] ?? '')) !== 'https') {
        return null;
    }
    $host = strtolower((string) preg_replace('/^(www\.|m\.)/i', '', (string) ($partes['host'] ?? '')));
    $caminho = (string) ($partes['path'] ?? '');
    $id = null;

    if (in_array($host, ['youtube.com', 'youtube-nocookie.com'], true)) {
        if ($caminho === '/watch') {
            parse_str((string) ($partes['query'] ?? ''), $consulta);
            $id = $consulta['v'] ?? null;
        } elseif (preg_match('#^/(?:embed|shorts|live)/([A-Za-z0-9_-]{11})#', $caminho, $m) === 1) {
            $id = $m[1];
        }
    } elseif ($host === 'youtu.be' && preg_match('#^/([A-Za-z0-9_-]{11})#', $caminho, $m) === 1) {
        $id = $m[1];
    }

    return is_string($id) && preg_match('/^[A-Za-z0-9_-]{11}$/', $id) === 1 ? $id : null;
}

$banco = conectarBanco();

$modulos = $banco->query(
    'SELECT id, slug, titulo, descricao, categoria, icone, destaque FROM modulo '
    . 'WHERE ativo = TRUE ORDER BY ordem, titulo'
)->fetchAll();

$submodulos = $banco->query(
    'SELECT sm.id, sm.slug, sm.modulo_id, sm.titulo, sm.url_video, sm.credito_video, sm.url_pdf '
    . 'FROM submodulo sm JOIN modulo m ON m.id = sm.modulo_id '
    . 'WHERE sm.ativo = TRUE AND m.ativo = TRUE ORDER BY sm.ordem, sm.titulo'
)->fetchAll();

// Só entram avaliações publicadas, com perguntas e sem questões discursivas
// (que ainda não podem ser respondidas online).
$avaliacoes = $banco->query(
    'SELECT av.id, av.tipo, av.modulo_id, av.submodulo_id, '
    . '(SELECT COUNT(*) FROM pergunta p WHERE p.avaliacao_id = av.id) AS total '
    . 'FROM avaliacao av WHERE av.ativo = TRUE '
    . "AND NOT EXISTS (SELECT 1 FROM pergunta p WHERE p.avaliacao_id = av.id AND p.tipo = 'discursiva') "
    . 'ORDER BY av.criado_em'
)->fetchAll();

$quizPorSubmodulo = [];
$provaPorModulo = [];
foreach ($avaliacoes as $avaliacao) {
    if ((int) $avaliacao['total'] < 1) {
        continue;
    }
    $item = ['id' => (string) $avaliacao['id'], 'total' => (int) $avaliacao['total']];
    if ($avaliacao['tipo'] === 'quiz' && $avaliacao['submodulo_id'] !== null) {
        $quizPorSubmodulo[(string) $avaliacao['submodulo_id']] ??= $item;
    } elseif ($avaliacao['tipo'] === 'prova' && $avaliacao['submodulo_id'] === null) {
        $provaPorModulo[(string) $avaliacao['modulo_id']] ??= $item;
    }
}

$etapasPorModulo = [];
foreach ($submodulos as $submodulo) {
    $video = is_string($submodulo['url_video']) && urlHttpsValida($submodulo['url_video'])
        ? $submodulo['url_video'] : null;
    $youtube = $video !== null ? modulos_youtube_id($video) : null;
    $pdf = is_string($submodulo['url_pdf']) && urlPdfValida($submodulo['url_pdf'])
        ? $submodulo['url_pdf'] : null;

    $etapasPorModulo[(string) $submodulo['modulo_id']][] = [
        'id' => modulos_chave($submodulo['slug'], $submodulo['id']),
        'title' => (string) $submodulo['titulo'],
        'videoUrl' => $youtube !== null ? 'https://www.youtube.com/embed/' . $youtube : null,
        'videoWatchUrl' => $youtube !== null ? 'https://www.youtube.com/watch?v=' . $youtube : $video,
        'videoCredit' => is_string($submodulo['credito_video']) ? $submodulo['credito_video'] : null,
        'pdfUrl' => $pdf,
        'quiz' => $quizPorSubmodulo[(string) $submodulo['id']] ?? null,
    ];
}

$resultado = [];
$destaque = null;
foreach ($modulos as $modulo) {
    $etapas = $etapasPorModulo[(string) $modulo['id']] ?? [];
    if ($etapas === []) {
        continue; // módulo sem etapas publicadas ainda não pode ser estudado
    }
    $chave = modulos_chave($modulo['slug'], $modulo['id']);
    if ($destaque === null || (booleanoBanco($modulo['destaque']) && !$destaque['marcado'])) {
        $destaque = [
            'marcado' => booleanoBanco($modulo['destaque']),
            'moduleId' => $chave,
            'submoduleId' => $etapas[0]['id'],
        ];
    }
    $resultado[] = [
        'id' => $chave,
        'name' => (string) $modulo['titulo'],
        'category' => (string) $modulo['categoria'],
        'description' => (string) ($modulo['descricao'] ?? ''),
        'icon' => is_string($modulo['icone']) && $modulo['icone'] !== '' ? $modulo['icone'] : '📘',
        'submodules' => $etapas,
        'prova' => $provaPorModulo[(string) $modulo['id']] ?? null,
    ];
}

// Marca a etapa recomendada.
if ($destaque !== null) {
    foreach ($resultado as &$modulo) {
        if ($modulo['id'] !== $destaque['moduleId']) {
            continue;
        }
        foreach ($modulo['submodules'] as &$etapa) {
            $etapa['featured'] = $etapa['id'] === $destaque['submoduleId'];
        }
        unset($etapa);
    }
    unset($modulo);
}

modulos_responder([
    'featured' => $destaque === null
        ? null
        : ['moduleId' => $destaque['moduleId'], 'submoduleId' => $destaque['submoduleId']],
    'modules' => $resultado,
]);