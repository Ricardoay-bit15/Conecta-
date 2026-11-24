# Conecta+ (PHP)

## Requisitos

- PHP 8.1 ou superior com `pdo_pgsql`.
- PostgreSQL com o esquema definido em `conecta_plus_banco.sql`.
- Variáveis de ambiente `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER` e `DB_PASSWORD`.
- Para publicar PDFs: diretório `uploads/pdfs` gravável pelo PHP, `file_uploads` habilitado, `upload_max_filesize` de pelo menos `12M` e `post_max_size` de pelo menos `13M`.

## Banco de dados

Em uma instalação nova, aplique `conecta_plus_banco.sql`. Em uma base existente, aplique `migracoes/001_tipo_contato.sql` para suporte/relatos e `migracoes/002_preferencias_usuario.sql` para tema e personalização do nome, conectando como proprietário das tabelas. A role configurada em `DB_USER` precisa ter permissão de leitura e atualização nas colunas de preferência de `usuario`.

Cada quiz deve ser associado a um submódulo no painel de avaliações; provas gerais ficam no nível do módulo. Quizzes existentes sem submódulo precisam ser associados manualmente pela equipe, pois o sistema não consegue inferir a etapa correta.

Administradores não podem se cadastrar pela tela pública. Crie cada conta por um processo administrativo protegido, após confirmar que o e-mail não existe em `admin` nem em `usuario`; insira em `admin` o resultado de `password_hash($senha, PASSWORD_DEFAULT)` no campo `senha_hash` e uma permissão (`superadmin`, `editor` ou `suporte`). Não reutilize nem publique senhas ou hashes de exemplo.

## Execução local

Com as variáveis de banco configuradas, execute a partir desta pasta:

```powershell
php -S 127.0.0.1:8000 router.php
```

Abra `http://127.0.0.1:8000/index.html`. A autenticação, os painéis, os cursos geridos no banco e o registro de relatos precisam de uma base PostgreSQL disponível.

O arquivo `.htaccess` configura páginas de erro para Apache. Em hospedagem Nginx ou outro servidor, configure as rotas 403/404/500 equivalentes no servidor. As falhas não tratadas nas rotas PHP mostram uma mensagem segura e um link para relatar o problema; detalhes internos são enviados apenas ao log do servidor.

## Contas, permissões e suporte

- `login.php` autentica admins e estudantes. O cadastro público cria somente estudantes.
- `superadmin` e `editor` podem manter conteúdo e avaliações; os três perfis admin podem atender relatos.
- O painel de usuários mostra somente nome, e-mail, status e resumo de progresso.
- O estudante pode salvar o tema claro/escuro e escolher exibir o nome completo ou apenas a inicial em `personalizacao.php`.
- O formulário aceita links HTTPS para vídeos e uploads PDF de até 12 MB.
- A recuperação de senha é manual pelo suporte. Não há SMTP nem envio automático de respostas configurado; o contato da pessoa fica disponível para a equipe responder pelo canal apropriado.
