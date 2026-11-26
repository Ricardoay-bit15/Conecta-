(function () {
  "use strict";

  function inicializarBotaoAjuda() {
    const botao = document.getElementById("botao-ajuda");
    const banner = document.getElementById("banner-ajuda");
    const fechar = document.getElementById("fechar-ajuda");
    if (!botao || !banner) return;

    const GAP = 12;

    function reposicionarBotao() {
      const vlibrasBtn = document.querySelector("[vw-access-button]");
      if (vlibrasBtn) {
        const rect = vlibrasBtn.getBoundingClientRect();
        if (rect.width > 0 && rect.height > 0) {
          botao.classList.remove("posicao-padrao");
          botao.style.position = "fixed";
          botao.style.top = `${rect.bottom + GAP}px`;
          botao.style.left = `${rect.left}px`;
          botao.style.right = "auto";
          botao.style.bottom = "auto";
          return;
        }
      }
      // VLibras ausente ou ainda não carregado nesta página
      botao.classList.add("posicao-padrao");
      botao.style.top = "";
      botao.style.left = "";
    }

    function abrirBanner() {
      banner.hidden = false;
      botao.setAttribute("aria-expanded", "true");
      document.addEventListener("keydown", aoPressionarEsc);
      fechar.focus();
    }
    function fecharBanner() {
      banner.hidden = true;
      botao.setAttribute("aria-expanded", "false");
      document.removeEventListener("keydown", aoPressionarEsc);
      botao.focus();
    }
    function aoPressionarEsc(e) {
      if (e.key === "Escape") fecharBanner();
    }

    botao.addEventListener("click", () => {
      banner.hidden ? abrirBanner() : fecharBanner();
    });
    fechar.addEventListener("click", fecharBanner);

    // Reposiciona o botão em eventos que podem mover o VLibras/viewport
    window.addEventListener("resize", reposicionarBotao);

    // VLibras pode carregar de forma assíncrona (script externo) ou ser
    // arrastado pelo usuário -> observamos e tentamos algumas vezes
    const alvoVLibras = document.querySelector("[vw]");
    if (alvoVLibras) {
      new MutationObserver(reposicionarBotao).observe(alvoVLibras, {
        attributes: true,
        subtree: true,
        attributeFilter: ["style", "class"],
      });
    }

    let tentativas = 0;
    const intervalo = setInterval(() => {
      reposicionarBotao();
      tentativas++;
      if (tentativas > 20) clearInterval(intervalo);
    }, 500);

    reposicionarBotao();
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", inicializarBotaoAjuda);
  } else {
    inicializarBotaoAjuda();
  }
})();

// ===== MOTOR DE TOUR GUIADO (balões passo a passo) =====
function iniciarTourAjuda(passos) {
  if (!passos || passos.length === 0) return;

  let indiceAtual = 0;
  let elementoDestacado = null;

  const balao = document.createElement("div");
  balao.className = "balao-tour";
  balao.setAttribute("role", "dialog");
  balao.setAttribute("aria-live", "polite");
  document.body.appendChild(balao);

  function limparDestaque() {
    if (elementoDestacado) {
      elementoDestacado.classList.remove("tour-destacado");
    }
  }

  function posicionarBalao(alvo) {
    const rect = alvo.getBoundingClientRect();
    const espacoAbaixo = window.innerHeight - rect.bottom;
    balao.style.position = "fixed";

    if (espacoAbaixo > 150) {
      // Posiciona abaixo do campo
      balao.style.top = `${rect.bottom + 10}px`;
    } else {
      // Sem espaço embaixo -> posiciona acima
      balao.style.top = `${rect.top - balao.offsetHeight - 10}px`;
    }
    balao.style.left = `${Math.max(10, Math.min(rect.left, window.innerWidth - balao.offsetWidth - 10))}px`;
  }

  function mostrarPasso(i) {
    limparDestaque();
    const passo = passos[i];
    const alvo = document.querySelector(passo.seletor);
    if (!alvo) {
      // Campo não encontrado nesta página -> pula pro próximo
      avancar();
      return;
    }

    alvo.classList.add("tour-destacado");
    alvo.scrollIntoView({ behavior: "smooth", block: "center" });
    elementoDestacado = alvo;

    const ultimo = i === passos.length - 1;
    balao.innerHTML = `
      <p class="mb-2">${passo.texto}</p>
      <div class="d-flex justify-content-between align-items-center">
        <span class="small text-muted">${i + 1} de ${passos.length}</span>
        <div class="d-flex gap-2">
          <button type="button" class="btn btn-sm btn-link" id="tour-pular">Pular</button>
          <button type="button" class="btn btn-sm btn-primary" id="tour-proximo">
            ${ultimo ? "Concluir" : "Próximo"}
          </button>
        </div>
      </div>
    `;

    setTimeout(() => posicionarBalao(alvo), 0);

    document.getElementById("tour-proximo").addEventListener("click", avancar);
    document
      .getElementById("tour-pular")
      .addEventListener("click", encerrarTour);
  }

  function avancar() {
    indiceAtual++;
    if (indiceAtual >= passos.length) {
      encerrarTour();
    } else {
      mostrarPasso(indiceAtual);
    }
  }

  function encerrarTour() {
    limparDestaque();
    balao.remove();
    document.removeEventListener("keydown", aoPressionarEsc);
    // Remove o parâmetro ?ajuda=... da URL, sem recarregar a página
    const url = new URL(window.location.href);
    url.searchParams.delete("ajuda");
    window.history.replaceState({}, "", url);
  }

  function aoPressionarEsc(e) {
    if (e.key === "Escape") encerrarTour();
  }
  document.addEventListener("keydown", aoPressionarEsc);

  mostrarPasso(0);
}
