<?php
declare(strict_types=1);
require_once __DIR__ . '/app.php';
require_once __DIR__ . '/fpdf.php'; // baixe o arquivo único da FPDF e coloque nesta mesma pasta

/**
 * Versão sem Composer: usa a FPDF (arquivo único, sem dependências) em vez
 * do Dompdf. O desenho é feito "na mão" (retângulos, elipse, texto) porque
 * a FPDF não entende HTML/CSS. A FPDF, por padrão, só imprime texto em
 * latin-1 (sem UTF-8), então os acentos abaixo foram removidos para evitar
 * "Nao" em vez de "Não" virar lixo — se quiser acentos, use SetFont com uma
 * fonte TrueType via AddFont() (a própria FPDF documenta esse passo extra).
 *
 * Mesma checagem de elegibilidade de certificado.php — se essa regra mudar,
 * atualize nos dois lugares.
 *
 * Precisa do arquivo logo-conecta-selo.png (a logo real do Conecta+,
 * recortada do próprio documento do TCC, com fundo transparente) na mesma
 * pasta deste arquivo.
 */

// --------------------------------------------------------------- cores
const COR_NAVY  = [30, 37, 55];    // #1E2537
const COR_AZUL  = [27, 92, 235];   // #1B5CEB
const COR_CIANO = [21, 142, 204];  // #158ECC
const COR_TEAL  = [17, 173, 181];  // #11ADB5
const COR_BRANCO = [255, 255, 255];
const COR_CINZA  = [107, 114, 128];

function gradienteCor(array $cores, float $t): array
{
    $n = count($cores) - 1;
    $t = max(0.0, min(1.0, $t));
    $segmento = $t * $n;
    $i = (int) floor($segmento);
    if ($i >= $n) {
        $i = $n - 1;
    }
    $frac = $segmento - $i;
    [$r1, $g1, $b1] = $cores[$i];
    [$r2, $g2, $b2] = $cores[$i + 1];

    return [
        (int) round($r1 + ($r2 - $r1) * $frac),
        (int) round($g1 + ($g2 - $g1) * $frac),
        (int) round($b1 + ($b2 - $b1) * $frac),
    ];
}

class CertificadoPDF extends FPDF
{
    public function faixaGradiente(float $y, float $altura, array $cores): void
    {
        $largura = $this->w;
        $passo = 2.0;
        for ($x = 0.0; $x < $largura; $x += $passo) {
            $t = $x / $largura;
            [$r, $g, $b] = gradienteCor($cores, $t);
            $this->SetFillColor($r, $g, $b);
            $this->Rect($x, $y, $passo + 0.3, $altura, 'F');
        }
    }
}

// --------------------------------------------------------- elegibilidade
$banco = conectarBanco();
$usuario = exigirUsuario($banco);

$consulta = $banco->prepare(
    "SELECT m.titulo,
            COALESCE(s.total, 0) AS total_submodulos,
            COALESCE(s.concluidos, 0) AS submodulos_concluidos
       FROM modulo m
       LEFT JOIN (
            SELECT sm.modulo_id, COUNT(*) AS total,
                   COUNT(*) FILTER (WHERE p.status = 'concluido') AS concluidos
              FROM submodulo sm
              LEFT JOIN progresso p ON p.submodulo_id = sm.id AND p.usuario_id = :usuario_id
             WHERE sm.ativo = TRUE
             GROUP BY sm.modulo_id
       ) s ON s.modulo_id = m.id
      WHERE m.ativo = TRUE"
);
$consulta->execute(['usuario_id' => $usuario['id']]);
$modulos = $consulta->fetchAll();

$modulosComEtapas = 0;
$completo = true;
foreach ($modulos as $modulo) {
    $total = (int) $modulo['total_submodulos'];
    if ($total === 0) {
        continue;
    }
    $modulosComEtapas++;
    if ((int) $modulo['submodulos_concluidos'] < $total) {
        $completo = false;
    }
}

if ($modulosComEtapas === 0 || !$completo) {
    redirecionar('certificado.php');
}

$codigo = strtoupper(substr(hash('sha256', $usuario['id'] . '|conecta+'), 0, 10));
$dataEmissao = date('d/m/Y');
// FPDF espera latin-1 por padrão: converte o nome (que pode ter acentos em UTF-8 no banco).
$nome = iconv('UTF-8', 'ISO-8859-1//TRANSLIT', $usuario['nome']);

