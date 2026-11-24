-- ============================================================
-- BANCO DE DADOS CONECTA+
-- PostgreSQL
-- Baseado no MER e no Dicionário de Dados fornecidos
-- ============================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ============================================================
-- 1. ADMIN
-- ============================================================
CREATE TABLE admin (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    senha_hash VARCHAR(255) NOT NULL,
    cargo VARCHAR(100),
    permissao VARCHAR(20) NOT NULL DEFAULT 'editor'
        CHECK (permissao IN ('superadmin', 'editor', 'suporte')),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT NOW(),
    ultimo_acesso TIMESTAMP
);

-- ============================================================
-- 2. USUARIO
-- ============================================================
CREATE TABLE usuario (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(150) NOT NULL,
    -- Email e senha são opcionais para permitir acesso anônimo por QR Code.
    email VARCHAR(150) UNIQUE,
    senha_hash VARCHAR(255),
    telefone VARCHAR(20),
    sessao_anonima UUID UNIQUE DEFAULT gen_random_uuid(),
    preferencia_tema VARCHAR(10) NOT NULL DEFAULT 'claro',
    preferencia_nome VARCHAR(12) NOT NULL DEFAULT 'completo',
    data_nascimento DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'ativo'
        CHECK (status IN ('ativo', 'inativo', 'bloqueado')),
    criado_em TIMESTAMP NOT NULL DEFAULT NOW(),
    atualizado_em TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT ck_usuario_email_senha_em_conjunto
        CHECK (
            (email IS NULL AND senha_hash IS NULL)
            OR
            (email IS NOT NULL AND senha_hash IS NOT NULL)
        ),
    CONSTRAINT ck_usuario_preferencia_tema
        CHECK (preferencia_tema IN ('claro', 'escuro')),
    CONSTRAINT ck_usuario_preferencia_nome
        CHECK (preferencia_nome IN ('completo', 'inicial'))
);

