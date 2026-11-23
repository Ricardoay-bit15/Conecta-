# Conecta+

A Conecta+ é uma plataforma gratuita de educação digital criada para ensinar pessoas que nunca ou quase nunca usaram celular e internet na vida. O foco são idosos, pessoas em situação de vulnerabilidade social e qualquer pessoa que se sente perdida no mundo digital — aquelas que não sabem como mandar uma mensagem no WhatsApp, como evitar golpes online ou como acessar serviços do governo pelo celular. O objetivo é simples: qualquer pessoa, com qualquer celular, e já começa a aprender. Sem criar conta, sem senha, sem burocracia. As aulas são curtas, visuais e narradas em voz alta para quem tem dificuldade de leitura. A meta é que ao final do curso, essa pessoa consiga usar o celular com autonomia — pagar uma conta pelo aplicativo, marcar uma consulta online, reconhecer quando alguém está tentando aplicar um golpe, e se comunicar com a família pelo WhatsApp sem precisar pedir ajuda a ninguém. O propósito maior é reduzir a exclusão digital no Brasil. Hoje, milhões de brasileiros ficam de fora de serviços essenciais simplesmente porque não sabem usar a tecnologia. Prefeituras, ONGs e empresas parceiras financiam o acesso ao curso para suas comunidades e beneficiários e a Conecta+ cuida de todo o resto.

## Backend de contas (PHP + PostgreSQL)

O fluxo de cadastro e login fica em `projeto/login.php` e usa `projeto/conexao_banco.php`. PostgreSQL 15 ou superior é necessário; a instalação existente do PostgreSQL 18 atende a esse requisito. O pgAdmin é a interface de administração, enquanto o serviço do PostgreSQL precisa estar em execução.

### Preparar o banco

No pgAdmin, crie uma base vazia chamada `conecta_plus`, conecte-se a ela, abra o Query Tool, carregue `projeto/conecta_plus_banco.sql` e execute o script uma vez. Ele cria as tabelas, índices, funções e triggers, mas não insere módulos nem outros dados iniciais. Não execute o arquivo novamente sobre a mesma base: ele não é uma migração repetível.

### Preparar o PHP

O PHP não está disponível no PowerShell atual (`php` não foi encontrado). Instale PHP 8 ou superior para Windows, habilite a extensão `pdo_pgsql` no `php.ini` e adicione a pasta do PHP ao `PATH`. Confirme no PowerShell:

```powershell
php -v
php -m | findstr /I "PDO pgsql"
```

O segundo comando deve listar `PDO` e `pdo_pgsql`. Depois configure as credenciais do PostgreSQL como variáveis de ambiente, sem gravá-las no repositório. Substitua os valores de usuário e senha pelos da sua instalação:

```powershell
$env:DB_HOST = "localhost"
$env:DB_PORT = "5432"
$env:DB_NAME = "conecta_plus"
$env:DB_USER = "seu_usuario"
$env:DB_PASSWORD = "sua_senha"
php -S 127.0.0.1:8000 -t projeto
```

Com o comando em execução, acesse `http://127.0.0.1:8000/login.php`. O Live Server não executa PHP. Em produção, publique apenas atrás de HTTPS. As senhas são armazenadas com `password_hash()` e verificadas com `password_verify()`; e-mail e nome permanecem disponíveis para autenticação e exibição.

## Vídeos dos cursos

Os vídeos do YouTube precisam ser exibidos dentro de uma página servida por HTTP ou HTTPS. Abrir `courses.html` diretamente como arquivo local (`file://`) pode causar o erro 153 por falta de origem/referência para o player. Para testar apenas o site estático, execute `python -m http.server 8000 --directory projeto` na raiz do repositório e acesse `http://localhost:8000/courses.html`.
