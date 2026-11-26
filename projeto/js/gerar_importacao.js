// Uso: node gerar_importacao.js
// Lê main.js, assessment-data.js e submodule-quiz-data.js (mesma pasta)
// e gera importar_conteudo.sql para o schema conecta_plus_banco.sql.
const fs = require("fs");
const path = require("path");
const vm = require("vm");

const dir = __dirname;
const ler = (f) =>
  fs.readFileSync(path.join(dir, f), "utf8").replace(/^\uFEFF/, "");

// 1) coursesData e categories do main.js
const main = ler("main.js");
function extrair(nome) {
  const ini = main.indexOf(`const ${nome} = `);
  if (ini < 0) throw new Error(`${nome} não encontrado no main.js`);
  const abre = main.indexOf("{", ini);
  const fim = main.indexOf("\n  };", ini) + 4; // inclui a chave de fechamento
  return vm.runInNewContext("(" + main.slice(abre, fim) + ")");
}
const coursesData = extrair("coursesData");

// 2) bancos de questões (definem window.*)
const ctx = { window: {} };
vm.createContext(ctx);
vm.runInContext(ler("assessment-data.js"), ctx);
vm.runInContext(ler("submodule-quiz-data.js"), ctx);
const bank = ctx.window.CONECTA_ASSESSMENTS;
const quizzes = ctx.window.CONECTA_SUBMODULE_QUIZZES;

const q = (s) => (s == null ? "NULL" : `'${String(s).replace(/'/g, "''")}'`);
const out = [];
out.push(`-- Gerado por gerar_importacao.js em ${new Date().toISOString()}`);
out.push("BEGIN;");
out.push(`
ALTER TABLE modulo     ADD COLUMN IF NOT EXISTS slug TEXT;
ALTER TABLE submodulo  ADD COLUMN IF NOT EXISTS slug TEXT;
ALTER TABLE avaliacao  ADD COLUMN IF NOT EXISTS slug TEXT;
CREATE UNIQUE INDEX IF NOT EXISTS uq_modulo_slug    ON modulo(slug);
CREATE UNIQUE INDEX IF NOT EXISTS uq_submodulo_slug ON submodulo(slug);
CREATE UNIQUE INDEX IF NOT EXISTS uq_avaliacao_slug ON avaliacao(slug);
`);

// Módulos e submódulos
coursesData.modules.forEach((m, i) => {
  const destaque = m.id === coursesData.featured.moduleId;
  out.push(
    `INSERT INTO modulo (slug, titulo, descricao, categoria, icone, ordem, destaque) VALUES (${q(m.id)}, ${q(m.name)}, ${q(m.description)}, ${q(m.category)}, ${q(m.icon)}, ${i + 1}, ${destaque}) ` +
      `ON CONFLICT (slug) DO UPDATE SET titulo = EXCLUDED.titulo, descricao = EXCLUDED.descricao, categoria = EXCLUDED.categoria, icone = EXCLUDED.icone, ordem = EXCLUDED.ordem, destaque = EXCLUDED.destaque;`,
  );
  m.submodules.forEach((s, j) => {
    out.push(
      `INSERT INTO submodulo (slug, modulo_id, titulo, url_video, credito_video, url_pdf, ordem) ` +
        `SELECT ${q(s.id)}, id, ${q(s.title)}, ${q(s.videoUrl ?? null)}, ${q(s.videoCredit ?? null)}, ${q(s.pdfUrl ?? null)}, ${j + 1} FROM modulo WHERE slug = ${q(m.id)} ` +
        `ON CONFLICT (slug) DO UPDATE SET titulo = EXCLUDED.titulo, url_video = EXCLUDED.url_video, credito_video = EXCLUDED.credito_video, url_pdf = EXCLUDED.url_pdf, ordem = EXCLUDED.ordem;`,
    );
  });
});

// Avaliações: cria a avaliação e, só se ela ainda não tem perguntas, insere as perguntas
function avaliacao({
  slug,
  nome,
  tipo,
  descricao,
  moduloSlug,
  submoduloSlug,
  perguntas,
}) {
  out.push(
    `INSERT INTO avaliacao (slug, nome, tipo, descricao, modulo_id, submodulo_id) ` +
      `SELECT ${q(slug)}, ${q(nome)}, ${q(tipo)}, ${q(descricao)}, m.id, ${submoduloSlug ? "s.id" : "NULL"} ` +
      `FROM modulo m ${submoduloSlug ? `JOIN submodulo s ON s.modulo_id = m.id AND s.slug = ${q(submoduloSlug)}` : ""} ` +
      `WHERE m.slug = ${q(moduloSlug)} ON CONFLICT (slug) DO NOTHING;`,
  );
  const blocos = perguntas
    .map((p, i) => {
      const alts = p.options
        .map((t, k) => `(${q(t)}, ${k === p.answer}, ${k + 1})`)
        .join(", ");
      return (
        `  INSERT INTO pergunta (avaliacao_id, enunciado, ordem) VALUES (a, ${q(p.prompt)}, ${i + 1}) RETURNING id INTO p;\n` +
        `  INSERT INTO alternativa (pergunta_id, texto, correta, ordem) SELECT p, v.t, v.c, v.o FROM (VALUES ${alts}) AS v(t, c, o);`
      );
    })
    .join("\n");
  out.push(
    `DO $$ DECLARE a UUID; p UUID; BEGIN\n` +
      `  SELECT id INTO a FROM avaliacao WHERE slug = ${q(slug)};\n` +
      `  IF a IS NOT NULL AND NOT EXISTS (SELECT 1 FROM pergunta WHERE avaliacao_id = a) THEN\n${blocos}\n  END IF;\nEND $$;`,
  );
}

// Quizzes por submódulo
for (const [subId, quiz] of Object.entries(quizzes)) {
  avaliacao({
    slug: `quiz:${subId}`,
    nome: `Quiz: ${quiz.submoduleTitle}`,
    tipo: "quiz",
    descricao: `Quiz do submódulo ${quiz.submoduleTitle}.`,
    moduloSlug: quiz.moduleId,
    submoduloSlug: subId,
    perguntas: quiz.questions,
  });
}

// Provas de módulo
for (const [modId, mod] of Object.entries(bank.modules)) {
  if (!Array.isArray(mod.avaliacao) || !mod.avaliacao.length) continue;
  avaliacao({
    slug: `prova:${modId}`,
    nome: `Prova: ${mod.name}`,
    tipo: "prova",
    descricao: `Prova final do módulo ${mod.name}.`,
    moduloSlug: modId,
    submoduloSlug: null,
    perguntas: mod.avaliacao,
  });
}

out.push("COMMIT;");
fs.writeFileSync(
  path.join(dir, "importar_conteudo.sql"),
  out.join("\n") + "\n",
);
console.log(
  `Módulos: ${coursesData.modules.length} | Quizzes: ${Object.keys(quizzes).length} | Provas: ${Object.values(bank.modules).filter((m) => m.avaliacao?.length).length}`,
);
