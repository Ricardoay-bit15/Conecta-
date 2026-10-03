window.CONECTA_ASSESSMENTS = {
  order: [
    "celular",
    "fotos",
    "internet",
    "email",
    "redes",
    "whatsapp",
    "seguranca",
    "curriculo",
    "linkedin",
    "excel",
    "governo",
    "banco",
  ],
  modules: {
    celular: {
      name: "Fundamentos do Celular",
      quiz: [
        {
          level: "Fácil",
          prompt: "Qual botão costuma ligar ou bloquear a tela do celular?",
          options: [
            "O botão lateral de energia",
            "O botão de volume",
            "O botão da câmera",
            "O botão de Wi-Fi",
          ],
          answer: 0,
          explanation:
            "O botão lateral de energia liga, desliga ou bloqueia a tela, conforme o tempo que é pressionado.",
        },
        {
          level: "Fácil",
          prompt: "Para que servem os botões de volume?",
          options: [
            "Aumentar ou diminuir o som",
            "Carregar a bateria",
            "Apagar contatos",
            "Conectar ao Wi-Fi",
          ],
          answer: 0,
          explanation:
            "Os botões de volume controlam o nível do som do aparelho.",
        },
        {
          level: "Fácil",
          prompt: "O que indica que a bateria precisa de carga?",
          options: [
            "O ícone de bateria está quase vazio",
            "A tela mostra uma foto",
            "O Wi-Fi está ligado",
            "O volume está baixo",
          ],
          answer: 0,
          explanation:
            "O desenho da bateria mostra aproximadamente quanta carga ainda resta.",
        },
        {
          level: "Médio",
          prompt:
            "O celular não responde ao toque. Qual tentativa simples pode ajudar primeiro?",
          options: [
            "Bloquear e desbloquear a tela",
            "Apagar todas as fotos",
            "Retirar o chip com o aparelho ligado",
            "Compartilhar a senha",
          ],
          answer: 0,
          explanation:
            "Bloquear e desbloquear a tela é uma tentativa simples antes de procurar outras soluções.",
        },
        {
          level: "Médio",
          prompt: "Qual cuidado ajuda a conservar a bateria?",
          options: [
            "Usar carregador em bom estado",
            "Deixar o aparelho no sol",
            "Cobrir o celular durante a carga",
            "Puxar o cabo pelo fio",
          ],
          answer: 0,
          explanation:
            "Carregadores danificados e calor excessivo podem prejudicar o aparelho e a bateria.",
        },
        {
          level: "Médio",
          prompt:
            "Uma chamada está chegando. O que você deve procurar na tela?",
          options: [
            "Os comandos para atender ou recusar",
            "A lista de redes Wi-Fi",
            "O botão para formatar",
            "O nível da conta Gov.br",
          ],
          answer: 0,
          explanation:
            "A tela da chamada apresenta opções para atender ou recusar a ligação.",
        },
        {
          level: "Difícil",
          prompt:
            "O aparelho aquece muito enquanto carrega. Qual atitude é mais prudente?",
          options: [
            "Desconectar e deixá-lo esfriar em local ventilado",
            "Cobri-lo com uma toalha",
            "Continuar usando jogos",
            "Colocá-lo ao sol",
          ],
          answer: 0,
          explanation:
            "Interromper a carga e evitar calor extra reduz riscos ao aparelho.",
        },
        {
          level: "Difícil",
          prompt:
            "Você quer desligar o aparelho sem apagar seus dados. Qual opção escolher?",
          options: [
            "Desligar pelo menu de energia",
            "Restaurar as configurações de fábrica",
            "Limpar todos os dados",
            "Formatar o cartão",
          ],
          answer: 0,
          explanation:
            "Desligar encerra o funcionamento; restaurar de fábrica apaga configurações e dados.",
        },
        {
          level: "Difícil",
          prompt:
            "Uma configuração pede permissão para acessar contatos, mas o app não precisa deles. O que fazer?",
          options: [
            "Negar a permissão",
            "Aceitar todas as permissões",
            "Enviar sua senha",
            "Desativar o bloqueio de tela",
          ],
          answer: 0,
          explanation:
            "Permissões devem ser concedidas apenas quando necessárias para a função do aplicativo.",
        },
      ],
      avaliacao: [
        {
          prompt: "Qual botão costuma bloquear a tela?",
          options: [
            "O botão lateral de energia",
            "O botão de volume",
            "O botão da câmera",
            "O botão de Wi-Fi",
          ],
          answer: 0,
          explanation: "O botão lateral de energia bloqueia ou liga a tela.",
        },
        {
          prompt: "Qual é a função dos botões de volume?",
          options: [
            "Controlar o som",
            "Abrir a internet",
            "Carregar o aparelho",
            "Apagar mensagens",
          ],
          answer: 0,
          explanation: "Eles aumentam ou diminuem o volume.",
        },
        {
          prompt: "Como saber se a bateria está baixa?",
          options: [
            "Observar o ícone de bateria",
            "Olhar o ícone de câmera",
            "Abrir a galeria",
            "Ver a lista de contatos",
          ],
          answer: 0,
          explanation: "O ícone de bateria indica a carga restante.",
        },
        {
          prompt:
            "O celular não responde ao toque. Qual tentativa simples cabe primeiro?",
          options: [
            "Bloquear e desbloquear a tela",
            "Apagar os contatos",
            "Retirar o chip com força",
            "Compartilhar a senha",
          ],
          answer: 0,
          explanation: "É uma tentativa simples antes de buscar suporte.",
        },
        {
          prompt: "Qual situação é mais segura durante a carga?",
          options: [
            "Aparelho em local ventilado e carregador inteiro",
            "Aparelho coberto por tecido",
            "Carregador com fio exposto",
            "Celular sob sol forte",
          ],
          answer: 0,
          explanation:
            "Ventilação e acessórios sem danos ajudam a evitar superaquecimento.",
        },
        {
          prompt: "O que fazer ao receber uma chamada?",
          options: [
            "Escolher atender ou recusar na tela",
            "Abrir configurações de fábrica",
            "Desativar o Wi-Fi",
            "Apagar a galeria",
          ],
          answer: 0,
          explanation: "Os comandos da tela permitem atender ou recusar.",
        },
        {
          prompt: "O celular está muito quente enquanto carrega. O que fazer?",
          options: [
            "Desconectar e deixar esfriar",
            "Cobrir para reter calor",
            "Continuar usando aplicativos pesados",
            "Pôr no sol",
          ],
          answer: 0,
          explanation:
            "Interromper a carga evita acrescentar calor ao aparelho.",
        },
        {
          prompt: "Qual opção desliga o aparelho sem restaurá-lo?",
          options: [
            "Desligar no menu de energia",
            "Apagar todos os dados",
            "Restaurar de fábrica",
            "Formatar o aparelho",
          ],
          answer: 0,
          explanation:
            "Desligar não é o mesmo que apagar dados ou restaurar configurações.",
        },
        {
          prompt:
            "Um aplicativo sem relação com contatos pede acesso à agenda. Qual escolha protege melhor seus dados?",
          options: [
            "Negar a permissão",
            "Aceitar sem conferir",
            "Enviar a senha por mensagem",
            "Desativar o bloqueio",
          ],
          answer: 0,
          explanation: "Permissões devem ser limitadas ao que o app precisa.",
        },
        {
          prompt:
            "Você não reconhece um botão numa configuração. Qual atitude evita mudanças acidentais?",
          options: [
            "Ler o nome da opção antes de tocar",
            "Tocar em todas as opções",
            "Apagar os dados do celular",
            "Desinstalar o sistema",
          ],
          answer: 0,
          explanation:
            "Ler o rótulo antes de selecionar ajuda a entender o efeito da mudança.",
        },
      ],
    },
    fotos: {
      name: "Fotos e Vídeos",
      quiz: [
        {
          level: "Fácil",
          prompt: "Qual aplicativo costuma ser usado para tirar uma foto?",
          options: ["Câmera", "Calculadora", "Relógio", "Agenda"],
          answer: 0,
          explanation: "O aplicativo Câmera registra fotos e vídeos.",
        },
        {
          level: "Fácil",
          prompt: "Onde normalmente ficam as fotos já tiradas?",
          options: [
            "Na Galeria ou Fotos",
            "Na lista de Wi-Fi",
            "No teclado",
            "No volume",
          ],
          answer: 0,
          explanation:
            "A Galeria ou o app Fotos organiza imagens e vídeos do aparelho.",
        },
        {
          level: "Fácil",
          prompt: "O que ajuda a deixar uma foto mais nítida?",
          options: [
            "Manter o celular firme",
            "Sacudir o aparelho",
            "Cobrir a lente",
            "Apagar a tela",
          ],
          answer: 0,
          explanation:
            "Segurar o aparelho firme reduz o borrão causado pelo movimento.",
        },
        {
          level: "Médio",
          prompt:
            "Para fotografar a si mesma com a câmera frontal, o que fazer?",
          options: [
            "Selecionar a câmera frontal",
            "Ativar o modo avião",
            "Abrir a calculadora",
            "Desligar o aparelho",
          ],
          answer: 0,
          explanation:
            "A câmera frontal é voltada para quem segura o celular, facilitando selfies.",
        },
        {
          level: "Médio",
          prompt:
            "Uma foto ficou escura. O que pode ajudar na próxima tentativa?",
          options: [
            "Usar um local mais iluminado",
            "Cobrir a lente",
            "Afastar-se de toda luz",
            "Diminuir o brilho da câmera",
          ],
          answer: 0,
          explanation:
            "Boa iluminação ajuda a câmera a registrar melhor a cena.",
        },
        {
          level: "Médio",
          prompt:
            "Antes de enviar uma foto para um grupo, o que vale conferir?",
          options: [
            "Se a imagem é adequada para todos do grupo",
            "Se o celular está no silencioso",
            "Se a bateria está cheia",
            "Se a tela está bloqueada",
          ],
          answer: 0,
          explanation:
            "Conferir o conteúdo e o público evita compartilhar algo por engano.",
        },
        {
          level: "Difícil",
          prompt:
            "A galeria está cheia. Qual ação reduz espaço sem apagar tudo?",
          options: [
            "Revisar e excluir apenas cópias ou itens dispensáveis",
            "Restaurar o celular imediatamente",
            "Apagar todos os contatos",
            "Desativar a câmera",
          ],
          answer: 0,
          explanation:
            "Revisar arquivos permite liberar espaço preservando fotos importantes.",
        },
        {
          level: "Difícil",
          prompt:
            "Você recebeu um vídeo grande e quer enviá-lo. O que é importante considerar?",
          options: [
            "O tamanho do arquivo e a conexão disponível",
            "A cor do ícone da bateria",
            "O volume da chamada",
            "O nome do papel de parede",
          ],
          answer: 0,
          explanation:
            "Arquivos maiores podem consumir dados e demorar para enviar.",
        },
        {
          level: "Difícil",
          prompt:
            "Uma imagem mostra um documento com dados pessoais. Antes de publicá-la, o que fazer?",
          options: [
            "Ocultar os dados e confirmar que pode compartilhar",
            "Publicar sem olhar",
            "Adicionar sua senha na legenda",
            "Enviar para um grupo desconhecido",
          ],
          answer: 0,
          explanation:
            "Documentos podem revelar informações privadas; revise e remova esses dados antes de compartilhar.",
        },
      ],
      avaliacao: [
        {
          prompt: "Qual aplicativo é usado para registrar uma imagem?",
          options: ["Câmera", "Calculadora", "Relógio", "Agenda"],
          answer: 0,
          explanation: "A Câmera registra fotos e vídeos.",
        },
        {
          prompt: "Onde procurar uma foto já tirada?",
          options: [
            "Galeria ou Fotos",
            "Configurações de som",
            "Teclado",
            "Lista de chamadas",
          ],
          answer: 0,
          explanation: "A Galeria/Fotos reúne imagens salvas no aparelho.",
        },
        {
          prompt: "O que ajuda a evitar uma foto tremida?",
          options: [
            "Segurar o celular firme",
            "Mover a câmera durante o clique",
            "Cobrir a lente",
            "Afastar a iluminação",
          ],
          answer: 0,
          explanation: "Manter o aparelho estável reduz o borrão.",
        },
        {
          prompt: "Qual câmera costuma ser usada para selfie?",
          options: [
            "A frontal",
            "A lanterna",
            "O leitor de chip",
            "O microfone",
          ],
          answer: 0,
          explanation:
            "A câmera frontal aponta para a pessoa que segura o celular.",
        },
        {
          prompt: "Como melhorar uma foto escura?",
          options: [
            "Procurar um ambiente mais iluminado",
            "Cobrir a lente",
            "Diminuir toda a luz",
            "Sacudir o celular",
          ],
          answer: 0,
          explanation: "Uma iluminação adequada melhora o registro da cena.",
        },
        {
          prompt: "O que revisar antes de enviar uma foto a um grupo?",
          options: [
            "Conteúdo e destinatários",
            "Nível do volume",
            "Papel de parede",
            "Lista de redes Wi-Fi",
          ],
          answer: 0,
          explanation:
            "Revisar evita enviar uma imagem inadequada ou ao público errado.",
        },
        {
          prompt:
            "A galeria está ocupando muito espaço. Qual medida é mais cuidadosa?",
          options: [
            "Revisar e remover apenas arquivos dispensáveis",
            "Apagar tudo sem conferir",
            "Restaurar o aparelho",
            "Desativar a internet",
          ],
          answer: 0,
          explanation:
            "A revisão preserva imagens importantes antes de liberar espaço.",
        },
        {
          prompt: "O que considerar ao enviar um vídeo grande?",
          options: [
            "Tamanho do arquivo e consumo de dados",
            "Cor da capa do celular",
            "Volume do toque",
            "Horário do relógio",
          ],
          answer: 0,
          explanation:
            "O envio de arquivos grandes pode consumir mais dados e tempo.",
        },
        {
          prompt:
            "Uma foto de documento revela seu endereço. O que fazer antes de publicar?",
          options: [
            "Ocultar o endereço e avaliar se a publicação é necessária",
            "Publicar sem conferir",
            "Escrever sua senha na foto",
            "Marcar pessoas desconhecidas",
          ],
          answer: 0,
          explanation:
            "Endereço é dado pessoal e não deve ser exposto sem necessidade.",
        },
        {
          prompt:
            "Você quer apagar uma foto, mas não tem certeza se existe outra cópia. Qual é o melhor passo?",
          options: [
            "Conferir se ela está salva em outro lugar antes de excluir",
            "Apagar o app da câmera",
            "Desligar o Wi-Fi",
            "Formatar o celular",
          ],
          answer: 0,
          explanation:
            "Confirmar uma cópia evita perder uma imagem importante.",
        },
      ],
    },
    internet: {
      name: "Navegação na Internet",
      quiz: [
        {
          level: "Fácil",
          prompt: "O que é um navegador?",
          options: [
            "Aplicativo usado para abrir sites",
            "Um tipo de carregador",
            "Uma senha de banco",
            "Um botão de volume",
          ],
          answer: 0,
          explanation:
            "Navegadores como Chrome e Firefox permitem acessar páginas da internet.",
        },
        {
          level: "Fácil",
          prompt: "O que o Wi-Fi permite fazer?",
          options: [
            "Conectar-se à internet sem fio",
            "Aumentar o espaço da galeria",
            "Carregar a bateria",
            "Editar uma foto",
          ],
          answer: 0,
          explanation: "Wi-Fi é uma forma de conexão sem fio à rede.",
        },
        {
          level: "Fácil",
          prompt: "O que significa baixar um arquivo?",
          options: [
            "Trazer o arquivo da internet para o aparelho",
            "Apagar um arquivo da internet",
            "Fazer uma ligação",
            "Mudar a senha do Wi-Fi",
          ],
          answer: 0,
          explanation:
            "Download é receber ou baixar um arquivo para o dispositivo.",
        },
        {
          level: "Médio",
          prompt: "Qual ferramenta ajuda a encontrar páginas sobre um assunto?",
          options: [
            "Um buscador, como o Google",
            "O botão de volume",
            "A galeria",
            "O modo avião",
          ],
          answer: 0,
          explanation:
            "Um buscador localiza páginas relacionadas aos termos pesquisados.",
        },
        {
          level: "Médio",
          prompt: "O que é o endereço de um site, chamado URL?",
          options: [
            "O local da página na internet",
            "A senha do aparelho",
            "O nome da bateria",
            "O número do chip",
          ],
          answer: 0,
          explanation:
            "A URL identifica o endereço de uma página ou recurso online.",
        },
        {
          level: "Médio",
          prompt:
            "O que pode acontecer ao usar dados móveis para assistir muitos vídeos?",
          options: [
            "Consumir o pacote de internet da operadora",
            "Apagar o teclado",
            "Aumentar a memória automaticamente",
            "Trocar o número de telefone",
          ],
          answer: 0,
          explanation: "Vídeos podem usar bastante do limite de dados móveis.",
        },
        {
          level: "Difícil",
          prompt:
            "Uma página tem cadeado no endereço. O que isso indica, sem garantir que o conteúdo é confiável?",
          options: [
            "A conexão com ela é criptografada",
            "O site pertence ao governo",
            "O produto anunciado é verdadeiro",
            "Não existe risco de golpe",
          ],
          answer: 0,
          explanation:
            "O cadeado indica conexão criptografada, não confirma a honestidade do site.",
        },
        {
          level: "Difícil",
          prompt:
            "Uma busca mostra um anúncio parecido com o site do banco. O que fazer antes de entrar com sua senha?",
          options: [
            "Conferir o endereço e preferir o app ou site oficial",
            "Clicar no primeiro resultado sem conferir",
            "Enviar a senha ao anunciante",
            "Desativar o antivírus",
          ],
          answer: 0,
          explanation:
            "Anúncios podem levar a páginas falsas; confira o endereço e use canais oficiais.",
        },
        {
          level: "Difícil",
          prompt:
            "Você está em Wi-Fi público e precisa fazer uma operação bancária. Qual opção é mais prudente?",
          options: [
            "Esperar uma conexão confiável ou usar a rede móvel",
            "Usar qualquer link recebido",
            "Compartilhar a senha com quem está perto",
            "Desativar o bloqueio do celular",
          ],
          answer: 0,
          explanation:
            "Evitar operações sensíveis em redes públicas reduz exposição a riscos.",
        },
      ],
      avaliacao: [
        {
          prompt: "Para que serve um navegador?",
          options: [
            "Abrir e acessar sites",
            "Carregar a bateria",
            "Guardar o cartão SIM",
            "Aumentar o volume",
          ],
          answer: 0,
          explanation: "Navegadores permitem visitar páginas na internet.",
        },
        {
          prompt: "O Wi-Fi é uma conexão que pode ser feita...",
          options: [
            "Sem fio",
            "Somente por papel",
            "Pelo botão de volume",
            "Sem aparelho",
          ],
          answer: 0,
          explanation: "Wi-Fi conecta dispositivos à rede sem usar cabo.",
        },
        {
          prompt: "Baixar um arquivo é...",
          options: [
            "Receber o arquivo no aparelho",
            "Apagar o arquivo do aparelho",
            "Fazer uma chamada",
            "Mudar o brilho da tela",
          ],
          answer: 0,
          explanation: "Download traz dados da internet para o dispositivo.",
        },
        {
          prompt: "Qual serviço ajuda a localizar sites sobre um tema?",
          options: [
            "Um buscador",
            "O gravador de voz",
            "A lista de contatos",
            "O botão de energia",
          ],
          answer: 0,
          explanation:
            "Buscadores ajudam a encontrar páginas por palavras-chave.",
        },
        {
          prompt: "O que identifica o endereço de uma página na internet?",
          options: [
            "A URL",
            "O nível da bateria",
            "O volume",
            "O número do chip",
          ],
          answer: 0,
          explanation: "A URL é o endereço do site ou página.",
        },
        {
          prompt: "Assistir a muitos vídeos usando dados móveis pode...",
          options: [
            "Consumir o pacote contratado",
            "Apagar os contatos",
            "Aumentar o armazenamento",
            "Trocar o navegador",
          ],
          answer: 0,
          explanation: "Vídeos podem consumir muitos dados da operadora.",
        },
        {
          prompt: "O cadeado no navegador confirma que o site é honesto?",
          options: [
            "Não; indica apenas uma conexão criptografada",
            "Sim, sempre",
            "Sim, se houver anúncio",
            "Não; significa que não há conexão",
          ],
          answer: 0,
          explanation: "O cadeado não comprova a legitimidade do conteúdo.",
        },
        {
          prompt:
            "Um resultado patrocinado imita o banco. Qual atitude reduz o risco?",
          options: [
            "Conferir o endereço e usar canal oficial",
            "Digitar a senha sem conferir",
            "Enviar um código por mensagem",
            "Desativar a proteção do aparelho",
          ],
          answer: 0,
          explanation:
            "Anúncios podem ser falsos; confirme que está no canal oficial.",
        },
        {
          prompt:
            "Você precisa acessar sua conta bancária e só há Wi-Fi público disponível. O que é mais prudente?",
          options: [
            "Aguardar ou usar uma rede móvel confiável",
            "Usar um link enviado por desconhecido",
            "Compartilhar a senha",
            "Salvar a senha em computador público",
          ],
          answer: 0,
          explanation:
            "Operações sensíveis devem ser feitas em uma conexão confiável.",
        },
        {
          prompt:
            "Você encontra um botão para baixar um arquivo de um site desconhecido. O que avaliar primeiro?",
          options: [
            "Se o site e o arquivo são confiáveis e necessários",
            "Se o celular está no silencioso",
            "Se há espaço para mais fotos",
            "Se o brilho está alto",
          ],
          answer: 0,
          explanation:
            "Arquivos desconhecidos podem ser inseguros; confira a origem antes do download.",
        },
      ],
    },
    email: {
      name: "Criando seu Email",
      quiz: [
        {
          level: "Fácil",
          prompt: "Para que serve o campo 'Para' ao escrever um e-mail?",
          options: [
            "Informar quem vai receber",
            "Escrever a senha",
            "Anexar uma foto",
            "Escolher o brilho",
          ],
          answer: 0,
          explanation: "O campo 'Para' recebe o endereço do destinatário.",
        },
        {
          level: "Fácil",
          prompt: "Onde aparece uma mensagem recebida?",
          options: [
            "Na caixa de entrada",
            "Na lista de Wi-Fi",
            "No teclado",
            "No volume",
          ],
          answer: 0,
          explanation: "A caixa de entrada reúne mensagens recebidas.",
        },
        {
          level: "Fácil",
          prompt: "O que é um anexo em um e-mail?",
          options: [
            "Um arquivo enviado junto com a mensagem",
            "O endereço do destinatário",
            "A senha da conta",
            "Uma chamada de voz",
          ],
          answer: 0,
          explanation: "Fotos e documentos podem ser anexados à mensagem.",
        },
        {
          level: "Médio",
          prompt: "Qual informação ajuda a explicar o assunto do e-mail?",
          options: [
            "O campo Assunto",
            "O campo de senha",
            "O ícone de bateria",
            "A lista de contatos",
          ],
          answer: 0,
          explanation: "O assunto resume o tema da mensagem.",
        },
        {
          level: "Médio",
          prompt:
            "Uma mensagem suspeita pede sua senha por um link. O que fazer?",
          options: [
            "Não clicar nem informar a senha",
            "Responder com a senha",
            "Encaminhar para todos",
            "Desativar a conta sem conferir",
          ],
          answer: 0,
          explanation:
            "Serviços legítimos não devem pedir sua senha por um link recebido.",
        },
        {
          level: "Médio",
          prompt: "Qual senha é mais segura para a conta de e-mail?",
          options: [
            "Uma senha longa e diferente das outras",
            "123456",
            "Seu nome e ano de nascimento",
            "A mesma usada em todos os sites",
          ],
          answer: 0,
          explanation:
            "Uma senha longa e única dificulta invasões e reduz o impacto de vazamentos.",
        },
        {
          level: "Difícil",
          prompt:
            "Você percebe que digitou o endereço errado no campo 'Para'. Antes de enviar, o que fazer?",
          options: [
            "Corrigir o destinatário e conferir a mensagem",
            "Enviar assim mesmo",
            "Colocar a senha no assunto",
            "Anexar todos os arquivos",
          ],
          answer: 0,
          explanation:
            "Conferir destinatários evita que dados cheguem à pessoa errada.",
        },
        {
          level: "Difícil",
          prompt:
            "Um e-mail inesperado contém um arquivo executável. Como agir?",
          options: [
            "Não abrir e confirmar a origem por outro canal",
            "Abrir para descobrir o conteúdo",
            "Desativar as atualizações",
            "Compartilhar a senha",
          ],
          answer: 0,
          explanation: "Anexos inesperados podem conter programas maliciosos.",
        },
        {
          level: "Difícil",
          prompt:
            "Você precisa enviar um documento a uma empresa. Qual prática é mais profissional?",
          options: [
            "Usar assunto claro, mensagem respeitosa e anexo correto",
            "Deixar o assunto vazio e enviar sem conferir",
            "Mandar sua senha junto",
            "Enviar para vários endereços desconhecidos",
          ],
          answer: 0,
          explanation:
            "Assunto claro, texto adequado e arquivo revisado facilitam a comunicação.",
        },
      ],
      avaliacao: [
        {
          prompt: "Qual campo recebe o endereço de quem receberá o e-mail?",
          options: ["Para", "Assunto", "Anexo", "Lixeira"],
          answer: 0,
          explanation: "O campo 'Para' identifica o destinatário.",
        },
        {
          prompt: "Onde encontrar mensagens recebidas?",
          options: [
            "Caixa de entrada",
            "Galeria",
            "Histórico de chamadas",
            "Configurações de som",
          ],
          answer: 0,
          explanation: "A caixa de entrada mostra mensagens recebidas.",
        },
        {
          prompt: "O que é um anexo?",
          options: [
            "Arquivo incluído na mensagem",
            "Senha da caixa de entrada",
            "Endereço do site",
            "Nome do remetente",
          ],
          answer: 0,
          explanation: "Anexos são arquivos enviados junto com o e-mail.",
        },
        {
          prompt: "Qual campo resume o tema da mensagem?",
          options: ["Assunto", "Para", "Senha", "Lixeira"],
          answer: 0,
          explanation: "O assunto ajuda o destinatário a entender o tema.",
        },
        {
          prompt: "Um e-mail pede sua senha por um link. O que fazer?",
          options: [
            "Não informar a senha nem abrir o link",
            "Responder com os dados",
            "Encaminhar a mensagem",
            "Desativar o bloqueio do aparelho",
          ],
          answer: 0,
          explanation: "Não informe sua senha em links inesperados.",
        },
        {
          prompt: "Qual característica melhora a segurança da senha?",
          options: [
            "Ser longa e única para a conta",
            "Ser 123456",
            "Usar seu aniversário",
            "Ser igual em todos os sites",
          ],
          answer: 0,
          explanation:
            "Senhas longas e únicas reduzem o risco de acesso indevido.",
        },
        {
          prompt:
            "Você digitou um destinatário incorreto. O que fazer antes de enviar?",
          options: [
            "Corrigir e conferir o endereço",
            "Enviar sem revisar",
            "Adicionar a senha ao assunto",
            "Anexar dados extras",
          ],
          answer: 0,
          explanation:
            "Revisar destinatários evita envio indevido de informações.",
        },
        {
          prompt:
            "Chegou um anexo executável que você não esperava. Como agir?",
          options: [
            "Não abrir e confirmar a origem por outro meio",
            "Abrir imediatamente",
            "Enviar sua senha ao remetente",
            "Desligar o antivírus",
          ],
          answer: 0,
          explanation: "Anexos inesperados podem ser maliciosos.",
        },
        {
          prompt: "Qual mensagem é mais profissional ao enviar um currículo?",
          options: [
            "Assunto claro, saudação e arquivo correto",
            "Assunto vazio e arquivo sem conferir",
            "Senha no corpo do e-mail",
            "Mensagem com todos os destinatários visíveis",
          ],
          answer: 0,
          explanation:
            "Uma mensagem objetiva e revisada facilita a análise do currículo.",
        },
        {
          prompt:
            "Você não reconhece o remetente de uma mensagem que pede urgência. Qual verificação é melhor?",
          options: [
            "Confirmar a identidade por um canal conhecido",
            "Clicar no link para descobrir",
            "Enviar documentos pessoais",
            "Responder com um código de acesso",
          ],
          answer: 0,
          explanation:
            "Urgência pode ser usada para pressionar; confirme a identidade antes de agir.",
        },
      ],
    },
    redes: {
      name: "Redes Sociais",
      quiz: [
        {
          level: "Fácil",
          prompt: "Para que serve uma rede social?",
          options: [
            "Compartilhar conteúdos e interagir com pessoas",
            "Carregar o celular",
            "Criar uma senha de Wi-Fi",
            "Substituir o cartão bancário",
          ],
          answer: 0,
          explanation:
            "Redes sociais permitem publicar, acompanhar e comentar conteúdos.",
        },
        {
          level: "Fácil",
          prompt: "O que significa deixar um perfil privado?",
          options: [
            "Controlar quem pode ver as publicações",
            "Apagar a conta",
            "Tornar a senha pública",
            "Desativar a internet",
          ],
          answer: 0,
          explanation:
            "Uma conta privada limita a visualização a seguidores aprovados, conforme as opções da rede.",
        },
        {
          level: "Fácil",
          prompt:
            "Uma notícia parece surpreendente. O que fazer antes de compartilhar?",
          options: [
            "Conferir a fonte e procurar confirmação",
            "Repassar imediatamente",
            "Apagar o perfil",
            "Enviar sua senha",
          ],
          answer: 0,
          explanation:
            "Verificar a informação ajuda a evitar espalhar conteúdo falso.",
        },
        {
          level: "Médio",
          prompt: "Como limitar quem vê suas fotos numa conta privada?",
          options: [
            "Aprovar os seguidores",
            "Publicar a senha",
            "Aceitar qualquer pedido automaticamente",
            "Desativar o bloqueio do celular",
          ],
          answer: 0,
          explanation:
            "A aprovação de seguidores controla quem pode acessar publicações privadas.",
        },
        {
          level: "Médio",
          prompt:
            "Por que evitar publicar sua localização exata em tempo real?",
          options: [
            "Ela pode revelar onde você está",
            "Ela aumenta a bateria",
            "Ela corrige notícias falsas",
            "Ela protege a senha",
          ],
          answer: 0,
          explanation:
            "A localização publicada pode expor sua rotina e sua segurança.",
        },
        {
          level: "Médio",
          prompt:
            "Uma pessoa desconhecida envia um pedido insistente. O que a rede pode permitir?",
          options: [
            "Bloquear ou denunciar o perfil",
            "Enviar sua senha",
            "Dar acesso à conta bancária",
            "Desativar todas as configurações",
          ],
          answer: 0,
          explanation:
            "Bloqueio e denúncia ajudam a reduzir contato indesejado.",
        },
        {
          level: "Difícil",
          prompt:
            "Uma publicação usa uma foto antiga como se fosse de hoje. Como verificar?",
          options: [
            "Buscar a origem e a data em fontes confiáveis",
            "Confiar apenas nos comentários",
            "Compartilhar para perguntar depois",
            "Informar seus dados ao autor",
          ],
          answer: 0,
          explanation:
            "Contexto, data e fonte ajudam a detectar conteúdo enganoso.",
        },
        {
          level: "Difícil",
          prompt:
            "Um aplicativo pede acesso a contatos e localização sem necessidade aparente. Qual atitude é melhor?",
          options: [
            "Revisar e negar permissões desnecessárias",
            "Aceitar tudo para continuar",
            "Publicar a senha",
            "Adicionar desconhecidos",
          ],
          answer: 0,
          explanation:
            "Permissões devem ser avaliadas conforme a função do aplicativo.",
        },
        {
          level: "Difícil",
          prompt:
            "Você quer publicar uma foto de outra pessoa. O que deve considerar?",
          options: [
            "Pedir autorização e avaliar os dados visíveis",
            "Publicar sem consentimento",
            "Marcar a localização da pessoa",
            "Compartilhar o telefone dela",
          ],
          answer: 0,
          explanation:
            "Respeitar consentimento e privacidade protege quem aparece na imagem.",
        },
      ],
      avaliacao: [
        {
          prompt: "O que se faz numa rede social?",
          options: [
            "Compartilhar conteúdo e interagir",
            "Carregar a bateria",
            "Aumentar o volume",
            "Trocar o chip",
          ],
          answer: 0,
          explanation: "Redes sociais servem para publicações e interação.",
        },
        {
          prompt: "Uma conta privada permite principalmente...",
          options: [
            "Controlar quem vê as publicações",
            "Apagar todos os arquivos do aparelho",
            "Publicar a senha",
            "Evitar qualquer golpe automaticamente",
          ],
          answer: 0,
          explanation:
            "A privacidade limita o público, mas não elimina todos os riscos.",
        },
        {
          prompt: "O que fazer com uma notícia duvidosa antes de repassá-la?",
          options: [
            "Conferir a fonte e buscar confirmação",
            "Compartilhar sem ler",
            "Enviar a senha ao autor",
            "Acreditar apenas no título",
          ],
          answer: 0,
          explanation:
            "Checar a origem e outras fontes reduz a disseminação de desinformação.",
        },
        {
          prompt: "Como controlar quem segue um perfil privado?",
          options: [
            "Aprovar ou recusar pedidos",
            "Aceitar todos sem conferir",
            "Deixar a senha pública",
            "Desativar o celular",
          ],
          answer: 0,
          explanation:
            "A aprovação de seguidores controla o acesso às publicações privadas.",
        },
        {
          prompt: "Qual é um risco de publicar localização em tempo real?",
          options: [
            "Revelar onde você está",
            "Aumentar o espaço livre",
            "Corrigir uma notícia",
            "Fortalecer automaticamente a senha",
          ],
          answer: 0,
          explanation: "A localização pode expor sua presença e rotina.",
        },
        {
          prompt:
            "Um perfil envia mensagens abusivas. Qual ação está disponível em muitas redes?",
          options: [
            "Bloquear ou denunciar",
            "Enviar sua senha",
            "Dar acesso ao banco",
            "Publicar o endereço de casa",
          ],
          answer: 0,
          explanation:
            "As ferramentas de bloqueio e denúncia lidam com contato indesejado.",
        },
        {
          prompt:
            "Uma publicação parece atual, mas pode usar imagem antiga. Qual checagem ajuda?",
          options: [
            "Verificar data e origem da imagem",
            "Olhar apenas curtidas",
            "Repassar para confirmar",
            "Confiar no primeiro comentário",
          ],
          answer: 0,
          explanation:
            "Data e origem ajudam a avaliar o contexto da publicação.",
        },
        {
          prompt:
            "Um app de rede social pede localização sempre ativa. Qual prática é mais segura?",
          options: [
            "Revisar a permissão e limitar se não for necessária",
            "Aceitar sem conferir",
            "Enviar a senha ao app por mensagem",
            "Compartilhar a localização publicamente",
          ],
          answer: 0,
          explanation: "Permissões devem ser proporcionais à função usada.",
        },
        {
          prompt:
            "Você pretende publicar a foto de outra pessoa. O que considerar?",
          options: [
            "Pedir consentimento e verificar o que a imagem revela",
            "Publicar sem perguntar",
            "Adicionar o endereço da pessoa",
            "Marcar todos os contatos",
          ],
          answer: 0,
          explanation:
            "Consentimento e privacidade importam ao publicar imagens de terceiros.",
        },
        {
          prompt:
            "Uma conta desconhecida promete prêmio e pede seus dados pessoais. Como agir?",
          options: [
            "Não enviar os dados e verificar a promoção em canal oficial",
            "Enviar documentos rapidamente",
            "Compartilhar o código recebido",
            "Repassar a promoção antes de conferir",
          ],
          answer: 0,
          explanation:
            "Prêmios falsos podem buscar dados; confirme a promoção pela fonte oficial.",
        },
      ],
    },
    whatsapp: {
      name: "WhatsApp Iniciante",
      quiz: [
        {
          level: "Fácil",
          prompt: "O que é necessário para iniciar uma conversa no WhatsApp?",
          options: [
            "Abrir uma conversa com um contato",
            "Abrir a calculadora",
            "Ativar a câmera frontal",
            "Editar uma planilha",
          ],
          answer: 0,
          explanation:
            "A conversa é iniciada ao selecionar um contato ou uma conversa existente.",
        },
        {
          level: "Fácil",
          prompt: "O que o ícone de microfone permite enviar?",
          options: [
            "Uma mensagem de voz",
            "Uma localização Wi-Fi",
            "Uma senha bancária",
            "Uma fórmula",
          ],
          answer: 0,
          explanation:
            "O microfone grava áudio para enviar como mensagem de voz.",
        },
        {
          level: "Fácil",
          prompt: "O que é um grupo no WhatsApp?",
          options: [
            "Uma conversa com várias pessoas",
            "Uma senha de internet",
            "Uma pasta de fotos",
            "Uma chamada do banco",
          ],
          answer: 0,
          explanation: "Grupos reúnem participantes numa mesma conversa.",
        },
        {
          level: "Médio",
          prompt: "Antes de enviar uma foto, o que convém confirmar?",
          options: [
            "A conversa e a imagem selecionadas",
            "O nível de tinta da impressora",
            "O endereço do navegador",
            "A fórmula da planilha",
          ],
          answer: 0,
          explanation:
            "Conferir destinatário e arquivo evita compartilhamentos por engano.",
        },
        {
          level: "Médio",
          prompt: "Uma ligação de vídeo precisa de quê além do aplicativo?",
          options: [
            "Câmera, microfone e conexão",
            "Somente uma planilha",
            "Um cartão de memória vazio",
            "Uma senha pública",
          ],
          answer: 0,
          explanation:
            "A videochamada usa câmera e microfone e precisa de conexão.",
        },
        {
          level: "Médio",
          prompt:
            "Uma pessoa pede o código recebido por SMS para 'confirmar' sua conta. O que fazer?",
          options: [
            "Não compartilhar o código",
            "Enviar o código ao contato",
            "Publicar o código no grupo",
            "Desativar o bloqueio de tela",
          ],
          answer: 0,
          explanation:
            "Códigos de verificação são pessoais e podem permitir acesso à conta.",
        },
        {
          level: "Difícil",
          prompt:
            "Um conhecido pede dinheiro pelo WhatsApp usando um número novo. Qual passo ajuda a confirmar?",
          options: [
            "Telefonar para o número conhecido ou falar por outro canal",
            "Transferir imediatamente",
            "Pedir sua senha",
            "Encaminhar o pedido para todos",
          ],
          answer: 0,
          explanation:
            "Confirmar a identidade por outro canal ajuda a evitar golpes de impersonação.",
        },
        {
          level: "Difícil",
          prompt:
            "Você recebeu um link urgente de um grupo desconhecido. Qual é a melhor resposta?",
          options: [
            "Não abrir e verificar a origem",
            "Abrir e informar seus dados",
            "Repassar para os contatos",
            "Enviar um código de acesso",
          ],
          answer: 0,
          explanation:
            "Links inesperados podem levar a páginas falsas ou conteúdo malicioso.",
        },
        {
          level: "Difícil",
          prompt:
            "Uma foto no grupo mostra dados de outra pessoa. O que fazer?",
          options: [
            "Evitar repassar e avisar quem enviou",
            "Reencaminhar para mais grupos",
            "Publicar nas redes",
            "Adicionar dados pessoais na legenda",
          ],
          answer: 0,
          explanation:
            "Não ampliar a exposição ajuda a proteger a privacidade da pessoa.",
        },
      ],
      avaliacao: [
        {
          prompt: "Como iniciar uma conversa no WhatsApp?",
          options: [
            "Selecionar um contato ou conversa",
            "Abrir a calculadora",
            "Mudar a senha do Wi-Fi",
            "Desligar a câmera",
          ],
          answer: 0,
          explanation:
            "A conversa começa ao selecionar o contato ou chat desejado.",
        },
        {
          prompt: "Para que serve o botão de microfone na conversa?",
          options: [
            "Gravar uma mensagem de voz",
            "Alterar o brilho",
            "Abrir uma planilha",
            "Ligar o aparelho",
          ],
          answer: 0,
          explanation: "O microfone grava um áudio para enviar no chat.",
        },
        {
          prompt: "O que caracteriza um grupo?",
          options: [
            "Uma conversa com vários participantes",
            "Uma senha de banco",
            "Uma pasta no computador",
            "Um navegador",
          ],
          answer: 0,
          explanation:
            "Grupos permitem conversar com várias pessoas no mesmo espaço.",
        },
        {
          prompt: "O que revisar ao compartilhar uma foto?",
          options: [
            "Destinatário e imagem",
            "Nível de brilho",
            "Volume do toque",
            "Nome da rede Wi-Fi",
          ],
          answer: 0,
          explanation: "Conferir a conversa e o arquivo reduz erros de envio.",
        },
        {
          prompt: "O que uma videochamada normalmente utiliza?",
          options: [
            "Câmera, microfone e conexão",
            "Somente a calculadora",
            "Apenas o botão de volume",
            "A galeria sem conexão",
          ],
          answer: 0,
          explanation: "Vídeo e áudio precisam de câmera, microfone e rede.",
        },
        {
          prompt:
            "Alguém pede o código SMS de verificação da sua conta. O que fazer?",
          options: [
            "Não compartilhar o código",
            "Enviar imediatamente",
            "Publicar no grupo",
            "Repassar para desconhecidos",
          ],
          answer: 0,
          explanation:
            "O código pode permitir que outra pessoa acesse a conta.",
        },
        {
          prompt:
            "Um parente pede dinheiro de um número novo. Qual verificação é mais segura?",
          options: [
            "Confirmar por um telefone ou canal conhecido",
            "Transferir sem confirmar",
            "Enviar seus dados bancários",
            "Compartilhar o pedido em público",
          ],
          answer: 0,
          explanation:
            "Use um canal conhecido para confirmar a identidade antes de transferir.",
        },
        {
          prompt: "Chegou um link urgente de alguém desconhecido. Como agir?",
          options: [
            "Não abrir e verificar a origem",
            "Digitar seus dados no site",
            "Encaminhar para todos",
            "Enviar o código recebido",
          ],
          answer: 0,
          explanation: "Links inesperados podem ser falsos ou maliciosos.",
        },
        {
          prompt:
            "Uma imagem no grupo expõe dados de alguém. Qual atitude protege melhor essa pessoa?",
          options: [
            "Não repassar e pedir que removam",
            "Encaminhar a outros grupos",
            "Publicar na internet",
            "Acrescentar o endereço",
          ],
          answer: 0,
          explanation: "Evitar novos compartilhamentos reduz a exposição.",
        },
        {
          prompt:
            "Você quer fazer uma chamada de vídeo, mas a imagem não aparece. O que conferir primeiro?",
          options: [
            "Permissão e funcionamento da câmera",
            "Fórmulas de uma planilha",
            "A senha do banco",
            "O volume do despertador",
          ],
          answer: 0,
          explanation:
            "A câmera pode estar sem permissão ou desativada no aparelho.",
        },
      ],
    },
    seguranca: {
      name: "Segurança Online",
      quiz: [
        {
          level: "Fácil",
          prompt:
            "O que fazer ao receber um link inesperado que pede sua senha?",
          options: [
            "Não clicar e não informar a senha",
            "Responder com a senha",
            "Encaminhar para todos",
            "Desativar o bloqueio do celular",
          ],
          answer: 0,
          explanation:
            "Links inesperados podem levar a páginas falsas que roubam dados.",
        },
        {
          level: "Fácil",
          prompt: "Por que usar senhas diferentes em contas importantes?",
          options: [
            "Para reduzir o efeito de uma senha descoberta",
            "Para facilitar que todos saibam",
            "Para dispensar atualizações",
            "Para deixar o perfil público",
          ],
          answer: 0,
          explanation:
            "Uma senha única impede que uma senha vazada abra várias contas.",
        },
        {
          level: "Fácil",
          prompt:
            "Um banco liga e pede seu código de confirmação. O que fazer?",
          options: [
            "Não informar o código",
            "Ler o código em voz alta",
            "Enviar uma foto do cartão",
            "Repassar o código ao grupo",
          ],
          answer: 0,
          explanation:
            "Códigos de acesso são secretos, inclusive para quem diz ser do banco.",
        },
        {
          level: "Médio",
          prompt:
            "Uma mensagem falsa por SMS com link malicioso é chamada de quê?",
          options: ["Smishing", "Download", "Planilha", "Videochamada"],
          answer: 0,
          explanation:
            "Smishing usa mensagens SMS para tentar enganar a vítima.",
        },
        {
          level: "Médio",
          prompt: "Qual exemplo é uma senha mais forte?",
          options: [
            "Uma frase longa, única e difícil de adivinhar",
            "123456",
            "Seu nome e ano de nascimento",
            "A palavra senha",
          ],
          answer: 0,
          explanation:
            "Senhas longas e não previsíveis são mais difíceis de descobrir.",
        },
        {
          level: "Médio",
          prompt: "O que a verificação em duas etapas acrescenta?",
          options: [
            "Uma segunda confirmação além da senha",
            "Uma cópia pública da senha",
            "Acesso automático para qualquer pessoa",
            "A dispensa de proteger o aparelho",
          ],
          answer: 0,
          explanation:
            "A segunda etapa dificulta o acesso mesmo se a senha for descoberta.",
        },
        {
          level: "Difícil",
          prompt:
            "Alguém diz que fez um Pix errado e pede uma nova transferência. Qual atitude é mais segura?",
          options: [
            "Conferir a transação e usar a função de devolução no app do banco",
            "Enviar outro Pix para uma chave indicada",
            "Compartilhar o código do banco",
            "Ignorar o extrato e confiar no comprovante enviado",
          ],
          answer: 0,
          explanation:
            "Confira a conta e, se necessário, devolva pelo recurso oficial da transação.",
        },
        {
          level: "Difícil",
          prompt:
            "Uma pessoa que diz ser suporte pede acesso remoto ao seu celular. O que fazer?",
          options: [
            "Recusar e procurar o suporte por canal oficial",
            "Instalar o app enviado sem verificar",
            "Mostrar códigos de acesso",
            "Desativar a proteção da conta",
          ],
          answer: 0,
          explanation:
            "Falso suporte pode controlar o aparelho; procure a empresa por canais conhecidos.",
        },
        {
          level: "Difícil",
          prompt:
            "Você recebeu um boleto por mensagem e vai pagar. Qual conferência é importante?",
          options: [
            "Verificar beneficiário e dados no app antes de confirmar",
            "Confiar apenas no nome do arquivo",
            "Ignorar o valor exibido",
            "Enviar sua senha ao remetente",
          ],
          answer: 0,
          explanation:
            "Boletos falsos podem alterar os dados de pagamento; revise as informações na confirmação.",
        },
      ],
      avaliacao: [
        {
          prompt: "Como agir diante de um link inesperado pedindo senha?",
          options: [
            "Não clicar nem informar a senha",
            "Responder com a senha",
            "Encaminhar a todos",
            "Desativar o bloqueio",
          ],
          answer: 0,
          explanation:
            "Links podem imitar serviços conhecidos para roubar credenciais.",
        },
        {
          prompt: "Por que cada conta importante deve ter uma senha diferente?",
          options: [
            "Para limitar o dano se uma senha vazar",
            "Para que amigos possam entrar",
            "Para evitar ler mensagens",
            "Para deixar o perfil público",
          ],
          answer: 0,
          explanation:
            "Senhas únicas evitam que uma exposição comprometa várias contas.",
        },
        {
          prompt:
            "Quem liga dizendo ser do banco e pede seu código de confirmação. O que fazer?",
          options: [
            "Não informar o código",
            "Ler o código para a pessoa",
            "Enviar foto do cartão",
            "Publicar o código",
          ],
          answer: 0,
          explanation: "Códigos de confirmação não devem ser compartilhados.",
        },
        {
          prompt: "Qual golpe usa SMS com link falso?",
          options: ["Smishing", "Upload", "Planilha", "Videochamada"],
          answer: 0,
          explanation:
            "Smishing é uma tentativa de fraude por mensagem de texto.",
        },
        {
          prompt: "Qual senha é mais resistente a adivinhações?",
          options: [
            "Uma frase longa, única e imprevisível",
            "123456",
            "Nome e aniversário",
            "A palavra senha",
          ],
          answer: 0,
          explanation:
            "Uma senha longa e difícil de adivinhar oferece proteção melhor.",
        },
        {
          prompt: "Para que serve a verificação em duas etapas?",
          options: [
            "Adicionar uma confirmação além da senha",
            "Deixar a senha pública",
            "Permitir acesso sem autorização",
            "Desligar o bloqueio",
          ],
          answer: 0,
          explanation: "A segunda confirmação cria uma barreira adicional.",
        },
        {
          prompt:
            "Uma pessoa pede que você devolva um Pix para outra chave. Qual é a atitude mais segura?",
          options: [
            "Conferir o extrato e usar a devolução da transação no app",
            "Fazer outro Pix sem conferir",
            "Enviar um código recebido",
            "Confiar somente numa captura de tela",
          ],
          answer: 0,
          explanation:
            "A devolução pela transação original ajuda a evitar transferir dinheiro a um golpista.",
        },
        {
          prompt:
            "Um falso suporte pede controle remoto do aparelho. O que fazer?",
          options: [
            "Recusar e contatar a empresa por canal oficial",
            "Instalar o aplicativo sem verificar",
            "Mostrar códigos",
            "Desativar a proteção",
          ],
          answer: 0,
          explanation:
            "Acesso remoto pode permitir que golpistas controlem o dispositivo.",
        },
        {
          prompt: "Antes de pagar um boleto, qual dado revisar na confirmação?",
          options: [
            "Beneficiário e valor",
            "Papel de parede",
            "Volume do toque",
            "Lista de contatos",
          ],
          answer: 0,
          explanation:
            "Confira para quem vai o pagamento e se o valor está correto.",
        },
        {
          prompt:
            "Uma mensagem diz que sua conta será bloqueada em minutos se você não clicar. Como avaliar?",
          options: [
            "Acessar o serviço pelo app oficial, sem usar o link",
            "Clicar por causa da urgência",
            "Responder com a senha",
            "Enviar o código de acesso",
          ],
          answer: 0,
          explanation:
            "A urgência é uma tática comum; verifique por um canal oficial.",
        },
      ],
    },
    curriculo: {
      name: "Currículo Online",
      quiz: [
        {
          level: "Fácil",
          prompt: "Qual dado de contato é útil num currículo?",
          options: [
            "Telefone ou e-mail profissional",
            "Senha do e-mail",
            "Número do cartão bancário",
            "Código de verificação",
          ],
          answer: 0,
          explanation:
            "A pessoa recrutadora precisa de um meio adequado para entrar em contato.",
        },
        {
          level: "Fácil",
          prompt: "O que escrever no objetivo profissional?",
          options: [
            "O tipo de oportunidade que procura",
            "A senha de suas contas",
            "Uma lista de sites visitados",
            "Dados bancários",
          ],
          answer: 0,
          explanation:
            "O objetivo resume a oportunidade profissional desejada.",
        },
        {
          level: "Fácil",
          prompt:
            "Qual ferramenta citada no material permite criar um currículo online?",
          options: ["Canva", "Calculadora", "Relógio", "Lista de chamadas"],
          answer: 0,
          explanation:
            "O material ensina a montar um currículo com modelos do Canva.",
        },
        {
          level: "Médio",
          prompt: "O que incluir ao descrever uma experiência de trabalho?",
          options: [
            "Empresa, cargo, período e atividades",
            "Senhas e códigos",
            "Somente o nome de um amigo",
            "Histórico de navegação",
          ],
          answer: 0,
          explanation:
            "Esses dados ajudam a entender onde e quando você trabalhou e o que fazia.",
        },
        {
          level: "Médio",
          prompt: "Você ainda não tem experiência formal. O que fazer?",
          options: [
            "Destacar formação, habilidades e experiências relevantes reais",
            "Inventar empregos",
            "Deixar todos os campos com senhas",
            "Não colocar nenhum contato",
          ],
          answer: 0,
          explanation:
            "Informações verdadeiras sobre formação e habilidades também são relevantes.",
        },
        {
          level: "Médio",
          prompt:
            "Qual formato é prático para compartilhar um currículo finalizado?",
          options: [
            "Um arquivo PDF revisado",
            "Uma senha em mensagem",
            "Uma foto desfocada da tela",
            "Uma planilha com dados bancários",
          ],
          answer: 0,
          explanation:
            "PDF costuma preservar a aparência do documento ao compartilhar.",
        },
        {
          level: "Difícil",
          prompt:
            "Você vai enviar o currículo por e-mail. Qual mensagem é mais adequada?",
          options: [
            "Assunto claro, apresentação breve e anexo conferido",
            "Mensagem vazia com vários arquivos",
            "Senha da conta no corpo",
            "Documento enviado a destinatários desconhecidos",
          ],
          answer: 0,
          explanation:
            "Uma mensagem profissional e um anexo correto facilitam a avaliação.",
        },
        {
          level: "Difícil",
          prompt:
            "Uma vaga pede uma taxa para garantir entrevista. O que fazer?",
          options: [
            "Desconfiar e verificar a empresa por canais oficiais",
            "Pagar sem pesquisar",
            "Enviar os dados do cartão",
            "Compartilhar o código do banco",
          ],
          answer: 0,
          explanation:
            "Cobranças antecipadas por vaga podem ser sinal de golpe.",
        },
        {
          level: "Difícil",
          prompt:
            "Seu currículo inclui endereço completo e outros dados sensíveis. O que avaliar?",
          options: [
            "Manter só os dados necessários para contato",
            "Publicar também documentos e senhas",
            "Adicionar sua localização em tempo real",
            "Enviar para todos os grupos",
          ],
          answer: 0,
          explanation:
            "Compartilhe apenas os dados necessários para a candidatura.",
        },
      ],
      avaliacao: [
        {
          prompt: "Qual contato é apropriado para incluir no currículo?",
          options: [
            "Telefone ou e-mail profissional",
            "Senha da conta",
            "Código bancário",
            "Número completo do cartão",
          ],
          answer: 0,
          explanation:
            "Inclua um meio de contato, nunca credenciais ou dados bancários.",
        },
        {
          prompt: "O objetivo profissional deve indicar...",
          options: [
            "A oportunidade que você busca",
            "Sua senha",
            "Seu histórico de navegação",
            "Seu código de acesso",
          ],
          answer: 0,
          explanation: "O objetivo resume o tipo de vaga ou área desejada.",
        },
        {
          prompt: "Qual ferramenta o material sugere para criar currículo?",
          options: ["Canva", "Relógio", "Calculadora", "Agenda telefônica"],
          answer: 0,
          explanation:
            "O guia apresenta o Canva para criar um currículo digital.",
        },
        {
          prompt: "Que informações ajudam a descrever uma experiência?",
          options: [
            "Empresa, cargo, período e atividades",
            "Senhas e códigos",
            "Somente o nome de um contato",
            "Aplicativos usados no celular",
          ],
          answer: 0,
          explanation: "Esses detalhes descrevem a experiência profissional.",
        },
        {
          prompt: "Sem experiência formal, como preencher o currículo?",
          options: [
            "Apresentar formação e habilidades reais",
            "Inventar cargos",
            "Omitir todo contato",
            "Incluir senhas",
          ],
          answer: 0,
          explanation:
            "Informações verdadeiras sobre formação e habilidades podem demonstrar potencial.",
        },
        {
          prompt: "Qual formato costuma preservar a apresentação do currículo?",
          options: [
            "PDF",
            "Código de verificação",
            "Mensagem de voz",
            "Captura desfocada",
          ],
          answer: 0,
          explanation: "PDF tende a manter a formatação ao ser compartilhado.",
        },
        {
          prompt: "O que torna o e-mail de candidatura mais profissional?",
          options: [
            "Assunto claro, texto breve e anexo correto",
            "Assunto vazio e anexos sem conferir",
            "Senha no corpo",
            "Lista de destinatários aleatórios",
          ],
          answer: 0,
          explanation:
            "Uma mensagem objetiva e revisada facilita a análise da candidatura.",
        },
        {
          prompt:
            "Uma vaga promete contratação após pagamento de taxa. Como agir?",
          options: [
            "Verificar a empresa e desconfiar da cobrança",
            "Pagar imediatamente",
            "Enviar os dados do cartão",
            "Compartilhar código bancário",
          ],
          answer: 0,
          explanation: "Cobranças antecipadas podem indicar fraude de emprego.",
        },
        {
          prompt: "Quais dados pessoais são mais adequados no currículo?",
          options: [
            "Somente os necessários para contato e candidatura",
            "Senhas e códigos",
            "Localização em tempo real",
            "Dados completos do cartão",
          ],
          answer: 0,
          explanation: "Limitar dados reduz a exposição desnecessária.",
        },
        {
          prompt: "Antes de enviar o currículo, o que revisar?",
          options: [
            "Ortografia, informações de contato e arquivo anexado",
            "Sua senha de e-mail",
            "O volume do telefone",
            "A lista de redes Wi-Fi",
          ],
          answer: 0,
          explanation:
            "A revisão evita erros de contato e envio do arquivo errado.",
        },
      ],
    },
    linkedin: {
      name: "LinkedIn Iniciante",
      quiz: [
        {
          level: "Fácil",
          prompt: "Qual é o foco principal do LinkedIn?",
          options: [
            "Conexões profissionais e oportunidades de trabalho",
            "Editar vídeos curtos",
            "Fazer chamadas telefônicas",
            "Guardar arquivos do celular",
          ],
          answer: 0,
          explanation:
            "O LinkedIn é uma rede voltada ao perfil e às relações profissionais.",
        },
        {
          level: "Fácil",
          prompt: "O que um título profissional no perfil deve mostrar?",
          options: [
            "Sua área ou atuação",
            "Sua senha",
            "O código do banco",
            "Sua localização ao vivo",
          ],
          answer: 0,
          explanation:
            "O título ajuda outras pessoas a entenderem sua atuação profissional.",
        },
        {
          level: "Fácil",
          prompt: "Para que serve a seção de experiência do perfil?",
          options: [
            "Apresentar trabalhos e atividades profissionais",
            "Guardar senhas",
            "Publicar dados do cartão",
            "Mostrar chamadas perdidas",
          ],
          answer: 0,
          explanation:
            "A experiência descreve funções e atividades realizadas.",
        },
        {
          level: "Médio",
          prompt: "Como tornar um perfil mais completo?",
          options: [
            "Preencher as seções relevantes com informações verdadeiras",
            "Deixar tudo em branco",
            "Usar uma senha como título",
            "Adicionar dados bancários",
          ],
          answer: 0,
          explanation:
            "Um perfil completo e verdadeiro apresenta melhor suas qualificações.",
        },
        {
          level: "Médio",
          prompt: "O que o modo 'disponível para oportunidades' comunica?",
          options: [
            "Que você está aberto a conversar sobre oportunidades",
            "Que sua senha está disponível",
            "Que qualquer pessoa pode usar sua conta",
            "Que você aceitou uma vaga",
          ],
          answer: 0,
          explanation:
            "A configuração sinaliza interesse em oportunidades, sem garantir contratação.",
        },
        {
          level: "Médio",
          prompt:
            "Qual mensagem acompanha melhor um pedido de conexão profissional?",
          options: [
            "Uma apresentação breve explicando o motivo",
            "Sua senha de e-mail",
            "Um pedido de transferência",
            "Um código de confirmação",
          ],
          answer: 0,
          explanation:
            "Uma nota breve e contextualizada torna o contato mais claro.",
        },
        {
          level: "Difícil",
          prompt:
            "Um recrutador pede pagamento para liberar uma vaga no LinkedIn. O que fazer?",
          options: [
            "Não pagar e verificar a empresa por canal oficial",
            "Pagar para garantir a entrevista",
            "Enviar dados do cartão",
            "Compartilhar códigos da conta",
          ],
          answer: 0,
          explanation:
            "Cobranças para liberar vagas podem ser golpes; confirme a oportunidade.",
        },
        {
          level: "Difícil",
          prompt:
            "Você recebeu uma mensagem sobre vaga com link para formulário que pede documentos e senha. Como agir?",
          options: [
            "Verificar a empresa e não enviar senha",
            "Preencher todos os campos imediatamente",
            "Enviar o código de verificação",
            "Publicar os documentos no perfil",
          ],
          answer: 0,
          explanation:
            "Empregadores não precisam da sua senha; valide o processo antes de enviar documentos.",
        },
        {
          level: "Difícil",
          prompt: "Qual prática ajuda a manter o perfil confiável?",
          options: [
            "Manter dados profissionais atualizados e verificáveis",
            "Inventar qualificações",
            "Copiar a senha de outra pessoa",
            "Aceitar qualquer contato sem olhar",
          ],
          answer: 0,
          explanation:
            "Informações precisas e atualizadas fortalecem a confiança no perfil.",
        },
      ],
      avaliacao: [
        {
          prompt: "Qual é o principal propósito do LinkedIn?",
          options: [
            "Conexões profissionais e oportunidades",
            "Editar fotos",
            "Fazer ligações telefônicas",
            "Guardar músicas",
          ],
          answer: 0,
          explanation: "A rede é voltada à vida profissional.",
        },
        {
          prompt: "O que informar no título profissional?",
          options: [
            "Sua área ou atuação",
            "Sua senha",
            "Código bancário",
            "Localização em tempo real",
          ],
          answer: 0,
          explanation: "O título resume sua atuação profissional.",
        },
        {
          prompt: "O que é apresentado na seção de experiência?",
          options: [
            "Trabalhos e atividades profissionais",
            "Senhas de contas",
            "Dados completos do cartão",
            "Chamadas recebidas",
          ],
          answer: 0,
          explanation: "Essa seção registra experiências de trabalho.",
        },
        {
          prompt: "Como completar o perfil de forma confiável?",
          options: [
            "Preencher seções relevantes com dados verdadeiros",
            "Deixar tudo vazio",
            "Usar a senha como título",
            "Adicionar dados bancários",
          ],
          answer: 0,
          explanation:
            "Informações corretas ajudam recrutadores a entender o perfil.",
        },
        {
          prompt:
            "O que indica a configuração de disponibilidade para oportunidades?",
          options: [
            "Interesse em conversar sobre vagas",
            "Garantia de emprego",
            "Senha pública",
            "Acesso livre à conta",
          ],
          answer: 0,
          explanation:
            "A configuração sinaliza abertura, mas não garante contratação.",
        },
        {
          prompt: "O que incluir num pedido de conexão profissional?",
          options: [
            "Uma breve apresentação e o motivo do contato",
            "Senha de e-mail",
            "Pedido de transferência",
            "Código de acesso",
          ],
          answer: 0,
          explanation:
            "Uma mensagem contextualizada esclarece por que você quer se conectar.",
        },
        {
          prompt:
            "Uma vaga cobra para liberar entrevista. Qual é a atitude adequada?",
          options: [
            "Não pagar e verificar a empresa",
            "Pagar sem pesquisar",
            "Enviar os dados do cartão",
            "Compartilhar seu código",
          ],
          answer: 0,
          explanation: "Cobrança antecipada por vaga é um sinal de alerta.",
        },
        {
          prompt:
            "Um recrutador envia um formulário que pede sua senha. O que fazer?",
          options: [
            "Não enviar senha e confirmar o processo com a empresa",
            "Preencher imediatamente",
            "Enviar o código de verificação",
            "Publicar os documentos no perfil",
          ],
          answer: 0,
          explanation:
            "Senha é secreta; valide a oportunidade antes de compartilhar informações.",
        },
        {
          prompt: "O que aumenta a confiança no perfil?",
          options: [
            "Informações profissionais verdadeiras e atualizadas",
            "Qualificações inventadas",
            "Senha de outra pessoa",
            "Aceitar todo pedido sem conferir",
          ],
          answer: 0,
          explanation: "Dados verificáveis tornam o perfil mais confiável.",
        },
        {
          prompt:
            "Você quer se candidatar a uma vaga. Qual passo ajuda a evitar fraude?",
          options: [
            "Conferir a vaga e a empresa em canais oficiais",
            "Enviar documentos a qualquer perfil",
            "Pagar uma taxa por mensagem",
            "Compartilhar a senha da conta",
          ],
          answer: 0,
          explanation:
            "Verifique a oportunidade e a empresa antes de enviar dados.",
        },
      ],
    },
    excel: {
      name: "Excel e Planilhas",
      quiz: [
        {
          level: "Fácil",
          prompt: "O que é uma célula numa planilha?",
          options: [
            "O cruzamento de uma linha com uma coluna",
            "Uma página da internet",
            "Um botão do celular",
            "Uma senha",
          ],
          answer: 0,
          explanation:
            "Cada célula fica na interseção de uma linha e uma coluna.",
        },
        {
          level: "Fácil",
          prompt: "Como as linhas de uma planilha costumam ser identificadas?",
          options: [
            "Por números",
            "Por cores apenas",
            "Por senhas",
            "Por ícones de bateria",
          ],
          answer: 0,
          explanation:
            "Linhas são identificadas por números; colunas usam letras.",
        },
        {
          level: "Fácil",
          prompt: "Qual caractere inicia uma fórmula comum em planilha?",
          options: ["=", "#", "?", "&"],
          answer: 0,
          explanation:
            "O sinal de igual indica que a célula deve calcular uma fórmula.",
        },
        {
          level: "Médio",
          prompt: "O que faz a função SOMA numa planilha?",
          options: [
            "Adiciona valores",
            "Apaga a planilha",
            "Muda a cor do celular",
            "Envia um e-mail",
          ],
          answer: 0,
          explanation: "SOMA calcula o total dos valores selecionados.",
        },
        {
          level: "Médio",
          prompt: "Qual referência identifica a coluna A e a linha 1?",
          options: ["A1", "1A", "AA", "A-"],
          answer: 0,
          explanation:
            "A referência combina a letra da coluna com o número da linha.",
        },
        {
          level: "Médio",
          prompt: "O que é um intervalo como A1:A5?",
          options: [
            "Um conjunto de células de A1 até A5",
            "Uma senha",
            "Uma página da web",
            "Um tipo de gráfico",
          ],
          answer: 0,
          explanation:
            "Os dois-pontos indicam um intervalo contínuo entre as células.",
        },
        {
          level: "Difícil",
          prompt:
            "Você quer somar despesas nas células B2 até B8. Qual fórmula corresponde?",
          options: [
            "=SOMA(B2:B8)",
            "=B2+B8 apenas",
            "SOMA B2-B8",
            "=APAGAR(B2:B8)",
          ],
          answer: 0,
          explanation:
            "SOMA com o intervalo B2:B8 adiciona os valores entre essas células.",
        },
        {
          level: "Difícil",
          prompt:
            "Uma fórmula mostra erro após mover dados. O que conferir primeiro?",
          options: [
            "As referências de célula usadas na fórmula",
            "O volume do computador",
            "A senha do e-mail",
            "A conexão da câmera",
          ],
          answer: 0,
          explanation:
            "Referências que apontam para células vazias ou diferentes podem alterar o cálculo.",
        },
        {
          level: "Difícil",
          prompt: "Qual organização ajuda a controlar um orçamento familiar?",
          options: [
            "Separar descrição, categoria, valor e data em colunas",
            "Misturar tudo numa única célula",
            "Apagar os títulos das colunas",
            "Escrever valores sem identificar o que são",
          ],
          answer: 0,
          explanation: "Colunas claras facilitam revisar e comparar despesas.",
        },
      ],
      avaliacao: [
        {
          prompt: "O que é uma célula?",
          options: [
            "Interseção entre linha e coluna",
            "Um site",
            "Um ícone de bateria",
            "Uma senha",
          ],
          answer: 0,
          explanation:
            "A célula ocupa o cruzamento de uma linha com uma coluna.",
        },
        {
          prompt: "Como as linhas são identificadas numa planilha?",
          options: ["Por números", "Por senhas", "Por fotos", "Por sons"],
          answer: 0,
          explanation: "Linhas usam números e colunas usam letras.",
        },
        {
          prompt: "Qual símbolo normalmente inicia uma fórmula?",
          options: ["=", "?", "#", "&"],
          answer: 0,
          explanation:
            "O sinal de igual informa que a célula contém um cálculo.",
        },
        {
          prompt: "Para que serve SOMA?",
          options: [
            "Adicionar valores",
            "Apagar linhas",
            "Abrir um navegador",
            "Enviar mensagens",
          ],
          answer: 0,
          explanation: "SOMA calcula a adição de valores selecionados.",
        },
        {
          prompt: "Qual é a referência da coluna A, linha 1?",
          options: ["A1", "1A", "A-1", "AA"],
          answer: 0,
          explanation:
            "A referência usa letra da coluna seguida pelo número da linha.",
        },
        {
          prompt: "O que indica A1:A5 numa fórmula?",
          options: [
            "O intervalo entre as células A1 e A5",
            "Uma senha",
            "Uma página de internet",
            "Um arquivo de imagem",
          ],
          answer: 0,
          explanation: "O intervalo inclui as células entre A1 e A5.",
        },
        {
          prompt: "Como somar os valores de B2 até B8?",
          options: ["=SOMA(B2:B8)", "=APAGAR(B2:B8)", "SOMA B2-B8", "=B2:B8"],
          answer: 0,
          explanation: "A função soma recebe o intervalo que será adicionado.",
        },
        {
          prompt: "Uma fórmula apresenta resultado inesperado. O que conferir?",
          options: [
            "As referências às células",
            "A cor do aparelho",
            "A senha do e-mail",
            "O histórico de chamadas",
          ],
          answer: 0,
          explanation:
            "Referências incorretas alteram os valores usados no cálculo.",
        },
        {
          prompt: "Como organizar dados de um orçamento?",
          options: [
            "Usar colunas separadas para descrição, categoria, valor e data",
            "Misturar todos os dados numa célula",
            "Apagar os títulos",
            "Escrever valores sem contexto",
          ],
          answer: 0,
          explanation:
            "Colunas identificadas facilitam organizar e analisar despesas.",
        },
        {
          prompt:
            "Você digitou um valor na célula errada. O que fazer antes de copiar a fórmula?",
          options: [
            "Corrigir o dado e conferir as referências",
            "Copiar a fórmula sem verificar",
            "Apagar a planilha inteira",
            "Mudar a senha do computador",
          ],
          answer: 0,
          explanation:
            "Dados e referências corretos são necessários para um resultado confiável.",
        },
      ],
    },
    governo: {
      name: "Governo Digital",
      quiz: [
        {
          level: "Fácil",
          prompt:
            "Qual é o portal oficial brasileiro para acessar serviços digitais do governo?",
          options: [
            "gov.br",
            "uma rede social qualquer",
            "um link de mensagem sem conferir",
            "um site de sorteios",
          ],
          answer: 0,
          explanation:
            "O portal gov.br reúne serviços digitais do governo federal.",
        },
        {
          level: "Fácil",
          prompt: "Para que serve uma conta Gov.br?",
          options: [
            "Acessar serviços públicos digitais",
            "Abrir a câmera",
            "Enviar mensagens no WhatsApp",
            "Criar uma planilha",
          ],
          answer: 0,
          explanation:
            "A conta permite identificar o usuário em serviços públicos online.",
        },
        {
          level: "Fácil",
          prompt: "O que você nunca deve compartilhar com outra pessoa?",
          options: [
            "A senha da conta",
            "O nome de um serviço público",
            "O endereço do portal oficial",
            "Uma dúvida geral",
          ],
          answer: 0,
          explanation: "A senha é pessoal e protege o acesso à conta.",
        },
        {
          level: "Médio",
          prompt:
            "Você precisa consultar um serviço do INSS. Qual é o caminho mais confiável?",
          options: [
            "Entrar pelo app ou portal oficial",
            "Usar um link de desconhecido",
            "Enviar senha por mensagem",
            "Pagar alguém para revelar o código",
          ],
          answer: 0,
          explanation:
            "Use os canais oficiais para evitar páginas e intermediários falsos.",
        },
        {
          level: "Médio",
          prompt:
            "O que fazer se uma página pública pedir seu código de acesso por telefone?",
          options: [
            "Não informar e verificar o canal oficial",
            "Ditar o código",
            "Publicar o código",
            "Enviar foto do documento a um desconhecido",
          ],
          answer: 0,
          explanation:
            "Códigos de confirmação não devem ser compartilhados com terceiros.",
        },
        {
          level: "Médio",
          prompt:
            "Qual serviço pode ser consultado digitalmente conforme o material?",
          options: [
            "Informações de INSS e FGTS",
            "A bateria do celular",
            "A previsão da câmera",
            "A lista de Wi-Fi do vizinho",
          ],
          answer: 0,
          explanation:
            "O material apresenta consultas de serviços como INSS e FGTS.",
        },
        {
          level: "Difícil",
          prompt:
            "Você recebeu aviso de benefício suspenso com link e pedido de pagamento. Como agir?",
          options: [
            "Acessar o serviço oficial por conta própria e conferir",
            "Pagar pelo link imediatamente",
            "Enviar senha e código",
            "Encaminhar o link aos contatos",
          ],
          answer: 0,
          explanation:
            "Avisos urgentes e pedidos de pagamento podem ser fraude; confirme no canal oficial.",
        },
        {
          level: "Difícil",
          prompt:
            "Um parente pede para você usar sua conta Gov.br para resolver o assunto dele. Qual cuidado é importante?",
          options: [
            "Não compartilhar senha ou código e buscar o procedimento correto",
            "Enviar sua senha por mensagem",
            "Deixar a conta aberta num aparelho público",
            "Publicar o código de acesso",
          ],
          answer: 0,
          explanation:
            "A conta identifica você; credenciais não devem ser compartilhadas.",
        },
        {
          level: "Difícil",
          prompt:
            "Está usando um computador compartilhado para acessar um serviço. O que fazer ao terminar?",
          options: [
            "Sair da conta e não salvar a senha",
            "Deixar a sessão aberta",
            "Salvar senha no navegador",
            "Enviar o código para o próximo usuário",
          ],
          answer: 0,
          explanation:
            "Encerrar a sessão e não salvar a senha protege seus dados no aparelho compartilhado.",
        },
      ],
      avaliacao: [
        {
          prompt: "Qual endereço identifica o portal de serviços do governo?",
          options: [
            "gov.br",
            "um link encurtado desconhecido",
            "um site de sorteio",
            "qualquer rede social",
          ],
          answer: 0,
          explanation: "O portal oficial usa o domínio gov.br.",
        },
        {
          prompt: "Para que serve a conta Gov.br?",
          options: [
            "Acessar serviços públicos digitais",
            "Editar fotos",
            "Fazer chamada de vídeo",
            "Criar senha de Wi-Fi",
          ],
          answer: 0,
          explanation:
            "A conta identifica o usuário em serviços públicos online.",
        },
        {
          prompt: "Qual dado deve permanecer secreto?",
          options: [
            "A senha da conta",
            "O nome do serviço",
            "O endereço do portal",
            "Uma dúvida geral",
          ],
          answer: 0,
          explanation:
            "A senha protege seu acesso e não deve ser compartilhada.",
        },
        {
          prompt: "Como consultar um serviço do INSS com mais segurança?",
          options: [
            "Usar o app ou portal oficial",
            "Clicar em link de desconhecido",
            "Enviar a senha por mensagem",
            "Pagar alguém por um código",
          ],
          answer: 0,
          explanation: "Prefira os canais oficiais do serviço.",
        },
        {
          prompt:
            "Uma pessoa pede seu código de acesso por telefone. Como agir?",
          options: [
            "Não informar e conferir o canal",
            "Ditar o código",
            "Publicar o código",
            "Enviar o documento a um desconhecido",
          ],
          answer: 0,
          explanation: "Códigos de autenticação são pessoais.",
        },
        {
          prompt:
            "Quais informações o material cita como acessíveis por serviços digitais?",
          options: [
            "Consultas de INSS e FGTS",
            "Carga da bateria",
            "Fotos da câmera",
            "Lista de Wi-Fi de terceiros",
          ],
          answer: 0,
          explanation: "O conteúdo menciona consultas de INSS e FGTS.",
        },
        {
          prompt:
            "Um link ameaça suspender seu benefício e cobra uma taxa. O que fazer?",
          options: [
            "Conferir diretamente no portal oficial",
            "Pagar sem verificar",
            "Enviar senha e código",
            "Repassar o link",
          ],
          answer: 0,
          explanation: "Confirme avisos e cobranças em canais oficiais.",
        },
        {
          prompt:
            "Alguém pede sua conta Gov.br para resolver uma questão. O que fazer?",
          options: [
            "Não compartilhar senha ou códigos",
            "Enviar a senha",
            "Publicar o código",
            "Deixar a sessão aberta",
          ],
          answer: 0,
          explanation: "A conta representa sua identidade digital.",
        },
        {
          prompt:
            "Você usou um computador público para consultar um serviço. Ao terminar, deve...",
          options: [
            "Sair da conta e não salvar a senha",
            "Deixar a sessão aberta",
            "Salvar a senha",
            "Enviar o código ao próximo usuário",
          ],
          answer: 0,
          explanation:
            "Encerrar a sessão protege os dados no computador compartilhado.",
        },
        {
          prompt:
            "Uma página de serviço público parece estranha e solicita pagamento fora do portal. Qual é a melhor atitude?",
          options: [
            "Fechar e confirmar o procedimento no canal oficial",
            "Informar dados para continuar",
            "Enviar uma foto do cartão",
            "Compartilhar o código recebido",
          ],
          answer: 0,
          explanation:
            "Use os canais oficiais para confirmar cobranças e procedimentos.",
        },
      ],
    },
    banco: {
      name: "Banco Digital e PIX",
      quiz: [
        {
          level: "Fácil",
          prompt: "O que o Pix permite fazer?",
          options: [
            "Enviar e receber pagamentos",
            "Criar uma conta de e-mail",
            "Editar fotos",
            "Aumentar a memória do celular",
          ],
          answer: 0,
          explanation:
            "Pix é um meio de pagamento e transferência instantânea.",
        },
        {
          level: "Fácil",
          prompt: "O que conferir antes de confirmar uma transferência?",
          options: [
            "Nome do destinatário e valor",
            "Cor do aplicativo",
            "Volume do toque",
            "Papel de parede",
          ],
          answer: 0,
          explanation: "Conferir destinatário e valor ajuda a evitar erros.",
        },
        {
          level: "Fácil",
          prompt:
            "Qual dado não deve ser informado a ninguém para receber um Pix?",
          options: [
            "Senha do banco",
            "Chave Pix",
            "Nome do banco",
            "Nome de quem vai pagar",
          ],
          answer: 0,
          explanation:
            "A chave pode ser compartilhada para receber; a senha deve permanecer secreta.",
        },
        {
          level: "Médio",
          prompt: "Uma chave Pix pode ser qual destas opções?",
          options: [
            "E-mail cadastrado",
            "Senha do aplicativo",
            "Código de verificação",
            "Número do cartão com código de segurança",
          ],
          answer: 0,
          explanation:
            "E-mail pode ser cadastrado como chave Pix; senhas e códigos não são chaves.",
        },
        {
          level: "Médio",
          prompt:
            "Você recebeu um comprovante por mensagem, mas o saldo não mudou. O que fazer?",
          options: [
            "Conferir o extrato no app do banco",
            "Confiar apenas na imagem",
            "Enviar a senha para confirmar",
            "Devolver outro Pix",
          ],
          answer: 0,
          explanation:
            "Comprovantes podem ser falsos; confira a movimentação diretamente na conta.",
        },
        {
          level: "Médio",
          prompt:
            "Uma pessoa diz que fez um Pix por engano e pede devolução. Qual é a prática adequada?",
          options: [
            "Conferir o crédito e usar a opção de devolução da transação",
            "Fazer um novo Pix para outra chave",
            "Enviar um código de acesso",
            "Ignorar o extrato",
          ],
          answer: 0,
          explanation:
            "Use a função de devolução do banco vinculada à transação recebida.",
        },
        {
          level: "Difícil",
          prompt: "Antes de confirmar um Pix por QR Code, o que analisar?",
          options: [
            "Nome do recebedor e valor mostrados pelo banco",
            "Apenas a aparência do código",
            "A mensagem que enviou o QR",
            "O nível de bateria",
          ],
          answer: 0,
          explanation:
            "Confira os dados exibidos pelo banco antes de autorizar o pagamento.",
        },
        {
          level: "Difícil",
          prompt:
            "O banco liga e pede para você transferir o saldo para uma 'conta segura'. O que fazer?",
          options: [
            "Desconfiar e ligar para o banco pelo número oficial",
            "Transferir imediatamente",
            "Informar senha e código",
            "Seguir o link enviado",
          ],
          answer: 0,
          explanation:
            "Bancos não devem pedir transferência para proteger saldo; confirme por canal oficial.",
        },
        {
          level: "Difícil",
          prompt:
            "Você percebeu que enviou um Pix para a pessoa errada. Qual próximo passo é mais adequado?",
          options: [
            "Contatar o banco pelo app ou canal oficial",
            "Enviar outra transferência a qualquer pessoa",
            "Compartilhar sua senha",
            "Apagar o comprovante e esperar",
          ],
          answer: 0,
          explanation:
            "Procure imediatamente o banco por canal oficial para receber orientação.",
        },
      ],
      avaliacao: [
        {
          prompt: "Para que serve o Pix?",
          options: [
            "Enviar e receber pagamentos",
            "Criar e-mail",
            "Editar planilhas",
            "Aumentar a memória",
          ],
          answer: 0,
          explanation: "Pix é um meio de pagamento e transferência.",
        },
        {
          prompt: "O que conferir antes de autorizar um Pix?",
          options: [
            "Destinatário e valor",
            "Cor do aplicativo",
            "Volume do telefone",
            "Papel de parede",
          ],
          answer: 0,
          explanation:
            "Conferir os dados ajuda a evitar transferências incorretas.",
        },
        {
          prompt: "O que nunca compartilhar para receber um Pix?",
          options: [
            "Senha bancária",
            "Chave Pix",
            "Nome do banco",
            "Nome do pagador",
          ],
          answer: 0,
          explanation:
            "Senha é secreta; a chave pode ser compartilhada para receber.",
        },
        {
          prompt: "Qual item pode ser cadastrado como chave Pix?",
          options: [
            "E-mail",
            "Senha do banco",
            "Código de autenticação",
            "Código de segurança do cartão",
          ],
          answer: 0,
          explanation: "E-mail é uma das opções de chave Pix.",
        },
        {
          prompt:
            "Alguém envia um comprovante, mas você não vê o valor na conta. O que conferir?",
          options: [
            "O extrato no aplicativo do banco",
            "Somente a captura de tela",
            "Sua senha por mensagem",
            "Outro Pix de devolução",
          ],
          answer: 0,
          explanation:
            "Verifique o crédito no próprio banco; imagens podem ser falsificadas.",
        },
        {
          prompt: "Como devolver um Pix recebido por engano?",
          options: [
            "Usar a devolução vinculada à transação no app do banco",
            "Enviar um novo Pix para uma chave indicada",
            "Passar código de segurança",
            "Ignorar a movimentação",
          ],
          answer: 0,
          explanation:
            "A devolução pela transação original reduz o risco de enviar dinheiro para outra pessoa.",
        },
        {
          prompt:
            "O banco mostra dados antes de confirmar um pagamento por QR Code. O que revisar?",
          options: [
            "Beneficiário e valor",
            "A cor do código",
            "A mensagem do remetente",
            "A carga da bateria",
          ],
          answer: 0,
          explanation:
            "Confirme os dados apresentados pelo banco antes de autorizar.",
        },
        {
          prompt:
            "Uma ligação pede que você transfira seu dinheiro para uma conta segura. O que fazer?",
          options: [
            "Não transferir e ligar ao banco pelo canal oficial",
            "Transferir imediatamente",
            "Informar senha e código",
            "Abrir qualquer link enviado",
          ],
          answer: 0,
          explanation:
            "A promessa de proteger saldo por transferência é um sinal de golpe.",
        },
        {
          prompt:
            "Você enviou um Pix para a pessoa errada. Qual é o primeiro canal de ajuda?",
          options: [
            "O banco pelo app ou contato oficial",
            "Um desconhecido em rede social",
            "Um link recebido por SMS",
            "O grupo de mensagens",
          ],
          answer: 0,
          explanation:
            "Entre em contato com o banco imediatamente por um canal confiável.",
        },
        {
          prompt:
            "Uma pessoa afirma ter devolvido um Pix e pede que você informe um código. Como agir?",
          options: [
            "Não informar códigos e conferir a conta diretamente",
            "Enviar o código",
            "Compartilhar a senha",
            "Fazer uma nova transferência",
          ],
          answer: 0,
          explanation:
            "Códigos de segurança nunca devem ser compartilhados; confira a movimentação no app.",
        },
      ],
    },
  },
};
