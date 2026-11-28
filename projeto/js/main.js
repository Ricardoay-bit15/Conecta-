(function ($) {
  "use strict";

  // Spinner
  var spinner = function () {
    setTimeout(function () {
      var spinnerEl = document.getElementById("spinner");
      if (spinnerEl) {
        spinnerEl.classList.remove("show");
      }
    }, 1);
  };
  spinner();
  if (typeof WOW !== "undefined") {
    new WOW().init();
  }

  // Sticky Navbar
  $(window).scroll(function () {
    if ($(this).scrollTop() > 300) {
      $(".sticky-top").css("top", "0px");
    } else {
      $(".sticky-top").css("top", "-100px");
    }
  });

  // Dados dos cursos, módulos e submódulos
  const coursesData = {
    featured: {
      moduleId: "email",
      submoduleId: "email-intro",
    },
    modules: [
      {
        id: "email",
        name: "Criando seu Email",
        category: "comunicacao",
        description:
          "Aprenda a criar, gerenciar e usar seu email com segurança",
        icon: "📧",
        submodules: [
          {
            id: "email-intro",
            title: "O que é Email e para que serve?",
            videoUrl: "https://www.youtube.com/embed/KQg8qbkOE5o",
            videoWatchUrl: "https://www.youtube.com/watch?v=KQg8qbkOE5o",
            videoCredit: "Crédito: annynoticias (YouTube)",
            pdfUrl: "documents/04_criando_seu_email.pdf",
            featured: true,
          },
          {
            id: "email-criar",
            title: "Criando seu Primeiro Email",
            videoUrl: "https://www.youtube.com/embed/I81ZCxFGsuU",
            videoWatchUrl: "https://www.youtube.com/watch?v=I81ZCxFGsuU",
            videoCredit: "Crédito: annynoticias (YouTube)",
            pdfUrl: "documents/04_criando_seu_email.pdf",
          },
          {
            id: "email-seguranca",
            title: "Segurança do Email",
            videoUrl: "https://www.youtube.com/embed/IijbCRtkLB8",
            videoWatchUrl: "https://www.youtube.com/watch?v=IijbCRtkLB8",
            videoCredit: "Crédito: KingHost (YouTube)",
            pdfUrl: "documents/04_criando_seu_email.pdf",
          },
        ],
      },
      {
        id: "redes",
        name: "Redes Sociais",
        category: "comunicacao",
        description:
          "Entenda e use as principais redes sociais de forma segura",
        icon: "📱",
        submodules: [
          {
            id: "redes-intro",
            title: "Introdução às Redes Sociais",
            videoUrl: "https://www.youtube.com/embed/BszYeoeiHF0",
            videoWatchUrl: "https://www.youtube.com/watch?v=BszYeoeiHF0",
            videoCredit:
              "Crédito: Vivo (YouTube). Substitui o link enviado, que estava indisponível.",
            pdfUrl: "documents/07_redes_sociais.pdf",
          },
          {
            id: "redes-facebook",
            title: "Facebook: Como Usar",
            videoUrl: "https://www.youtube.com/embed/iPWn1LHj8ME",
            videoWatchUrl: "https://www.youtube.com/watch?v=iPWn1LHj8ME",
            videoCredit: "Crédito: VIVO (YouTube)",
            pdfUrl: "documents/07_redes_sociais.pdf",
          },
          {
            id: "redes-seguranca",
            title: "Segurança nas Redes Sociais",
            videoUrl: "https://www.youtube.com/embed/GvpMLrbCtz4",
            videoWatchUrl: "https://www.youtube.com/watch?v=GvpMLrbCtz4",
            videoCredit: "Crédito: SimplificandoCelular (YouTube)",
            pdfUrl: "documents/07_redes_sociais.pdf",
          },
        ],
      },
      {
        id: "seguranca",
        name: "Segurança Online",
        category: "seguranca",
        description: "Proteja-se na internet e evite fraudes e golpes",
        icon: "🔒",
        submodules: [
          {
            id: "seg-intro",
            title: "Segurança Básica na Internet",
            videoUrl: "https://www.youtube.com/embed/pHcjLy9uROs",
            videoWatchUrl: "https://www.youtube.com/watch?v=pHcjLy9uROs",
            videoCredit: "Crédito: Simplificando Celular (YouTube)",
            pdfUrl: "documents/06_seguranca_online.pdf",
          },
          {
            id: "seg-senhas",
            title: "Criando Senhas Seguras",
            videoUrl: "https://www.youtube.com/embed/5iDGQx4dwsY",
            videoWatchUrl: "https://www.youtube.com/watch?v=5iDGQx4dwsY",
            videoCredit: "Crédito: NexoJornalBR (YouTube)",
            pdfUrl: "documents/06_seguranca_online.pdf",
          },
          {
            id: "seg-fraudes",
            title: "Evitando Fraudes Online",
            videoUrl: "https://www.youtube.com/embed/4M5nwihkql4",
            videoWatchUrl: "https://www.youtube.com/watch?v=4M5nwihkql4",
            videoCredit: "Crédito: BancoCentralBR (YouTube)",
            pdfUrl: "documents/06_seguranca_online.pdf",
          },
        ],
      },
      {
        id: "celular",
        name: "Fundamentos do Celular",
        category: "aparelho",
        description:
          "Aprenda o básico de como usar um celular e suas principais funções",
        icon: "📱",
        submodules: [
          {
            id: "celular-intro",
            title: "Como Usar seu Celular",
            videoUrl: "https://www.youtube.com/embed/Rpc14w5wtpQ",
            videoWatchUrl: "https://www.youtube.com/watch?v=Rpc14w5wtpQ",
            videoCredit: "Crédito: Simplificando Celular (YouTube)",
            pdfUrl: "documents/01_como_usar_celular.pdf",
            featured: true,
          },
          {
            id: "celular-botoes",
            title: "Conhecendo os Botões",
            videoUrl: "https://www.youtube.com/embed/ZoXvghE0y7s",
            videoWatchUrl: "https://www.youtube.com/watch?v=ZoXvghE0y7s",
            videoCredit: "Crédito: Simplificando Celular (YouTube)",
            pdfUrl: "documents/01_como_usar_celular.pdf",
          },
          {
            id: "celular-config",
            title: "Configurações Básicas",
            videoUrl: "https://www.youtube.com/embed/D2AL0w3NRNM",
            videoWatchUrl: "https://www.youtube.com/watch?v=D2AL0w3NRNM",
            videoCredit: "Crédito: Simplificando Celular (YouTube)",
            pdfUrl: "documents/01_como_usar_celular.pdf",
          },
        ],
      },
      {
        id: "fotos",
        name: "Fotos e Vídeos",
        category: "aparelho",
        description:
          "Aprenda a capturar, editar e organizar suas fotos e vídeos",
        icon: "📷",
        submodules: [
          {
            id: "fotos-intro",
            title: "Capturando Fotos e Vídeos",
            videoUrl: "https://www.youtube.com/embed/8J_p9txZYuc",
            videoWatchUrl: "https://www.youtube.com/watch?v=8J_p9txZYuc",
            videoCredit: "Crédito: CursoRápido (YouTube)",
            pdfUrl: "documents/02_tirando_fotos_e_videos.pdf",
            featured: true,
          },
          {
            id: "fotos-galeria",
            title: "Organizando Sua Galeria",
            videoUrl: "https://www.youtube.com/embed/fMxryfJLBY0",
            videoWatchUrl: "https://www.youtube.com/watch?v=fMxryfJLBY0",
            videoCredit: "Crédito: Simplificando Celular (YouTube)",
            pdfUrl: "documents/02_tirando_fotos_e_videos.pdf",
          },
          {
            id: "fotos-edicao",
            title: "Editando Seus Conteúdos",
            videoUrl: "https://www.youtube.com/embed/DqAHaTGknSQ",
            videoWatchUrl: "https://www.youtube.com/watch?v=DqAHaTGknSQ",
            videoCredit: "Crédito: Simplificando Celular (YouTube)",
            pdfUrl: "documents/02_tirando_fotos_e_videos.pdf",
          },
        ],
      },
      {
        id: "whatsapp",
        name: "WhatsApp Iniciante",
        category: "comunicacao",
        description:
          "Comece do zero com WhatsApp e aprenda a se comunicar facilmente",
        icon: "💬",
        submodules: [
          {
            id: "whatsapp-intro",
            title: "Começando com WhatsApp",
            videoUrl: "https://www.youtube.com/embed/IEcwQ46bnWk",
            videoWatchUrl: "https://www.youtube.com/watch?v=IEcwQ46bnWk",
            videoCredit: "Crédito: onloading (YouTube)",
            pdfUrl: "documents/03_whatsapp_do_zero.pdf",
            featured: true,
          },
          {
            id: "whatsapp-mensagens",
            title: "Enviando Mensagens",
            videoUrl: "https://www.youtube.com/embed/rwuCmPJrFfk",
            videoWatchUrl: "https://www.youtube.com/watch?v=rwuCmPJrFfk",
            videoCredit: "Crédito: VIVO (YouTube)",
            pdfUrl: "documents/03_whatsapp_do_zero.pdf",
          },
          {
            id: "whatsapp-chamadas",
            title: "Ligações e Videochamadas",
            pdfUrl: "documents/03_whatsapp_do_zero.pdf",
          },
        ],
      },
      {
        id: "internet",
        name: "Navegação na Internet",
        category: "aparelho",
        description:
          "Aprenda a navegar com segurança e encontrar tudo que precisa na web",
        icon: "🌐",
        submodules: [
          {
            id: "internet-intro",
            title: "Navegando a Internet",
            videoUrl: "https://www.youtube.com/embed/k5aD9ABAlA4",
            videoWatchUrl: "https://www.youtube.com/watch?v=k5aD9ABAlA4",
            videoCredit: "Crédito: Simplificando Celular (YouTube)",
            pdfUrl: "documents/05_navegando_na_internet.pdf",
            featured: true,
          },
          {
            id: "internet-buscas",
            title: "Fazendo Buscas Eficientes",
            pdfUrl: "documents/05_navegando_na_internet.pdf",
          },
          {
            id: "internet-favoritos",
            title: "Favoritos e Histórico",
            videoUrl: "https://www.youtube.com/embed/kAkohyrTynM",
            videoWatchUrl: "https://www.youtube.com/watch?v=kAkohyrTynM",
            videoCredit: "Crédito: ConectaNuvem (YouTube)",
            pdfUrl: "documents/05_navegando_na_internet.pdf",
          },
        ],
      },
      {
        id: "curriculo",
        name: "Currículo Online",
        category: "seguranca",
        description:
          "Crie e compartilhe seu currículo profissional na internet",
        icon: "📝",
        submodules: [
          {
            id: "curriculo-intro",
            title: "Criando Seu Currículo Digital",
            videoUrl: "https://www.youtube.com/embed/-OZImFrCgpY",
            videoWatchUrl: "https://www.youtube.com/watch?v=-OZImFrCgpY",
            videoCredit: "Crédito: Carol Indica (YouTube)",
            pdfUrl: "documents/08_curriculo_online.pdf",
            featured: true,
          },
          {
            id: "curriculo-formatacao",
            title: "Formatação Profissional",
            pdfUrl: "documents/08_curriculo_online.pdf",
          },
          {
            id: "curriculo-compartilhamento",
            title: "Compartilhando Online",
            pdfUrl: "documents/08_curriculo_online.pdf",
          },
        ],
      },
      {
        id: "linkedin",
        name: "LinkedIn Iniciante",
        category: "seguranca",
        description:
          "Conheça e domine a rede profissional mais importante do mundo",
        icon: "💼",
        submodules: [
          {
            id: "linkedin-intro",
            title: "Primeiros Passos no LinkedIn",
            videoUrl: "https://www.youtube.com/embed/cN2tNMGI6gM",
            videoWatchUrl: "https://www.youtube.com/watch?v=cN2tNMGI6gM",
            videoCredit: "Crédito: empregodomagnetico (YouTube)",
            pdfUrl: "documents/09_linkedin_para_iniciantes.pdf",
            featured: true,
          },
          {
            id: "linkedin-perfil",
            title: "Construindo Seu Perfil",
            pdfUrl: "documents/09_linkedin_para_iniciantes.pdf",
          },
          {
            id: "linkedin-conexoes",
            title: "Conectando Profissionalmente",
            videoUrl: "https://www.youtube.com/embed/bQiSRAuLLAc",
            videoWatchUrl: "https://www.youtube.com/watch?v=bQiSRAuLLAc",
            videoCredit: "Crédito: BiaNobregaOficial (YouTube)",
            pdfUrl: "documents/09_linkedin_para_iniciantes.pdf",
          },
        ],
      },
      {
        id: "excel",
        name: "Excel e Planilhas",
        category: "seguranca",
        description:
          "Aprenda a criar e trabalhar com planilhas eletrônicas de forma eficiente",
        icon: "📊",
        submodules: [
          {
            id: "excel-intro",
            title: "Introdução a Planilhas",
            videoUrl: "https://www.youtube.com/embed/KbZ63GxD8wk",
            videoWatchUrl: "https://www.youtube.com/watch?v=KbZ63GxD8wk",
            videoCredit: "Crédito: Hashtag Treinamentos (YouTube)",
            pdfUrl: "documents/10_excel_planilhas.pdf",
            featured: true,
          },
          {
            id: "excel-criacao",
            title: "Criando e Formatando",
            pdfUrl: "documents/10_excel_planilhas.pdf",
          },
          {
            id: "excel-formulas",
            title: "Fórmulas Básicas",
            videoUrl: "https://www.youtube.com/embed/pSbT1gvLDRM",
            videoWatchUrl: "https://www.youtube.com/watch?v=pSbT1gvLDRM",
            videoCredit: "Crédito: cursodexcelonline (YouTube)",
            pdfUrl: "documents/10_excel_planilhas.pdf",
          },
        ],
      },
      {
        id: "governo",
        name: "Governo Digital",
        category: "seguranca",
        description:
          "Acesse serviços públicos e documentos pelo computador de forma segura",
        icon: "🏛️",
        submodules: [
          {
            id: "governo-intro",
            title: "Serviços Governamentais Online",
            videoUrl: "https://www.youtube.com/embed/HIkC8jnbQ0g",
            videoWatchUrl: "https://www.youtube.com/watch?v=HIkC8jnbQ0g",
            videoCredit: "Crédito: PCDICAS (YouTube)",
            pdfUrl: "documents/11_governo_digital.pdf",
            featured: true,
          },
          {
            id: "governo-portais",
            title: "Acessando Portais Públicos",
            pdfUrl: "documents/11_governo_digital.pdf",
          },
          {
            id: "governo-documentos",
            title: "Documentos Digitais",
            videoUrl: "https://www.youtube.com/embed/jz3Tc_PXToI",
            videoWatchUrl: "https://www.youtube.com/watch?v=jz3Tc_PXToI",
            videoCredit: "Crédito: luisaacorretora (YouTube)",
            pdfUrl: "documents/11_governo_digital.pdf",
          },
        ],
      },
      {
        id: "banco",
        name: "Banco Digital e PIX",
        category: "seguranca",
        description:
          "Aprenda a usar banco digital e PIX para suas transferências",
        icon: "🏦",
        submodules: [
          {
            id: "banco-intro",
            title: "Banco Digital e PIX",
            videoUrl: "https://www.youtube.com/embed/RdBwmVuvDCI",
            videoWatchUrl: "https://www.youtube.com/watch?v=RdBwmVuvDCI",
            videoCredit: "Crédito: AcordoCertoOficial (YouTube)",
            pdfUrl: "documents/12_banco_digital_pix.pdf",
            featured: true,
          },
          {
            id: "banco-transferencias",
            title: "Realizando Transferências",
            pdfUrl: "documents/12_banco_digital_pix.pdf",
          },
          {
            id: "banco-seguranca",
            title: "Segurança Bancária",
            pdfUrl: "documents/12_banco_digital_pix.pdf",
          },
        ],
      },
    ],
  };

  // Categorias das seções de módulos
  const categories = [
    {
      id: "aparelho",
      title: "O Aparelho e a Conexão",
      description:
        "Aprenda a como usar seu celular, acessar a internet e se conectar com o mundo digital.",
    },
    {
      id: "comunicacao",
      title: "Comunicação e Redes Sociais",
      description:
        "Descubra como se comunicar online, navegar em redes sociais e usar aplicativos de mensagens.",
    },
    {
      id: "seguranca",
      title: "Segurança e Serviços",
      description:
        "Aprenda a proteger suas informações pessoais e financeiras no ambiente digital.",
    },
  ];

  let currentModuleId = null;
  let currentSubmoduleId = null;
  let lastModuleTrigger = null;

  // Renderizar lista de módulos agrupados por categoria
  function renderModulesList() {
    const container = document.getElementById("modules-sections-container");
    if (!container) return;
    container.innerHTML = "";

    let delayIndex = 0;

    categories.forEach((cat) => {
      const modulesInCategory = coursesData.modules.filter(
        (m) => m.category === cat.id,
      );
      if (modulesInCategory.length === 0) return;

      const section = document.createElement("div");
      section.id = `category-${cat.id}`;
      section.className = "category-section mb-5";

      let cardsHtml = "";
      modulesInCategory.forEach((module) => {
        const delay = (delayIndex * 0.1 + 0.1).toFixed(1);
        delayIndex++;
        cardsHtml += `
          <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="${delay}s">
            <div class="card border-0 shadow-sm h-100 module-card">
              <div class="card-body p-4 text-center">
                <div style="font-size: 3rem; margin-bottom: 1rem">${esc(module.icon)}</div>
                <h5 class="card-title mb-2">${esc(module.name)}</h5>
                <p class="card-text text-muted small mb-3">${esc(module.description)}</p>
                <button type="button" class="btn btn-primary btn-sm" onclick="openModule('${module.id}', this)">
                  Explorar <i class="fa fa-arrow-right ms-1"></i>
                </button>
              </div>
            </div>
          </div>
        `;
      });

      section.innerHTML = `
        <div class="text-center mb-5 wow fadeInUp" data-wow-delay="0.1s">
          <h6 class="section-title bg-white text-center text-primary px-3">
            Módulos
          </h6>
          <h1 class="mb-3">${cat.title}</h1>
          <p class="text-muted mb-0">${cat.description}</p>
        </div>
        <div class="row g-4 justify-content-center">
          ${cardsHtml}
        </div>
      `;

      container.appendChild(section);
    });

    // Reiniciar WOW animation
    new WOW().init();
  }

  // Renderizar cursos populares (3 primeiros módulos) na página inicial
  function renderPopularCourses() {
    const grid = document.getElementById("popular-courses-grid");
    if (!grid) return;
    grid.innerHTML = "";

    coursesData.modules.slice(0, 3).forEach((module, index) => {
      const delay = (index * 0.2 + 0.1).toFixed(1);
      const card = document.createElement("div");
      card.className = "col-lg-4 col-md-6 wow fadeInUp";
      card.setAttribute("data-wow-delay", `${delay}s`);
      card.innerHTML = `
            <div class="card border-0 shadow-sm h-100">
              <div class="card-body p-4 text-center">
                <div style="font-size: 3rem; margin-bottom: 1rem">${esc(module.icon)}</div>
                <h5 class="card-title mb-2">${esc(module.name)}</h5>
                <p class="card-text text-muted small mb-3">${esc(module.description)}</p>
                <button type="button" class="btn btn-primary btn-sm" onclick="window.location.href='courses.html#category-${module.category}'">
                  Ver Curso <i class="fa fa-arrow-right ms-1"></i>
                </button>
              </div>
            </div>
          `;
      grid.appendChild(card);
    });

    new WOW().init();
  }

  // Renderizar submódulos na sidebar
  function renderSubmodulesList(moduleId) {
    const list = document.getElementById("submodules-list");
    const module = coursesData.modules.find((m) => m.id === moduleId);

    if (!module) return;

    list.innerHTML = "";
    const ul = document.createElement("ul");
    ul.className = "list-unstyled mb-0";

    module.submodules.forEach((submodule, index) => {
      const li = document.createElement("li");
      li.innerHTML = `
            <button
              type="button"
              class="list-group-item list-group-item-action border-0 text-start submodule-item ${currentSubmoduleId === submodule.id ? "active" : ""}"
              aria-pressed="${currentSubmoduleId === submodule.id}"
              onclick="selectSubmodule('${moduleId}', '${submodule.id}', event)">
              ${esc(submodule.title)}${sessaoCurso && sessaoCurso.progresso[submodule.id] === "concluido" ? ' <span class="ms-1 text-success" aria-label="etapa concluída">✓</span>' : ""}
            </button>
          `;
      ul.appendChild(li);
    });

    list.appendChild(ul);
  }

  // Abrir módulo
  function openModule(moduleId, trigger) {
    lastModuleTrigger = trigger || document.activeElement;
    currentModuleId = moduleId;
    const module = coursesData.modules.find((m) => m.id === moduleId);

    if (module) {
      // Selecionar primeiro submódulo por padrão
      currentSubmoduleId = module.submodules[0].id;

      // Atualizar título do módulo
      document.getElementById("current-module-title").textContent = module.name;

      // Renderizar lista de submódulos
      renderSubmodulesList(moduleId);

      // Carregar conteúdo do primeiro submódulo
      loadSubmoduleContent(moduleId, currentSubmoduleId);

      // Esconder lista, mostrar detalhado com fade
      const listSection = document.getElementById("modules-list-section");
      const detailSection = document.getElementById("module-detail-section");

      listSection.style.opacity = "0";
      listSection.style.transition = "opacity 0.3s ease";

      setTimeout(() => {
        listSection.style.display = "none";
        detailSection.style.display = "block";
        detailSection.style.opacity = "0";
        document.getElementById("current-module-title").focus();

        setTimeout(() => {
          detailSection.style.transition = "opacity 0.3s ease";
          detailSection.style.opacity = "1";
        }, 10);
      }, 300);
    }
  }

  // Selecionar submódulo
  function selectSubmodule(moduleId, submoduleId, event) {
    currentSubmoduleId = submoduleId;

    // Atualizar estado visual
    document.querySelectorAll(".submodule-item").forEach((item) => {
      item.classList.remove("active");
      item.setAttribute("aria-pressed", "false");
    });

    if (event && event.currentTarget) {
      event.currentTarget.classList.add("active");
      event.currentTarget.setAttribute("aria-pressed", "true");
    }

    // Carregar conteúdo
    loadSubmoduleContent(moduleId, submoduleId);
  }

  // Carregar conteúdo do submódulo
  function loadSubmoduleContent(moduleId, submoduleId) {
    const module = coursesData.modules.find((m) => m.id === moduleId);
    if (!module) return;

    const submodule = module.submodules.find((s) => s.id === submoduleId);

    if (submodule) {
      // Quiz da etapa e prova do módulo (mesma tela do banco: avaliacao.php)
      const quizInfo = infoQuiz(module, submodule);
      const quizPanel = document.getElementById("submodule-quiz-panel");
      const quizMeta = document.getElementById("submodule-quiz-meta");
      const quizLink = document.getElementById("submodule-quiz-link");
      if (quizPanel && quizMeta && quizLink) {
        quizPanel.hidden = !quizInfo;
        if (quizInfo) {
          quizMeta.textContent = `${quizInfo.total} questões para ${submodule.title}.`;
          quizLink.href = quizInfo.href;
          quizLink.textContent = `Iniciar quiz · ${quizInfo.total} questões`;
          quizLink.setAttribute(
            "aria-label",
            `Iniciar quiz de ${submodule.title}, com ${quizInfo.total} questões`,
          );
        }
      }

      const provaInfo = infoProva(module);
      const assessmentPanel = document.getElementById(
        "module-assessment-panel",
      );
      const assessmentMeta = document.getElementById("module-assessment-meta");
      const assessmentLink = document.getElementById("module-assessment-link");
      if (assessmentPanel && assessmentMeta && assessmentLink) {
        assessmentPanel.hidden = !provaInfo;
        if (provaInfo) {
          assessmentMeta.textContent = `${provaInfo.total} questões sobre o conteúdo deste módulo.`;
          assessmentLink.href = provaInfo.href;
          assessmentLink.setAttribute(
            "aria-label",
            `Iniciar prova do módulo ${module.name}, com ${provaInfo.total} questões`,
          );
        }
      }

      // Vídeo (opcional): o título da etapa fica sempre visível
      document.getElementById("submodule-title").textContent = submodule.title;
      const videoSection = document.getElementById("video-section");
      const videoFrame = document.getElementById("video-frame");
      const videoCredit = document.getElementById("video-credit");
      const videoOpenLink = document.getElementById("video-open-link");
      const videoBox = videoFrame.parentElement;

      videoSection.hidden = false;
      if (submodule.videoUrl) {
        videoBox.hidden = false;
        videoFrame.src = submodule.videoUrl;
        videoFrame.title = `Videoaula: ${submodule.title}`;
      } else {
        videoFrame.removeAttribute("src");
        videoBox.hidden = true;
      }
      videoCredit.textContent = submodule.videoCredit || "";
      videoCredit.hidden = !submodule.videoCredit;
      if (submodule.videoWatchUrl) {
        videoOpenLink.hidden = false;
        videoOpenLink.href = submodule.videoWatchUrl;
        videoOpenLink.textContent = /youtube\.com|youtu\.be/.test(
          submodule.videoWatchUrl,
        )
          ? "Abrir vídeo no YouTube"
          : "Abrir vídeo";
      } else {
        videoOpenLink.hidden = true;
      }

      // PDF (opcional)
      const pdfSection = document.getElementById("pdf-section");
      const rawPdfUrl = submodule.pdfUrl || "";
      if (pdfSection) pdfSection.hidden = !rawPdfUrl;
      if (rawPdfUrl) {
        const normalizedPdfUrl = rawPdfUrl.startsWith("/")
          ? rawPdfUrl.slice(1)
          : rawPdfUrl;
        const pdfFileName = normalizedPdfUrl.split("/").pop() || "document.pdf";
        const pdfDownloadBtn = document.getElementById("pdf-download-btn");
        const pdfViewBtn = document.getElementById("pdf-view-btn");
        pdfDownloadBtn.href = normalizedPdfUrl;
        pdfDownloadBtn.download = pdfFileName;
        if (pdfViewBtn) {
          pdfViewBtn.href = normalizedPdfUrl;
        }
      }

      // Atualizar descrição do recomendado
      if (submodule.featured) {
        document.getElementById("featured-rec-description").textContent =
          `Este é um submódulo recomendado para iniciar seus estudos!`;
      }

      aoAbrirEtapa(module.id, submodule.id);
    }
  }

  // Voltar à lista
  function goBackToList() {
    if (origemModuloId) {
      window.location.href = `modulo.php?id=${encodeURIComponent(origemModuloId)}`;
      return;
    }

    const listSection = document.getElementById("modules-list-section");
    const detailSection = document.getElementById("module-detail-section");

    detailSection.style.opacity = "0";
    detailSection.style.transition = "opacity 0.3s ease";

    setTimeout(() => {
      detailSection.style.display = "none";
      listSection.style.display = "block";
      listSection.style.opacity = "0";

      setTimeout(() => {
        listSection.style.transition = "opacity 0.3s ease";
        listSection.style.opacity = "1";
        if (lastModuleTrigger && lastModuleTrigger.isConnected) {
          lastModuleTrigger.focus();
        }
      }, 10);
    }, 300);

    currentModuleId = null;
    currentSubmoduleId = null;
  }

  // Abrir banner recomendado
  function openFeatured(trigger) {
    openModule(coursesData.featured.moduleId, trigger);
  }

  // Renderizar card recomendado
  function renderFeaturedCard() {
    const titleEl = document.getElementById("featured-title");
    const descEl = document.getElementById("featured-description");
    if (!titleEl || !descEl) return;

    const featured = coursesData.featured;
    const module = coursesData.modules.find((m) => m.id === featured.moduleId);
    const submodule = module.submodules.find(
      (s) => s.id === featured.submoduleId,
    );

    titleEl.textContent = submodule.title;
    descEl.textContent = module.description;
  }

  // ---- Integração com o banco: login, progresso e origem (modulo.php) ----
  const API_CURSO = "api_curso.php";
  const parametrosPagina = new URLSearchParams(window.location.search);
  const origemParam = parametrosPagina.get("mid") || "";
  // Só aceita um UUID: o botão Voltar leva a modulo.php?id=<uuid>.
  const origemModuloId = /^[0-9a-f-]{36}$/i.test(origemParam)
    ? origemParam
    : null;
  let sessaoCurso = null; // { csrf, progresso } ou null (sem login)
  let sessaoCursoCarregada = false;
  let sessaoCursoPromessa = null;

  function esc(texto) {
    return String(texto ?? "")
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&#39;");
  }

  // Módulos, etapas, quizzes e provas publicados no banco (api_modulos.php).
  // Sem o servidor PHP, continua valendo o coursesData estático acima.
  let modulosDoBanco = false;

  function carregarModulosDoBanco() {
    const temAreaDeCursos = [
      "modules-sections-container",
      "popular-courses-grid",
      "featured-title",
    ].some((id) => document.getElementById(id));
    if (!temAreaDeCursos) return Promise.resolve(false);

    return fetch("api_modulos.php", { headers: { Accept: "application/json" } })
      .then((res) => {
        const tipo = res.headers.get("content-type") || "";
        return res.ok && tipo.includes("application/json") ? res.json() : null;
      })
      .then((dados) => {
        if (dados && Array.isArray(dados.modules) && dados.modules.length > 0) {
          coursesData.modules = dados.modules;
          coursesData.featured = dados.featured;
          modulosDoBanco = true;
        }
        return modulosDoBanco;
      })
      .catch(() => false);
  }

  function linkAvaliacao(id) {
    const params = new URLSearchParams({ id, origem: "curso" });
    if (origemModuloId) params.set("mid", origemModuloId);
    return `avaliacao.php?${params.toString()}`;
  }

  function infoQuiz(courseModule, courseSubmodule) {
    if (modulosDoBanco) {
      const quiz = courseSubmodule.quiz;
      return quiz && quiz.total > 0
        ? { total: quiz.total, href: linkAvaliacao(quiz.id) }
        : null;
    }
    const quiz = window.CONECTA_SUBMODULE_QUIZZES?.[courseSubmodule.id];
    if (!quiz || quiz.questions.length === 0) return null;
    return {
      total: quiz.questions.length,
      href: `assessment.html?tipo=quiz&modulo=${encodeURIComponent(courseModule.id)}&submodulo=${encodeURIComponent(courseSubmodule.id)}`,
    };
  }

  function infoProva(courseModule) {
    if (modulosDoBanco) {
      const prova = courseModule.prova;
      return prova && prova.total > 0
        ? { total: prova.total, href: linkAvaliacao(prova.id) }
        : null;
    }
    const perguntas =
      window.CONECTA_ASSESSMENTS?.modules?.[courseModule.id]?.avaliacao;
    if (!Array.isArray(perguntas) || perguntas.length === 0) return null;
    return {
      total: perguntas.length,
      href: `assessment.html?tipo=prova&modulo=${encodeURIComponent(courseModule.id)}`,
    };
  }

  // Link direto para uma etapa: courses.html?modulo=<id>&submodulo=<id>
  function abrirEtapaDoLink() {
    const params = new URLSearchParams(window.location.search);
    const courseModule = coursesData.modules.find(
      (m) => m.id === params.get("modulo"),
    );
    if (!courseModule) return;

    openModule(courseModule.id);

    const courseSubmodule = courseModule.submodules.find(
      (s) => s.id === params.get("submodulo"),
    );
    if (courseSubmodule) {
      currentSubmoduleId = courseSubmodule.id;
      renderSubmodulesList(courseModule.id);
      loadSubmoduleContent(courseModule.id, courseSubmodule.id);
    }
  }

  function carregarSessaoCurso() {
    if (!sessaoCursoPromessa) {
      sessaoCursoPromessa = fetch(API_CURSO, {
        credentials: "same-origin",
        headers: { Accept: "application/json" },
      })
        .then((res) => {
          const tipo = res.headers.get("content-type") || "";
          if (!res.ok || res.redirected || !tipo.includes("application/json")) {
            return null;
          }
          return res.json();
        })
        .catch(() => null)
        .then((dados) => {
          sessaoCurso = dados && dados.csrf ? dados : null;
          sessaoCursoCarregada = true;
          return sessaoCurso;
        });
    }
    return sessaoCursoPromessa;
  }

  function atualizarPainelEtapa(moduleId, submoduleId) {
    const painel = document.getElementById("step-progress");
    const statusEl = document.getElementById("step-progress-status");
    const botao = document.getElementById("step-complete-btn");
    if (!painel || !statusEl || !botao) return;

    if (!sessaoCursoCarregada) {
      painel.hidden = true;
      return;
    }
    painel.hidden = false;

    if (!sessaoCurso) {
      statusEl.textContent =
        "Entre na sua conta para salvar seu progresso nesta etapa.";
      botao.hidden = true;
      return;
    }

    const rotulos = {
      nao_iniciado: "Não iniciada",
      em_andamento: "Em andamento",
      concluido: "Concluída",
    };
    const status = sessaoCurso.progresso[submoduleId] || "nao_iniciado";
    statusEl.textContent = `Status da etapa: ${rotulos[status] || rotulos.nao_iniciado}`;
    botao.hidden = status === "concluido";
    botao.disabled = false;
    botao.onclick = () => concluirEtapa(moduleId, submoduleId);
  }

  function enviarProgresso(moduleId, submoduleId, acao) {
    if (!sessaoCurso) return Promise.resolve(null);
    const corpo = new URLSearchParams({
      csrf_token: sessaoCurso.csrf,
      acao: "progresso",
      modulo: moduleId,
      submodulo: submoduleId,
      status: acao,
    });
    return fetch(API_CURSO, {
      method: "POST",
      credentials: "same-origin",
      headers: { Accept: "application/json" },
      body: corpo,
    })
      .then((res) => (res.ok ? res.json() : null))
      .then((dados) => {
        if (dados && dados.status) {
          sessaoCurso.progresso[submoduleId] = dados.status;
          if (currentModuleId === moduleId) renderSubmodulesList(moduleId);
          if (currentSubmoduleId === submoduleId) {
            atualizarPainelEtapa(moduleId, submoduleId);
          }
        }
        return dados;
      })
      .catch(() => null);
  }

  function concluirEtapa(moduleId, submoduleId) {
    const botao = document.getElementById("step-complete-btn");
    if (botao) botao.disabled = true;
    enviarProgresso(moduleId, submoduleId, "concluir").then((dados) => {
      if (!dados && botao) botao.disabled = false;
    });
  }

  function aoAbrirEtapa(moduleId, submoduleId) {
    atualizarPainelEtapa(moduleId, submoduleId);
    carregarSessaoCurso().then((sessao) => {
      // Ignora se o aluno já trocou de etapa enquanto a sessão carregava.
      if (currentSubmoduleId !== submoduleId) return;
      if (currentModuleId === moduleId) renderSubmodulesList(moduleId);
      atualizarPainelEtapa(moduleId, submoduleId);
      if (sessao && !sessao.progresso[submoduleId]) {
        enviarProgresso(moduleId, submoduleId, "iniciar");
      }
    });
  }

  // Expose page actions for inline onclick handlers
  window.openModule = openModule;
  window.selectSubmodule = selectSubmodule;
  window.goBackToList = goBackToList;
  window.openFeatured = openFeatured;

  // Inicializar página (usa os módulos do banco quando disponíveis)
  document.addEventListener("DOMContentLoaded", function () {
    carregarModulosDoBanco().then(function () {
      renderFeaturedCard();
      renderModulesList();
      renderPopularCourses();
      abrirEtapaDoLink();
    });
  });

  // Auto-initialize on DOMContentLoaded if we're on courses page
  document.addEventListener("DOMContentLoaded", function () {
    if (
      document.getElementById("modules-grid") &&
      typeof window.initCoursesPage === "function"
    ) {
      window.initCoursesPage();
    }
  });

  // Dropdown on mouse hover
  const $dropdown = $(".dropdown");
  const $dropdownToggle = $(".dropdown-toggle");
  const $dropdownMenu = $(".dropdown-menu");
  const showClass = "show";

  $(window).on("load resize", function () {
    if (this.matchMedia("(min-width: 992px)").matches) {
      $dropdown.hover(
        function () {
          const $this = $(this);
          $this.addClass(showClass);
          $this.find($dropdownToggle).attr("aria-expanded", "true");
          $this.find($dropdownMenu).addClass(showClass);
        },
        function () {
          const $this = $(this);
          $this.removeClass(showClass);
          $this.find($dropdownToggle).attr("aria-expanded", "false");
          $this.find($dropdownMenu).removeClass(showClass);
        },
      );
    } else {
      $dropdown.off("mouseenter mouseleave");
    }
  });

  // Back to top button
  $(window).scroll(function () {
    if ($(this).scrollTop() > 300) {
      $(".back-to-top").fadeIn("slow");
    } else {
      $(".back-to-top").fadeOut("slow");
    }
  });
  $(".back-to-top").click(function () {
    $("html, body").animate(
      {
        scrollTop: 0,
      },
      1500,
      "easeInOutExpo",
      function () {
        const mainContent = document.getElementById("main-content");
        if (mainContent) mainContent.focus();
      },
    );
    return false;
  });

  // Header carousel
  const $headerCarousel = $(".header-carousel");
  if (typeof $.fn.owlCarousel !== "undefined") {
    $headerCarousel.owlCarousel({
      autoplay: false,
      smartSpeed: 1500,
      items: 1,
      dots: false,
      loop: false,
      nav: true,
      navElement: "button",
      navText: [
        '<i class="bi bi-chevron-left" aria-hidden="true"></i>',
        '<i class="bi bi-chevron-right" aria-hidden="true"></i>',
      ],
    });
    $headerCarousel.find(".owl-prev").removeAttr("role").attr({
      type: "button",
      "aria-label": "Slide anterior",
    });
    $headerCarousel.find(".owl-next").removeAttr("role").attr({
      type: "button",
      "aria-label": "Próximo slide",
    });
  }

  // Testimonials carousel
  if (typeof $.fn.owlCarousel !== "undefined") {
    $(".testimonial-carousel").owlCarousel({
      autoplay: true,
      smartSpeed: 1000,
      center: true,
      margin: 24,
      dots: true,
      loop: true,
      nav: false,
      responsive: {
        0: {
          items: 1,
        },
        768: {
          items: 2,
        },
        992: {
          items: 3,
        },
      },
    });
  }
})(jQuery);

