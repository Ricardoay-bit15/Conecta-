// JavaScript for handling PDF resources
const resourceList = document.getElementById("resource-list");

// Example resource data (to be replaced with dynamic loading from resources.json)
const resources = [
  {
    title: "Guia de Inclusão Digital",
    description: "Guia completo para iniciantes.",
    fileName: "documents/guide-digital-inclusion.pdf",
    fileSize: "2.5 MB",
    dateAdded: "2024-01-15",
  },
  {
    title: "Tutorial de Segurança Online",
    description: "Aprenda a proteger suas informações.",
    fileName: "documents/tutorial-online-security.pdf",
    fileSize: "1.8 MB",
    dateAdded: "2024-02-10",
  },
];

// Render resources dynamically
resources.forEach((resource) => {
  const card = document.createElement("div");
  card.className = "col-md-4 resource-card";
  card.innerHTML = `
        <h5>${resource.title}</h5>
        <p>${resource.description}</p>
        <p><strong>Tamanho:</strong> ${resource.fileSize}</p>
        <p><strong>Adicionado em:</strong> ${resource.dateAdded}</p>
        <a href="${resource.fileName}" class="btn btn-primary" target="_blank">Visualizar</a>
        <a href="${resource.fileName}" class="btn btn-secondary" download>Baixar</a>
    `;
  resourceList.appendChild(card);
});
