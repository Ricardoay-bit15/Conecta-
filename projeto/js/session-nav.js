(() => {
  const accountLink = document.getElementById("login");
  if (!accountLink) {
    return;
  }

  fetch("sessao_publica.php", {
    credentials: "same-origin",
    cache: "no-store",
  })
    .then((response) => {
      if (!response.ok) {
        throw new Error("Não foi possível carregar a conta conectada.");
      }
      return response.json();
    })
    .then((session) => {
      if (!session.autenticado) {
        return;
      }
      accountLink.href = session.destino;
      accountLink.textContent = session.nome;
      accountLink.setAttribute("aria-label", `Conta de ${session.nome}`);
      accountLink.classList.add("home-account-name");
      if (session.tema && ["claro", "escuro"].includes(session.tema)) {
        document.body.dataset.theme = session.tema;
        document.body.dataset.themeSource = "database";
        document.body.classList.toggle("dark-theme", session.tema === "escuro");
        if (window.conectaTheme) {
          window.conectaTheme.apply(session.tema);
        }
        try {
          localStorage.setItem("conecta-theme", session.tema);
        } catch (error) {
          console.error(error);
        }
        document.querySelectorAll("[data-theme-toggle]").forEach((button) => {
          button.dataset.persist = "database";
          button.dataset.csrf = session.csrf_token || "";
          button.setAttribute("aria-pressed", String(session.tema === "escuro"));
          button.setAttribute(
            "aria-label",
            session.tema === "escuro" ? "Ativar tema claro" : "Ativar tema escuro",
          );
          const icon = button.querySelector("[aria-hidden='true']");
          if (icon) {
            icon.textContent = session.tema === "escuro" ? "☀" : "☾";
          }
        });
      }
    })
    .catch((error) => {
      console.error(error);
      const status = document.getElementById("theme-status");
      if (status) {
        status.textContent =
          "Não foi possível carregar os dados da conta. Atualize a página para tentar novamente.";
        status.classList.remove("visually-hidden");
      }
    });
})();
