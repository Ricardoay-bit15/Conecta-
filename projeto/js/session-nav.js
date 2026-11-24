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
    })
    .catch((error) => {
      console.error(error);
      const status = document.getElementById("account-status");
      if (status) {
        status.textContent =
          "Não foi possível carregar os dados da conta. Atualize a página para tentar novamente.";
        status.classList.remove("visually-hidden");
      }
    });
})();
