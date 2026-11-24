ALTER TABLE usuario
    ADD COLUMN IF NOT EXISTS preferencia_tema VARCHAR(10) NOT NULL DEFAULT 'claro',
    ADD COLUMN IF NOT EXISTS preferencia_nome VARCHAR(12) NOT NULL DEFAULT 'completo';

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conrelid = 'usuario'::regclass
          AND conname = 'ck_usuario_preferencia_tema'
    ) THEN
        ALTER TABLE usuario
            ADD CONSTRAINT ck_usuario_preferencia_tema
            CHECK (preferencia_tema IN ('claro', 'escuro'));
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conrelid = 'usuario'::regclass
          AND conname = 'ck_usuario_preferencia_nome'
    ) THEN
        ALTER TABLE usuario
            ADD CONSTRAINT ck_usuario_preferencia_nome
            CHECK (preferencia_nome IN ('completo', 'inicial'));
    END IF;
END;
$$;
