<!-- Botão e Banner de Ajuda -->
<button
  type="button"
  id="botao-ajuda"
  class="btn btn-lg btn-primary btn-lg-square botao-ajuda"
  aria-label="Ajuda sobre o site"
  aria-expanded="false"
  aria-controls="banner-ajuda"
><i class="bi bi-question-circle"></i></button>

<div id="banner-ajuda" class="banner-ajuda" role="region" aria-label="Ajuda rápida" hidden>
  <div class="banner-ajuda-conteudo container d-flex flex-wrap align-items-start justify-content-between gap-3">
    <div>
      <h2 class="h6 mb-2">Precisa de ajuda?</h2>
      <ul class="list-unstyled small mb-0 d-flex flex-wrap gap-3">
        <li><a href="cadastro.php?ajuda=criar-conta">Como criar minha conta</a></li>
        <li><a href="painel_usuario.php?ajuda=cursos">Como acessar os cursos e aulas</a></li>
        <li><a href="perfil.php?ajuda=progresso">Como acompanhar meu progresso</a></li>
        <li><a href="painel_usuario.php?ajuda=certificado">Como emitir meu certificado</a></li>
        <li><a href="suporte.php?tipo=suporte">Falar com o suporte</a></li>
      </ul>
    </div>
    <button type="button" class="btn-close" id="fechar-ajuda" aria-label="Fechar ajuda"></button>
  </div>
</div>