-- ============================================================
-- 3. MODULO
-- ============================================================
CREATE TABLE modulo (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    titulo VARCHAR(150) NOT NULL,
    descricao TEXT,
    categoria VARCHAR(50) NOT NULL
        CHECK (categoria IN ('aparelho', 'comunicacao', 'seguranca')),
    icone VARCHAR(10),
    ordem INT NOT NULL DEFAULT 0,
    destaque BOOLEAN NOT NULL DEFAULT FALSE,
    admin_id UUID,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT NOW(),
    atualizado_em TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_modulo_admin
        FOREIGN KEY (admin_id)
        REFERENCES admin(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- ============================================================
-- 4. SUBMODULO
-- ============================================================
CREATE TABLE submodulo (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    modulo_id UUID NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    url_video VARCHAR(255),
    credito_video VARCHAR(150),
    url_pdf VARCHAR(255),
    ordem INT NOT NULL DEFAULT 0,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT NOW(),

    -- Necessário para que progresso valide o par (submodulo_id, modulo_id).
    CONSTRAINT uq_submodulo_id_modulo UNIQUE (id, modulo_id),

    CONSTRAINT fk_submodulo_modulo
        FOREIGN KEY (modulo_id)
        REFERENCES modulo(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- 5. PROGRESSO
-- ============================================================
CREATE TABLE progresso (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID,
    sessao_anonima UUID,
    modulo_id UUID NOT NULL,
    submodulo_id UUID,
    status VARCHAR(20) NOT NULL DEFAULT 'nao_iniciado'
        CHECK (status IN ('nao_iniciado', 'em_andamento', 'concluido')),
    percentual_concluido DECIMAL(5,2) NOT NULL DEFAULT 0
        CHECK (percentual_concluido >= 0 AND percentual_concluido <= 100),
    iniciado_em TIMESTAMP,
    concluido_em TIMESTAMP,
    atualizado_em TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT ck_progresso_usuario_ou_sessao
        CHECK (
            (usuario_id IS NOT NULL AND sessao_anonima IS NULL)
            OR
            (usuario_id IS NULL AND sessao_anonima IS NOT NULL)
        ),

    CONSTRAINT fk_progresso_usuario
        FOREIGN KEY (usuario_id)
        REFERENCES usuario(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_progresso_sessao_anonima
        FOREIGN KEY (sessao_anonima)
        REFERENCES usuario(sessao_anonima)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_progresso_modulo
        FOREIGN KEY (modulo_id)
        REFERENCES modulo(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    -- Garante que o submódulo informado pertence ao módulo informado.
    CONSTRAINT fk_progresso_submodulo_modulo
        FOREIGN KEY (submodulo_id, modulo_id)
        REFERENCES submodulo(id, modulo_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Impede progresso duplicado no nível do módulo.
CREATE UNIQUE INDEX uq_progresso_usuario_modulo_sem_submodulo
    ON progresso (usuario_id, modulo_id)
    WHERE usuario_id IS NOT NULL AND submodulo_id IS NULL;

CREATE UNIQUE INDEX uq_progresso_sessao_modulo_sem_submodulo
    ON progresso (sessao_anonima, modulo_id)
    WHERE sessao_anonima IS NOT NULL AND submodulo_id IS NULL;

-- Impede progresso duplicado por submódulo para usuários e sessões anônimas.
CREATE UNIQUE INDEX uq_progresso_usuario_submodulo
    ON progresso (usuario_id, submodulo_id)
    WHERE usuario_id IS NOT NULL AND submodulo_id IS NOT NULL;

CREATE UNIQUE INDEX uq_progresso_sessao_submodulo
    ON progresso (sessao_anonima, submodulo_id)
    WHERE sessao_anonima IS NOT NULL AND submodulo_id IS NOT NULL;

-- ============================================================
-- 6. AVALIACOES (QUIZZES E PROVAS)
-- ============================================================
CREATE TABLE avaliacao (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(180) NOT NULL,
    tipo VARCHAR(20) NOT NULL CHECK (tipo IN ('quiz', 'prova')),
    descricao TEXT,
    modulo_id UUID NOT NULL,
    submodulo_id UUID,
    nota_minima DECIMAL(5,2) NOT NULL DEFAULT 70.00 CHECK (nota_minima BETWEEN 0 AND 100),
    limite_tentativas INT CHECK (limite_tentativas IS NULL OR limite_tentativas > 0),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT NOW(),
    atualizado_em TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_avaliacao_modulo FOREIGN KEY (modulo_id)
        REFERENCES modulo(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_avaliacao_submodulo_modulo FOREIGN KEY (submodulo_id, modulo_id)
        REFERENCES submodulo(id, modulo_id) ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE INDEX idx_avaliacao_modulo ON avaliacao(modulo_id);
CREATE INDEX idx_avaliacao_submodulo ON avaliacao(submodulo_id);

CREATE TABLE pergunta (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    avaliacao_id UUID NOT NULL REFERENCES avaliacao(id) ON DELETE CASCADE ON UPDATE CASCADE,
    enunciado TEXT NOT NULL,
    tipo VARCHAR(25) NOT NULL DEFAULT 'multipla_escolha'
        CHECK (tipo IN ('multipla_escolha', 'multipla_selecao', 'verdadeiro_falso', 'discursiva')),
    pontos DECIMAL(7,2) NOT NULL DEFAULT 1.00 CHECK (pontos > 0),
    ordem INT NOT NULL DEFAULT 0,
    obrigatoria BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_pergunta_ordem UNIQUE (avaliacao_id, ordem)
);
CREATE INDEX idx_pergunta_avaliacao ON pergunta(avaliacao_id);

CREATE TABLE alternativa (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    pergunta_id UUID NOT NULL REFERENCES pergunta(id) ON DELETE CASCADE ON UPDATE CASCADE,
    texto TEXT NOT NULL,
    correta BOOLEAN NOT NULL DEFAULT FALSE,
    ordem INT NOT NULL DEFAULT 0,
    CONSTRAINT uq_alternativa_ordem UNIQUE (pergunta_id, ordem)
);
CREATE INDEX idx_alternativa_pergunta ON alternativa(pergunta_id);

CREATE TABLE tentativa_avaliacao (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    avaliacao_id UUID NOT NULL REFERENCES avaliacao(id) ON DELETE CASCADE ON UPDATE CASCADE,
    usuario_id UUID REFERENCES usuario(id) ON DELETE CASCADE ON UPDATE CASCADE,
    sessao_anonima UUID REFERENCES usuario(sessao_anonima) ON DELETE CASCADE ON UPDATE CASCADE,
    concluida BOOLEAN NOT NULL DEFAULT FALSE,
    iniciada_em TIMESTAMP NOT NULL DEFAULT NOW(),
    concluida_em TIMESTAMP,
    nota DECIMAL(7,2) CHECK (nota IS NULL OR nota >= 0),
    aprovada BOOLEAN,
    numero_tentativa INT NOT NULL CHECK (numero_tentativa > 0),
    CONSTRAINT ck_tentativa_usuario_ou_sessao CHECK (
        (usuario_id IS NOT NULL AND sessao_anonima IS NULL) OR
        (usuario_id IS NULL AND sessao_anonima IS NOT NULL)
    ),
    CONSTRAINT ck_tentativa_conclusao_data CHECK (
        (concluida = FALSE AND concluida_em IS NULL) OR
        (concluida = TRUE AND concluida_em IS NOT NULL)
    ),
    CONSTRAINT uq_tentativa_numero_usuario UNIQUE (avaliacao_id, usuario_id, numero_tentativa),
    CONSTRAINT uq_tentativa_numero_sessao UNIQUE (avaliacao_id, sessao_anonima, numero_tentativa)
);
CREATE INDEX idx_tentativa_avaliacao ON tentativa_avaliacao(avaliacao_id);
CREATE INDEX idx_tentativa_usuario ON tentativa_avaliacao(usuario_id);
CREATE INDEX idx_tentativa_sessao ON tentativa_avaliacao(sessao_anonima);

CREATE TABLE resposta_usuario (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    tentativa_id UUID NOT NULL REFERENCES tentativa_avaliacao(id) ON DELETE CASCADE ON UPDATE CASCADE,
    pergunta_id UUID NOT NULL REFERENCES pergunta(id) ON DELETE CASCADE ON UPDATE CASCADE,
    alternativa_id UUID REFERENCES alternativa(id) ON DELETE SET NULL ON UPDATE CASCADE,
    resposta_texto TEXT,
    correta BOOLEAN,
    pontos_obtidos DECIMAL(7,2) NOT NULL DEFAULT 0 CHECK (pontos_obtidos >= 0),
    respondida_em TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_resposta_tentativa_pergunta UNIQUE (tentativa_id, pergunta_id)
);
CREATE INDEX idx_resposta_tentativa ON resposta_usuario(tentativa_id);
CREATE INDEX idx_resposta_pergunta ON resposta_usuario(pergunta_id);

CREATE TABLE resposta_alternativa (
    resposta_id UUID NOT NULL REFERENCES resposta_usuario(id) ON DELETE CASCADE ON UPDATE CASCADE,
    alternativa_id UUID NOT NULL REFERENCES alternativa(id) ON DELETE CASCADE ON UPDATE CASCADE,
    PRIMARY KEY (resposta_id, alternativa_id)
);
CREATE INDEX idx_resposta_alternativa_alternativa ON resposta_alternativa(alternativa_id);

-- ============================================================
-- 7. CONTATO
-- ============================================================
CREATE TABLE contato (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL,
    assunto VARCHAR(150),
    mensagem TEXT NOT NULL,
    tipo VARCHAR(20) NOT NULL DEFAULT 'suporte'
        CONSTRAINT ck_contato_tipo CHECK (tipo IN ('suporte', 'erro')),
    status VARCHAR(20) NOT NULL DEFAULT 'pendente'
        CHECK (status IN ('pendente', 'em_analise', 'respondido')),
    admin_id UUID,
    resposta TEXT,
    criado_em TIMESTAMP NOT NULL DEFAULT NOW(),
    respondido_em TIMESTAMP,

    CONSTRAINT fk_contato_usuario
        FOREIGN KEY (usuario_id)
        REFERENCES usuario(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CONSTRAINT fk_contato_admin
        FOREIGN KEY (admin_id)
        REFERENCES admin(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- ============================================================
-- 8. CERTIFICADO
-- ============================================================
CREATE TABLE certificado (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL,
    modulo_id UUID NOT NULL,
    codigo_validacao VARCHAR(50) UNIQUE NOT NULL,
    url_arquivo VARCHAR(255),
    emitido_em TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_certificado_usuario
        FOREIGN KEY (usuario_id)
        REFERENCES usuario(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_certificado_modulo
        FOREIGN KEY (modulo_id)
        REFERENCES modulo(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- ÍNDICES PARA AS PRINCIPAIS CHAVES ESTRANGEIRAS
-- ============================================================

CREATE INDEX idx_modulo_admin
    ON modulo(admin_id);

CREATE INDEX idx_submodulo_modulo
    ON submodulo(modulo_id);

CREATE INDEX idx_progresso_usuario
    ON progresso(usuario_id);

CREATE INDEX idx_progresso_sessao_anonima
    ON progresso(sessao_anonima);

CREATE INDEX idx_progresso_modulo
    ON progresso(modulo_id);

CREATE INDEX idx_progresso_submodulo
    ON progresso(submodulo_id);

CREATE INDEX idx_contato_usuario
    ON contato(usuario_id);

CREATE INDEX idx_contato_admin
    ON contato(admin_id);

CREATE INDEX idx_certificado_usuario
    ON certificado(usuario_id);

CREATE INDEX idx_certificado_modulo
    ON certificado(modulo_id);

-- ============================================================
-- DADOS INICIAIS OPCIONAIS
-- ============================================================

-- Exemplo de administrador:
-- INSERT INTO admin (nome, email, senha_hash, cargo, permissao)
-- VALUES ('Administrador', 'admin@conectamais.com', '$2b$...', 'Administrador', 'superadmin');

-- ============================================================
-- RELACIONAMENTOS IMPLEMENTADOS
-- ============================================================
-- ADMIN 1:N MODULO
-- ADMIN 1:N CONTATO
-- USUARIO 1:N PROGRESSO (ou sessão anônima)
-- USUARIO 1:N CERTIFICADO
-- USUARIO 1:N CONTATO
-- MODULO 1:N SUBMODULO
-- MODULO 1:N PROGRESSO
-- MODULO 1:N CERTIFICADO
-- SUBMODULO 1:N PROGRESSO
-- MODULO 1:N AVALIACAO
-- SUBMODULO 1:N AVALIACAO (opcional)
-- AVALIACAO 1:N PERGUNTA
-- PERGUNTA 1:N ALTERNATIVA
-- AVALIACAO 1:N TENTATIVA_AVALIACAO
-- USUARIO/SESSAO 1:N TENTATIVA_AVALIACAO
-- TENTATIVA_AVALIACAO 1:N RESPOSTA_USUARIO
-- RESPOSTA_USUARIO N:M ALTERNATIVA (via RESPOSTA_ALTERNATIVA)


-- ============================================================
-- TRIGGERS PARA ATUALIZAR AUTOMATICAMENTE atualizado_em
-- ============================================================
CREATE OR REPLACE FUNCTION atualizar_data_modificacao()
RETURNS TRIGGER AS $$
BEGIN
    NEW.atualizado_em = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_usuario_atualizado_em
BEFORE UPDATE ON usuario
FOR EACH ROW EXECUTE FUNCTION atualizar_data_modificacao();

CREATE TRIGGER trg_modulo_atualizado_em
BEFORE UPDATE ON modulo
FOR EACH ROW EXECUTE FUNCTION atualizar_data_modificacao();

CREATE TRIGGER trg_avaliacao_atualizado_em
BEFORE UPDATE ON avaliacao
FOR EACH ROW EXECUTE FUNCTION atualizar_data_modificacao();


-- ============================================================
-- CONECTA+ — PATCH DE CORREÇÕES (aplicar DEPOIS do schema original)
-- PostgreSQL 15+
-- ============================================================

-- 1. Um certificado por usuário+módulo
ALTER TABLE certificado
    ADD CONSTRAINT uq_certificado_usuario_modulo UNIQUE (usuario_id, modulo_id);

-- 2. E-mail: único sem diferenciar maiúsculas/minúsculas + formato mínimo
--    (usuario)
ALTER TABLE usuario DROP CONSTRAINT usuario_email_key;
CREATE UNIQUE INDEX uq_usuario_email_lower ON usuario (LOWER(email));
ALTER TABLE usuario
    ADD CONSTRAINT ck_usuario_email_formato
    CHECK (email IS NULL OR email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$');
--    (admin)
ALTER TABLE admin DROP CONSTRAINT admin_email_key;
CREATE UNIQUE INDEX uq_admin_email_lower ON admin (LOWER(email));
ALTER TABLE admin
    ADD CONSTRAINT ck_admin_email_formato
    CHECK (email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$');

-- 3. Progresso: coerência entre status, percentual e datas
ALTER TABLE progresso
    ADD CONSTRAINT ck_progresso_status_coerente CHECK (
        (status = 'nao_iniciado' AND percentual_concluido = 0   AND concluido_em IS NULL)
     OR (status = 'em_andamento' AND percentual_concluido < 100 AND concluido_em IS NULL)
     OR (status = 'concluido'    AND percentual_concluido = 100 AND concluido_em IS NOT NULL)
    );

CREATE TRIGGER trg_progresso_atualizado_em
BEFORE UPDATE ON progresso
FOR EACH ROW EXECUTE FUNCTION atualizar_data_modificacao();

-- 4. Contato: "respondido" exige resposta e data
ALTER TABLE contato
    ADD CONSTRAINT ck_contato_respondido_coerente CHECK (
        status <> 'respondido' OR (resposta IS NOT NULL AND respondido_em IS NOT NULL)
    );

-- 5. Integridade das respostas das avaliações
--    a) a pergunta pertence à avaliação da tentativa
--    b) a alternativa pertence à pergunta respondida
CREATE OR REPLACE FUNCTION valida_resposta_usuario() RETURNS TRIGGER AS $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM tentativa_avaliacao t
        JOIN pergunta p ON p.avaliacao_id = t.avaliacao_id
        WHERE t.id = NEW.tentativa_id AND p.id = NEW.pergunta_id
    ) THEN
        RAISE EXCEPTION 'A pergunta % não pertence à avaliação da tentativa %',
            NEW.pergunta_id, NEW.tentativa_id
            USING ERRCODE = 'integrity_constraint_violation';
    END IF;

    IF NEW.alternativa_id IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM alternativa a
        WHERE a.id = NEW.alternativa_id AND a.pergunta_id = NEW.pergunta_id
    ) THEN
        RAISE EXCEPTION 'A alternativa % não pertence à pergunta %',
            NEW.alternativa_id, NEW.pergunta_id
            USING ERRCODE = 'integrity_constraint_violation';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_resposta_usuario_valida
BEFORE INSERT OR UPDATE OF tentativa_id, pergunta_id, alternativa_id ON resposta_usuario
FOR EACH ROW EXECUTE FUNCTION valida_resposta_usuario();

CREATE OR REPLACE FUNCTION valida_resposta_alternativa() RETURNS TRIGGER AS $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM resposta_usuario r
        JOIN alternativa a ON a.pergunta_id = r.pergunta_id
        WHERE r.id = NEW.resposta_id AND a.id = NEW.alternativa_id
    ) THEN
        RAISE EXCEPTION 'A alternativa % não pertence à pergunta da resposta %',
            NEW.alternativa_id, NEW.resposta_id
            USING ERRCODE = 'integrity_constraint_violation';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_resposta_alternativa_valida
BEFORE INSERT OR UPDATE ON resposta_alternativa
FOR EACH ROW EXECUTE FUNCTION valida_resposta_alternativa();

-- 6. Limite de tentativas da avaliação
CREATE OR REPLACE FUNCTION valida_limite_tentativas() RETURNS TRIGGER AS $$
DECLARE
    v_limite INT;
BEGIN
    SELECT limite_tentativas INTO v_limite FROM avaliacao WHERE id = NEW.avaliacao_id;
    IF v_limite IS NOT NULL AND NEW.numero_tentativa > v_limite THEN
        RAISE EXCEPTION 'Limite de % tentativas excedido (tentativa %)',
            v_limite, NEW.numero_tentativa
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_tentativa_limite
BEFORE INSERT OR UPDATE OF numero_tentativa, avaliacao_id ON tentativa_avaliacao
FOR EACH ROW EXECUTE FUNCTION valida_limite_tentativas();


-- ============================================================
-- CONECTA+ — PATCH 2 (aplicar DEPOIS do schema original e do patch 1)
-- PostgreSQL 15+
-- ============================================================

-- 1. TIMESTAMP -> TIMESTAMPTZ em todas as colunas de data/hora.
--    Evita ambiguidade de fuso (usuários no Brasil, servidor possivelmente em UTC).
--    Valores já gravados são interpretados no fuso da sessão atual.
DO $$
DECLARE r RECORD;
BEGIN
    FOR r IN
        SELECT table_name, column_name
        FROM information_schema.columns
        WHERE table_schema = 'public'
          AND data_type = 'timestamp without time zone'
    LOOP
        EXECUTE format(
            'ALTER TABLE %I ALTER COLUMN %I TYPE TIMESTAMPTZ USING %I AT TIME ZONE current_setting(''TimeZone'')',
            r.table_name, r.column_name, r.column_name);
    END LOOP;
END $$;

-- 2. Usuário sem e-mail (anônimo) precisa ter sessão
ALTER TABLE usuario
    ADD CONSTRAINT ck_usuario_identificavel
    CHECK (email IS NOT NULL OR sessao_anonima IS NOT NULL);

-- 3. Nota é percentual (mesma escala de nota_minima) e "aprovada" só existe se concluída
ALTER TABLE tentativa_avaliacao
    ADD CONSTRAINT ck_tentativa_nota_percentual CHECK (nota IS NULL OR nota <= 100),
    ADD CONSTRAINT ck_tentativa_aprovada_concluida CHECK (aprovada IS NULL OR concluida);

-- 4. Limite de tentativas: valida só na criação (não bloqueia migração de sessão -> conta)
DROP TRIGGER trg_tentativa_limite ON tentativa_avaliacao;
CREATE TRIGGER trg_tentativa_limite
BEFORE INSERT ON tentativa_avaliacao
FOR EACH ROW EXECUTE FUNCTION valida_limite_tentativas();

-- 5. Respostas: regras por tipo de pergunta e pontuação máxima
CREATE OR REPLACE FUNCTION valida_resposta_usuario() RETURNS TRIGGER AS $$
DECLARE
    v_tipo   VARCHAR(25);
    v_pontos DECIMAL(7,2);
BEGIN
    -- a) a pergunta pertence à avaliação da tentativa
    IF NOT EXISTS (
        SELECT 1
        FROM tentativa_avaliacao t
        JOIN pergunta p ON p.avaliacao_id = t.avaliacao_id
        WHERE t.id = NEW.tentativa_id AND p.id = NEW.pergunta_id
    ) THEN
        RAISE EXCEPTION 'A pergunta % não pertence à avaliação da tentativa %',
            NEW.pergunta_id, NEW.tentativa_id
            USING ERRCODE = 'integrity_constraint_violation';
    END IF;

    SELECT tipo, pontos INTO v_tipo, v_pontos FROM pergunta WHERE id = NEW.pergunta_id;

    -- b) a alternativa pertence à pergunta e o tipo admite alternativa única
    IF NEW.alternativa_id IS NOT NULL THEN
        IF NOT EXISTS (
            SELECT 1 FROM alternativa a
            WHERE a.id = NEW.alternativa_id AND a.pergunta_id = NEW.pergunta_id
        ) THEN
            RAISE EXCEPTION 'A alternativa % não pertence à pergunta %',
                NEW.alternativa_id, NEW.pergunta_id
                USING ERRCODE = 'integrity_constraint_violation';
        END IF;
        IF v_tipo NOT IN ('multipla_escolha', 'verdadeiro_falso') THEN
            RAISE EXCEPTION 'Perguntas do tipo % não usam alternativa_id', v_tipo
                USING ERRCODE = 'check_violation';
        END IF;
    END IF;

    -- c) pontuação não pode passar do valor da pergunta
    IF NEW.pontos_obtidos > v_pontos THEN
        RAISE EXCEPTION 'pontos_obtidos (%) maior que os pontos da pergunta (%)',
            NEW.pontos_obtidos, v_pontos
            USING ERRCODE = 'check_violation';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER trg_resposta_usuario_valida ON resposta_usuario;
CREATE TRIGGER trg_resposta_usuario_valida
BEFORE INSERT OR UPDATE OF tentativa_id, pergunta_id, alternativa_id, pontos_obtidos ON resposta_usuario
FOR EACH ROW EXECUTE FUNCTION valida_resposta_usuario();

CREATE OR REPLACE FUNCTION valida_resposta_alternativa() RETURNS TRIGGER AS $$
DECLARE
    v_tipo VARCHAR(25);
BEGIN
    SELECT p.tipo INTO v_tipo
    FROM resposta_usuario r
    JOIN alternativa a ON a.pergunta_id = r.pergunta_id
    JOIN pergunta p ON p.id = r.pergunta_id
    WHERE r.id = NEW.resposta_id AND a.id = NEW.alternativa_id;

    IF v_tipo IS NULL THEN
        RAISE EXCEPTION 'A alternativa % não pertence à pergunta da resposta %',
            NEW.alternativa_id, NEW.resposta_id
            USING ERRCODE = 'integrity_constraint_violation';
    END IF;
    IF v_tipo <> 'multipla_selecao' THEN
        RAISE EXCEPTION 'resposta_alternativa só vale para multipla_selecao (pergunta é %)', v_tipo
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 6. Usuário cadastrado usa usuario_id, nunca sessão anônima
--    (evita progresso/tentativas duplicados para a mesma pessoa)
CREATE OR REPLACE FUNCTION bloqueia_sessao_de_conta() RETURNS TRIGGER AS $$
BEGIN
    IF NEW.sessao_anonima IS NOT NULL AND EXISTS (
        SELECT 1 FROM usuario u
        WHERE u.sessao_anonima = NEW.sessao_anonima AND u.email IS NOT NULL
    ) THEN
        RAISE EXCEPTION 'Sessão % pertence a usuário cadastrado: use usuario_id', NEW.sessao_anonima
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_progresso_sessao_conta
BEFORE INSERT OR UPDATE OF sessao_anonima ON progresso
FOR EACH ROW EXECUTE FUNCTION bloqueia_sessao_de_conta();

CREATE TRIGGER trg_tentativa_sessao_conta
BEFORE INSERT OR UPDATE OF sessao_anonima ON tentativa_avaliacao
FOR EACH ROW EXECUTE FUNCTION bloqueia_sessao_de_conta();

-- 7. Conversão anônimo -> conta: move progresso e tentativas da sessão para o usuario_id.
--    Chamar depois de preencher email/senha_hash.
--    Em conflito de progresso, vale o mais avançado; tentativas são renumeradas.
CREATE OR REPLACE FUNCTION migrar_sessao_para_conta(p_usuario_id UUID) RETURNS VOID AS $$
DECLARE
    v_sessao UUID;
BEGIN
    SELECT sessao_anonima INTO v_sessao
    FROM usuario
    WHERE id = p_usuario_id AND email IS NOT NULL;

    IF v_sessao IS NULL THEN
        RETURN;
    END IF;

    -- progresso da sessão que já está igual ou atrás do da conta: descarta
    DELETE FROM progresso s
    USING progresso u
    WHERE s.sessao_anonima = v_sessao
      AND u.usuario_id = p_usuario_id
      AND u.modulo_id = s.modulo_id
      AND u.submodulo_id IS NOT DISTINCT FROM s.submodulo_id
      AND u.percentual_concluido >= s.percentual_concluido;

    -- o que sobrou em conflito é da sessão mais avançado: descarta o da conta
    DELETE FROM progresso u
    USING progresso s
    WHERE u.usuario_id = p_usuario_id
      AND s.sessao_anonima = v_sessao
      AND u.modulo_id = s.modulo_id
      AND u.submodulo_id IS NOT DISTINCT FROM s.submodulo_id;

    UPDATE progresso
       SET usuario_id = p_usuario_id, sessao_anonima = NULL
     WHERE sessao_anonima = v_sessao;

    WITH mov AS (
        SELECT id, avaliacao_id,
               ROW_NUMBER() OVER (PARTITION BY avaliacao_id ORDER BY iniciada_em, numero_tentativa) AS rn
        FROM tentativa_avaliacao
        WHERE sessao_anonima = v_sessao
    )
    UPDATE tentativa_avaliacao t
       SET usuario_id = p_usuario_id,
           sessao_anonima = NULL,
           numero_tentativa = COALESCE((
               SELECT MAX(x.numero_tentativa)
               FROM tentativa_avaliacao x
               WHERE x.usuario_id = p_usuario_id AND x.avaliacao_id = t.avaliacao_id), 0) + mov.rn
      FROM mov
     WHERE t.id = mov.id;
END;
$$ LANGUAGE plpgsql;

-- 8. Índices de listagem usados pelo site e pelo painel admin
CREATE INDEX idx_modulo_listagem ON modulo (ativo, categoria, ordem);
CREATE INDEX idx_submodulo_listagem ON submodulo (modulo_id, ativo, ordem);
CREATE INDEX idx_contato_status ON contato (status, criado_em DESC);


-- ============================================================
-- CONECTA+ — PATCH 3 (aplicar DEPOIS do schema original, patch 1 e patch 2)
-- 1) Usuário é inativado, não excluído
-- 2) Certificado só é emitido se o módulo foi concluído
-- PostgreSQL 15+
-- ============================================================

-- ------------------------------------------------------------
-- 1. INATIVAÇÃO DE USUÁRIO
-- ------------------------------------------------------------

-- Certificados emitidos nunca somem por exclusão em cascata:
-- nem de usuário, nem de módulo (módulo deve ser desativado: modulo.ativo = FALSE).
ALTER TABLE certificado DROP CONSTRAINT fk_certificado_usuario;
ALTER TABLE certificado
    ADD CONSTRAINT fk_certificado_usuario
    FOREIGN KEY (usuario_id) REFERENCES usuario(id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE certificado DROP CONSTRAINT fk_certificado_modulo;
ALTER TABLE certificado
    ADD CONSTRAINT fk_certificado_modulo
    FOREIGN KEY (modulo_id) REFERENCES modulo(id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- Inativa o usuário (mantém todo o histórico).
CREATE OR REPLACE FUNCTION inativar_usuario(p_usuario_id UUID) RETURNS VOID AS $$
BEGIN
    UPDATE usuario SET status = 'inativo' WHERE id = p_usuario_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Usuário % não encontrado', p_usuario_id;
    END IF;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION reativar_usuario(p_usuario_id UUID) RETURNS VOID AS $$
BEGIN
    UPDATE usuario SET status = 'ativo' WHERE id = p_usuario_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Usuário % não encontrado', p_usuario_id;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Usuário cadastrado (com e-mail) não pode ser excluído: use inativar_usuario().
-- Sessões anônimas (sem e-mail) podem ser limpas normalmente.
-- Exceção deliberada (ex.: pedido de exclusão de dados): na mesma transação,
--   SET LOCAL app.permitir_exclusao_usuario = 'on';
CREATE OR REPLACE FUNCTION protege_exclusao_usuario() RETURNS TRIGGER AS $$
BEGIN
    IF OLD.email IS NOT NULL
       AND COALESCE(current_setting('app.permitir_exclusao_usuario', TRUE), 'off') <> 'on' THEN
        RAISE EXCEPTION 'Usuário cadastrado não pode ser excluído: use inativar_usuario(%)', OLD.id
            USING ERRCODE = 'restrict_violation';
    END IF;
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_usuario_protege_exclusao
BEFORE DELETE ON usuario
FOR EACH ROW EXECUTE FUNCTION protege_exclusao_usuario();

-- Usuário inativo ou bloqueado não cria novo progresso nem novas tentativas.
CREATE OR REPLACE FUNCTION exige_usuario_ativo() RETURNS TRIGGER AS $$
DECLARE
    v_status VARCHAR(20);
BEGIN
    IF NEW.usuario_id IS NOT NULL THEN
        SELECT status INTO v_status FROM usuario WHERE id = NEW.usuario_id;
    ELSE
        SELECT status INTO v_status FROM usuario WHERE sessao_anonima = NEW.sessao_anonima;
    END IF;

    IF v_status IS DISTINCT FROM 'ativo' THEN
        RAISE EXCEPTION 'Usuário não está ativo (status: %)', COALESCE(v_status, 'inexistente')
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_progresso_usuario_ativo
BEFORE INSERT ON progresso
FOR EACH ROW EXECUTE FUNCTION exige_usuario_ativo();

CREATE TRIGGER trg_tentativa_usuario_ativo
BEFORE INSERT ON tentativa_avaliacao
FOR EACH ROW EXECUTE FUNCTION exige_usuario_ativo();

-- ------------------------------------------------------------
-- 2. CONFERÊNCIA DE CONCLUSÃO DO MÓDULO ANTES DO CERTIFICADO
-- ------------------------------------------------------------
-- Regra de "módulo concluído" para o usuário:
--   a) o módulo existe e está ativo;
--   b) todos os submódulos ativos têm progresso 'concluido'
--      (se o módulo não tem submódulos ativos, o progresso do próprio módulo
--       precisa estar 'concluido');
--   c) toda avaliação ativa do tipo 'prova' do módulo (do módulo ou de um
--      submódulo ativo) tem ao menos uma tentativa concluída e aprovada.
--   Quizzes são opcionais.

-- Lista o que ainda falta (vazia = módulo concluído). Serve para a tela do aluno.
CREATE OR REPLACE FUNCTION pendencias_conclusao_modulo(p_usuario_id UUID, p_modulo_id UUID)
RETURNS TABLE (tipo TEXT, item_id UUID, descricao TEXT)
LANGUAGE sql STABLE AS $$
    SELECT 'modulo'::TEXT, p_modulo_id, 'Módulo inexistente ou inativo'::TEXT
    WHERE NOT EXISTS (SELECT 1 FROM modulo WHERE id = p_modulo_id AND ativo)

    UNION ALL
    SELECT 'submodulo', s.id, 'Submódulo não concluído: ' || s.titulo
    FROM submodulo s
    WHERE s.modulo_id = p_modulo_id AND s.ativo
      AND NOT EXISTS (
          SELECT 1 FROM progresso p
          WHERE p.usuario_id = p_usuario_id AND p.submodulo_id = s.id AND p.status = 'concluido')

    UNION ALL
    SELECT 'modulo', m.id, 'Módulo não concluído: ' || m.titulo
    FROM modulo m
    WHERE m.id = p_modulo_id AND m.ativo
      AND NOT EXISTS (SELECT 1 FROM submodulo s WHERE s.modulo_id = m.id AND s.ativo)
      AND NOT EXISTS (
          SELECT 1 FROM progresso p
          WHERE p.usuario_id = p_usuario_id AND p.modulo_id = m.id
            AND p.submodulo_id IS NULL AND p.status = 'concluido')

    UNION ALL
    SELECT 'prova', a.id, 'Prova não aprovada: ' || a.nome
    FROM avaliacao a
    LEFT JOIN submodulo sa ON sa.id = a.submodulo_id
    WHERE a.modulo_id = p_modulo_id AND a.ativo AND a.tipo = 'prova'
      AND (a.submodulo_id IS NULL OR sa.ativo)
      AND NOT EXISTS (
          SELECT 1 FROM tentativa_avaliacao t
          WHERE t.avaliacao_id = a.id AND t.usuario_id = p_usuario_id
            AND t.concluida AND t.aprovada);
$$;

CREATE OR REPLACE FUNCTION modulo_concluido(p_usuario_id UUID, p_modulo_id UUID)
RETURNS BOOLEAN
LANGUAGE sql STABLE AS $$
    SELECT NOT EXISTS (SELECT 1 FROM pendencias_conclusao_modulo(p_usuario_id, p_modulo_id));
$$;

-- Trava no banco: nenhum certificado nasce sem conclusão, mesmo por INSERT direto.
CREATE OR REPLACE FUNCTION valida_emissao_certificado() RETURNS TRIGGER AS $$
DECLARE
    v_status    VARCHAR(20);
    v_email     VARCHAR(150);
    v_pendencia TEXT;
BEGIN
    SELECT status, email INTO v_status, v_email FROM usuario WHERE id = NEW.usuario_id;

    IF v_email IS NULL THEN
        RAISE EXCEPTION 'Certificado exige usuário cadastrado (com e-mail)'
            USING ERRCODE = 'check_violation';
    END IF;
    IF v_status <> 'ativo' THEN
        RAISE EXCEPTION 'Usuário não está ativo (status: %)', v_status
            USING ERRCODE = 'check_violation';
    END IF;

    SELECT string_agg(descricao, '; ') INTO v_pendencia
    FROM pendencias_conclusao_modulo(NEW.usuario_id, NEW.modulo_id);

    IF v_pendencia IS NOT NULL THEN
        RAISE EXCEPTION 'Módulo não concluído. Pendências: %', v_pendencia
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_certificado_valida
BEFORE INSERT OR UPDATE OF usuario_id, modulo_id ON certificado
FOR EACH ROW EXECUTE FUNCTION valida_emissao_certificado();

-- Código de validação gerado automaticamente (pode ser informado manualmente).
ALTER TABLE certificado
    ALTER COLUMN codigo_validacao
    SET DEFAULT 'CERT-' || UPPER(ENCODE(gen_random_bytes(6), 'hex'));

-- Emite o certificado (ou devolve o já emitido). Falha listando as pendências.
CREATE OR REPLACE FUNCTION emitir_certificado(p_usuario_id UUID, p_modulo_id UUID)
RETURNS UUID AS $$
DECLARE
    v_id UUID;
BEGIN
    SELECT id INTO v_id FROM certificado
    WHERE usuario_id = p_usuario_id AND modulo_id = p_modulo_id;

    IF v_id IS NOT NULL THEN
        RETURN v_id;
    END IF;

    INSERT INTO certificado (usuario_id, modulo_id)
    VALUES (p_usuario_id, p_modulo_id)
    RETURNING id INTO v_id;

    RETURN v_id;
END;
$$ LANGUAGE plpgsql;

-- ------------------------------------------------------------
-- 3. APOIO: "aprovada" vem da nota (um certificado depende disso)
-- ------------------------------------------------------------
-- Sempre derivada de nota >= nota_minima da avaliação; o cliente não consegue forjar.
CREATE OR REPLACE FUNCTION calcula_aprovacao() RETURNS TRIGGER AS $$
DECLARE
    v_minima DECIMAL(5,2);
BEGIN
    IF NEW.concluida AND NEW.nota IS NOT NULL THEN
        SELECT nota_minima INTO v_minima FROM avaliacao WHERE id = NEW.avaliacao_id;
        NEW.aprovada := NEW.nota >= v_minima;
    ELSIF NEW.concluida THEN
        NEW.aprovada := NULL;  -- concluída, mas ainda sem nota (ex.: discursiva pendente)
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_tentativa_aprovacao
BEFORE INSERT OR UPDATE OF concluida, nota, avaliacao_id ON tentativa_avaliacao
FOR EACH ROW EXECUTE FUNCTION calcula_aprovacao();

-- Fecha a tentativa: soma os pontos das respostas e grava nota (%) e conclusão.
CREATE OR REPLACE FUNCTION finalizar_tentativa(p_tentativa_id UUID) RETURNS DECIMAL AS $$
DECLARE
    v_avaliacao UUID;
    v_concluida BOOLEAN;
    v_total     DECIMAL(9,2);
    v_obtido    DECIMAL(9,2);
    v_nota      DECIMAL(7,2);
BEGIN
    SELECT avaliacao_id, concluida INTO v_avaliacao, v_concluida
    FROM tentativa_avaliacao WHERE id = p_tentativa_id FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Tentativa % não encontrada', p_tentativa_id;
    END IF;
    IF v_concluida THEN
        RAISE EXCEPTION 'Tentativa % já foi finalizada', p_tentativa_id;
    END IF;

    SELECT COALESCE(SUM(pontos), 0) INTO v_total FROM pergunta WHERE avaliacao_id = v_avaliacao;
    IF v_total = 0 THEN
        RAISE EXCEPTION 'Avaliação sem perguntas: não há nota para calcular';
    END IF;

    SELECT COALESCE(SUM(pontos_obtidos), 0) INTO v_obtido
    FROM resposta_usuario WHERE tentativa_id = p_tentativa_id;

    v_nota := ROUND(LEAST(v_obtido, v_total) / v_total * 100, 2);

    UPDATE tentativa_avaliacao
       SET concluida = TRUE, concluida_em = NOW(), nota = v_nota
     WHERE id = p_tentativa_id;

    RETURN v_nota;
END;
$$ LANGUAGE plpgsql;


-- ============================================================
-- CONECTA+ — PATCH 4 (rodada 3: auditoria)
-- Aplicar DEPOIS do schema original e dos patches 1, 2 e 3.
-- PostgreSQL 15+
-- ============================================================

-- ------------------------------------------------------------
-- 1. emitir_certificado seguro sob concorrência
--    (antes: chamadas simultâneas davam erro de chave duplicada)
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION emitir_certificado(p_usuario_id UUID, p_modulo_id UUID)
RETURNS UUID AS $$
DECLARE
    v_id UUID;
BEGIN
    INSERT INTO certificado (usuario_id, modulo_id)
    VALUES (p_usuario_id, p_modulo_id)
    ON CONFLICT (usuario_id, modulo_id) DO NOTHING
    RETURNING id INTO v_id;

    IF v_id IS NULL THEN
        SELECT id INTO v_id FROM certificado
        WHERE usuario_id = p_usuario_id AND modulo_id = p_modulo_id;
    END IF;

    RETURN v_id;
END;
$$ LANGUAGE plpgsql;

-- ------------------------------------------------------------
-- 2. Perguntas obrigatórias: finalizar_tentativa passa a exigir resposta
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION finalizar_tentativa(p_tentativa_id UUID) RETURNS DECIMAL AS $$
DECLARE
    v_avaliacao UUID;
    v_concluida BOOLEAN;
    v_total     DECIMAL(9,2);
    v_obtido    DECIMAL(9,2);
    v_nota      DECIMAL(7,2);
    v_faltam    INT;
BEGIN
    SELECT avaliacao_id, concluida INTO v_avaliacao, v_concluida
    FROM tentativa_avaliacao WHERE id = p_tentativa_id FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Tentativa % não encontrada', p_tentativa_id;
    END IF;
    IF v_concluida THEN
        RAISE EXCEPTION 'Tentativa % já foi finalizada', p_tentativa_id;
    END IF;

    SELECT COALESCE(SUM(pontos), 0) INTO v_total FROM pergunta WHERE avaliacao_id = v_avaliacao;
    IF v_total = 0 THEN
        RAISE EXCEPTION 'Avaliação sem perguntas: não há nota para calcular';
    END IF;

    SELECT COUNT(*) INTO v_faltam
    FROM pergunta p
    WHERE p.avaliacao_id = v_avaliacao AND p.obrigatoria
      AND NOT EXISTS (
          SELECT 1 FROM resposta_usuario r
          WHERE r.tentativa_id = p_tentativa_id AND r.pergunta_id = p.id);
    IF v_faltam > 0 THEN
        RAISE EXCEPTION '% pergunta(s) obrigatória(s) sem resposta', v_faltam
            USING ERRCODE = 'check_violation';
    END IF;

    SELECT COALESCE(SUM(pontos_obtidos), 0) INTO v_obtido
    FROM resposta_usuario WHERE tentativa_id = p_tentativa_id;

    v_nota := ROUND(LEAST(v_obtido, v_total) / v_total * 100, 2);

    UPDATE tentativa_avaliacao
       SET concluida = TRUE, concluida_em = NOW(), nota = v_nota
     WHERE id = p_tentativa_id;

    RETURN v_nota;
END;
$$ LANGUAGE plpgsql;

-- ------------------------------------------------------------
-- 3. Só uma tentativa em aberto por avaliação (usuário ou sessão)
-- ------------------------------------------------------------
CREATE UNIQUE INDEX uq_tentativa_aberta_usuario
    ON tentativa_avaliacao (avaliacao_id, usuario_id)
    WHERE NOT concluida AND usuario_id IS NOT NULL;

CREATE UNIQUE INDEX uq_tentativa_aberta_sessao
    ON tentativa_avaliacao (avaliacao_id, sessao_anonima)
    WHERE NOT concluida AND sessao_anonima IS NOT NULL;

-- A migração sessão -> conta passa a descartar tentativa aberta da sessão
-- quando a conta já tem uma aberta na mesma avaliação.
CREATE OR REPLACE FUNCTION migrar_sessao_para_conta(p_usuario_id UUID) RETURNS VOID AS $$
DECLARE
    v_sessao UUID;
BEGIN
    SELECT sessao_anonima INTO v_sessao
    FROM usuario
    WHERE id = p_usuario_id AND email IS NOT NULL;

    IF v_sessao IS NULL THEN
        RETURN;
    END IF;

    DELETE FROM progresso s
    USING progresso u
    WHERE s.sessao_anonima = v_sessao
      AND u.usuario_id = p_usuario_id
      AND u.modulo_id = s.modulo_id
      AND u.submodulo_id IS NOT DISTINCT FROM s.submodulo_id
      AND u.percentual_concluido >= s.percentual_concluido;

    DELETE FROM progresso u
    USING progresso s
    WHERE u.usuario_id = p_usuario_id
      AND s.sessao_anonima = v_sessao
      AND u.modulo_id = s.modulo_id
      AND u.submodulo_id IS NOT DISTINCT FROM s.submodulo_id;

    UPDATE progresso
       SET usuario_id = p_usuario_id, sessao_anonima = NULL
     WHERE sessao_anonima = v_sessao;

    -- tentativa aberta da sessão que colide com uma aberta da conta: abandona
    DELETE FROM tentativa_avaliacao s
    USING tentativa_avaliacao u
    WHERE s.sessao_anonima = v_sessao AND NOT s.concluida
      AND u.usuario_id = p_usuario_id AND NOT u.concluida
      AND u.avaliacao_id = s.avaliacao_id;

    WITH mov AS (
        SELECT id, avaliacao_id,
               ROW_NUMBER() OVER (PARTITION BY avaliacao_id ORDER BY iniciada_em, numero_tentativa) AS rn
        FROM tentativa_avaliacao
        WHERE sessao_anonima = v_sessao
    )
    UPDATE tentativa_avaliacao t
       SET usuario_id = p_usuario_id,
           sessao_anonima = NULL,
           numero_tentativa = COALESCE((
               SELECT MAX(x.numero_tentativa)
               FROM tentativa_avaliacao x
               WHERE x.usuario_id = p_usuario_id AND x.avaliacao_id = t.avaliacao_id), 0) + mov.rn
      FROM mov
     WHERE t.id = mov.id;
END;
$$ LANGUAGE plpgsql;

-- ------------------------------------------------------------
-- 4. Conteúdo com histórico de alunos é desativado, não excluído
--    (mesmo princípio do usuário). Exceção deliberada, na mesma transação:
--      SET LOCAL app.permitir_exclusao_conteudo = 'on';
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION protege_exclusao_conteudo() RETURNS TRIGGER AS $$
DECLARE
    v_em_uso BOOLEAN := FALSE;
BEGIN
    IF COALESCE(current_setting('app.permitir_exclusao_conteudo', TRUE), 'off') = 'on' THEN
        RETURN OLD;
    END IF;

    IF TG_TABLE_NAME = 'modulo' THEN
        v_em_uso := EXISTS (SELECT 1 FROM progresso WHERE modulo_id = OLD.id)
                 OR EXISTS (SELECT 1 FROM tentativa_avaliacao t
                            JOIN avaliacao a ON a.id = t.avaliacao_id
                            WHERE a.modulo_id = OLD.id);
    ELSIF TG_TABLE_NAME = 'submodulo' THEN
        v_em_uso := EXISTS (SELECT 1 FROM progresso WHERE submodulo_id = OLD.id)
                 OR EXISTS (SELECT 1 FROM tentativa_avaliacao t
                            JOIN avaliacao a ON a.id = t.avaliacao_id
                            WHERE a.submodulo_id = OLD.id);
    ELSIF TG_TABLE_NAME = 'avaliacao' THEN
        v_em_uso := EXISTS (SELECT 1 FROM tentativa_avaliacao WHERE avaliacao_id = OLD.id);
    END IF;

    IF v_em_uso THEN
        RAISE EXCEPTION '% % já tem histórico de alunos: desative (ativo = FALSE) em vez de excluir',
            TG_TABLE_NAME, OLD.id
            USING ERRCODE = 'restrict_violation';
    END IF;
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_modulo_protege_exclusao
BEFORE DELETE ON modulo FOR EACH ROW EXECUTE FUNCTION protege_exclusao_conteudo();
CREATE TRIGGER trg_submodulo_protege_exclusao
BEFORE DELETE ON submodulo FOR EACH ROW EXECUTE FUNCTION protege_exclusao_conteudo();
CREATE TRIGGER trg_avaliacao_protege_exclusao
BEFORE DELETE ON avaliacao FOR EACH ROW EXECUTE FUNCTION protege_exclusao_conteudo();

-- Conteúdo desativado não recebe novo progresso nem novas tentativas.
CREATE OR REPLACE FUNCTION exige_conteudo_ativo() RETURNS TRIGGER AS $$
BEGIN
    IF TG_TABLE_NAME = 'progresso' THEN
        IF NOT EXISTS (SELECT 1 FROM modulo WHERE id = NEW.modulo_id AND ativo) THEN
            RAISE EXCEPTION 'Módulo % está inativo', NEW.modulo_id USING ERRCODE = 'check_violation';
        END IF;
        IF NEW.submodulo_id IS NOT NULL
           AND NOT EXISTS (SELECT 1 FROM submodulo WHERE id = NEW.submodulo_id AND ativo) THEN
            RAISE EXCEPTION 'Submódulo % está inativo', NEW.submodulo_id USING ERRCODE = 'check_violation';
        END IF;
    ELSE  -- tentativa_avaliacao
        IF NOT EXISTS (
            SELECT 1
            FROM avaliacao a
            JOIN modulo m ON m.id = a.modulo_id
            LEFT JOIN submodulo s ON s.id = a.submodulo_id
            WHERE a.id = NEW.avaliacao_id AND a.ativo AND m.ativo
              AND (a.submodulo_id IS NULL OR s.ativo)
        ) THEN
            RAISE EXCEPTION 'Avaliação % está inativa (ou seu módulo/submódulo)', NEW.avaliacao_id
                USING ERRCODE = 'check_violation';
        END IF;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_progresso_conteudo_ativo
BEFORE INSERT ON progresso FOR EACH ROW EXECUTE FUNCTION exige_conteudo_ativo();
CREATE TRIGGER trg_tentativa_conteudo_ativo
BEFORE INSERT ON tentativa_avaliacao FOR EACH ROW EXECUTE FUNCTION exige_conteudo_ativo();

-- ------------------------------------------------------------
-- 5. Índice que faltava (FK sem índice deixa DELETE de alternativa lento)
-- ------------------------------------------------------------
CREATE INDEX idx_resposta_usuario_alternativa ON resposta_usuario (alternativa_id);

-- ------------------------------------------------------------
-- 6. Checks de dados
-- ------------------------------------------------------------
ALTER TABLE contato
    ADD CONSTRAINT ck_contato_email_formato
        CHECK (email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
    ADD CONSTRAINT ck_contato_respondido_em_status
        CHECK (respondido_em IS NULL OR status = 'respondido'),
    ADD CONSTRAINT ck_contato_datas
        CHECK (respondido_em IS NULL OR respondido_em >= criado_em);

ALTER TABLE progresso
    ADD CONSTRAINT ck_progresso_datas
        CHECK (iniciado_em IS NULL OR concluido_em IS NULL OR concluido_em >= iniciado_em);

ALTER TABLE tentativa_avaliacao
    ADD CONSTRAINT ck_tentativa_datas
        CHECK (concluida_em IS NULL OR concluida_em >= iniciada_em);

ALTER TABLE usuario
    ADD CONSTRAINT ck_usuario_nascimento
        CHECK (data_nascimento IS NULL
               OR (data_nascimento >= DATE '1900-01-01' AND data_nascimento <= CURRENT_DATE));

-- ------------------------------------------------------------
-- 7. Auditoria de edição de conteúdo e cadastros (atualizado_em + trigger)
-- ------------------------------------------------------------
ALTER TABLE admin       ADD COLUMN atualizado_em TIMESTAMPTZ NOT NULL DEFAULT NOW();
ALTER TABLE submodulo   ADD COLUMN atualizado_em TIMESTAMPTZ NOT NULL DEFAULT NOW();
ALTER TABLE pergunta    ADD COLUMN atualizado_em TIMESTAMPTZ NOT NULL DEFAULT NOW();
ALTER TABLE alternativa ADD COLUMN atualizado_em TIMESTAMPTZ NOT NULL DEFAULT NOW();
ALTER TABLE contato     ADD COLUMN atualizado_em TIMESTAMPTZ NOT NULL DEFAULT NOW();

CREATE TRIGGER trg_admin_atualizado_em
BEFORE UPDATE ON admin FOR EACH ROW EXECUTE FUNCTION atualizar_data_modificacao();
CREATE TRIGGER trg_submodulo_atualizado_em
BEFORE UPDATE ON submodulo FOR EACH ROW EXECUTE FUNCTION atualizar_data_modificacao();
CREATE TRIGGER trg_pergunta_atualizado_em
BEFORE UPDATE ON pergunta FOR EACH ROW EXECUTE FUNCTION atualizar_data_modificacao();
CREATE TRIGGER trg_alternativa_atualizado_em
BEFORE UPDATE ON alternativa FOR EACH ROW EXECUTE FUNCTION atualizar_data_modificacao();
CREATE TRIGGER trg_contato_atualizado_em
BEFORE UPDATE ON contato FOR EACH ROW EXECUTE FUNCTION atualizar_data_modificacao();
