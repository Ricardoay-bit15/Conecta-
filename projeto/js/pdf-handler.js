// JavaScript for handling PDF resources
const resourceList = document.getElementById("resource-list");

// Updated resource data with real PDF information
const resources = [
  {
    title: "Como Usar o Celular",
    description:
      "Guia básico para iniciantes no uso de smartphones e aplicativos.",
    fileName: "documents/01_como_usar_celular.pdf",
    fileSize: "2.5 MB",
    dateAdded: "2026-04-20",
  },
  {
    title: "Tirando Fotos e Vídeos",
    description:
      "Tutorial prático para capturar e compartilhar fotos e vídeos.",
    fileName: "documents/02_tirando_fotos_e_videos.pdf",
    fileSize: "3.2 MB",
    dateAdded: "2026-04-18",
  },
  {
    title: "WhatsApp do Zero",
    description: "Aprenda a usar WhatsApp para comunicação e mensagens.",
    fileName: "documents/03_whatsapp_do_zero.pdf",
    fileSize: "2.1 MB",
    dateAdded: "2026-04-15",
  },
  {
    title: "Criando seu E-mail",
    description:
      "Passo a passo para criar e gerenciar sua primeira conta de e-mail.",
    fileName: "documents/04_criando_seu_email.pdf",
    fileSize: "1.9 MB",
    dateAdded: "2026-04-10",
  },
  {
    title: "Navegando na Internet",
    description: "Dicas de segurança e técnicas para navegar eficientemente.",
    fileName: "documents/05_navegando_na_internet.pdf",
    fileSize: "3.8 MB",
    dateAdded: "2026-04-05",
  },
  {
    title: "Segurança Online",
    description: "Proteção de dados, senhas fortes e defesa contra fraudes.",
    fileName: "documents/06_seguranca_online.pdf",
    fileSize: "2.7 MB",
    dateAdded: "2026-03-30",
  },
  {
    title: "Redes Sociais",
    description: "Guia para usar Facebook, Instagram, e outras plataformas.",
    fileName: "documents/07_redes_sociais.pdf",
    fileSize: "3.1 MB",
    dateAdded: "2026-03-25",
  },
  {
    title: "Currículo Online",
    description: "Como criar um currículo digital e procurar emprego online.",
    fileName: "documents/08_curriculo_online.pdf",
    fileSize: "2.4 MB",
    dateAdded: "2026-03-20",
  },
  {
    title: "LinkedIn para Iniciantes",
    description: "Construa seu perfil profissional no LinkedIn.",
    fileName: "documents/09_linkedin_para_iniciantes.pdf",
    fileSize: "2.8 MB",
    dateAdded: "2026-03-15",
  },
  {
    title: "Excel e Planilhas",
    description: "Aprenda o básico de planilhas e Excel.",
    fileName: "documents/10_excel_planilhas.pdf",
    fileSize: "4.2 MB",
    dateAdded: "2026-03-10",
  },
  {
    title: "Governo Digital",
    description: "Serviços públicos online: como acessar e utilizar.",
    fileName: "documents/11_governo_digital.pdf",
    fileSize: "2.6 MB",
    dateAdded: "2026-03-05",
  },
  {
    title: "Banco Digital e PIX",
    description: "Transações bancárias digitais e o sistema PIX.",
    fileName: "documents/12_banco_digital_pix.pdf",
    fileSize: "3.0 MB",
    dateAdded: "2026-03-01",
  },
];

// Render resources dynamically
resources.forEach((resource) => {
  const card = document.createElement("div");
  card.className = "col-12 col-md-6 col-lg-4 resource-card";
  card.innerHTML = `
        <h5>${resource.title}</h5>
        <p>${resource.description}</p>
        <p><strong>Tamanho:</strong> ${resource.fileSize}</p>
        <p><strong>Adicionado em:</strong> ${resource.dateAdded}</p>
        <div class="resource-card-actions">
          <a href="${resource.fileName}" class="btn btn-primary" target="_blank" aria-label="Visualizar ${resource.title} (PDF)">Visualizar</a>
          <a href="${resource.fileName}" class="btn btn-secondary" download aria-label="Baixar ${resource.title} (PDF)">Baixar</a>
        </div>
    `;
  resourceList.appendChild(card);
});

document.addEventListener("DOMContentLoaded", () => {
  const menuToggle = document.querySelector('[data-target="#navbarNav"]');
  const menu = document.getElementById("navbarNav");

  if (menuToggle && menu) {
    menuToggle.addEventListener("click", () => {
      const expanded = menuToggle.getAttribute("aria-expanded") === "true";
      menuToggle.setAttribute("aria-expanded", String(!expanded));
      menu.classList.toggle("show", !expanded);
    });
  }
});
