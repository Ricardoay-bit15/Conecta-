-- Gerado por gerar_importacao.js em 2026-11-26T22:38:42.582Z

BEGIN;

-- ============================================================
-- ESTRUTURA: colunas slug e índices únicos
-- ============================================================

ALTER TABLE modulo
  ADD COLUMN IF NOT EXISTS slug TEXT;

ALTER TABLE submodulo
  ADD COLUMN IF NOT EXISTS slug TEXT;

ALTER TABLE avaliacao
  ADD COLUMN IF NOT EXISTS slug TEXT;

CREATE UNIQUE INDEX IF NOT EXISTS uq_modulo_slug ON modulo (slug);
CREATE UNIQUE INDEX IF NOT EXISTS uq_submodulo_slug ON submodulo (slug);
CREATE UNIQUE INDEX IF NOT EXISTS uq_avaliacao_slug ON avaliacao (slug);

-- ============================================================
-- MÓDULOS E SUBMÓDULOS
-- ============================================================

-- Módulo 1: Criando seu Email (email)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'email',
  'Criando seu Email',
  'Aprenda a criar, gerenciar e usar seu email com segurança',
  'comunicacao',
  '📧',
  1,
  true
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'email-intro',
  id,
  'O que é Email e para que serve?',
  'https://www.youtube.com/embed/KQg8qbkOE5o',
  'Crédito: annynoticias (YouTube)',
  'documents/04_criando_seu_email.pdf',
  1
FROM modulo
WHERE slug = 'email'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'email-criar',
  id,
  'Criando seu Primeiro Email',
  'https://www.youtube.com/embed/I81ZCxFGsuU',
  'Crédito: annynoticias (YouTube)',
  'documents/04_criando_seu_email.pdf',
  2
FROM modulo
WHERE slug = 'email'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'email-seguranca',
  id,
  'Segurança do Email',
  'https://www.youtube.com/embed/IijbCRtkLB8',
  'Crédito: KingHost (YouTube)',
  'documents/04_criando_seu_email.pdf',
  3
FROM modulo
WHERE slug = 'email'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 2: Redes Sociais (redes)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'redes',
  'Redes Sociais',
  'Entenda e use as principais redes sociais de forma segura',
  'comunicacao',
  '📱',
  2,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'redes-intro',
  id,
  'Introdução às Redes Sociais',
  'https://www.youtube.com/embed/BszYeoeiHF0',
  'Crédito: Vivo (YouTube). Substitui o link enviado, que estava indisponível.',
  'documents/07_redes_sociais.pdf',
  1
FROM modulo
WHERE slug = 'redes'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'redes-facebook',
  id,
  'Facebook: Como Usar',
  'https://www.youtube.com/embed/iPWn1LHj8ME',
  'Crédito: VIVO (YouTube)',
  'documents/07_redes_sociais.pdf',
  2
FROM modulo
WHERE slug = 'redes'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'redes-seguranca',
  id,
  'Segurança nas Redes Sociais',
  'https://www.youtube.com/embed/GvpMLrbCtz4',
  'Crédito: SimplificandoCelular (YouTube)',
  'documents/07_redes_sociais.pdf',
  3
FROM modulo
WHERE slug = 'redes'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 3: Segurança Online (seguranca)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'seguranca',
  'Segurança Online',
  'Proteja-se na internet e evite fraudes e golpes',
  'seguranca',
  '🔒',
  3,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'seg-intro',
  id,
  'Segurança Básica na Internet',
  'https://www.youtube.com/embed/pHcjLy9uROs',
  'Crédito: Simplificando Celular (YouTube)',
  'documents/06_seguranca_online.pdf',
  1
FROM modulo
WHERE slug = 'seguranca'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'seg-senhas',
  id,
  'Criando Senhas Seguras',
  'https://www.youtube.com/embed/5iDGQx4dwsY',
  'Crédito: NexoJornalBR (YouTube)',
  'documents/06_seguranca_online.pdf',
  2
FROM modulo
WHERE slug = 'seguranca'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'seg-fraudes',
  id,
  'Evitando Fraudes Online',
  'https://www.youtube.com/embed/4M5nwihkql4',
  'Crédito: BancoCentralBR (YouTube)',
  'documents/06_seguranca_online.pdf',
  3
FROM modulo
WHERE slug = 'seguranca'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 4: Fundamentos do Celular (celular)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'celular',
  'Fundamentos do Celular',
  'Aprenda o básico de como usar um celular e suas principais funções',
  'aparelho',
  '📱',
  4,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'celular-intro',
  id,
  'Como Usar seu Celular',
  'https://www.youtube.com/embed/Rpc14w5wtpQ',
  'Crédito: Simplificando Celular (YouTube)',
  'documents/01_como_usar_celular.pdf',
  1
FROM modulo
WHERE slug = 'celular'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'celular-botoes',
  id,
  'Conhecendo os Botões',
  'https://www.youtube.com/embed/ZoXvghE0y7s',
  'Crédito: Simplificando Celular (YouTube)',
  'documents/01_como_usar_celular.pdf',
  2
FROM modulo
WHERE slug = 'celular'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'celular-config',
  id,
  'Configurações Básicas',
  'https://www.youtube.com/embed/D2AL0w3NRNM',
  'Crédito: Simplificando Celular (YouTube)',
  'documents/01_como_usar_celular.pdf',
  3
FROM modulo
WHERE slug = 'celular'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 5: Fotos e Vídeos (fotos)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'fotos',
  'Fotos e Vídeos',
  'Aprenda a capturar, editar e organizar suas fotos e vídeos',
  'aparelho',
  '📷',
  5,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'fotos-intro',
  id,
  'Capturando Fotos e Vídeos',
  'https://www.youtube.com/embed/8J_p9txZYuc',
  'Crédito: CursoRápido (YouTube)',
  'documents/02_tirando_fotos_e_videos.pdf',
  1
FROM modulo
WHERE slug = 'fotos'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'fotos-galeria',
  id,
  'Organizando Sua Galeria',
  'https://www.youtube.com/embed/fMxryfJLBY0',
  'Crédito: Simplificando Celular (YouTube)',
  'documents/02_tirando_fotos_e_videos.pdf',
  2
FROM modulo
WHERE slug = 'fotos'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'fotos-edicao',
  id,
  'Editando Seus Conteúdos',
  'https://www.youtube.com/embed/DqAHaTGknSQ',
  'Crédito: Simplificando Celular (YouTube)',
  'documents/02_tirando_fotos_e_videos.pdf',
  3
FROM modulo
WHERE slug = 'fotos'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 6: WhatsApp Iniciante (whatsapp)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'whatsapp',
  'WhatsApp Iniciante',
  'Comece do zero com WhatsApp e aprenda a se comunicar facilmente',
  'comunicacao',
  '💬',
  6,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'whatsapp-intro',
  id,
  'Começando com WhatsApp',
  'https://www.youtube.com/embed/IEcwQ46bnWk',
  'Crédito: onloading (YouTube)',
  'documents/03_whatsapp_do_zero.pdf',
  1
FROM modulo
WHERE slug = 'whatsapp'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'whatsapp-mensagens',
  id,
  'Enviando Mensagens',
  'https://www.youtube.com/embed/rwuCmPJrFfk',
  'Crédito: VIVO (YouTube)',
  'documents/03_whatsapp_do_zero.pdf',
  2
FROM modulo
WHERE slug = 'whatsapp'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'whatsapp-chamadas',
  id,
  'Ligações e Videochamadas',
  NULL,
  NULL,
  'documents/03_whatsapp_do_zero.pdf',
  3
FROM modulo
WHERE slug = 'whatsapp'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 7: Navegação na Internet (internet)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'internet',
  'Navegação na Internet',
  'Aprenda a navegar com segurança e encontrar tudo que precisa na web',
  'aparelho',
  '🌐',
  7,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'internet-intro',
  id,
  'Navegando a Internet',
  'https://www.youtube.com/embed/k5aD9ABAlA4',
  'Crédito: Simplificando Celular (YouTube)',
  'documents/05_navegando_na_internet.pdf',
  1
FROM modulo
WHERE slug = 'internet'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'internet-buscas',
  id,
  'Fazendo Buscas Eficientes',
  NULL,
  NULL,
  'documents/05_navegando_na_internet.pdf',
  2
FROM modulo
WHERE slug = 'internet'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'internet-favoritos',
  id,
  'Favoritos e Histórico',
  'https://www.youtube.com/embed/kAkohyrTynM',
  'Crédito: ConectaNuvem (YouTube)',
  'documents/05_navegando_na_internet.pdf',
  3
FROM modulo
WHERE slug = 'internet'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 8: Currículo Online (curriculo)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'curriculo',
  'Currículo Online',
  'Crie e compartilhe seu currículo profissional na internet',
  'seguranca',
  '📝',
  8,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'curriculo-intro',
  id,
  'Criando Seu Currículo Digital',
  'https://www.youtube.com/embed/-OZImFrCgpY',
  'Crédito: Carol Indica (YouTube)',
  'documents/08_curriculo_online.pdf',
  1
FROM modulo
WHERE slug = 'curriculo'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'curriculo-formatacao',
  id,
  'Formatação Profissional',
  NULL,
  NULL,
  'documents/08_curriculo_online.pdf',
  2
FROM modulo
WHERE slug = 'curriculo'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'curriculo-compartilhamento',
  id,
  'Compartilhando Online',
  NULL,
  NULL,
  'documents/08_curriculo_online.pdf',
  3
FROM modulo
WHERE slug = 'curriculo'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 9: LinkedIn Iniciante (linkedin)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'linkedin',
  'LinkedIn Iniciante',
  'Conheça e domine a rede profissional mais importante do mundo',
  'seguranca',
  '💼',
  9,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'linkedin-intro',
  id,
  'Primeiros Passos no LinkedIn',
  'https://www.youtube.com/embed/cN2tNMGI6gM',
  'Crédito: empregodomagnetico (YouTube)',
  'documents/09_linkedin_para_iniciantes.pdf',
  1
FROM modulo
WHERE slug = 'linkedin'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'linkedin-perfil',
  id,
  'Construindo Seu Perfil',
  NULL,
  NULL,
  'documents/09_linkedin_para_iniciantes.pdf',
  2
FROM modulo
WHERE slug = 'linkedin'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'linkedin-conexoes',
  id,
  'Conectando Profissionalmente',
  'https://www.youtube.com/embed/bQiSRAuLLAc',
  'Crédito: BiaNobregaOficial (YouTube)',
  'documents/09_linkedin_para_iniciantes.pdf',
  3
FROM modulo
WHERE slug = 'linkedin'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 10: Excel e Planilhas (excel)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'excel',
  'Excel e Planilhas',
  'Aprenda a criar e trabalhar com planilhas eletrônicas de forma eficiente',
  'seguranca',
  '📊',
  10,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'excel-intro',
  id,
  'Introdução a Planilhas',
  'https://www.youtube.com/embed/KbZ63GxD8wk',
  'Crédito: Hashtag Treinamentos (YouTube)',
  'documents/10_excel_planilhas.pdf',
  1
FROM modulo
WHERE slug = 'excel'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'excel-criacao',
  id,
  'Criando e Formatando',
  NULL,
  NULL,
  'documents/10_excel_planilhas.pdf',
  2
FROM modulo
WHERE slug = 'excel'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'excel-formulas',
  id,
  'Fórmulas Básicas',
  'https://www.youtube.com/embed/pSbT1gvLDRM',
  'Crédito: cursodexcelonline (YouTube)',
  'documents/10_excel_planilhas.pdf',
  3
FROM modulo
WHERE slug = 'excel'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 11: Governo Digital (governo)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'governo',
  'Governo Digital',
  'Acesse serviços públicos e documentos pelo computador de forma segura',
  'seguranca',
  '🏛️',
  11,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'governo-intro',
  id,
  'Serviços Governamentais Online',
  'https://www.youtube.com/embed/HIkC8jnbQ0g',
  'Crédito: PCDICAS (YouTube)',
  'documents/11_governo_digital.pdf',
  1
FROM modulo
WHERE slug = 'governo'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'governo-portais',
  id,
  'Acessando Portais Públicos',
  NULL,
  NULL,
  'documents/11_governo_digital.pdf',
  2
FROM modulo
WHERE slug = 'governo'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'governo-documentos',
  id,
  'Documentos Digitais',
  'https://www.youtube.com/embed/jz3Tc_PXToI',
  'Crédito: luisaacorretora (YouTube)',
  'documents/11_governo_digital.pdf',
  3
FROM modulo
WHERE slug = 'governo'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- Módulo 12: Banco Digital e PIX (banco)
INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque)
VALUES (
  'banco',
  'Banco Digital e PIX',
  'Aprenda a usar banco digital e PIX para suas transferências',
  'seguranca',
  '🏦',
  12,
  false
)
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  descricao = EXCLUDED.descricao,
  categoria = EXCLUDED.categoria,
  icone = EXCLUDED.icone,
  ordem = EXCLUDED.ordem,
  destaque = EXCLUDED.destaque;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'banco-intro',
  id,
  'Banco Digital e PIX',
  'https://www.youtube.com/embed/RdBwmVuvDCI',
  'Crédito: AcordoCertoOficial (YouTube)',
  'documents/12_banco_digital_pix.pdf',
  1
FROM modulo
WHERE slug = 'banco'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'banco-transferencias',
  id,
  'Realizando Transferências',
  NULL,
  NULL,
  'documents/12_banco_digital_pix.pdf',
  2
FROM modulo
WHERE slug = 'banco'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem)
SELECT
  'banco-seguranca',
  id,
  'Segurança Bancária',
  NULL,
  NULL,
  'documents/12_banco_digital_pix.pdf',
  3
FROM modulo
WHERE slug = 'banco'
ON CONFLICT (slug) DO UPDATE SET
  titulo = EXCLUDED.titulo,
  url_video = EXCLUDED.url_video,
  credito_video = EXCLUDED.credito_video,
  url_pdf = EXCLUDED.url_pdf,
  ordem = EXCLUDED.ordem;

-- ============================================================
-- QUIZZES POR SUBMÓDULO
-- ============================================================

