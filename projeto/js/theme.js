(() => {
  const body = document.body;
  const buttons = document.querySelectorAll("[data-theme-toggle]");
  const themeStatus = document.getElementById("theme-status");
  const themeKey = "conecta-theme";
  const fromDatabase = body.dataset.themeSource === "database";
  const showStatus = (message) => {
    if (themeStatus) {
      themeStatus.textContent = message;
      themeStatus.classList.remove("visually-hidden");
    }
  };

  const storedTheme = (() => {
    try {
      return localStorage.getItem(themeKey);
    } catch (error) {
      console.error(error);
      showStatus("O navegador não permitiu ler a preferência de tema salva.");
      return null;
    }
  })();
  let currentTheme =
    fromDatabase && ["claro", "escuro"].includes(body.dataset.theme)
      ? body.dataset.theme
      : storedTheme === "escuro"
        ? "escuro"
        : "claro";

  const applyTheme = (theme) => {
    currentTheme = theme;
    body.classList.toggle("dark-theme", theme === "escuro");
    body.dataset.theme = theme;
    buttons.forEach((button) => {
      button.setAttribute("aria-pressed", String(theme === "escuro"));
      button.setAttribute(
        "aria-label",
        theme === "escuro" ? "Ativar tema claro" : "Ativar tema escuro",
      );
      const icon = button.querySelector("[aria-hidden='true']");
      if (icon) {
        icon.textContent = theme === "escuro" ? "☀" : "☾";
      }
    });
  };

  window.conectaTheme = { apply: applyTheme };
  applyTheme(currentTheme);
  if (fromDatabase) {
    try {
      localStorage.setItem(themeKey, currentTheme);
    } catch (error) {
      // The database remains the source of truth when browser storage is unavailable.
    }
  }

  buttons.forEach((button) => {
    button.addEventListener("click", async () => {
      const previousTheme = currentTheme;
      const nextTheme = previousTheme === "escuro" ? "claro" : "escuro";
      applyTheme(nextTheme);

      if (button.dataset.persist === "database") {
        try {
          const response = await fetch("preferencia_tema.php", {
            method: "POST",
            credentials: "same-origin",
            headers: { "Content-Type": "application/x-www-form-urlencoded" },
            body: new URLSearchParams({
              csrf_token: button.dataset.csrf || "",
              tema: nextTheme,
            }),
          });
          if (!response.ok || response.redirected) {
            throw new Error("A preferência de tema não foi salva.");
          }
        } catch (error) {
          applyTheme(previousTheme);
          showStatus(
            "Não foi possível salvar o tema. Sua preferência anterior foi restaurada.",
          );
          return;
        }
      }

      let storageFailed = false;
      try {
        localStorage.setItem(themeKey, nextTheme);
      } catch (error) {
        console.error(error);
        storageFailed = true;
        if (button.dataset.persist !== "database" && themeStatus) {
          showStatus(
            "O tema foi alterado nesta página, mas o navegador não permitiu salvar a preferência.",
          );
        }
      }
      if (themeStatus && !storageFailed) {
        themeStatus.textContent = "";
        themeStatus.classList.add("visually-hidden");
      }
    });
  });
})();