// --------------------------------------------------------------- desenho
$pdf = new CertificadoPDF('L', 'mm', 'A4'); // 297 x 210mm
$pdf->SetMargins(0, 0, 0);
$pdf->SetAutoPageBreak(false);
$pdf->AddPage();
$pdf->SetTitle('Certificado Conecta+');

$largura = 297.0;
$altura = 210.0;
$cores = [COR_NAVY, COR_AZUL, COR_CIANO, COR_TEAL];

// fundo branco + faixas de cor topo/base
$pdf->SetFillColor(255, 255, 255);
$pdf->Rect(0, 0, $largura, $altura, 'F');
$pdf->faixaGradiente(0, 10, $cores);
$pdf->faixaGradiente($altura - 10, 10, array_reverse($cores));

// molduras
$pdf->SetDrawColor(...COR_AZUL);
$pdf->SetLineWidth(0.8);
$pdf->Rect(10, 16, $largura - 20, $altura - 32);
$pdf->SetDrawColor(...COR_TEAL);
$pdf->SetLineWidth(0.3);
$pdf->Rect(13, 19, $largura - 26, $altura - 38);

// logo real do Conecta+ (extraída do próprio documento do TCC), centralizada
$centroX = $largura / 2;
$larguraLogo = 40.0;
$alturaLogo = $larguraLogo * (243 / 291); // mantém a proporção do arquivo original
$pdf->Image(
    __DIR__ . '/logo-conecta-selo.png',
    $centroX - $larguraLogo / 2,
    20,
    $larguraLogo,
    $alturaLogo,
    'PNG'
);

// marca
$pdf->SetFont('Helvetica', 'B', 18);
$pdf->SetTextColor(...COR_NAVY);
$pdf->SetXY(0, 66);
$pdf->Cell($largura, 10, 'CONECTA+', 0, 1, 'C');

// título
$pdf->SetFont('Helvetica', 'B', 30);
$pdf->SetXY(0, 80);
$pdf->Cell($largura, 14, 'CERTIFICADO', 0, 1, 'C');

$pdf->SetFont('Helvetica', '', 12);
$pdf->SetTextColor(...COR_CIANO);
$pdf->SetXY(0, 96);
$pdf->Cell($largura, 8, 'D E   C O N C L U S A O', 0, 1, 'C');

// corpo
$pdf->SetFont('Helvetica', '', 13);
$pdf->SetTextColor(...COR_NAVY);
$pdf->SetXY(0, 111);
$pdf->Cell($largura, 8, 'Certificamos que', 0, 1, 'C');

$pdf->SetFont('Helvetica', 'B', 21);
$pdf->SetTextColor(...COR_AZUL);
$pdf->SetXY(0, 121);
$pdf->Cell($largura, 12, $nome, 0, 1, 'C');
// linha abaixo do nome
$pdf->SetDrawColor(...COR_TEAL);
$pdf->SetLineWidth(0.3);
$pdf->Line($centroX - 45, 133, $centroX + 45, 133);

$pdf->SetFont('Helvetica', '', 13);
$pdf->SetTextColor(...COR_NAVY);
$pdf->SetXY($centroX - 100, 139);
$pdf->MultiCell(
    200,
    7,
    "concluiu com exito todos os {$modulosComEtapas} modulos de capacitacao digital\n"
    . "oferecidos pela plataforma Conecta+, em {$dataEmissao}.",
    0,
    'C'
);

// rodapé
$pdf->SetFont('Helvetica', '', 9);
$pdf->SetTextColor(...COR_NAVY);
$pdf->SetXY(0, 171);
$pdf->Cell($largura, 6, 'Codigo de verificacao: ' . $codigo, 0, 1, 'C');

$pdf->SetFont('Helvetica', '', 8);
$pdf->SetTextColor(...COR_CINZA);
$pdf->SetXY($centroX - 85, 178);
$pdf->MultiCell(
    170,
    4.5,
    'Este certificado tem carater simbolico e educacional, emitido pela plataforma Conecta+. '
    . 'Nao possui validade como documento formal para fins profissionais, academicos ou legais.',
    0,
    'C'
);

$pdf->Output('I', 'certificado-conecta-mais.pdf');