document.addEventListener("DOMContentLoaded", function () {
  // Carregar recursos PDF apenas se a função existir
  if (typeof loadPDFResources === "function") {
    loadPDFResources();
  }
});
if (typeof lucide !== "undefined") {
  lucide.createIcons();
}
// VLIBRAS CODIGO API
// Aguarda o documento estar pronto para evitar erros de renderização
window.addEventListener(
  "defer",
  () => {
    inicializarVLibras();
  },
  { once: true },
);

// Fallback caso o evento defer/DOMContentLoaded já tenha passado
if (
  document.readyState === "complete" ||
  document.readyState === "interactive"
) {
  inicializarVLibras();
} else {
  window.addEventListener("DOMContentLoaded", inicializarVLibras);
}

function inicializarVLibras() {
  // Evita duplicar o widget caso a função rode duas vezes
  if (document.querySelector("[vw]")) return;

  // 1. Injeta a estrutura de marcação HTML necessária do VLibras
  const vLibrasDiv = document.createElement("div");
  vLibrasDiv.setAttribute("vw", "");
  vLibrasDiv.classList.add("enabled");
  vLibrasDiv.innerHTML = `
    <div vw-access-button class="active"></div>
    <div vw-plugin-wrapper>
      <div class="vw-plugin-top-wrapper"></div>
    </div>
  `;
  document.body.appendChild(vLibrasDiv);

  // 2. Cria a tag de script para carregar a API externa do governo
  const scriptVLibras = document.createElement("script");
  scriptVLibras.src = "https://vlibras.gov.br/app/vlibras-plugin.js";
  scriptVLibras.async = true;

  // 3. Inicializa o Widget na tela assim que o download do script terminar
  scriptVLibras.onload = () => {
    if (window.VLibras) {
      new window.VLibras.Widget("https://vlibras.gov.br/app");
    }
  };

  document.body.appendChild(scriptVLibras);
}
