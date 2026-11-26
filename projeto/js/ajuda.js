(function () {
  "use strict";

  // ===== POSICIONAMENTO DO BOTÃO (evita colisão com VLibras/back-to-top) =====

  function obterRetangulo(seletor) {
    const el = document.querySelector(seletor);
    if (!el) return null;
    const estilo = window.getComputedStyle(el);
    if (estilo.display === "none" || estilo.visibility === "hidden")
      return null;
    const rect = el.getBoundingClientRect();
    if (rect.width === 0 && rect.height === 0) return null;
    return rect;
  }

  // NOVO: verifica se um retângulo realmente está dentro da área visível da
  // tela. Um elemento com position:fixed de verdade NUNCA deveria ter top/bottom
  // muito maior que a altura da janela -- se isso acontecer, é sinal de que o
  // elemento ainda não terminou de ser posicionado (ex: VLibras carregando).
  function retanguloEhConfiavel(rect) {
    if (!rect) return false;
    const margemTolerancia = 100; // pequena folga pra elementos parcialmente fora da tela
    return (
      rect.top < window.innerHeight + margemTolerancia &&
      rect.bottom < window.innerHeight + margemTolerancia &&
      rect.bottom > -margemTolerancia &&
      rect.left < window.innerWidth + margemTolerancia &&
      rect.right > -margemTolerancia
    );
  }

  function sobrepoe(a, b, margem = 8) {
    return !(
      a.right + margem < b.left ||
      a.left - margem > b.right ||
      a.bottom + margem < b.top ||
      a.top - margem > b.bottom
    );
  }

  function inicializarBotaoAjuda() {
    const botao = document.getElementById("botao-ajuda");
    const banner = document.getElementById("banner-ajuda");
    const fechar = document.getElementById("fechar-ajuda");
    if (!botao || !banner) return;

    function reposicionarBotao() {
      const margem = window.innerWidth <= 576 ? 12 : 20;
      const larguraBotao = botao.offsetWidth || 50;
      const alturaBotao = botao.offsetHeight || 50;

      let vlibrasBtn = obterRetangulo("[vw-access-button]");
      if (!retanguloEhConfiavel(vlibrasBtn)) {
        vlibrasBtn = null; // descarta leitura não confiável (ex: VLibras ainda carregando)
      }

      let vlibrasPainel = obterRetangulo(".vw-plugin-top-wrapper");
      if (!retanguloEhConfiavel(vlibrasPainel)) {
        vlibrasPainel = null;
      }

      let backToTop = obterRetangulo(".back-to-top");
      if (!retanguloEhConfiavel(backToTop)) {
        backToTop = null;
      }

      const obstaculos = [vlibrasBtn, vlibrasPainel, backToTop].filter(Boolean);

      const candidatos = [];

      if (vlibrasBtn) {
        const topCandidato = vlibrasBtn.bottom + margem;
        // Só usa essa posição se o botão de ajuda ainda couber na tela
        if (topCandidato + alturaBotao <= window.innerHeight + 50) {
          candidatos.push({ top: topCandidato, left: vlibrasBtn.left });
        }
      }

      candidatos.push(
        { top: window.innerHeight - alturaBotao - margem, left: margem }, // inferior esquerdo
        { top: margem, left: margem }, // superior esquerdo
        {
          top:
            window.innerHeight -
            alturaBotao -
            margem -
            (backToTop ? backToTop.height + margem : 0),
          left: window.innerWidth - larguraBotao - margem,
        }, // inferior direito, acima do back-to-top
      );

      let escolhida = candidatos[candidatos.length - 1];

      for (const candidato of candidatos) {
        const rectCandidato = {
          top: candidato.top,
          left: candidato.left,
          right: candidato.left + larguraBotao,
          bottom: candidato.top + alturaBotao,
        };
        const colide = obstaculos.some((obst) => sobrepoe(rectCandidato, obst));
        if (!colide) {
          escolhida = candidato;
          break;
        }
      }

      botao.style.position = "fixed";
      botao.style.top = `${Math.max(margem, Math.min(escolhida.top, window.innerHeight - alturaBotao - margem))}px`;
      botao.style.left = `${Math.max(margem, Math.min(escolhida.left, window.innerWidth - larguraBotao - margem))}px`;
      botao.style.right = "auto";
      botao.style.bottom = "auto";
    }

    function abrirBanner() {
      banner.hidden = false;
      botao.setAttribute("aria-expanded", "true");
      document.addEventListener("keydown", aoPressionarEscBanner);
      fechar.focus();
    }
    function fecharBanner() {
      banner.hidden = true;
      botao.setAttribute("aria-expanded", "false");
      document.removeEventListener("keydown", aoPressionarEscBanner);
      botao.focus();
    }
    function aoPressionarEscBanner(e) {
      if (e.key === "Escape") fecharBanner();
    }

    botao.addEventListener("click", () => {
      banner.hidden ? abrirBanner() : fecharBanner();
    });
    fechar.addEventListener("click", fecharBanner);

    document.addEventListener("click", (e) => {
      if (
        !banner.hidden &&
        !banner.contains(e.target) &&
        !botao.contains(e.target)
      ) {
        fecharBanner();
      }
    });

    window.addEventListener("resize", reposicionarBotao);
    window.addEventListener("orientationchange", reposicionarBotao);
    window.addEventListener("scroll", reposicionarBotao, { passive: true });

    const alvoVLibras = document.querySelector("[vw]");
    if (alvoVLibras) {
      new MutationObserver(reposicionarBotao).observe(alvoVLibras, {
        attributes: true,
        subtree: true,
        attributeFilter: ["style", "class"],
      });
    }

    // Mantém recalculando por mais tempo (30s), já que o VLibras pode
    // demorar em conexões mais lentas, com a proteção de sanidade garantindo
    // que nunca mais "voe" pra uma posição absurda nesse meio tempo
    let tentativas = 0;
    const intervalo = setInterval(() => {
      reposicionarBotao();
      tentativas++;
      if (tentativas > 60) clearInterval(intervalo);
    }, 500);

    reposicionarBotao();
  }

  // ===== MOTOR DE TOUR GUIADO (balões passo a passo, com contador "X de Y") =====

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
        balao.style.top = `${rect.bottom + 10}px`;
      } else {
        balao.style.top = `${rect.top - balao.offsetHeight - 10}px`;
      }
      balao.style.left = `${Math.max(10, Math.min(rect.left, window.innerWidth - balao.offsetWidth - 10))}px`;
    }

    function mostrarPasso(i) {
      limparDestaque();
      const passo = passos[i];
      const alvo = document.querySelector(passo.seletor);
      if (!alvo) {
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

      document
        .getElementById("tour-proximo")
        .addEventListener("click", avancar);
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
      document.removeEventListener("keydown", aoPressionarEscTour);
      const url = new URL(window.location.href);
      url.searchParams.delete("ajuda");
      window.history.replaceState({}, "", url);
    }

    function aoPressionarEscTour(e) {
      if (e.key === "Escape") encerrarTour();
    }
    document.addEventListener("keydown", aoPressionarEscTour);

    mostrarPasso(0);
  }

  window.iniciarTourAjuda = iniciarTourAjuda;

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", inicializarBotaoAjuda);
  } else {
    inicializarBotaoAjuda();
  }
})();
