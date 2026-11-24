(() => {
  "use strict";

  const bank = window.CONECTA_ASSESSMENTS;
  const root = document.getElementById("assessment-root");
  const search = new URLSearchParams(window.location.search);
  const requestedKind =
    document.body.dataset.assessmentKind || search.get("tipo");
  const kind = requestedKind === "prova" ? "avaliacao" : requestedKind;
  const requestedModuleId =
    document.body.dataset.moduleId ||
    search.get("modulo") ||
    search.get("module");
  const requestedSubmoduleId =
    document.body.dataset.submoduleId ||
    search.get("submodulo") ||
    search.get("submodule");
  const submoduleQuiz = requestedSubmoduleId
    ? window.CONECTA_SUBMODULE_QUIZZES?.[requestedSubmoduleId]
    : null;
  const moduleId = submoduleQuiz?.moduleId ?? requestedModuleId;
  const moduleMismatch =
    submoduleQuiz &&
    requestedModuleId &&
    requestedModuleId !== submoduleQuiz.moduleId;

  if (
    !root ||
    !bank ||
    !bank.modules[moduleId] ||
    (requestedSubmoduleId && !submoduleQuiz) ||
    moduleMismatch ||
    !["quiz", "avaliacao"].includes(kind)
  ) {
    if (root) root.textContent = "Não foi possível carregar esta avaliação.";
    return;
  }

  const courseModule = bank.modules[moduleId];
  const isQuiz = kind === "quiz";
  const questions = isQuiz
    ? (submoduleQuiz?.questions ?? courseModule.quiz)
    : courseModule.avaliacao;
  const title = isQuiz ? "Quiz" : "Prova do módulo";
  const heading = document.getElementById("assessment-title");
  const moduleHeading = document.getElementById("module-title");
  const pageMeta = document.getElementById("assessment-meta");

  document.title = `${title}: ${submoduleQuiz?.submoduleTitle ?? courseModule.name} | Conecta+`;
  heading.textContent = submoduleQuiz ? "Quiz do submódulo" : title;
  moduleHeading.textContent = submoduleQuiz
    ? `${courseModule.name} · ${submoduleQuiz.submoduleTitle}`
    : courseModule.name;
  pageMeta.textContent = `${questions.length} questões`;

  const form = document.createElement("form");
  form.noValidate = true;
  const questionList = document.createElement("div");
  questionList.className = "question-list";
  const groups = isQuiz ? ["Fácil", "Médio", "Difícil"] : [null];

  groups.forEach((level) => {
    const levelQuestions = level
      ? questions.filter((question) => question.level === level)
      : questions;

    if (!levelQuestions.length) return;

    if (level) {
      const section = document.createElement("section");
      section.className = `level-section level-${level.toLowerCase()}`;
      const levelHeading = document.createElement("h2");
      levelHeading.className = "level-heading";
      levelHeading.textContent = level;
      section.append(levelHeading);

      levelQuestions.forEach((question) =>
        section.append(createQuestion(question, questions.indexOf(question))),
      );
      questionList.append(section);
      return;
    }

    levelQuestions.forEach((question, index) =>
      questionList.append(createQuestion(question, index)),
    );
  });

  form.append(questionList);
  const actions = document.createElement("div");
  actions.className = "form-actions";
  const submitButton = document.createElement("button");
  submitButton.className = "button button-primary";
  submitButton.type = "submit";
  submitButton.textContent = isQuiz ? "Concluir quiz" : "Concluir prova";
  const resetButton = document.createElement("button");
  resetButton.className = "button button-secondary";
  resetButton.type = "reset";
  resetButton.textContent = "Refazer";
  actions.append(submitButton, resetButton);

  const feedback = document.createElement("p");
  feedback.className = "result-message";
  feedback.setAttribute("role", "status");
  feedback.setAttribute("aria-live", "polite");
  feedback.tabIndex = -1;
  form.append(actions, feedback);
  root.replaceChildren(form);

  form.addEventListener("submit", (event) => {
    event.preventDefault();
    const answers = questions.map((_, index) => {
      const selected = form.querySelector(
        `input[name="question-${index}"]:checked`,
      );
      return selected ? Number(selected.value) : -1;
    });
    const unansweredIndex = answers.indexOf(-1);

    if (unansweredIndex !== -1) {
      feedback.textContent = `Falta responder à questão ${unansweredIndex + 1}.`;
      form.querySelector(`input[name="question-${unansweredIndex}"]`)?.focus();
      return;
    }

    const score = answers.reduce(
      (total, answer, index) =>
        total + Number(answer === questions[index].answer),
      0,
    );
    feedback.textContent = `Resultado: ${score} de ${questions.length} acertos.`;
    feedback.classList.add("result-visible");

    questions.forEach((question, index) => {
      const fieldset = form.querySelector(`[data-question-index="${index}"]`);
      const explanation = fieldset.querySelector(".answer-feedback");
      const isCorrect = answers[index] === question.answer;
      fieldset.classList.add(isCorrect ? "is-correct" : "is-incorrect");
      explanation.textContent = `${isCorrect ? "Correta." : `Correta: ${question.options[question.answer]}.`} ${question.explanation}`;
      explanation.hidden = false;
      fieldset.querySelectorAll("input").forEach((input) => {
        input.disabled = true;
      });
    });

    submitButton.disabled = true;
    feedback.focus();
  });

  form.addEventListener("reset", () => {
    window.setTimeout(() => {
      form.querySelectorAll("input").forEach((input) => {
        input.disabled = false;
      });
      form
        .querySelectorAll("fieldset")
        .forEach((fieldset) =>
          fieldset.classList.remove("is-correct", "is-incorrect"),
        );
      form.querySelectorAll(".answer-feedback").forEach((element) => {
        element.hidden = true;
        element.textContent = "";
      });
      feedback.textContent = "";
      feedback.classList.remove("result-visible");
      submitButton.disabled = false;
    }, 0);
  });

  function createQuestion(question, index) {
    const fieldset = document.createElement("fieldset");
    fieldset.className = "question";
    fieldset.dataset.questionIndex = String(index);
    const legend = document.createElement("legend");
    const number = document.createElement("span");
    number.className = "question-number";
    number.textContent = String(index + 1);
    const prompt = document.createElement("span");
    prompt.textContent = question.prompt;
    legend.append(number, prompt);
    fieldset.append(legend);

    const options = document.createElement("div");
    options.className = "options";
    const shuffledOptions = question.options.map((text, originalIndex) => ({
      text,
      originalIndex,
    }));
    for (let index = shuffledOptions.length - 1; index > 0; index -= 1) {
      const swapIndex = Math.floor(Math.random() * (index + 1));
      [shuffledOptions[index], shuffledOptions[swapIndex]] = [
        shuffledOptions[swapIndex],
        shuffledOptions[index],
      ];
    }

    shuffledOptions.forEach(({ text: option, originalIndex }, optionIndex) => {
      const label = document.createElement("label");
      label.className = "option";
      const input = document.createElement("input");
      input.type = "radio";
      input.name = `question-${index}`;
      input.value = String(originalIndex);
      input.required = true;
      const marker = document.createElement("span");
      marker.className = "option-marker";
      marker.textContent = `${String.fromCharCode(65 + optionIndex)}.`;
      const text = document.createElement("span");
      text.textContent = option;
      label.append(input, marker, text);
      options.append(label);
    });

    const explanation = document.createElement("p");
    explanation.className = "answer-feedback";
    explanation.hidden = true;
    fieldset.append(options, explanation);
    return fieldset;
  }
})();
