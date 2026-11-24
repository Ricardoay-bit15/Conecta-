(() => {
  const body = document.body;
  const buttons = document.querySelectorAll("[data-theme-toggle]");
  const themeStatus = document.getElementById("theme-status");
  const themeKey = "conecta-theme";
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
      showStatus("Não foi possível ler o tema salvo neste navegador.");
      return null;
    }
  })();
  let currentTheme = storedTheme === "escuro" ? "escuro" : "claro";

  const applyTheme = (theme) => {
    currentTheme = theme;
    body.classList.toggle("dark-theme", theme === "escuro");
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

  applyTheme(currentTheme);

  buttons.forEach((button) => {
    button.addEventListener("click", () => {
      const nextTheme = currentTheme === "escuro" ? "claro" : "escuro";
      applyTheme(nextTheme);

      try {
        localStorage.setItem(themeKey, nextTheme);
      } catch (error) {
        console.error(error);
        showStatus("O tema foi alterado, mas não pôde ser salvo neste navegador.");
        return;
      }
      if (themeStatus) {
        themeStatus.textContent = "";
        themeStatus.classList.add("visually-hidden");
      }
    });
  });
})();