-- Quiz: Como Usar seu Celular (quiz:celular-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:celular-intro',
  'Quiz: Como Usar seu Celular',
  'quiz',
  'Quiz do submódulo Como Usar seu Celular.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'celular-intro'
WHERE m.slug = 'celular'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:celular-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual botão costuma ligar ou bloquear a tela do celular?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O botão lateral de energia', true, 1),
      ('O botão de volume', false, 2),
      ('O botão da câmera', false, 3),
      ('O botão de Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que servem os botões de volume?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Aumentar ou diminuir o som', true, 1),
      ('Carregar a bateria', false, 2),
      ('Apagar contatos', false, 3),
      ('Conectar ao Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que indica que a bateria precisa de carga?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O ícone de bateria está quase vazio', true, 1),
      ('A tela mostra uma foto', false, 2),
      ('O Wi-Fi está ligado', false, 3),
      ('O volume está baixo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O celular não responde ao toque. Qual tentativa simples pode ajudar primeiro?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Bloquear e desbloquear a tela', true, 1),
      ('Apagar todas as fotos', false, 2),
      ('Retirar o chip com o aparelho ligado', false, 3),
      ('Compartilhar a senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual cuidado ajuda a conservar a bateria?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar carregador em bom estado', true, 1),
      ('Deixar o aparelho no sol', false, 2),
      ('Cobrir o celular durante a carga', false, 3),
      ('Puxar o cabo pelo fio', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma chamada está chegando. O que você deve procurar na tela?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Os comandos para atender ou recusar', true, 1),
      ('A lista de redes Wi-Fi', false, 2),
      ('O botão para formatar', false, 3),
      ('O nível da conta Gov.br', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O aparelho aquece muito enquanto carrega. Qual atitude é mais prudente?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Desconectar e deixá-lo esfriar em local ventilado', true, 1),
      ('Cobri-lo com uma toalha', false, 2),
      ('Continuar usando jogos', false, 3),
      ('Colocá-lo ao sol', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer desligar o aparelho sem apagar seus dados. Qual opção escolher?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Desligar pelo menu de energia', true, 1),
      ('Restaurar as configurações de fábrica', false, 2),
      ('Limpar todos os dados', false, 3),
      ('Formatar o cartão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma configuração pede permissão para acessar contatos, mas o app não precisa deles. O que fazer?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Negar a permissão', true, 1),
      ('Aceitar todas as permissões', false, 2),
      ('Enviar sua senha', false, 3),
      ('Desativar o bloqueio de tela', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Conhecendo os Botões (quiz:celular-botoes) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:celular-botoes',
  'Quiz: Conhecendo os Botões',
  'quiz',
  'Quiz do submódulo Conhecendo os Botões.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'celular-botoes'
WHERE m.slug = 'celular'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:celular-botoes';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual botão costuma bloquear a tela?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O botão lateral de energia', true, 1),
      ('O botão de volume', false, 2),
      ('O botão da câmera', false, 3),
      ('O botão de Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que servem os botões de volume?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Aumentar ou diminuir o som', true, 1),
      ('Mudar o idioma', false, 2),
      ('Ligar a câmera', false, 3),
      ('Abrir a galeria', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde ficam os botões físicos do celular?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Nas laterais ou na parte frontal, conforme o modelo', true, 1),
      ('Sempre dentro do aplicativo de fotos', false, 2),
      ('Somente no carregador', false, 3),
      ('Na tela de Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer se não souber a função de um botão?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Consultar o guia do aparelho ou pedir orientação', true, 1),
      ('Pressionar todos por muito tempo', false, 2),
      ('Retirar peças do aparelho', false, 3),
      ('Instalar um aplicativo desconhecido', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O botão de energia também pode abrir opções ao ser pressionado por mais tempo. O que fazer antes de escolher?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ler as opções mostradas na tela', true, 1),
      ('Tocar em todas rapidamente', false, 2),
      ('Remover o chip', false, 3),
      ('Apagar as fotos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma capa impede que o botão lateral seja pressionado. Qual é uma solução prudente?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ajustar ou trocar a capa por uma compatível', true, 1),
      ('Forçar o botão com um objeto pontudo', false, 2),
      ('Molhar a lateral', false, 3),
      ('Desmontar o aparelho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O botão de volume foi pressionado sem querer durante uma chamada. O que deve ser conferido?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O nível do som da chamada', true, 1),
      ('A senha da conta', false, 2),
      ('O conteúdo da galeria', false, 3),
      ('A rede elétrica', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O aparelho oferece desligar e reiniciar. Qual opção inicia o celular novamente após encerrá-lo?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Reiniciar', true, 1),
      ('Silenciar', false, 2),
      ('Bloquear', false, 3),
      ('Diminuir volume', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um botão parece preso e não responde. Qual atitude evita piorar o problema?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não forçar e procurar assistência confiável', true, 1),
      ('Aplicar líquido no botão', false, 2),
      ('Usar uma ferramenta metálica', false, 3),
      ('Bater o aparelho na mesa', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Configurações Básicas (quiz:celular-config) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:celular-config',
  'Quiz: Configurações Básicas',
  'quiz',
  'Quiz do submódulo Configurações Básicas.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'celular-config'
WHERE m.slug = 'celular'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:celular-config';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde normalmente se ajusta o brilho da tela?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Nas configurações rápidas ou nas configurações de tela', true, 1),
      ('Na lista de contatos', false, 2),
      ('Dentro da galeria', false, 3),
      ('No aplicativo de chamadas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual configuração conecta o aparelho a uma rede sem fio?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Wi-Fi', true, 1),
      ('Bluetooth', false, 2),
      ('Modo silencioso', false, 3),
      ('Brilho automático', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como diminuir o som de notificações?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ajustar o volume ou o modo de som', true, 1),
      ('Apagar os contatos', false, 2),
      ('Desativar a câmera', false, 3),
      ('Trocar o carregador', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O celular está usando dados móveis quando há Wi-Fi disponível. O que conferir?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se o Wi-Fi está ligado e conectado à rede correta', true, 1),
      ('Se o Bluetooth está pareado', false, 2),
      ('Se a tela está bloqueada', false, 3),
      ('Se a galeria tem espaço', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que o modo avião geralmente faz?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Desativa conexões sem fio até que sejam reativadas', true, 1),
      ('Apaga todos os arquivos', false, 2),
      ('Aumenta o volume', false, 3),
      ('Cria uma conta de e-mail', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um aplicativo pede acesso ao microfone sem precisar gravar áudio. O que fazer?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Negar a permissão', true, 1),
      ('Aceitar todas as permissões', false, 2),
      ('Compartilhar a senha', false, 3),
      ('Desativar o bloqueio de tela', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer resolver um problema sem apagar os dados do aparelho. Qual ação tentar antes da restauração de fábrica?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Reiniciar e conferir as configurações relacionadas', true, 1),
      ('Restaurar imediatamente', false, 2),
      ('Apagar todos os arquivos', false, 3),
      ('Formatar o cartão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'A tela muda de brilho sozinha. Qual configuração pode estar ativa?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Brilho automático ou adaptável', true, 1),
      ('Modo de economia de dados', false, 2),
      ('Bluetooth', false, 3),
      ('Histórico do navegador', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma alteração de configuração dificultou o uso do aparelho. Qual próximo passo é seguro?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Rever a opção alterada ou pedir ajuda antes de redefinir o celular', true, 1),
      ('Apagar todos os dados', false, 2),
      ('Instalar um app de origem desconhecida', false, 3),
      ('Compartilhar códigos de acesso', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Capturando Fotos e Vídeos (quiz:fotos-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:fotos-intro',
  'Quiz: Capturando Fotos e Vídeos',
  'quiz',
  'Quiz do submódulo Capturando Fotos e Vídeos.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'fotos-intro'
WHERE m.slug = 'fotos'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:fotos-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual aplicativo costuma ser usado para tirar uma foto?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Câmera', true, 1),
      ('Calculadora', false, 2),
      ('Relógio', false, 3),
      ('Agenda', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde normalmente ficam as fotos já tiradas?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Na Galeria ou Fotos', true, 1),
      ('Na lista de Wi-Fi', false, 2),
      ('No teclado', false, 3),
      ('No volume', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que ajuda a deixar uma foto mais nítida?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Manter o celular firme', true, 1),
      ('Sacudir o aparelho', false, 2),
      ('Cobrir a lente', false, 3),
      ('Apagar a tela', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para fotografar a si mesma com a câmera frontal, o que fazer?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Selecionar a câmera frontal', true, 1),
      ('Ativar o modo avião', false, 2),
      ('Abrir a calculadora', false, 3),
      ('Desligar o aparelho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma foto ficou escura. O que pode ajudar na próxima tentativa?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar um local mais iluminado', true, 1),
      ('Cobrir a lente', false, 2),
      ('Afastar-se de toda luz', false, 3),
      ('Diminuir o brilho da câmera', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Antes de enviar uma foto para um grupo, o que vale conferir?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se a imagem é adequada para todos do grupo', true, 1),
      ('Se o celular está no silencioso', false, 2),
      ('Se a bateria está cheia', false, 3),
      ('Se a tela está bloqueada', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'A galeria está cheia. Qual ação reduz espaço sem apagar tudo?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Revisar e excluir apenas cópias ou itens dispensáveis', true, 1),
      ('Restaurar o celular imediatamente', false, 2),
      ('Apagar todos os contatos', false, 3),
      ('Desativar a câmera', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu um vídeo grande e quer enviá-lo. O que é importante considerar?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O tamanho do arquivo e a conexão disponível', true, 1),
      ('A cor do ícone da bateria', false, 2),
      ('O volume da chamada', false, 3),
      ('O nome do papel de parede', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma imagem mostra um documento com dados pessoais. Antes de publicá-la, o que fazer?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ocultar os dados e confirmar que pode compartilhar', true, 1),
      ('Publicar sem olhar', false, 2),
      ('Adicionar sua senha na legenda', false, 3),
      ('Enviar para um grupo desconhecido', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Organizando Sua Galeria (quiz:fotos-galeria) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:fotos-galeria',
  'Quiz: Organizando Sua Galeria',
  'quiz',
  'Quiz do submódulo Organizando Sua Galeria.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'fotos-galeria'
WHERE m.slug = 'fotos'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:fotos-galeria';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde procurar uma foto que você acabou de tirar?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('No aplicativo Galeria ou Fotos', true, 1),
      ('No aplicativo Relógio', false, 2),
      ('Na tela de Wi-Fi', false, 3),
      ('No teclado', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve um álbum na galeria?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Agrupar imagens relacionadas', true, 1),
      ('Aumentar o volume', false, 2),
      ('Criar uma senha', false, 3),
      ('Ligar a câmera', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como localizar uma imagem recente?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Abrir a galeria e verificar as fotos mais recentes', true, 1),
      ('Abrir as configurações de som', false, 2),
      ('Consultar chamadas', false, 3),
      ('Ativar modo avião', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer separar fotos de família. O que pode fazer?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Criar um álbum e adicionar as fotos escolhidas', true, 1),
      ('Apagar a galeria', false, 2),
      ('Mudar o toque', false, 3),
      ('Desinstalar a câmera', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma foto foi apagada por engano. Onde vale conferir primeiro?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A pasta Lixeira ou Itens excluídos, se disponível', true, 1),
      ('A lista de redes Wi-Fi', false, 2),
      ('O volume de mídia', false, 3),
      ('A tela de bloqueio', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como liberar espaço sem perder fotos importantes?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Revisar arquivos e confirmar cópias antes de excluir', true, 1),
      ('Apagar tudo sem conferir', false, 2),
      ('Restaurar o celular', false, 3),
      ('Desativar o Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma foto sincronizada pode existir tanto no aparelho quanto na nuvem. O que verificar antes de excluí-la?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se a exclusão também será sincronizada com a nuvem', true, 1),
      ('Se o toque está alto', false, 2),
      ('Se o Bluetooth está ligado', false, 3),
      ('Se a tela está clara', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você vai compartilhar um álbum. Qual cuidado é importante?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir quem terá acesso ao álbum', true, 1),
      ('Publicar o link sem revisar', false, 2),
      ('Incluir dados bancários', false, 3),
      ('Desativar o bloqueio do aparelho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'A galeria mostra várias cópias parecidas. Qual é a melhor forma de organizar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Comparar as imagens e remover apenas duplicatas confirmadas', true, 1),
      ('Apagar a pasta inteira', false, 2),
      ('Desinstalar o aplicativo Fotos', false, 3),
      ('Formatar o aparelho', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Editando Seus Conteúdos (quiz:fotos-edicao) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:fotos-edicao',
  'Quiz: Editando Seus Conteúdos',
  'quiz',
  'Quiz do submódulo Editando Seus Conteúdos.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'fotos-edicao'
WHERE m.slug = 'fotos'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:fotos-edicao';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que faz a ferramenta de corte de uma foto?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Remove partes das bordas da imagem', true, 1),
      ('Aumenta a bateria', false, 2),
      ('Envia a foto automaticamente', false, 3),
      ('Apaga todos os álbuns', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual ajuste pode clarear uma foto escura?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Brilho ou exposição', true, 1),
      ('Volume', false, 2),
      ('Modo avião', false, 3),
      ('Tamanho do teclado', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve girar uma imagem?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Corrigir sua orientação', true, 1),
      ('Alterar a senha do celular', false, 2),
      ('Enviar uma mensagem', false, 3),
      ('Criar uma conta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer manter a foto original antes de editar. O que fazer?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Salvar uma cópia ou confirmar que o app preserva o original', true, 1),
      ('Excluir a original primeiro', false, 2),
      ('Restaurar o celular', false, 3),
      ('Desativar a galeria', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um filtro deixou a foto com cores pouco naturais. Qual ação ajuda?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Reduzir ou remover a intensidade do filtro', true, 1),
      ('Aumentar o filtro ao máximo', false, 2),
      ('Cobrir a câmera', false, 3),
      ('Apagar os contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como encurtar um vídeo no editor?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ajustar os marcadores de início e fim', true, 1),
      ('Alterar o brilho da tela', false, 2),
      ('Mudar o volume do toque', false, 3),
      ('Apagar o aplicativo Câmera', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma edição ficou ruim depois de salvar. Qual opção pode ajudar, se o editor oferecer esse recurso?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Desfazer ou restaurar a versão original', true, 1),
      ('Apagar todos os vídeos', false, 2),
      ('Compartilhar a senha', false, 3),
      ('Formatar o cartão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma imagem editada contém dados pessoais ao fundo. Antes de compartilhar, o que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Revisar toda a imagem e ocultar os dados', true, 1),
      ('Publicar sem conferir', false, 2),
      ('Adicionar sua senha', false, 3),
      ('Enviar para todos os contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma foto ficou muito ampliada e pixelada após o corte. O que pode melhorar o resultado?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar menos ampliação ou começar com uma imagem de maior resolução', true, 1),
      ('Adicionar mais filtros', false, 2),
      ('Diminuir o volume', false, 3),
      ('Ativar Bluetooth', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Navegando a Internet (quiz:internet-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:internet-intro',
  'Quiz: Navegando a Internet',
  'quiz',
  'Quiz do submódulo Navegando a Internet.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'internet-intro'
WHERE m.slug = 'internet'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:internet-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é um navegador?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Aplicativo usado para abrir sites', true, 1),
      ('Um tipo de carregador', false, 2),
      ('Uma senha de banco', false, 3),
      ('Um botão de volume', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que o Wi-Fi permite fazer?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conectar-se à internet sem fio', true, 1),
      ('Aumentar o espaço da galeria', false, 2),
      ('Carregar a bateria', false, 3),
      ('Editar uma foto', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que significa baixar um arquivo?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Trazer o arquivo da internet para o aparelho', true, 1),
      ('Apagar um arquivo da internet', false, 2),
      ('Fazer uma ligação', false, 3),
      ('Mudar a senha do Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual ferramenta ajuda a encontrar páginas sobre um assunto?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Um buscador, como o Google', true, 1),
      ('O botão de volume', false, 2),
      ('A galeria', false, 3),
      ('O modo avião', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é o endereço de um site, chamado URL?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O local da página na internet', true, 1),
      ('A senha do aparelho', false, 2),
      ('O nome da bateria', false, 3),
      ('O número do chip', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que pode acontecer ao usar dados móveis para assistir muitos vídeos?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Consumir o pacote de internet da operadora', true, 1),
      ('Apagar o teclado', false, 2),
      ('Aumentar a memória automaticamente', false, 3),
      ('Trocar o número de telefone', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma página tem cadeado no endereço. O que isso indica, sem garantir que o conteúdo é confiável?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A conexão com ela é criptografada', true, 1),
      ('O site pertence ao governo', false, 2),
      ('O produto anunciado é verdadeiro', false, 3),
      ('Não existe risco de golpe', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma busca mostra um anúncio parecido com o site do banco. O que fazer antes de entrar com sua senha?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir o endereço e preferir o app ou site oficial', true, 1),
      ('Clicar no primeiro resultado sem conferir', false, 2),
      ('Enviar a senha ao anunciante', false, 3),
      ('Desativar o antivírus', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você está em Wi-Fi público e precisa fazer uma operação bancária. Qual opção é mais prudente?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Esperar uma conexão confiável ou usar a rede móvel', true, 1),
      ('Usar qualquer link recebido', false, 2),
      ('Compartilhar a senha com quem está perto', false, 3),
      ('Desativar o bloqueio do celular', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Fazendo Buscas Eficientes (quiz:internet-buscas) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:internet-buscas',
  'Quiz: Fazendo Buscas Eficientes',
  'quiz',
  'Quiz do submódulo Fazendo Buscas Eficientes.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'internet-buscas'
WHERE m.slug = 'internet'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:internet-buscas';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde digitar palavras para procurar algo na internet?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Na caixa de pesquisa do navegador ou buscador', true, 1),
      ('No controle de volume', false, 2),
      ('Na galeria', false, 3),
      ('Na lista de contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que ajuda a encontrar uma informação específica?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar palavras claras relacionadas ao assunto', true, 1),
      ('Digitar uma senha bancária', false, 2),
      ('Pesquisar sem indicar o tema', false, 3),
      ('Desativar a conexão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Os resultados da pesquisa podem incluir anúncios?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Sim; anúncios podem aparecer identificados como patrocinados', true, 1),
      ('Não, todos são oficiais', false, 2),
      ('Somente fotos', false, 3),
      ('Apenas mensagens privadas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você procura o horário de um serviço público. Qual resultado merece preferência?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A página oficial do órgão', true, 1),
      ('Um anúncio sem identificação', false, 2),
      ('Um comentário sem fonte', false, 3),
      ('Um link recebido de desconhecido', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Dois resultados apresentam informações diferentes. O que fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir fontes confiáveis e a data da publicação', true, 1),
      ('Escolher o primeiro sem ler', false, 2),
      ('Compartilhar ambos sem verificar', false, 3),
      ('Enviar seus dados aos sites', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como deixar uma pesquisa mais precisa?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Acrescentar detalhes relevantes, como cidade ou nome do serviço', true, 1),
      ('Incluir sua senha', false, 2),
      ('Usar apenas letras aleatórias', false, 3),
      ('Pesquisar desconectado', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um resultado parece oficial, mas o endereço tem letras extras e erros. Qual atitude é segura?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não inserir dados e procurar o portal oficial por outro caminho', true, 1),
      ('Digitar sua senha para testar', false, 2),
      ('Baixar todos os arquivos', false, 3),
      ('Repassar o link', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma notícia alarmante aparece em vários resultados sem fonte identificada. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Confirmar a informação em fontes confiáveis antes de compartilhar', true, 1),
      ('Repassar imediatamente', false, 2),
      ('Inserir dados pessoais no site', false, 3),
      ('Acreditar apenas pelo título', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma busca por atendimento local mostra resultados de outra cidade. O que acrescentar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O nome do município ou bairro', true, 1),
      ('A senha do Wi-Fi', false, 2),
      ('O número do cartão', false, 3),
      ('O modelo do carregador', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Favoritos e Histórico (quiz:internet-favoritos) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:internet-favoritos',
  'Quiz: Favoritos e Histórico',
  'quiz',
  'Quiz do submódulo Favoritos e Histórico.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'internet-favoritos'
WHERE m.slug = 'internet'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:internet-favoritos';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve salvar uma página nos favoritos?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Encontrá-la novamente com facilidade', true, 1),
      ('Aumentar a memória do celular', false, 2),
      ('Bloquear a internet', false, 3),
      ('Apagar a página', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que o histórico do navegador costuma registrar?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Páginas visitadas', true, 1),
      ('Senhas bancárias sempre visíveis', false, 2),
      ('Fotos impressas', false, 3),
      ('Chamadas recebidas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde procurar uma página salva como favorita?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Na lista ou menu de favoritos', true, 1),
      ('Na lixeira de fotos', false, 2),
      ('No teclado', false, 3),
      ('No volume de chamadas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual é a diferença entre histórico e favoritos?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Histórico mostra visitas; favoritos são páginas salvas intencionalmente', true, 1),
      ('São sempre a mesma lista', false, 2),
      ('Favoritos mostram chamadas', false, 3),
      ('Histórico cria contas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você salvou um site com nome confuso. O que pode fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Editar o nome do favorito', true, 1),
      ('Apagar o navegador', false, 2),
      ('Trocar a senha do e-mail', false, 3),
      ('Desligar o Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você usou o computador de outra pessoa para acessar seu e-mail. Que cuidado tomar?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Sair da conta e não salvar o acesso', true, 1),
      ('Deixar a sessão aberta', false, 2),
      ('Salvar a senha no navegador', false, 3),
      ('Enviar a senha ao dono do computador', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um favorito antigo leva a um endereço diferente do esperado. O que fazer?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir o endereço antes de inserir informações', true, 1),
      ('Digitar sua senha imediatamente', false, 2),
      ('Confiar apenas no nome salvo', false, 3),
      ('Baixar o primeiro arquivo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer remover registros de navegação de um aparelho compartilhado. O que procurar?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A opção de limpar histórico no navegador', true, 1),
      ('A opção de formatar o roteador', false, 2),
      ('A lixeira de fotos', false, 3),
      ('A lista de chamadas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Favoritos foram sincronizados com uma conta pessoal em um computador público. Qual é a ação prudente?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Encerrar a sessão da conta e revisar a sincronização', true, 1),
      ('Deixar a conta conectada', false, 2),
      ('Compartilhar o código de acesso', false, 3),
      ('Instalar uma extensão desconhecida', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: O que é Email e para que serve? (quiz:email-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:email-intro',
  'Quiz: O que é Email e para que serve?',
  'quiz',
  'Quiz do submódulo O que é Email e para que serve?.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'email-intro'
WHERE m.slug = 'email'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:email-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve o campo ''Para'' ao escrever um e-mail?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Informar quem vai receber', true, 1),
      ('Escrever a senha', false, 2),
      ('Anexar uma foto', false, 3),
      ('Escolher o brilho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde aparece uma mensagem recebida?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Na caixa de entrada', true, 1),
      ('Na lista de Wi-Fi', false, 2),
      ('No teclado', false, 3),
      ('No volume', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é um anexo em um e-mail?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Um arquivo enviado junto com a mensagem', true, 1),
      ('O endereço do destinatário', false, 2),
      ('A senha da conta', false, 3),
      ('Uma chamada de voz', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual informação ajuda a explicar o assunto do e-mail?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O campo Assunto', true, 1),
      ('O campo de senha', false, 2),
      ('O ícone de bateria', false, 3),
      ('A lista de contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem suspeita pede sua senha por um link. O que fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não clicar nem informar a senha', true, 1),
      ('Responder com a senha', false, 2),
      ('Encaminhar para todos', false, 3),
      ('Desativar a conta sem conferir', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual senha é mais segura para a conta de e-mail?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma senha longa e diferente das outras', true, 1),
      ('123456', false, 2),
      ('Seu nome e ano de nascimento', false, 3),
      ('A mesma usada em todos os sites', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você percebe que digitou o endereço errado no campo ''Para''. Antes de enviar, o que fazer?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Corrigir o destinatário e conferir a mensagem', true, 1),
      ('Enviar assim mesmo', false, 2),
      ('Colocar a senha no assunto', false, 3),
      ('Anexar todos os arquivos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um e-mail inesperado contém um arquivo executável. Como agir?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não abrir e confirmar a origem por outro canal', true, 1),
      ('Abrir para descobrir o conteúdo', false, 2),
      ('Desativar as atualizações', false, 3),
      ('Compartilhar a senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você precisa enviar um documento a uma empresa. Qual prática é mais profissional?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar assunto claro, mensagem respeitosa e anexo correto', true, 1),
      ('Deixar o assunto vazio e enviar sem conferir', false, 2),
      ('Mandar sua senha junto', false, 3),
      ('Enviar para vários endereços desconhecidos', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Criando seu Primeiro Email (quiz:email-criar) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:email-criar',
  'Quiz: Criando seu Primeiro Email',
  'quiz',
  'Quiz do submódulo Criando seu Primeiro Email.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'email-criar'
WHERE m.slug = 'email'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:email-criar';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é necessário escolher ao criar uma conta de e-mail?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Um endereço disponível e uma senha', true, 1),
      ('Um número de série do celular', false, 2),
      ('Uma rede social obrigatória', false, 3),
      ('Um código enviado a desconhecidos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual símbolo costuma aparecer em um endereço de e-mail?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('@', true, 1),
      ('#', false, 2),
      ('$', false, 3),
      ('%', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer se o nome de e-mail escolhido já estiver em uso?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Escolher outra variação disponível', true, 1),
      ('Usar a senha de outra pessoa', false, 2),
      ('Tentar entrar na conta alheia', false, 3),
      ('Enviar seus documentos por mensagem', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Por que informar um meio de recuperação confiável?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Para ajudar a recuperar a conta se perder o acesso', true, 1),
      ('Para deixar a senha pública', false, 2),
      ('Para receber anúncios obrigatórios', false, 3),
      ('Para dispensar a senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O serviço envia um código para confirmar o cadastro. O que fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Digitá-lo somente na página ou aplicativo oficial', true, 1),
      ('Publicá-lo em uma rede social', false, 2),
      ('Enviar para quem ligou pedindo', false, 3),
      ('Usá-lo como senha de banco', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual senha é mais adequada para a nova conta?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma senha longa e diferente das outras contas', true, 1),
      ('123456', false, 2),
      ('Seu nome e ano de nascimento', false, 3),
      ('A mesma senha de todos os serviços', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O cadastro pede data de nascimento e telefone. O que conferir antes de preencher?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se está no serviço oficial e se o dado é necessário', true, 1),
      ('Se o campo aceita sua senha bancária', false, 2),
      ('Se pode usar os dados de outra pessoa', false, 3),
      ('Se o site promete prêmio', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você criou a conta, mas não consegue confirmar o endereço. O que conferir?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se digitou o endereço corretamente e se a mensagem chegou', true, 1),
      ('Se o celular está no modo silencioso', false, 2),
      ('Se a galeria está vazia', false, 3),
      ('Se o volume está no máximo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma página de cadastro pede pagamento para criar um e-mail gratuito conhecido. Qual atitude é segura?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Interromper e acessar o site oficial do provedor', true, 1),
      ('Informar os dados do cartão', false, 2),
      ('Enviar uma foto do documento por chat', false, 3),
      ('Compartilhar o código recebido', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Segurança do Email (quiz:email-seguranca) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:email-seguranca',
  'Quiz: Segurança do Email',
  'quiz',
  'Quiz do submódulo Segurança do Email.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'email-seguranca'
WHERE m.slug = 'email'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:email-seguranca';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer com um e-mail inesperado que pede sua senha?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não responder nem enviar a senha', true, 1),
      ('Responder com a senha', false, 2),
      ('Encaminhar para todos', false, 3),
      ('Publicar a mensagem', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que conferir antes de abrir um anexo inesperado?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Quem enviou e se você esperava o arquivo', true, 1),
      ('A cor do ícone', false, 2),
      ('O volume do celular', false, 3),
      ('A carga da bateria', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual senha ajuda a proteger o e-mail?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma senha longa e exclusiva', true, 1),
      ('123456', false, 2),
      ('Seu endereço', false, 3),
      ('A mesma senha usada em todos os sites', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem urgente pede para clicar e evitar o bloqueio da conta. O que fazer?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Acessar o serviço pelo aplicativo ou endereço oficial', true, 1),
      ('Clicar sem verificar', false, 2),
      ('Responder com um código', false, 3),
      ('Baixar o anexo imediatamente', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como aumentar a proteção além da senha, quando o serviço oferece?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ativar verificação em duas etapas', true, 1),
      ('Desativar o bloqueio do aparelho', false, 2),
      ('Compartilhar a senha com familiares', false, 3),
      ('Usar Wi-Fi público sem cuidado', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você acessou o e-mail em um computador público. O que fazer ao terminar?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Sair da conta e fechar a sessão', true, 1),
      ('Salvar a senha no navegador', false, 2),
      ('Deixar a caixa aberta', false, 3),
      ('Encaminhar todas as mensagens', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O endereço de uma mensagem parece correto, mas o domínio tem uma letra diferente. O que fazer?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não clicar e verificar o remetente por um canal conhecido', true, 1),
      ('Informar a senha para testar', false, 2),
      ('Responder com seus dados', false, 3),
      ('Encaminhar para contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem oferece um prêmio e pede taxa para liberar o valor. Qual atitude é segura?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não pagar e confirmar a oferta em canais oficiais', true, 1),
      ('Enviar dinheiro rapidamente', false, 2),
      ('Fornecer seus dados bancários', false, 3),
      ('Compartilhar o código de acesso', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você enviou uma senha por engano em resposta a um e-mail. Qual ação tomar primeiro?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Trocar a senha no serviço oficial e revisar acessos', true, 1),
      ('Apagar apenas a mensagem enviada', false, 2),
      ('Esperar para ver se alguém usa', false, 3),
      ('Mandar a senha para outro contato', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Introdução às Redes Sociais (quiz:redes-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:redes-intro',
  'Quiz: Introdução às Redes Sociais',
  'quiz',
  'Quiz do submódulo Introdução às Redes Sociais.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'redes-intro'
WHERE m.slug = 'redes'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:redes-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve uma rede social?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Compartilhar conteúdos e interagir com pessoas', true, 1),
      ('Carregar o celular', false, 2),
      ('Criar uma senha de Wi-Fi', false, 3),
      ('Substituir o cartão bancário', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que significa deixar um perfil privado?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Controlar quem pode ver as publicações', true, 1),
      ('Apagar a conta', false, 2),
      ('Tornar a senha pública', false, 3),
      ('Desativar a internet', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma notícia parece surpreendente. O que fazer antes de compartilhar?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir a fonte e procurar confirmação', true, 1),
      ('Repassar imediatamente', false, 2),
      ('Apagar o perfil', false, 3),
      ('Enviar sua senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como limitar quem vê suas fotos numa conta privada?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Aprovar os seguidores', true, 1),
      ('Publicar a senha', false, 2),
      ('Aceitar qualquer pedido automaticamente', false, 3),
      ('Desativar o bloqueio do celular', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Por que evitar publicar sua localização exata em tempo real?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ela pode revelar onde você está', true, 1),
      ('Ela aumenta a bateria', false, 2),
      ('Ela corrige notícias falsas', false, 3),
      ('Ela protege a senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma pessoa desconhecida envia um pedido insistente. O que a rede pode permitir?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Bloquear ou denunciar o perfil', true, 1),
      ('Enviar sua senha', false, 2),
      ('Dar acesso à conta bancária', false, 3),
      ('Desativar todas as configurações', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma publicação usa uma foto antiga como se fosse de hoje. Como verificar?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Buscar a origem e a data em fontes confiáveis', true, 1),
      ('Confiar apenas nos comentários', false, 2),
      ('Compartilhar para perguntar depois', false, 3),
      ('Informar seus dados ao autor', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um aplicativo pede acesso a contatos e localização sem necessidade aparente. Qual atitude é melhor?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Revisar e negar permissões desnecessárias', true, 1),
      ('Aceitar tudo para continuar', false, 2),
      ('Publicar a senha', false, 3),
      ('Adicionar desconhecidos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer publicar uma foto de outra pessoa. O que deve considerar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Pedir autorização e avaliar os dados visíveis', true, 1),
      ('Publicar sem consentimento', false, 2),
      ('Marcar a localização da pessoa', false, 3),
      ('Compartilhar o telefone dela', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Facebook: Como Usar (quiz:redes-facebook) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:redes-facebook',
  'Quiz: Facebook: Como Usar',
  'quiz',
  'Quiz do submódulo Facebook: Como Usar.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'redes-facebook'
WHERE m.slug = 'redes'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:redes-facebook';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é possível publicar em uma rede social?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Textos, fotos ou vídeos, conforme as opções do serviço', true, 1),
      ('Somente senhas', false, 2),
      ('Apenas chamadas telefônicas', false, 3),
      ('Arquivos do sistema automaticamente', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve seguir ou adicionar uma pessoa?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ver conteúdos ou estabelecer uma conexão na plataforma', true, 1),
      ('Descobrir a senha dela', false, 2),
      ('Acessar sua conta bancária', false, 3),
      ('Controlar seu celular', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer antes de publicar uma foto?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir a imagem e quem poderá vê-la', true, 1),
      ('Publicar sem revisar', false, 2),
      ('Adicionar sua senha na legenda', false, 3),
      ('Marcar pessoas desconhecidas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu um pedido de amizade de alguém que não reconhece. O que fazer?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir o perfil e aceitar apenas se fizer sentido', true, 1),
      ('Enviar documentos', false, 2),
      ('Compartilhar um código de acesso', false, 3),
      ('Aceitar todos automaticamente', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde normalmente se escolhe quem pode ver uma publicação?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Nas opções de público ou privacidade da publicação', true, 1),
      ('No controle de volume', false, 2),
      ('No histórico de chamadas', false, 3),
      ('No menu do carregador', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma publicação pede que você comente um dado pessoal para participar. O que fazer?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não publicar o dado e verificar a promoção', true, 1),
      ('Comentar endereço e telefone', false, 2),
      ('Enviar uma senha por mensagem', false, 3),
      ('Compartilhar o código de confirmação', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma pessoa conhecida envia uma mensagem pedindo dinheiro por um perfil novo. Como confirmar?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Falar com ela por um telefone ou canal que você já conhece', true, 1),
      ('Enviar o dinheiro sem confirmar', false, 2),
      ('Pedir o código recebido por SMS', false, 3),
      ('Publicar os dados da conta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você publicou algo para todos sem querer. O que pode fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Alterar o público ou remover a publicação', true, 1),
      ('Enviar sua senha ao suporte', false, 2),
      ('Desativar o celular', false, 3),
      ('Compartilhar o link novamente', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um link em uma postagem promete prêmio ao pedir login. Qual é a atitude mais segura?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não inserir credenciais e verificar a oferta no site oficial', true, 1),
      ('Digitar a senha para consultar', false, 2),
      ('Repassar o link aos contatos', false, 3),
      ('Baixar qualquer arquivo', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Segurança nas Redes Sociais (quiz:redes-seguranca) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:redes-seguranca',
  'Quiz: Segurança nas Redes Sociais',
  'quiz',
  'Quiz do submódulo Segurança nas Redes Sociais.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'redes-seguranca'
WHERE m.slug = 'redes'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:redes-seguranca';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual informação é melhor não publicar para todos?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Endereço residencial e rotina diária', true, 1),
      ('Uma opinião sobre um livro', false, 2),
      ('Uma receita pública', false, 3),
      ('Uma foto sem dados pessoais', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer com uma solicitação de senha recebida por mensagem?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não enviar a senha', true, 1),
      ('Enviar para confirmar a conta', false, 2),
      ('Publicar no perfil', false, 3),
      ('Encaminhar para um grupo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como limitar quem vê suas publicações?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ajustar as configurações de privacidade', true, 1),
      ('Aumentar o brilho', false, 2),
      ('Apagar contatos do telefone', false, 3),
      ('Desligar o som', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um perfil novo usa a foto de um familiar e pede dinheiro. O que fazer?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Confirmar com o familiar por outro canal', true, 1),
      ('Enviar dinheiro imediatamente', false, 2),
      ('Mandar sua senha', false, 3),
      ('Compartilhar o pedido', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma aplicação pede acesso à lista de contatos sem necessidade clara. O que fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Negar o acesso e revisar as permissões', true, 1),
      ('Aceitar para continuar sem ler', false, 2),
      ('Enviar a senha', false, 3),
      ('Desativar a proteção da conta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você foi marcado em uma foto que não quer associada ao seu perfil. O que pode fazer?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Remover a marcação ou solicitar a remoção', true, 1),
      ('Compartilhar dados pessoais', false, 2),
      ('Enviar um código de login', false, 3),
      ('Aceitar qualquer marcação', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem diz que sua conta será excluída e traz um link abreviado. Qual é o próximo passo seguro?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não usar o link e verificar notificações dentro do aplicativo oficial', true, 1),
      ('Digitar a senha no link', false, 2),
      ('Enviar o código de autenticação', false, 3),
      ('Repassar o aviso', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você perdeu acesso à conta e recebeu contato de alguém que promete recuperá-la por uma taxa. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar o processo oficial de recuperação da plataforma', true, 1),
      ('Pagar e enviar o código', false, 2),
      ('Compartilhar a senha antiga', false, 3),
      ('Enviar documento por mensagem desconhecida', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma publicação mostra sua localização em tempo real. Qual risco considerar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Pessoas desconhecidas podem descobrir onde você está', true, 1),
      ('A bateria ficará cheia', false, 2),
      ('O perfil ficará automaticamente privado', false, 3),
      ('A rede bloqueará comentários', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Começando com WhatsApp (quiz:whatsapp-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:whatsapp-intro',
  'Quiz: Começando com WhatsApp',
  'quiz',
  'Quiz do submódulo Começando com WhatsApp.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'whatsapp-intro'
WHERE m.slug = 'whatsapp'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:whatsapp-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é necessário para iniciar uma conversa no WhatsApp?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Abrir uma conversa com um contato', true, 1),
      ('Abrir a calculadora', false, 2),
      ('Ativar a câmera frontal', false, 3),
      ('Editar uma planilha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que o ícone de microfone permite enviar?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma mensagem de voz', true, 1),
      ('Uma localização Wi-Fi', false, 2),
      ('Uma senha bancária', false, 3),
      ('Uma fórmula', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é um grupo no WhatsApp?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma conversa com várias pessoas', true, 1),
      ('Uma senha de internet', false, 2),
      ('Uma pasta de fotos', false, 3),
      ('Uma chamada do banco', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Antes de enviar uma foto, o que convém confirmar?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A conversa e a imagem selecionadas', true, 1),
      ('O nível de tinta da impressora', false, 2),
      ('O endereço do navegador', false, 3),
      ('A fórmula da planilha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma ligação de vídeo precisa de quê além do aplicativo?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Câmera, microfone e conexão', true, 1),
      ('Somente uma planilha', false, 2),
      ('Um cartão de memória vazio', false, 3),
      ('Uma senha pública', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma pessoa pede o código recebido por SMS para ''confirmar'' sua conta. O que fazer?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não compartilhar o código', true, 1),
      ('Enviar o código ao contato', false, 2),
      ('Publicar o código no grupo', false, 3),
      ('Desativar o bloqueio de tela', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um conhecido pede dinheiro pelo WhatsApp usando um número novo. Qual passo ajuda a confirmar?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Telefonar para o número conhecido ou falar por outro canal', true, 1),
      ('Transferir imediatamente', false, 2),
      ('Pedir sua senha', false, 3),
      ('Encaminhar o pedido para todos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu um link urgente de um grupo desconhecido. Qual é a melhor resposta?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não abrir e verificar a origem', true, 1),
      ('Abrir e informar seus dados', false, 2),
      ('Repassar para os contatos', false, 3),
      ('Enviar um código de acesso', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma foto no grupo mostra dados de outra pessoa. O que fazer?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Evitar repassar e avisar quem enviou', true, 1),
      ('Reencaminhar para mais grupos', false, 2),
      ('Publicar nas redes', false, 3),
      ('Adicionar dados pessoais na legenda', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Enviando Mensagens (quiz:whatsapp-mensagens) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:whatsapp-mensagens',
  'Quiz: Enviando Mensagens',
  'quiz',
  'Quiz do submódulo Enviando Mensagens.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'whatsapp-mensagens'
WHERE m.slug = 'whatsapp'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:whatsapp-mensagens';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde escrever uma mensagem em uma conversa?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('No campo de texto da conversa', true, 1),
      ('No menu de Wi-Fi', false, 2),
      ('Na galeria', false, 3),
      ('No histórico do navegador', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como enviar uma mensagem de voz?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Gravar pelo botão de microfone e enviar', true, 1),
      ('Pressionar o botão de volume', false, 2),
      ('Abrir o aplicativo de câmera', false, 3),
      ('Desligar a tela', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como anexar uma foto a uma conversa?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar o ícone de anexo ou câmera', true, 1),
      ('Usar o botão de energia', false, 2),
      ('Abrir as configurações de bateria', false, 3),
      ('Ativar modo avião', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Antes de enviar uma mensagem, o que conferir?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O nome do contato ou grupo selecionado', true, 1),
      ('O nível de brilho', false, 2),
      ('A lista de redes Wi-Fi', false, 3),
      ('O histórico de chamadas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu uma mensagem em um grupo e quer responder a uma parte específica. O que pode usar?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A opção de responder àquela mensagem', true, 1),
      ('A opção de bloquear a tela', false, 2),
      ('O modo avião', false, 3),
      ('A ferramenta de corte de foto', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma foto recebida contém dados pessoais de outra pessoa. O que fazer antes de encaminhá-la?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Verificar se há autorização e se é necessário compartilhar', true, 1),
      ('Encaminhar para todos', false, 2),
      ('Adicionar uma senha na legenda', false, 3),
      ('Publicar em uma rede aberta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você enviou uma mensagem ao grupo errado. Qual ação pode ajudar, se ainda estiver disponível?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar a opção de apagar para todos e avisar o destinatário correto', true, 1),
      ('Compartilhar sua senha', false, 2),
      ('Apagar todos os contatos', false, 3),
      ('Desinstalar o sistema', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem encaminhada pede que você repasse um código recebido por SMS. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não compartilhar o código', true, 1),
      ('Enviar ao grupo', false, 2),
      ('Publicar no status', false, 3),
      ('Usá-lo como senha de e-mail', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer enviar um documento particular a um contato. O que conferir?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Destinatário, arquivo e necessidade de compartilhar', true, 1),
      ('Enviar para todos os grupos', false, 2),
      ('Deixar o telefone desbloqueado', false, 3),
      ('Compartilhar o código de acesso', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Ligações e Videochamadas (quiz:whatsapp-chamadas) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:whatsapp-chamadas',
  'Quiz: Ligações e Videochamadas',
  'quiz',
  'Quiz do submódulo Ligações e Videochamadas.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'whatsapp-chamadas'
WHERE m.slug = 'whatsapp'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:whatsapp-chamadas';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual ícone costuma iniciar uma chamada de voz?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O ícone de telefone', true, 1),
      ('O ícone de galeria', false, 2),
      ('O ícone de Wi-Fi', false, 3),
      ('O ícone de lixeira', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é necessário para uma videochamada?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Câmera, microfone e conexão disponíveis', true, 1),
      ('Somente a calculadora', false, 2),
      ('Um arquivo PDF', false, 3),
      ('O botão de volume', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como desligar o microfone durante uma chamada?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Tocar no botão de microfone', true, 1),
      ('Tocar no botão de câmera', false, 2),
      ('Bloquear o contato', false, 3),
      ('Apagar a conversa', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'A imagem da videochamada não aparece. O que conferir?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se a câmera está ligada e se o aplicativo tem permissão', true, 1),
      ('Se a galeria está vazia', false, 2),
      ('Se o brilho está no máximo', false, 3),
      ('Se os favoritos estão salvos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma chamada usa muitos dados móveis. O que pode ajudar?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar uma rede Wi-Fi confiável', true, 1),
      ('Aumentar o volume', false, 2),
      ('Ativar filtros de foto', false, 3),
      ('Enviar mais anexos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você está em local barulhento e não consegue falar. Qual controle pode usar temporariamente?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Silenciar o microfone', true, 1),
      ('Apagar a conversa', false, 2),
      ('Mudar a senha', false, 3),
      ('Desativar o Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um desconhecido faz uma chamada de vídeo e pede que você mostre documentos. O que fazer?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Recusar e não mostrar dados pessoais', true, 1),
      ('Mostrar documentos imediatamente', false, 2),
      ('Compartilhar códigos de acesso', false, 3),
      ('Enviar uma foto do cartão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você precisa atender uma chamada, mas está sem privacidade. Qual opção é prudente?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Recusar ou retornar quando estiver em local adequado', true, 1),
      ('Atender e mostrar o ambiente', false, 2),
      ('Compartilhar a tela com todos', false, 3),
      ('Enviar sua localização pública', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'A chamada caiu durante uma conexão instável. O que fazer?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Verificar a conexão e tentar novamente quando estiver estável', true, 1),
      ('Enviar sua senha ao contato', false, 2),
      ('Apagar o aplicativo', false, 3),
      ('Restaurar o aparelho', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Segurança Básica na Internet (quiz:seg-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:seg-intro',
  'Quiz: Segurança Básica na Internet',
  'quiz',
  'Quiz do submódulo Segurança Básica na Internet.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'seg-intro'
WHERE m.slug = 'seguranca'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:seg-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer ao receber um link inesperado que pede sua senha?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não clicar e não informar a senha', true, 1),
      ('Responder com a senha', false, 2),
      ('Encaminhar para todos', false, 3),
      ('Desativar o bloqueio do celular', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Por que usar senhas diferentes em contas importantes?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Para reduzir o efeito de uma senha descoberta', true, 1),
      ('Para facilitar que todos saibam', false, 2),
      ('Para dispensar atualizações', false, 3),
      ('Para deixar o perfil público', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um banco liga e pede seu código de confirmação. O que fazer?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não informar o código', true, 1),
      ('Ler o código em voz alta', false, 2),
      ('Enviar uma foto do cartão', false, 3),
      ('Repassar o código ao grupo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem falsa por SMS com link malicioso é chamada de quê?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Smishing', true, 1),
      ('Download', false, 2),
      ('Planilha', false, 3),
      ('Videochamada', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual exemplo é uma senha mais forte?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma frase longa, única e difícil de adivinhar', true, 1),
      ('123456', false, 2),
      ('Seu nome e ano de nascimento', false, 3),
      ('A palavra senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que a verificação em duas etapas acrescenta?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma segunda confirmação além da senha', true, 1),
      ('Uma cópia pública da senha', false, 2),
      ('Acesso automático para qualquer pessoa', false, 3),
      ('A dispensa de proteger o aparelho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Alguém diz que fez um Pix errado e pede uma nova transferência. Qual atitude é mais segura?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir a transação e usar a função de devolução no app do banco', true, 1),
      ('Enviar outro Pix para uma chave indicada', false, 2),
      ('Compartilhar o código do banco', false, 3),
      ('Ignorar o extrato e confiar no comprovante enviado', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma pessoa que diz ser suporte pede acesso remoto ao seu celular. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Recusar e procurar o suporte por canal oficial', true, 1),
      ('Instalar o app enviado sem verificar', false, 2),
      ('Mostrar códigos de acesso', false, 3),
      ('Desativar a proteção da conta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu um boleto por mensagem e vai pagar. Qual conferência é importante?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Verificar beneficiário e dados no app antes de confirmar', true, 1),
      ('Confiar apenas no nome do arquivo', false, 2),
      ('Ignorar o valor exibido', false, 3),
      ('Enviar sua senha ao remetente', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Criando Senhas Seguras (quiz:seg-senhas) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:seg-senhas',
  'Quiz: Criando Senhas Seguras',
  'quiz',
  'Quiz do submódulo Criando Senhas Seguras.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'seg-senhas'
WHERE m.slug = 'seguranca'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:seg-senhas';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual senha é mais difícil de adivinhar?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma frase longa e exclusiva', true, 1),
      ('123456', false, 2),
      ('Seu nome', false, 3),
      ('A palavra senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'É recomendado usar a mesma senha em todas as contas?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não; cada conta deve ter uma senha diferente', true, 1),
      ('Sim, sempre', false, 2),
      ('Somente para contas bancárias', false, 3),
      ('Sim, se for curta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Com quem você deve compartilhar sua senha?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Com ninguém', true, 1),
      ('Com qualquer pessoa que ligue', false, 2),
      ('Em grupos de mensagens', false, 3),
      ('Em comentários públicos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como guardar várias senhas exclusivas com mais segurança?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar um gerenciador de senhas confiável', true, 1),
      ('Anotá-las em um post público', false, 2),
      ('Usar a mesma senha em tudo', false, 3),
      ('Enviar por mensagem aberta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que a verificação em duas etapas acrescenta?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma confirmação adicional além da senha', true, 1),
      ('Uma senha igual para todos', false, 2),
      ('Acesso sem qualquer confirmação', false, 3),
      ('Uma cópia pública da conta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual informação evitar ao criar uma senha?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Nome, aniversário ou dados fáceis de encontrar', true, 1),
      ('Uma combinação longa e exclusiva', false, 2),
      ('Palavras aleatórias', false, 3),
      ('Um gerenciador de senhas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu um código de verificação que não solicitou. O que fazer?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não compartilhar o código e revisar a segurança da conta', true, 1),
      ('Enviar para quem pedir', false, 2),
      ('Publicar em uma rede', false, 3),
      ('Usá-lo como senha permanente', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma senha pode ter sido exposta. Qual é a ação mais segura?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Trocá-la no site oficial e trocar também em contas onde foi reutilizada', true, 1),
      ('Esperar para ver se ocorre um problema', false, 2),
      ('Enviar a senha antiga ao suporte', false, 3),
      ('Repetir a senha em outra conta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um suporte legítimo pede que você diga sua senha para confirmar identidade. O que fazer?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não informar e procurar o canal oficial de suporte', true, 1),
      ('Informar por telefone', false, 2),
      ('Enviar por e-mail', false, 3),
      ('Publicar no perfil', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Evitando Fraudes Online (quiz:seg-fraudes) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:seg-fraudes',
  'Quiz: Evitando Fraudes Online',
  'quiz',
  'Quiz do submódulo Evitando Fraudes Online.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'seg-fraudes'
WHERE m.slug = 'seguranca'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:seg-fraudes';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem pede pagamento urgente e diz para não contar a ninguém. O que fazer?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Parar e confirmar com a pessoa por um canal conhecido', true, 1),
      ('Pagar imediatamente', false, 2),
      ('Enviar uma senha', false, 3),
      ('Repassar a mensagem', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer ao receber um link suspeito?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não clicar e verificar o remetente', true, 1),
      ('Abrir para descobrir', false, 2),
      ('Digitar seus dados', false, 3),
      ('Encaminhar aos contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Alguém por telefone pede um código que chegou ao seu celular. O que fazer?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não informar o código', true, 1),
      ('Ditá-lo para confirmar a conta', false, 2),
      ('Publicá-lo no grupo', false, 3),
      ('Enviar uma foto da tela', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um familiar pede dinheiro por um perfil recém-criado. Como confirmar?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Telefonar para o número que você já conhece', true, 1),
      ('Enviar o valor sem perguntar', false, 2),
      ('Mandar seus dados bancários', false, 3),
      ('Responder apenas ao perfil novo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma página de banco parece diferente e pede senha e código. O que fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Fechar a página e abrir o aplicativo ou endereço oficial', true, 1),
      ('Preencher para evitar bloqueio', false, 2),
      ('Salvar o link nos favoritos', false, 3),
      ('Enviar o código ao atendente', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma oferta parece boa demais e exige taxa antecipada. Qual atitude é prudente?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Pesquisar a empresa e não pagar antes de verificar', true, 1),
      ('Pagar para garantir o prêmio', false, 2),
      ('Enviar documento pelo chat', false, 3),
      ('Compartilhar o anúncio', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um suposto técnico pede acesso remoto ao seu celular para corrigir um problema. O que fazer?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não conceder acesso e procurar o suporte oficial', true, 1),
      ('Instalar qualquer aplicativo pedido', false, 2),
      ('Revelar sua senha bancária', false, 3),
      ('Desativar o bloqueio', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você fez uma transferência após receber uma instrução suspeita. O que fazer imediatamente?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Contatar o banco pelo canal oficial e guardar comprovantes', true, 1),
      ('Apagar as mensagens e esperar', false, 2),
      ('Falar apenas com o golpista', false, 3),
      ('Publicar seus dados bancários', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem usa a foto de uma empresa conhecida, mas o endereço não é oficial. Como agir?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não fornecer dados e confirmar a oferta no canal oficial da empresa', true, 1),
      ('Confiar apenas na foto', false, 2),
      ('Enviar um código de confirmação', false, 3),
      ('Baixar o anexo', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Criando Seu Currículo Digital (quiz:curriculo-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:curriculo-intro',
  'Quiz: Criando Seu Currículo Digital',
  'quiz',
  'Quiz do submódulo Criando Seu Currículo Digital.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'curriculo-intro'
WHERE m.slug = 'curriculo'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:curriculo-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual dado de contato é útil num currículo?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Telefone ou e-mail profissional', true, 1),
      ('Senha do e-mail', false, 2),
      ('Número do cartão bancário', false, 3),
      ('Código de verificação', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que escrever no objetivo profissional?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O tipo de oportunidade que procura', true, 1),
      ('A senha de suas contas', false, 2),
      ('Uma lista de sites visitados', false, 3),
      ('Dados bancários', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual ferramenta citada no material permite criar um currículo online?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Canva', true, 1),
      ('Calculadora', false, 2),
      ('Relógio', false, 3),
      ('Lista de chamadas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que incluir ao descrever uma experiência de trabalho?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Empresa, cargo, período e atividades', true, 1),
      ('Senhas e códigos', false, 2),
      ('Somente o nome de um amigo', false, 3),
      ('Histórico de navegação', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você ainda não tem experiência formal. O que fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Destacar formação, habilidades e experiências relevantes reais', true, 1),
      ('Inventar empregos', false, 2),
      ('Deixar todos os campos com senhas', false, 3),
      ('Não colocar nenhum contato', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual formato é prático para compartilhar um currículo finalizado?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Um arquivo PDF revisado', true, 1),
      ('Uma senha em mensagem', false, 2),
      ('Uma foto desfocada da tela', false, 3),
      ('Uma planilha com dados bancários', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você vai enviar o currículo por e-mail. Qual mensagem é mais adequada?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Assunto claro, apresentação breve e anexo conferido', true, 1),
      ('Mensagem vazia com vários arquivos', false, 2),
      ('Senha da conta no corpo', false, 3),
      ('Documento enviado a destinatários desconhecidos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma vaga pede uma taxa para garantir entrevista. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Desconfiar e verificar a empresa por canais oficiais', true, 1),
      ('Pagar sem pesquisar', false, 2),
      ('Enviar os dados do cartão', false, 3),
      ('Compartilhar o código do banco', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Seu currículo inclui endereço completo e outros dados sensíveis. O que avaliar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Manter só os dados necessários para contato', true, 1),
      ('Publicar também documentos e senhas', false, 2),
      ('Adicionar sua localização em tempo real', false, 3),
      ('Enviar para todos os grupos', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Formatação Profissional (quiz:curriculo-formatacao) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:curriculo-formatacao',
  'Quiz: Formatação Profissional',
  'quiz',
  'Quiz do submódulo Formatação Profissional.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'curriculo-formatacao'
WHERE m.slug = 'curriculo'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:curriculo-formatacao';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual formato facilita a leitura de um currículo?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Títulos claros e informações organizadas', true, 1),
      ('Texto sem espaços', false, 2),
      ('Várias fontes decorativas', false, 3),
      ('Todas as informações em uma imagem', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Que tipo de fonte costuma ser mais fácil de ler?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma fonte simples e legível', true, 1),
      ('Uma fonte com muitos enfeites', false, 2),
      ('Letras muito pequenas', false, 3),
      ('Uma fonte diferente em cada linha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que revisar antes de salvar o currículo?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ortografia e dados de contato', true, 1),
      ('A senha do e-mail', false, 2),
      ('O histórico do navegador', false, 3),
      ('A lista de Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como organizar experiências profissionais?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Em seções claras e em ordem cronológica compreensível', true, 1),
      ('Misturadas com senhas', false, 2),
      ('Sem datas ou nomes', false, 3),
      ('Em uma única frase longa', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma página fica visualmente carregada. O que pode melhorar?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Reduzir elementos decorativos e destacar títulos', true, 1),
      ('Adicionar mais cores e animações', false, 2),
      ('Diminuir todo o texto', false, 3),
      ('Transformar o currículo em foto', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você está escolhendo um modelo no Canva. O que priorizar?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Legibilidade e facilidade para editar as informações', true, 1),
      ('Muitos elementos decorativos', false, 2),
      ('Texto pequeno', false, 3),
      ('Dados pessoais em destaque', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O currículo será lido em um celular. O que conferir?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se o texto e os títulos continuam legíveis em uma tela pequena', true, 1),
      ('Se há muitas colunas estreitas', false, 2),
      ('Se o texto virou imagem', false, 3),
      ('Se a fonte é minúscula', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um modelo pede informações que não são necessárias para a vaga. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Manter apenas dados relevantes e apropriados', true, 1),
      ('Preencher dados sensíveis para parecer completo', false, 2),
      ('Inventar uma experiência', false, 3),
      ('Adicionar senhas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma experiência não pode ser comprovada ou não ocorreu. Como apresentar o currículo?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não inventar dados e descrever apenas experiências reais', true, 1),
      ('Criar um cargo fictício', false, 2),
      ('Aumentar datas sem motivo', false, 3),
      ('Copiar o currículo de outra pessoa', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Compartilhando Online (quiz:curriculo-compartilhamento) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:curriculo-compartilhamento',
  'Quiz: Compartilhando Online',
  'quiz',
  'Quiz do submódulo Compartilhando Online.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'curriculo-compartilhamento'
WHERE m.slug = 'curriculo'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:curriculo-compartilhamento';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual formato é comum para enviar um currículo finalizado?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('PDF', true, 1),
      ('Arquivo de áudio', false, 2),
      ('Captura de tela cortada', false, 3),
      ('Arquivo de contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que conferir antes de anexar o currículo?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se escolheu o arquivo correto', true, 1),
      ('Se a bateria está cheia', false, 2),
      ('Se o Wi-Fi tem outro nome', false, 3),
      ('Se o volume está baixo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para quem enviar o currículo?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Para o contato ou processo seletivo que você verificou', true, 1),
      ('Para uma lista pública', false, 2),
      ('Para qualquer número desconhecido', false, 3),
      ('Em todos os grupos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma vaga pede currículo por um link desconhecido e solicita pagamento. O que fazer?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Verificar a empresa e a vaga antes de enviar ou pagar', true, 1),
      ('Pagar para garantir entrevista', false, 2),
      ('Enviar documentos sem conferir', false, 3),
      ('Compartilhar a senha do e-mail', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como nomear o arquivo de currículo para encontrá-lo depois?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar um nome claro com seu nome e a palavra currículo', true, 1),
      ('Usar senha como nome', false, 2),
      ('Deixar muitos arquivos como documento-final-final', false, 3),
      ('Usar apenas caracteres aleatórios', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O documento contém endereço completo e outros dados pessoais. O que revisar?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se esses dados são realmente necessários para a candidatura', true, 1),
      ('Se pode incluir senhas', false, 2),
      ('Se pode publicar o documento', false, 3),
      ('Se deve enviar para todos os contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você compartilha o currículo por um link de armazenamento. Que permissão escolher?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Acesso apenas para quem precisa receber o documento', true, 1),
      ('Acesso público para qualquer pessoa editar', false, 2),
      ('Acesso irrestrito e permanente', false, 3),
      ('Permitir que todos apaguem o arquivo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Após enviar um currículo, percebeu que anexou uma versão com telefone errado. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Avisar o destinatário e enviar a versão corrigida', true, 1),
      ('Enviar sua senha para explicar', false, 2),
      ('Apagar a conta de e-mail', false, 3),
      ('Publicar o erro em uma rede', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem de recrutamento pede foto do cartão bancário junto ao currículo. O que fazer?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não enviar e confirmar a legitimidade da vaga', true, 1),
      ('Enviar os dados completos', false, 2),
      ('Compartilhar código de segurança', false, 3),
      ('Pagar uma taxa', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Primeiros Passos no LinkedIn (quiz:linkedin-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:linkedin-intro',
  'Quiz: Primeiros Passos no LinkedIn',
  'quiz',
  'Quiz do submódulo Primeiros Passos no LinkedIn.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'linkedin-intro'
WHERE m.slug = 'linkedin'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:linkedin-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual é o foco principal do LinkedIn?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conexões profissionais e oportunidades de trabalho', true, 1),
      ('Editar vídeos curtos', false, 2),
      ('Fazer chamadas telefônicas', false, 3),
      ('Guardar arquivos do celular', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que um título profissional no perfil deve mostrar?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Sua área ou atuação', true, 1),
      ('Sua senha', false, 2),
      ('O código do banco', false, 3),
      ('Sua localização ao vivo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve a seção de experiência do perfil?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Apresentar trabalhos e atividades profissionais', true, 1),
      ('Guardar senhas', false, 2),
      ('Publicar dados do cartão', false, 3),
      ('Mostrar chamadas perdidas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como tornar um perfil mais completo?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Preencher as seções relevantes com informações verdadeiras', true, 1),
      ('Deixar tudo em branco', false, 2),
      ('Usar uma senha como título', false, 3),
      ('Adicionar dados bancários', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que o modo ''disponível para oportunidades'' comunica?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Que você está aberto a conversar sobre oportunidades', true, 1),
      ('Que sua senha está disponível', false, 2),
      ('Que qualquer pessoa pode usar sua conta', false, 3),
      ('Que você aceitou uma vaga', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual mensagem acompanha melhor um pedido de conexão profissional?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma apresentação breve explicando o motivo', true, 1),
      ('Sua senha de e-mail', false, 2),
      ('Um pedido de transferência', false, 3),
      ('Um código de confirmação', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um recrutador pede pagamento para liberar uma vaga no LinkedIn. O que fazer?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não pagar e verificar a empresa por canal oficial', true, 1),
      ('Pagar para garantir a entrevista', false, 2),
      ('Enviar dados do cartão', false, 3),
      ('Compartilhar códigos da conta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu uma mensagem sobre vaga com link para formulário que pede documentos e senha. Como agir?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Verificar a empresa e não enviar senha', true, 1),
      ('Preencher todos os campos imediatamente', false, 2),
      ('Enviar o código de verificação', false, 3),
      ('Publicar os documentos no perfil', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual prática ajuda a manter o perfil confiável?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Manter dados profissionais atualizados e verificáveis', true, 1),
      ('Inventar qualificações', false, 2),
      ('Copiar a senha de outra pessoa', false, 3),
      ('Aceitar qualquer contato sem olhar', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Construindo Seu Perfil (quiz:linkedin-perfil) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:linkedin-perfil',
  'Quiz: Construindo Seu Perfil',
  'quiz',
  'Quiz do submódulo Construindo Seu Perfil.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'linkedin-perfil'
WHERE m.slug = 'linkedin'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:linkedin-perfil';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é um título profissional no perfil?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma frase curta que resume sua área ou objetivo', true, 1),
      ('Sua senha', false, 2),
      ('Seu número de cartão', false, 3),
      ('Uma lista de contatos privados', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que deve aparecer na seção de experiência?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Atividades e cargos que você realmente exerceu', true, 1),
      ('Senhas de trabalho', false, 2),
      ('Dados inventados', false, 3),
      ('Mensagens privadas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve a seção de habilidades?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Mostrar competências profissionais relevantes', true, 1),
      ('Armazenar códigos bancários', false, 2),
      ('Substituir a senha', false, 3),
      ('Publicar documentos de identidade', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como escrever um resumo profissional útil?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Apresentar sua experiência e objetivos com clareza', true, 1),
      ('Copiar dados de outra pessoa', false, 2),
      ('Incluir sua senha', false, 3),
      ('Escrever apenas palavras aleatórias', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você está atualizando seu perfil. O que conferir em cada seção?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se as informações estão corretas e atualizadas', true, 1),
      ('Se todas as senhas são iguais', false, 2),
      ('Se a conta está pública para qualquer dado', false, 3),
      ('Se pode inventar cursos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual foto de perfil é mais apropriada para uma apresentação profissional?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma foto atual, nítida e adequada ao contexto profissional', true, 1),
      ('Uma imagem com documentos pessoais', false, 2),
      ('Uma foto de outra pessoa', false, 3),
      ('Uma imagem que exponha endereço', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você ainda não tem experiência formal. O que pode destacar no perfil?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Projetos, cursos e habilidades reais', true, 1),
      ('Cargos inventados', false, 2),
      ('Senhas e códigos', false, 3),
      ('Dados de clientes sem autorização', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma pessoa oferece emprego e pede que você publique documentos de identidade no perfil. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não publicar e verificar a vaga por canais oficiais', true, 1),
      ('Publicar tudo imediatamente', false, 2),
      ('Enviar códigos de acesso', false, 3),
      ('Compartilhar a senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Seu perfil mostra uma informação pessoal que não é necessária profissionalmente. O que pode fazer?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Editar a seção e ajustar as opções de visibilidade', true, 1),
      ('Deixar tudo público por padrão', false, 2),
      ('Enviar sua senha ao recrutador', false, 3),
      ('Criar dados falsos', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Conectando Profissionalmente (quiz:linkedin-conexoes) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:linkedin-conexoes',
  'Quiz: Conectando Profissionalmente',
  'quiz',
  'Quiz do submódulo Conectando Profissionalmente.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'linkedin-conexoes'
WHERE m.slug = 'linkedin'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:linkedin-conexoes';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é uma conexão no LinkedIn?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma ligação entre perfis profissionais na plataforma', true, 1),
      ('Uma senha compartilhada', false, 2),
      ('Uma transferência bancária', false, 3),
      ('Uma chamada telefônica automática', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que pode incluir em um convite para se conectar?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma mensagem breve explicando o motivo do contato', true, 1),
      ('Sua senha', false, 2),
      ('Um código recebido por SMS', false, 3),
      ('Dados do cartão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como procurar oportunidades de trabalho?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar a área de vagas e filtros da plataforma', true, 1),
      ('Publicar sua senha', false, 2),
      ('Enviar documentos a todos', false, 3),
      ('Aceitar qualquer link', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma vaga parece adequada. O que conferir antes de se candidatar?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Empresa, descrição da função e canal oficial', true, 1),
      ('Somente a imagem do anúncio', false, 2),
      ('A promessa de salário sem detalhes', false, 3),
      ('Um pedido de taxa antecipada', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como iniciar uma conversa profissional?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Apresentar-se e explicar claramente o motivo do contato', true, 1),
      ('Enviar mensagens repetidas', false, 2),
      ('Pedir senha ou dinheiro', false, 3),
      ('Compartilhar dados de terceiros', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um recrutador pede um código de verificação da sua conta. O que fazer?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não compartilhar o código', true, 1),
      ('Enviar o código para confirmar a candidatura', false, 2),
      ('Publicá-lo no perfil', false, 3),
      ('Usá-lo como título profissional', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma vaga exige pagamento para liberar entrevista. Qual atitude é segura?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não pagar e confirmar a vaga com a empresa por canal oficial', true, 1),
      ('Pagar rapidamente', false, 2),
      ('Enviar documentos e dados bancários', false, 3),
      ('Compartilhar o pedido', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um perfil de recrutador tem poucas informações e oferece salário muito alto por tarefa simples. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Pesquisar a empresa e confirmar a vaga fora da mensagem recebida', true, 1),
      ('Enviar documentos imediatamente', false, 2),
      ('Compartilhar a senha', false, 3),
      ('Aceitar o link sem conferir', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu uma mensagem profissional agressiva ou suspeita. Qual opção pode ajudar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não fornecer dados e usar os recursos de denúncia ou bloqueio', true, 1),
      ('Enviar seu documento', false, 2),
      ('Continuar a conversa com códigos', false, 3),
      ('Publicar informações privadas', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Introdução a Planilhas (quiz:excel-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:excel-intro',
  'Quiz: Introdução a Planilhas',
  'quiz',
  'Quiz do submódulo Introdução a Planilhas.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'excel-intro'
WHERE m.slug = 'excel'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:excel-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é uma célula numa planilha?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O cruzamento de uma linha com uma coluna', true, 1),
      ('Uma página da internet', false, 2),
      ('Um botão do celular', false, 3),
      ('Uma senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como as linhas de uma planilha costumam ser identificadas?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Por números', true, 1),
      ('Por cores apenas', false, 2),
      ('Por senhas', false, 3),
      ('Por ícones de bateria', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual caractere inicia uma fórmula comum em planilha?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('=', true, 1),
      ('#', false, 2),
      ('?', false, 3),
      ('&', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que faz a função SOMA numa planilha?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Adiciona valores', true, 1),
      ('Apaga a planilha', false, 2),
      ('Muda a cor do celular', false, 3),
      ('Envia um e-mail', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual referência identifica a coluna A e a linha 1?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A1', true, 1),
      ('1A', false, 2),
      ('AA', false, 3),
      ('A-', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é um intervalo como A1:A5?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Um conjunto de células de A1 até A5', true, 1),
      ('Uma senha', false, 2),
      ('Uma página da web', false, 3),
      ('Um tipo de gráfico', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer somar despesas nas células B2 até B8. Qual fórmula corresponde?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('=SOMA(B2:B8)', true, 1),
      ('=B2+B8 apenas', false, 2),
      ('SOMA B2-B8', false, 3),
      ('=APAGAR(B2:B8)', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma fórmula mostra erro após mover dados. O que conferir primeiro?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('As referências de célula usadas na fórmula', true, 1),
      ('O volume do computador', false, 2),
      ('A senha do e-mail', false, 3),
      ('A conexão da câmera', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual organização ajuda a controlar um orçamento familiar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Separar descrição, categoria, valor e data em colunas', true, 1),
      ('Misturar tudo numa única célula', false, 2),
      ('Apagar os títulos das colunas', false, 3),
      ('Escrever valores sem identificar o que são', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Criando e Formatando (quiz:excel-criacao) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:excel-criacao',
  'Quiz: Criando e Formatando',
  'quiz',
  'Quiz do submódulo Criando e Formatando.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'excel-criacao'
WHERE m.slug = 'excel'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:excel-criacao';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é uma célula em uma planilha?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O espaço no encontro de uma linha com uma coluna', true, 1),
      ('Uma página da internet', false, 2),
      ('Um tipo de senha', false, 3),
      ('Um botão do celular', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como identificar uma coluna?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Pela letra no cabeçalho', true, 1),
      ('Pelo ícone de bateria', false, 2),
      ('Pelo nome do arquivo', false, 3),
      ('Pelo número da página', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que servem os cabeçalhos de uma tabela?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Indicar o conteúdo de cada coluna', true, 1),
      ('Apagar os dados', false, 2),
      ('Criar uma senha', false, 3),
      ('Abrir o navegador', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como destacar o título de uma planilha?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar formatação simples, como negrito e tamanho adequado', true, 1),
      ('Apagar os cabeçalhos', false, 2),
      ('Usar uma fonte ilegível', false, 3),
      ('Pintar todas as células com cores diferentes', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você precisa ajustar a largura de uma coluna para ver o texto. O que fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Arrastar a borda do cabeçalho da coluna', true, 1),
      ('Mudar o volume do computador', false, 2),
      ('Apagar a planilha', false, 3),
      ('Desligar o teclado', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual prática ajuda a evitar confusão em uma tabela de gastos?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar uma coluna para cada tipo de informação', true, 1),
      ('Misturar valores e nomes numa célula', false, 2),
      ('Deixar todas as colunas sem título', false, 3),
      ('Apagar as datas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Ao formatar valores como moeda, o que continua importante conferir?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se os valores originais e a moeda estão corretos', true, 1),
      ('Se a cor da célula é bonita', false, 2),
      ('Se a senha está visível', false, 3),
      ('Se o arquivo tem animação', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você vai ordenar uma tabela por data. O que selecionar para manter cada linha correta?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A tabela inteira, incluindo as colunas relacionadas', true, 1),
      ('Somente uma célula aleatória', false, 2),
      ('A lixeira do computador', false, 3),
      ('O título do arquivo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'A planilha será compartilhada com outra pessoa. O que conferir antes?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se não há dados pessoais ou informações indevidas', true, 1),
      ('Se todas as senhas estão no arquivo', false, 2),
      ('Se pode publicar o link aberto', false, 3),
      ('Se todos os contatos foram copiados', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Fórmulas Básicas (quiz:excel-formulas) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:excel-formulas',
  'Quiz: Fórmulas Básicas',
  'quiz',
  'Quiz do submódulo Fórmulas Básicas.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'excel-formulas'
WHERE m.slug = 'excel'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:excel-formulas';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Com qual símbolo uma fórmula geralmente começa?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('=', true, 1),
      ('#', false, 2),
      ('@', false, 3),
      ('%', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual função soma valores em uma planilha em português?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('SOMA', true, 1),
      ('FOTO', false, 2),
      ('LIGAR', false, 3),
      ('ABRIR', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual função calcula a média de valores?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('MÉDIA', true, 1),
      ('TEXTO', false, 2),
      ('COR', false, 3),
      ('SALVAR', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que uma referência como A1 indica?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A célula na coluna A e linha 1', true, 1),
      ('A primeira página da internet', false, 2),
      ('Uma senha', false, 3),
      ('Um valor fixo para toda a planilha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Por que usar uma fórmula em vez de somar tudo manualmente?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A fórmula recalcula o resultado quando os valores mudam', true, 1),
      ('A fórmula apaga os dados', false, 2),
      ('Ela torna o arquivo público', false, 3),
      ('Ela substitui os cabeçalhos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma fórmula mostra erro. O que verificar primeiro?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Referências, parênteses e separadores usados', true, 1),
      ('O brilho da tela', false, 2),
      ('O volume do celular', false, 3),
      ('A cor do papel de parede', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você copia uma fórmula para outras linhas. O que conferir depois?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se as referências apontam para as células corretas em cada linha', true, 1),
      ('Se o teclado está bloqueado', false, 2),
      ('Se o Wi-Fi mudou de nome', false, 3),
      ('Se a galeria está organizada', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma soma deveria incluir dez células, mas o resultado parece baixo. O que revisar?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se o intervalo selecionado inclui todas as células necessárias', true, 1),
      ('Se o título está em negrito', false, 2),
      ('Se o brilho está no máximo', false, 3),
      ('Se a planilha tem uma imagem', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma planilha apresenta média errada porque uma célula contém texto no lugar de número. O que fazer?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Corrigir o valor e conferir o formato da célula', true, 1),
      ('Apagar todas as fórmulas', false, 2),
      ('Adicionar mais cores', false, 3),
      ('Compartilhar a senha', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Serviços Governamentais Online (quiz:governo-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:governo-intro',
  'Quiz: Serviços Governamentais Online',
  'quiz',
  'Quiz do submódulo Serviços Governamentais Online.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'governo-intro'
WHERE m.slug = 'governo'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:governo-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual é o portal oficial brasileiro para acessar serviços digitais do governo?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('gov.br', true, 1),
      ('uma rede social qualquer', false, 2),
      ('um link de mensagem sem conferir', false, 3),
      ('um site de sorteios', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve uma conta Gov.br?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Acessar serviços públicos digitais', true, 1),
      ('Abrir a câmera', false, 2),
      ('Enviar mensagens no WhatsApp', false, 3),
      ('Criar uma planilha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que você nunca deve compartilhar com outra pessoa?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A senha da conta', true, 1),
      ('O nome de um serviço público', false, 2),
      ('O endereço do portal oficial', false, 3),
      ('Uma dúvida geral', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você precisa consultar um serviço do INSS. Qual é o caminho mais confiável?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Entrar pelo app ou portal oficial', true, 1),
      ('Usar um link de desconhecido', false, 2),
      ('Enviar senha por mensagem', false, 3),
      ('Pagar alguém para revelar o código', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer se uma página pública pedir seu código de acesso por telefone?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não informar e verificar o canal oficial', true, 1),
      ('Ditar o código', false, 2),
      ('Publicar o código', false, 3),
      ('Enviar foto do documento a um desconhecido', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual serviço pode ser consultado digitalmente conforme o material?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Informações de INSS e FGTS', true, 1),
      ('A bateria do celular', false, 2),
      ('A previsão da câmera', false, 3),
      ('A lista de Wi-Fi do vizinho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu aviso de benefício suspenso com link e pedido de pagamento. Como agir?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Acessar o serviço oficial por conta própria e conferir', true, 1),
      ('Pagar pelo link imediatamente', false, 2),
      ('Enviar senha e código', false, 3),
      ('Encaminhar o link aos contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um parente pede para você usar sua conta Gov.br para resolver o assunto dele. Qual cuidado é importante?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não compartilhar senha ou código e buscar o procedimento correto', true, 1),
      ('Enviar sua senha por mensagem', false, 2),
      ('Deixar a conta aberta num aparelho público', false, 3),
      ('Publicar o código de acesso', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Está usando um computador compartilhado para acessar um serviço. O que fazer ao terminar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Sair da conta e não salvar a senha', true, 1),
      ('Deixar a sessão aberta', false, 2),
      ('Salvar senha no navegador', false, 3),
      ('Enviar o código para o próximo usuário', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Acessando Portais Públicos (quiz:governo-portais) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:governo-portais',
  'Quiz: Acessando Portais Públicos',
  'quiz',
  'Quiz do submódulo Acessando Portais Públicos.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'governo-portais'
WHERE m.slug = 'governo'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:governo-portais';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como encontrar um portal oficial de serviço público?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Pesquisar o órgão e conferir o endereço oficial', true, 1),
      ('Clicar em qualquer anúncio', false, 2),
      ('Usar um link de desconhecido sem verificar', false, 3),
      ('Digitar sua senha em uma página aleatória', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que costuma identificar um domínio oficial do governo federal brasileiro?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O domínio gov.br', true, 1),
      ('Qualquer endereço com a palavra governo', false, 2),
      ('Um link encurtado sem destino visível', false, 3),
      ('Um perfil sem identificação', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer antes de informar seus dados em um portal?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir se o endereço é o oficial', true, 1),
      ('Compartilhar a senha por mensagem', false, 2),
      ('Clicar em anúncios parecidos', false, 3),
      ('Desativar o bloqueio do celular', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um resultado de busca aparece como anúncio e oferece serviço público. O que fazer?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Procurar o portal oficial diretamente e comparar o endereço', true, 1),
      ('Informar dados sem conferir', false, 2),
      ('Pagar uma taxa ao anúncio', false, 3),
      ('Enviar o código por chat', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O portal pede login para acessar um serviço. Qual credencial usar?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A credencial oficial exigida pelo próprio portal', true, 1),
      ('A senha de qualquer banco', false, 2),
      ('A senha de um familiar', false, 3),
      ('Um código publicado em rede social', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você está usando um computador compartilhado para acessar um serviço público. O que fazer ao terminar?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Sair da conta e fechar a sessão', true, 1),
      ('Salvar a senha no navegador', false, 2),
      ('Deixar o portal aberto', false, 3),
      ('Enviar o código a outra pessoa', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma página oficial tem endereço com caracteres extras e pede pagamento imediato. Qual atitude é segura?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Fechar e confirmar o serviço no portal oficial conhecido', true, 1),
      ('Pagar antes de verificar', false, 2),
      ('Enviar uma foto do cartão', false, 3),
      ('Compartilhar a senha gov.br', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu uma mensagem com link para atualizar sua conta gov.br. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Abrir o aplicativo ou portal oficial por conta própria', true, 1),
      ('Usar o link sem verificar', false, 2),
      ('Enviar o código recebido', false, 3),
      ('Repassar a mensagem', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O portal solicita um dado que não parece necessário ao serviço. O que fazer?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Interromper e confirmar a necessidade com o órgão oficial', true, 1),
      ('Preencher qualquer dado', false, 2),
      ('Enviar senha de banco', false, 3),
      ('Compartilhar o pedido em grupos', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Documentos Digitais (quiz:governo-documentos) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:governo-documentos',
  'Quiz: Documentos Digitais',
  'quiz',
  'Quiz do submódulo Documentos Digitais.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'governo-documentos'
WHERE m.slug = 'governo'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:governo-documentos';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Em que formato muitos documentos digitais podem ser baixados?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('PDF', true, 1),
      ('Somente áudio', false, 2),
      ('Lista de contatos', false, 3),
      ('Configuração de Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que conferir ao baixar um documento?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se está no portal oficial e se o arquivo corresponde ao pedido', true, 1),
      ('Se o arquivo tem um nome aleatório', false, 2),
      ('Se o celular está no silencioso', false, 3),
      ('Se a câmera está ligada', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como guardar um documento importante no celular?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Em uma pasta ou serviço seguro que você reconheça', true, 1),
      ('Em um grupo público', false, 2),
      ('Em um link aberto para todos', false, 3),
      ('Na legenda de uma postagem', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um documento tem assinatura digital. Como confirmar sua validade?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar o serviço oficial de verificação indicado pelo emissor', true, 1),
      ('Confiar apenas na imagem da assinatura', false, 2),
      ('Editar o documento', false, 3),
      ('Enviar a senha por mensagem', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você precisa enviar um documento para um serviço público. O que verificar?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Destinatário, finalidade e canal oficial de envio', true, 1),
      ('Se pode publicar em rede social', false, 2),
      ('Se a senha está no arquivo', false, 3),
      ('Se pode enviar para todos os contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um código de acesso chega ao celular durante a consulta de um documento. O que fazer?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usá-lo apenas na página oficial que você abriu', true, 1),
      ('Ditá-lo a quem ligar', false, 2),
      ('Publicá-lo', false, 3),
      ('Enviar ao grupo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você baixou um documento em um computador público. Qual cuidado tomar?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Sair da conta e remover a cópia local se não precisar dela', true, 1),
      ('Deixar o arquivo aberto', false, 2),
      ('Salvar a senha no navegador', false, 3),
      ('Compartilhar o link publicamente', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um arquivo recebido por mensagem diz ser documento oficial, mas pede instalação de um aplicativo. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não instalar e consultar o portal oficial do órgão', true, 1),
      ('Instalar para abrir', false, 2),
      ('Enviar seus dados', false, 3),
      ('Desativar as proteções', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um documento digital contém CPF e endereço. Antes de compartilhar, o que avaliar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se o destinatário precisa desses dados e se o canal é seguro', true, 1),
      ('Se pode publicar em perfil aberto', false, 2),
      ('Se deve enviar a desconhecidos', false, 3),
      ('Se pode incluir senhas', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Banco Digital e PIX (quiz:banco-intro) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:banco-intro',
  'Quiz: Banco Digital e PIX',
  'quiz',
  'Quiz do submódulo Banco Digital e PIX.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'banco-intro'
WHERE m.slug = 'banco'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:banco-intro';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que o Pix permite fazer?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Enviar e receber pagamentos', true, 1),
      ('Criar uma conta de e-mail', false, 2),
      ('Editar fotos', false, 3),
      ('Aumentar a memória do celular', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que conferir antes de confirmar uma transferência?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Nome do destinatário e valor', true, 1),
      ('Cor do aplicativo', false, 2),
      ('Volume do toque', false, 3),
      ('Papel de parede', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual dado não deve ser informado a ninguém para receber um Pix?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Senha do banco', true, 1),
      ('Chave Pix', false, 2),
      ('Nome do banco', false, 3),
      ('Nome de quem vai pagar', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma chave Pix pode ser qual destas opções?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('E-mail cadastrado', true, 1),
      ('Senha do aplicativo', false, 2),
      ('Código de verificação', false, 3),
      ('Número do cartão com código de segurança', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu um comprovante por mensagem, mas o saldo não mudou. O que fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir o extrato no app do banco', true, 1),
      ('Confiar apenas na imagem', false, 2),
      ('Enviar a senha para confirmar', false, 3),
      ('Devolver outro Pix', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma pessoa diz que fez um Pix por engano e pede devolução. Qual é a prática adequada?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir o crédito e usar a opção de devolução da transação', true, 1),
      ('Fazer um novo Pix para outra chave', false, 2),
      ('Enviar um código de acesso', false, 3),
      ('Ignorar o extrato', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Antes de confirmar um Pix por QR Code, o que analisar?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Nome do recebedor e valor mostrados pelo banco', true, 1),
      ('Apenas a aparência do código', false, 2),
      ('A mensagem que enviou o QR', false, 3),
      ('O nível de bateria', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O banco liga e pede para você transferir o saldo para uma ''conta segura''. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Desconfiar e ligar para o banco pelo número oficial', true, 1),
      ('Transferir imediatamente', false, 2),
      ('Informar senha e código', false, 3),
      ('Seguir o link enviado', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você percebeu que enviou um Pix para a pessoa errada. Qual próximo passo é mais adequado?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Contatar o banco pelo app ou canal oficial', true, 1),
      ('Enviar outra transferência a qualquer pessoa', false, 2),
      ('Compartilhar sua senha', false, 3),
      ('Apagar o comprovante e esperar', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Realizando Transferências (quiz:banco-transferencias) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:banco-transferencias',
  'Quiz: Realizando Transferências',
  'quiz',
  'Quiz do submódulo Realizando Transferências.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'banco-transferencias'
WHERE m.slug = 'banco'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:banco-transferencias';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Antes de confirmar um PIX, o que conferir na tela?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Nome do destinatário e valor', true, 1),
      ('Somente a cor do botão', false, 2),
      ('A lista de fotos', false, 3),
      ('O volume do aparelho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é uma chave PIX?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Um dado usado para identificar uma conta para transferência', true, 1),
      ('A senha do cartão', false, 2),
      ('Um código que deve ser publicado', false, 3),
      ('Um comprovante de pagamento', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde confirmar que uma transferência foi concluída?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('No comprovante ou histórico do aplicativo do banco', true, 1),
      ('Em um link enviado por desconhecido', false, 2),
      ('Na galeria de fotos', false, 3),
      ('No aplicativo de câmera', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você recebeu uma chave PIX por mensagem. Qual cuidado tomar?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Confirmar a identidade do destinatário por um canal conhecido', true, 1),
      ('Enviar sem verificar', false, 2),
      ('Publicar a chave', false, 3),
      ('Pedir a senha bancária', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O valor exibido está diferente do combinado. O que fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Cancelar a operação e conferir os dados novamente', true, 1),
      ('Confirmar mesmo assim', false, 2),
      ('Compartilhar o código de segurança', false, 3),
      ('Desinstalar o aplicativo', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma transferência pede confirmação por senha ou biometria. Onde inserir?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Somente no aplicativo oficial do banco', true, 1),
      ('Em um link recebido por mensagem', false, 2),
      ('Em uma chamada de desconhecido', false, 3),
      ('Em um formulário público', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você percebeu um erro logo após transferir. Qual ação tomar?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Contatar o banco pelo canal oficial e guardar o comprovante', true, 1),
      ('Apagar o aplicativo', false, 2),
      ('Enviar sua senha ao destinatário', false, 3),
      ('Esperar sem registrar o ocorrido', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma pessoa pede que você devolva um PIX enviando para uma chave diferente da origem. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir a operação no banco e usar o procedimento oficial de devolução', true, 1),
      ('Enviar para a chave indicada sem verificar', false, 2),
      ('Compartilhar o código bancário', false, 3),
      ('Ignorar o extrato', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você vai fazer uma transferência em uma tela pequena. Qual rotina reduz erros?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir destinatário e valor antes e depois da confirmação', true, 1),
      ('Tocar rapidamente sem ler', false, 2),
      ('Usar um link de terceiro', false, 3),
      ('Fazer a operação em Wi-Fi público sem proteção', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Quiz: Segurança Bancária (quiz:banco-seguranca) · 9 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'quiz:banco-seguranca',
  'Quiz: Segurança Bancária',
  'quiz',
  'Quiz do submódulo Segurança Bancária.',
  m.id,
  s.id
FROM modulo m
JOIN submodulo s ON s.modulo_id = m.id AND s.slug = 'banco-seguranca'
WHERE m.slug = 'banco'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'quiz:banco-seguranca';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'De onde instalar o aplicativo do banco?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Da loja oficial de aplicativos', true, 1),
      ('De um link recebido por mensagem', false, 2),
      ('De uma página desconhecida', false, 3),
      ('De um arquivo enviado por um estranho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer com a senha do banco?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Mantê-la privada', true, 1),
      ('Enviar ao suporte por chat', false, 2),
      ('Anotar em comentário público', false, 3),
      ('Compartilhar com quem ligar', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como proteger o acesso ao aplicativo bancário?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar bloqueio de tela e manter o aparelho atualizado', true, 1),
      ('Deixar o celular desbloqueado', false, 2),
      ('Usar senha simples', false, 3),
      ('Desativar toda proteção', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma ligação diz ser do banco e pede um código de confirmação. O que fazer?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Encerrar e ligar para o banco pelo número oficial', true, 1),
      ('Informar o código', false, 2),
      ('Enviar uma foto do cartão', false, 3),
      ('Instalar um app de controle remoto', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você perdeu o celular com o aplicativo bancário. Qual ação tomar?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Contatar o banco e bloquear o acesso pelos canais oficiais', true, 1),
      ('Publicar suas credenciais', false, 2),
      ('Esperar semanas', false, 3),
      ('Enviar a senha a um desconhecido', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual rede é mais prudente para acessar o banco?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma rede confiável, como seus dados móveis ou Wi-Fi protegido', true, 1),
      ('Qualquer Wi-Fi aberto desconhecido', false, 2),
      ('Uma rede que pede instalar certificado estranho', false, 3),
      ('Um link de acesso público', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem avisa que sua conta será bloqueada e inclui um link. Qual atitude é segura?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Abrir o aplicativo oficial e verificar se há aviso', true, 1),
      ('Clicar e informar a senha', false, 2),
      ('Enviar o código recebido', false, 3),
      ('Repassar a mensagem', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um suposto atendente pede que você instale um aplicativo para resolver um PIX. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não instalar e confirmar a solicitação com o banco por canal oficial', true, 1),
      ('Conceder controle remoto', false, 2),
      ('Informar a senha', false, 3),
      ('Compartilhar a tela com o desconhecido', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O aplicativo mostra uma transferência que você não reconhece. Qual é o próximo passo?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Contatar o banco imediatamente e registrar os detalhes', true, 1),
      ('Apagar o histórico', false, 2),
      ('Falar apenas com quem recebeu', false, 3),
      ('Publicar seus dados bancários', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- ============================================================
-- PROVAS DE MÓDULO
-- ============================================================

-- Prova: Fundamentos do Celular (prova:celular) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:celular',
  'Prova: Fundamentos do Celular',
  'prova',
  'Prova final do módulo Fundamentos do Celular.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'celular'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:celular';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual botão costuma bloquear a tela?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O botão lateral de energia', true, 1),
      ('O botão de volume', false, 2),
      ('O botão da câmera', false, 3),
      ('O botão de Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual é a função dos botões de volume?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Controlar o som', true, 1),
      ('Abrir a internet', false, 2),
      ('Carregar o aparelho', false, 3),
      ('Apagar mensagens', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como saber se a bateria está baixa?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Observar o ícone de bateria', true, 1),
      ('Olhar o ícone de câmera', false, 2),
      ('Abrir a galeria', false, 3),
      ('Ver a lista de contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O celular não responde ao toque. Qual tentativa simples cabe primeiro?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Bloquear e desbloquear a tela', true, 1),
      ('Apagar os contatos', false, 2),
      ('Retirar o chip com força', false, 3),
      ('Compartilhar a senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual situação é mais segura durante a carga?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Aparelho em local ventilado e carregador inteiro', true, 1),
      ('Aparelho coberto por tecido', false, 2),
      ('Carregador com fio exposto', false, 3),
      ('Celular sob sol forte', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer ao receber uma chamada?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Escolher atender ou recusar na tela', true, 1),
      ('Abrir configurações de fábrica', false, 2),
      ('Desativar o Wi-Fi', false, 3),
      ('Apagar a galeria', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O celular está muito quente enquanto carrega. O que fazer?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Desconectar e deixar esfriar', true, 1),
      ('Cobrir para reter calor', false, 2),
      ('Continuar usando aplicativos pesados', false, 3),
      ('Pôr no sol', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual opção desliga o aparelho sem restaurá-lo?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Desligar no menu de energia', true, 1),
      ('Apagar todos os dados', false, 2),
      ('Restaurar de fábrica', false, 3),
      ('Formatar o aparelho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um aplicativo sem relação com contatos pede acesso à agenda. Qual escolha protege melhor seus dados?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Negar a permissão', true, 1),
      ('Aceitar sem conferir', false, 2),
      ('Enviar a senha por mensagem', false, 3),
      ('Desativar o bloqueio', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você não reconhece um botão numa configuração. Qual atitude evita mudanças acidentais?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ler o nome da opção antes de tocar', true, 1),
      ('Tocar em todas as opções', false, 2),
      ('Apagar os dados do celular', false, 3),
      ('Desinstalar o sistema', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: Fotos e Vídeos (prova:fotos) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:fotos',
  'Prova: Fotos e Vídeos',
  'prova',
  'Prova final do módulo Fotos e Vídeos.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'fotos'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:fotos';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual aplicativo é usado para registrar uma imagem?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Câmera', true, 1),
      ('Calculadora', false, 2),
      ('Relógio', false, 3),
      ('Agenda', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde procurar uma foto já tirada?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Galeria ou Fotos', true, 1),
      ('Configurações de som', false, 2),
      ('Teclado', false, 3),
      ('Lista de chamadas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que ajuda a evitar uma foto tremida?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Segurar o celular firme', true, 1),
      ('Mover a câmera durante o clique', false, 2),
      ('Cobrir a lente', false, 3),
      ('Afastar a iluminação', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual câmera costuma ser usada para selfie?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A frontal', true, 1),
      ('A lanterna', false, 2),
      ('O leitor de chip', false, 3),
      ('O microfone', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como melhorar uma foto escura?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Procurar um ambiente mais iluminado', true, 1),
      ('Cobrir a lente', false, 2),
      ('Diminuir toda a luz', false, 3),
      ('Sacudir o celular', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que revisar antes de enviar uma foto a um grupo?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conteúdo e destinatários', true, 1),
      ('Nível do volume', false, 2),
      ('Papel de parede', false, 3),
      ('Lista de redes Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'A galeria está ocupando muito espaço. Qual medida é mais cuidadosa?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Revisar e remover apenas arquivos dispensáveis', true, 1),
      ('Apagar tudo sem conferir', false, 2),
      ('Restaurar o aparelho', false, 3),
      ('Desativar a internet', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que considerar ao enviar um vídeo grande?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Tamanho do arquivo e consumo de dados', true, 1),
      ('Cor da capa do celular', false, 2),
      ('Volume do toque', false, 3),
      ('Horário do relógio', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma foto de documento revela seu endereço. O que fazer antes de publicar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ocultar o endereço e avaliar se a publicação é necessária', true, 1),
      ('Publicar sem conferir', false, 2),
      ('Escrever sua senha na foto', false, 3),
      ('Marcar pessoas desconhecidas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer apagar uma foto, mas não tem certeza se existe outra cópia. Qual é o melhor passo?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir se ela está salva em outro lugar antes de excluir', true, 1),
      ('Apagar o app da câmera', false, 2),
      ('Desligar o Wi-Fi', false, 3),
      ('Formatar o celular', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: Navegação na Internet (prova:internet) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:internet',
  'Prova: Navegação na Internet',
  'prova',
  'Prova final do módulo Navegação na Internet.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'internet'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:internet';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve um navegador?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Abrir e acessar sites', true, 1),
      ('Carregar a bateria', false, 2),
      ('Guardar o cartão SIM', false, 3),
      ('Aumentar o volume', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O Wi-Fi é uma conexão que pode ser feita...', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Sem fio', true, 1),
      ('Somente por papel', false, 2),
      ('Pelo botão de volume', false, 3),
      ('Sem aparelho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Baixar um arquivo é...', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Receber o arquivo no aparelho', true, 1),
      ('Apagar o arquivo do aparelho', false, 2),
      ('Fazer uma chamada', false, 3),
      ('Mudar o brilho da tela', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual serviço ajuda a localizar sites sobre um tema?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Um buscador', true, 1),
      ('O gravador de voz', false, 2),
      ('A lista de contatos', false, 3),
      ('O botão de energia', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que identifica o endereço de uma página na internet?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A URL', true, 1),
      ('O nível da bateria', false, 2),
      ('O volume', false, 3),
      ('O número do chip', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Assistir a muitos vídeos usando dados móveis pode...', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Consumir o pacote contratado', true, 1),
      ('Apagar os contatos', false, 2),
      ('Aumentar o armazenamento', false, 3),
      ('Trocar o navegador', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O cadeado no navegador confirma que o site é honesto?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não; indica apenas uma conexão criptografada', true, 1),
      ('Sim, sempre', false, 2),
      ('Sim, se houver anúncio', false, 3),
      ('Não; significa que não há conexão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um resultado patrocinado imita o banco. Qual atitude reduz o risco?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir o endereço e usar canal oficial', true, 1),
      ('Digitar a senha sem conferir', false, 2),
      ('Enviar um código por mensagem', false, 3),
      ('Desativar a proteção do aparelho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você precisa acessar sua conta bancária e só há Wi-Fi público disponível. O que é mais prudente?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Aguardar ou usar uma rede móvel confiável', true, 1),
      ('Usar um link enviado por desconhecido', false, 2),
      ('Compartilhar a senha', false, 3),
      ('Salvar a senha em computador público', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você encontra um botão para baixar um arquivo de um site desconhecido. O que avaliar primeiro?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Se o site e o arquivo são confiáveis e necessários', true, 1),
      ('Se o celular está no silencioso', false, 2),
      ('Se há espaço para mais fotos', false, 3),
      ('Se o brilho está alto', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: Criando seu Email (prova:email) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:email',
  'Prova: Criando seu Email',
  'prova',
  'Prova final do módulo Criando seu Email.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'email'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:email';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual campo recebe o endereço de quem receberá o e-mail?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Para', true, 1),
      ('Assunto', false, 2),
      ('Anexo', false, 3),
      ('Lixeira', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Onde encontrar mensagens recebidas?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Caixa de entrada', true, 1),
      ('Galeria', false, 2),
      ('Histórico de chamadas', false, 3),
      ('Configurações de som', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é um anexo?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Arquivo incluído na mensagem', true, 1),
      ('Senha da caixa de entrada', false, 2),
      ('Endereço do site', false, 3),
      ('Nome do remetente', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual campo resume o tema da mensagem?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Assunto', true, 1),
      ('Para', false, 2),
      ('Senha', false, 3),
      ('Lixeira', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um e-mail pede sua senha por um link. O que fazer?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não informar a senha nem abrir o link', true, 1),
      ('Responder com os dados', false, 2),
      ('Encaminhar a mensagem', false, 3),
      ('Desativar o bloqueio do aparelho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual característica melhora a segurança da senha?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ser longa e única para a conta', true, 1),
      ('Ser 123456', false, 2),
      ('Usar seu aniversário', false, 3),
      ('Ser igual em todos os sites', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você digitou um destinatário incorreto. O que fazer antes de enviar?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Corrigir e conferir o endereço', true, 1),
      ('Enviar sem revisar', false, 2),
      ('Adicionar a senha ao assunto', false, 3),
      ('Anexar dados extras', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Chegou um anexo executável que você não esperava. Como agir?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não abrir e confirmar a origem por outro meio', true, 1),
      ('Abrir imediatamente', false, 2),
      ('Enviar sua senha ao remetente', false, 3),
      ('Desligar o antivírus', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual mensagem é mais profissional ao enviar um currículo?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Assunto claro, saudação e arquivo correto', true, 1),
      ('Assunto vazio e arquivo sem conferir', false, 2),
      ('Senha no corpo do e-mail', false, 3),
      ('Mensagem com todos os destinatários visíveis', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você não reconhece o remetente de uma mensagem que pede urgência. Qual verificação é melhor?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Confirmar a identidade por um canal conhecido', true, 1),
      ('Clicar no link para descobrir', false, 2),
      ('Enviar documentos pessoais', false, 3),
      ('Responder com um código de acesso', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: Redes Sociais (prova:redes) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:redes',
  'Prova: Redes Sociais',
  'prova',
  'Prova final do módulo Redes Sociais.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'redes'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:redes';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que se faz numa rede social?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Compartilhar conteúdo e interagir', true, 1),
      ('Carregar a bateria', false, 2),
      ('Aumentar o volume', false, 3),
      ('Trocar o chip', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma conta privada permite principalmente...', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Controlar quem vê as publicações', true, 1),
      ('Apagar todos os arquivos do aparelho', false, 2),
      ('Publicar a senha', false, 3),
      ('Evitar qualquer golpe automaticamente', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que fazer com uma notícia duvidosa antes de repassá-la?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir a fonte e buscar confirmação', true, 1),
      ('Compartilhar sem ler', false, 2),
      ('Enviar a senha ao autor', false, 3),
      ('Acreditar apenas no título', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como controlar quem segue um perfil privado?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Aprovar ou recusar pedidos', true, 1),
      ('Aceitar todos sem conferir', false, 2),
      ('Deixar a senha pública', false, 3),
      ('Desativar o celular', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual é um risco de publicar localização em tempo real?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Revelar onde você está', true, 1),
      ('Aumentar o espaço livre', false, 2),
      ('Corrigir uma notícia', false, 3),
      ('Fortalecer automaticamente a senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um perfil envia mensagens abusivas. Qual ação está disponível em muitas redes?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Bloquear ou denunciar', true, 1),
      ('Enviar sua senha', false, 2),
      ('Dar acesso ao banco', false, 3),
      ('Publicar o endereço de casa', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma publicação parece atual, mas pode usar imagem antiga. Qual checagem ajuda?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Verificar data e origem da imagem', true, 1),
      ('Olhar apenas curtidas', false, 2),
      ('Repassar para confirmar', false, 3),
      ('Confiar no primeiro comentário', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um app de rede social pede localização sempre ativa. Qual prática é mais segura?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Revisar a permissão e limitar se não for necessária', true, 1),
      ('Aceitar sem conferir', false, 2),
      ('Enviar a senha ao app por mensagem', false, 3),
      ('Compartilhar a localização publicamente', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você pretende publicar a foto de outra pessoa. O que considerar?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Pedir consentimento e verificar o que a imagem revela', true, 1),
      ('Publicar sem perguntar', false, 2),
      ('Adicionar o endereço da pessoa', false, 3),
      ('Marcar todos os contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma conta desconhecida promete prêmio e pede seus dados pessoais. Como agir?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não enviar os dados e verificar a promoção em canal oficial', true, 1),
      ('Enviar documentos rapidamente', false, 2),
      ('Compartilhar o código recebido', false, 3),
      ('Repassar a promoção antes de conferir', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: WhatsApp Iniciante (prova:whatsapp) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:whatsapp',
  'Prova: WhatsApp Iniciante',
  'prova',
  'Prova final do módulo WhatsApp Iniciante.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'whatsapp'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:whatsapp';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como iniciar uma conversa no WhatsApp?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Selecionar um contato ou conversa', true, 1),
      ('Abrir a calculadora', false, 2),
      ('Mudar a senha do Wi-Fi', false, 3),
      ('Desligar a câmera', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve o botão de microfone na conversa?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Gravar uma mensagem de voz', true, 1),
      ('Alterar o brilho', false, 2),
      ('Abrir uma planilha', false, 3),
      ('Ligar o aparelho', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que caracteriza um grupo?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma conversa com vários participantes', true, 1),
      ('Uma senha de banco', false, 2),
      ('Uma pasta no computador', false, 3),
      ('Um navegador', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que revisar ao compartilhar uma foto?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Destinatário e imagem', true, 1),
      ('Nível de brilho', false, 2),
      ('Volume do toque', false, 3),
      ('Nome da rede Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que uma videochamada normalmente utiliza?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Câmera, microfone e conexão', true, 1),
      ('Somente a calculadora', false, 2),
      ('Apenas o botão de volume', false, 3),
      ('A galeria sem conexão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Alguém pede o código SMS de verificação da sua conta. O que fazer?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não compartilhar o código', true, 1),
      ('Enviar imediatamente', false, 2),
      ('Publicar no grupo', false, 3),
      ('Repassar para desconhecidos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um parente pede dinheiro de um número novo. Qual verificação é mais segura?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Confirmar por um telefone ou canal conhecido', true, 1),
      ('Transferir sem confirmar', false, 2),
      ('Enviar seus dados bancários', false, 3),
      ('Compartilhar o pedido em público', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Chegou um link urgente de alguém desconhecido. Como agir?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não abrir e verificar a origem', true, 1),
      ('Digitar seus dados no site', false, 2),
      ('Encaminhar para todos', false, 3),
      ('Enviar o código recebido', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma imagem no grupo expõe dados de alguém. Qual atitude protege melhor essa pessoa?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não repassar e pedir que removam', true, 1),
      ('Encaminhar a outros grupos', false, 2),
      ('Publicar na internet', false, 3),
      ('Acrescentar o endereço', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer fazer uma chamada de vídeo, mas a imagem não aparece. O que conferir primeiro?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Permissão e funcionamento da câmera', true, 1),
      ('Fórmulas de uma planilha', false, 2),
      ('A senha do banco', false, 3),
      ('O volume do despertador', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: Segurança Online (prova:seguranca) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:seguranca',
  'Prova: Segurança Online',
  'prova',
  'Prova final do módulo Segurança Online.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'seguranca'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:seguranca';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como agir diante de um link inesperado pedindo senha?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não clicar nem informar a senha', true, 1),
      ('Responder com a senha', false, 2),
      ('Encaminhar a todos', false, 3),
      ('Desativar o bloqueio', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Por que cada conta importante deve ter uma senha diferente?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Para limitar o dano se uma senha vazar', true, 1),
      ('Para que amigos possam entrar', false, 2),
      ('Para evitar ler mensagens', false, 3),
      ('Para deixar o perfil público', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Quem liga dizendo ser do banco e pede seu código de confirmação. O que fazer?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não informar o código', true, 1),
      ('Ler o código para a pessoa', false, 2),
      ('Enviar foto do cartão', false, 3),
      ('Publicar o código', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual golpe usa SMS com link falso?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Smishing', true, 1),
      ('Upload', false, 2),
      ('Planilha', false, 3),
      ('Videochamada', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual senha é mais resistente a adivinhações?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma frase longa, única e imprevisível', true, 1),
      ('123456', false, 2),
      ('Nome e aniversário', false, 3),
      ('A palavra senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve a verificação em duas etapas?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Adicionar uma confirmação além da senha', true, 1),
      ('Deixar a senha pública', false, 2),
      ('Permitir acesso sem autorização', false, 3),
      ('Desligar o bloqueio', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma pessoa pede que você devolva um Pix para outra chave. Qual é a atitude mais segura?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir o extrato e usar a devolução da transação no app', true, 1),
      ('Fazer outro Pix sem conferir', false, 2),
      ('Enviar um código recebido', false, 3),
      ('Confiar somente numa captura de tela', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um falso suporte pede controle remoto do aparelho. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Recusar e contatar a empresa por canal oficial', true, 1),
      ('Instalar o aplicativo sem verificar', false, 2),
      ('Mostrar códigos', false, 3),
      ('Desativar a proteção', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Antes de pagar um boleto, qual dado revisar na confirmação?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Beneficiário e valor', true, 1),
      ('Papel de parede', false, 2),
      ('Volume do toque', false, 3),
      ('Lista de contatos', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma mensagem diz que sua conta será bloqueada em minutos se você não clicar. Como avaliar?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Acessar o serviço pelo app oficial, sem usar o link', true, 1),
      ('Clicar por causa da urgência', false, 2),
      ('Responder com a senha', false, 3),
      ('Enviar o código de acesso', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: Currículo Online (prova:curriculo) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:curriculo',
  'Prova: Currículo Online',
  'prova',
  'Prova final do módulo Currículo Online.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'curriculo'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:curriculo';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual contato é apropriado para incluir no currículo?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Telefone ou e-mail profissional', true, 1),
      ('Senha da conta', false, 2),
      ('Código bancário', false, 3),
      ('Número completo do cartão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O objetivo profissional deve indicar...', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A oportunidade que você busca', true, 1),
      ('Sua senha', false, 2),
      ('Seu histórico de navegação', false, 3),
      ('Seu código de acesso', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual ferramenta o material sugere para criar currículo?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Canva', true, 1),
      ('Relógio', false, 2),
      ('Calculadora', false, 3),
      ('Agenda telefônica', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Que informações ajudam a descrever uma experiência?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Empresa, cargo, período e atividades', true, 1),
      ('Senhas e códigos', false, 2),
      ('Somente o nome de um contato', false, 3),
      ('Aplicativos usados no celular', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Sem experiência formal, como preencher o currículo?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Apresentar formação e habilidades reais', true, 1),
      ('Inventar cargos', false, 2),
      ('Omitir todo contato', false, 3),
      ('Incluir senhas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual formato costuma preservar a apresentação do currículo?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('PDF', true, 1),
      ('Código de verificação', false, 2),
      ('Mensagem de voz', false, 3),
      ('Captura desfocada', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que torna o e-mail de candidatura mais profissional?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Assunto claro, texto breve e anexo correto', true, 1),
      ('Assunto vazio e anexos sem conferir', false, 2),
      ('Senha no corpo', false, 3),
      ('Lista de destinatários aleatórios', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma vaga promete contratação após pagamento de taxa. Como agir?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Verificar a empresa e desconfiar da cobrança', true, 1),
      ('Pagar imediatamente', false, 2),
      ('Enviar os dados do cartão', false, 3),
      ('Compartilhar código bancário', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Quais dados pessoais são mais adequados no currículo?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Somente os necessários para contato e candidatura', true, 1),
      ('Senhas e códigos', false, 2),
      ('Localização em tempo real', false, 3),
      ('Dados completos do cartão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Antes de enviar o currículo, o que revisar?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Ortografia, informações de contato e arquivo anexado', true, 1),
      ('Sua senha de e-mail', false, 2),
      ('O volume do telefone', false, 3),
      ('A lista de redes Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: LinkedIn Iniciante (prova:linkedin) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:linkedin',
  'Prova: LinkedIn Iniciante',
  'prova',
  'Prova final do módulo LinkedIn Iniciante.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'linkedin'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:linkedin';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual é o principal propósito do LinkedIn?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conexões profissionais e oportunidades', true, 1),
      ('Editar fotos', false, 2),
      ('Fazer ligações telefônicas', false, 3),
      ('Guardar músicas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que informar no título profissional?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Sua área ou atuação', true, 1),
      ('Sua senha', false, 2),
      ('Código bancário', false, 3),
      ('Localização em tempo real', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é apresentado na seção de experiência?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Trabalhos e atividades profissionais', true, 1),
      ('Senhas de contas', false, 2),
      ('Dados completos do cartão', false, 3),
      ('Chamadas recebidas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como completar o perfil de forma confiável?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Preencher seções relevantes com dados verdadeiros', true, 1),
      ('Deixar tudo vazio', false, 2),
      ('Usar a senha como título', false, 3),
      ('Adicionar dados bancários', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que indica a configuração de disponibilidade para oportunidades?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Interesse em conversar sobre vagas', true, 1),
      ('Garantia de emprego', false, 2),
      ('Senha pública', false, 3),
      ('Acesso livre à conta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que incluir num pedido de conexão profissional?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Uma breve apresentação e o motivo do contato', true, 1),
      ('Senha de e-mail', false, 2),
      ('Pedido de transferência', false, 3),
      ('Código de acesso', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma vaga cobra para liberar entrevista. Qual é a atitude adequada?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não pagar e verificar a empresa', true, 1),
      ('Pagar sem pesquisar', false, 2),
      ('Enviar os dados do cartão', false, 3),
      ('Compartilhar seu código', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um recrutador envia um formulário que pede sua senha. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não enviar senha e confirmar o processo com a empresa', true, 1),
      ('Preencher imediatamente', false, 2),
      ('Enviar o código de verificação', false, 3),
      ('Publicar os documentos no perfil', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que aumenta a confiança no perfil?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Informações profissionais verdadeiras e atualizadas', true, 1),
      ('Qualificações inventadas', false, 2),
      ('Senha de outra pessoa', false, 3),
      ('Aceitar todo pedido sem conferir', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você quer se candidatar a uma vaga. Qual passo ajuda a evitar fraude?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir a vaga e a empresa em canais oficiais', true, 1),
      ('Enviar documentos a qualquer perfil', false, 2),
      ('Pagar uma taxa por mensagem', false, 3),
      ('Compartilhar a senha da conta', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: Excel e Planilhas (prova:excel) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:excel',
  'Prova: Excel e Planilhas',
  'prova',
  'Prova final do módulo Excel e Planilhas.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'excel'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:excel';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que é uma célula?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Interseção entre linha e coluna', true, 1),
      ('Um site', false, 2),
      ('Um ícone de bateria', false, 3),
      ('Uma senha', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como as linhas são identificadas numa planilha?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Por números', true, 1),
      ('Por senhas', false, 2),
      ('Por fotos', false, 3),
      ('Por sons', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual símbolo normalmente inicia uma fórmula?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('=', true, 1),
      ('?', false, 2),
      ('#', false, 3),
      ('&', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve SOMA?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Adicionar valores', true, 1),
      ('Apagar linhas', false, 2),
      ('Abrir um navegador', false, 3),
      ('Enviar mensagens', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual é a referência da coluna A, linha 1?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A1', true, 1),
      ('1A', false, 2),
      ('A-1', false, 3),
      ('AA', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que indica A1:A5 numa fórmula?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O intervalo entre as células A1 e A5', true, 1),
      ('Uma senha', false, 2),
      ('Uma página de internet', false, 3),
      ('Um arquivo de imagem', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como somar os valores de B2 até B8?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('=SOMA(B2:B8)', true, 1),
      ('=APAGAR(B2:B8)', false, 2),
      ('SOMA B2-B8', false, 3),
      ('=B2:B8', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma fórmula apresenta resultado inesperado. O que conferir?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('As referências às células', true, 1),
      ('A cor do aparelho', false, 2),
      ('A senha do e-mail', false, 3),
      ('O histórico de chamadas', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como organizar dados de um orçamento?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar colunas separadas para descrição, categoria, valor e data', true, 1),
      ('Misturar todos os dados numa célula', false, 2),
      ('Apagar os títulos', false, 3),
      ('Escrever valores sem contexto', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você digitou um valor na célula errada. O que fazer antes de copiar a fórmula?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Corrigir o dado e conferir as referências', true, 1),
      ('Copiar a fórmula sem verificar', false, 2),
      ('Apagar a planilha inteira', false, 3),
      ('Mudar a senha do computador', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: Governo Digital (prova:governo) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:governo',
  'Prova: Governo Digital',
  'prova',
  'Prova final do módulo Governo Digital.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'governo'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:governo';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual endereço identifica o portal de serviços do governo?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('gov.br', true, 1),
      ('um link encurtado desconhecido', false, 2),
      ('um site de sorteio', false, 3),
      ('qualquer rede social', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve a conta Gov.br?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Acessar serviços públicos digitais', true, 1),
      ('Editar fotos', false, 2),
      ('Fazer chamada de vídeo', false, 3),
      ('Criar senha de Wi-Fi', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual dado deve permanecer secreto?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('A senha da conta', true, 1),
      ('O nome do serviço', false, 2),
      ('O endereço do portal', false, 3),
      ('Uma dúvida geral', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como consultar um serviço do INSS com mais segurança?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar o app ou portal oficial', true, 1),
      ('Clicar em link de desconhecido', false, 2),
      ('Enviar a senha por mensagem', false, 3),
      ('Pagar alguém por um código', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma pessoa pede seu código de acesso por telefone. Como agir?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não informar e conferir o canal', true, 1),
      ('Ditar o código', false, 2),
      ('Publicar o código', false, 3),
      ('Enviar o documento a um desconhecido', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Quais informações o material cita como acessíveis por serviços digitais?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Consultas de INSS e FGTS', true, 1),
      ('Carga da bateria', false, 2),
      ('Fotos da câmera', false, 3),
      ('Lista de Wi-Fi de terceiros', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Um link ameaça suspender seu benefício e cobra uma taxa. O que fazer?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Conferir diretamente no portal oficial', true, 1),
      ('Pagar sem verificar', false, 2),
      ('Enviar senha e código', false, 3),
      ('Repassar o link', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Alguém pede sua conta Gov.br para resolver uma questão. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não compartilhar senha ou códigos', true, 1),
      ('Enviar a senha', false, 2),
      ('Publicar o código', false, 3),
      ('Deixar a sessão aberta', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você usou um computador público para consultar um serviço. Ao terminar, deve...', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Sair da conta e não salvar a senha', true, 1),
      ('Deixar a sessão aberta', false, 2),
      ('Salvar a senha', false, 3),
      ('Enviar o código ao próximo usuário', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma página de serviço público parece estranha e solicita pagamento fora do portal. Qual é a melhor atitude?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Fechar e confirmar o procedimento no canal oficial', true, 1),
      ('Informar dados para continuar', false, 2),
      ('Enviar uma foto do cartão', false, 3),
      ('Compartilhar o código recebido', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

-- Prova: Banco Digital e PIX (prova:banco) · 10 questões
INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id)
SELECT
  'prova:banco',
  'Prova: Banco Digital e PIX',
  'prova',
  'Prova final do módulo Banco Digital e PIX.',
  m.id,
  NULL
FROM modulo m
WHERE m.slug = 'banco'
ON CONFLICT (slug) DO NOTHING;

DO $$
DECLARE
  v_avaliacao UUID;
  v_pergunta UUID;
BEGIN
  SELECT id INTO v_avaliacao FROM avaliacao WHERE slug = 'prova:banco';

  IF v_avaliacao IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = v_avaliacao)
  THEN
    -- Questão 1
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Para que serve o Pix?', 1)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Enviar e receber pagamentos', true, 1),
      ('Criar e-mail', false, 2),
      ('Editar planilhas', false, 3),
      ('Aumentar a memória', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 2
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que conferir antes de autorizar um Pix?', 2)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Destinatário e valor', true, 1),
      ('Cor do aplicativo', false, 2),
      ('Volume do telefone', false, 3),
      ('Papel de parede', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 3
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O que nunca compartilhar para receber um Pix?', 3)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Senha bancária', true, 1),
      ('Chave Pix', false, 2),
      ('Nome do banco', false, 3),
      ('Nome do pagador', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 4
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Qual item pode ser cadastrado como chave Pix?', 4)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('E-mail', true, 1),
      ('Senha do banco', false, 2),
      ('Código de autenticação', false, 3),
      ('Código de segurança do cartão', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 5
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Alguém envia um comprovante, mas você não vê o valor na conta. O que conferir?', 5)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O extrato no aplicativo do banco', true, 1),
      ('Somente a captura de tela', false, 2),
      ('Sua senha por mensagem', false, 3),
      ('Outro Pix de devolução', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 6
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Como devolver um Pix recebido por engano?', 6)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Usar a devolução vinculada à transação no app do banco', true, 1),
      ('Enviar um novo Pix para uma chave indicada', false, 2),
      ('Passar código de segurança', false, 3),
      ('Ignorar a movimentação', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 7
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'O banco mostra dados antes de confirmar um pagamento por QR Code. O que revisar?', 7)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Beneficiário e valor', true, 1),
      ('A cor do código', false, 2),
      ('A mensagem do remetente', false, 3),
      ('A carga da bateria', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 8
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma ligação pede que você transfira seu dinheiro para uma conta segura. O que fazer?', 8)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não transferir e ligar ao banco pelo canal oficial', true, 1),
      ('Transferir imediatamente', false, 2),
      ('Informar senha e código', false, 3),
      ('Abrir qualquer link enviado', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 9
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Você enviou um Pix para a pessoa errada. Qual é o primeiro canal de ajuda?', 9)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('O banco pelo app ou contato oficial', true, 1),
      ('Um desconhecido em rede social', false, 2),
      ('Um link recebido por SMS', false, 3),
      ('O grupo de mensagens', false, 4)
    ) AS v (texto, correta, ordem);

    -- Questão 10
    INSERT INTO pergunta (avaliacao_id, enunciado, ordem)
    VALUES (v_avaliacao, 'Uma pessoa afirma ter devolvido um Pix e pede que você informe um código. Como agir?', 10)
    RETURNING id INTO v_pergunta;

    INSERT INTO alternativa (pergunta_id, texto, correta, ordem)
    SELECT v_pergunta, v.texto, v.correta, v.ordem
    FROM (VALUES
      ('Não informar códigos e conferir a conta diretamente', true, 1),
      ('Enviar o código', false, 2),
      ('Compartilhar a senha', false, 3),
      ('Fazer uma nova transferência', false, 4)
    ) AS v (texto, correta, ordem);
  END IF;
END $$;

COMMIT;