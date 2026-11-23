ALTER TABLE contato
    ADD COLUMN IF NOT EXISTS tipo VARCHAR(20) NOT NULL DEFAULT 'suporte';

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conname = 'ck_contato_tipo'
          AND conrelid = 'contato'::regclass
    ) THEN
        ALTER TABLE contato
            ADD CONSTRAINT ck_contato_tipo CHECK (tipo IN ('suporte', 'erro'));
    END IF;
END;
$$;
