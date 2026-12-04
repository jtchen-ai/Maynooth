/* CS426FZ Computer Graphics — Deep-Teach Shared Interactive Engine (Zero-CDN) */
window.CourseEngine = (function () {
  const STORAGE_KEY = "cs426_7day_progress_v1";

  function loadProgress() {
    try {
      return JSON.parse(localStorage.getItem(STORAGE_KEY) || "{}");
    } catch (e) {
      return {};
    }
  }

  function saveProgress(data) {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(data));
    } catch (e) {}
  }

  function recordDayScore(dayKey, correct, total) {
    const prog = loadProgress();
    const pct = total > 0 ? Math.round((correct / total) * 100) : 0;
    prog[dayKey] = {
      correct: correct,
      total: total,
      pct: pct,
      mastered: pct >= 85 && total > 0,
      updatedAt: new Date().toISOString().slice(0, 10)
    };
    saveProgress(prog);
    return prog[dayKey];
  }

  function resetAllProgress() {
    try {
      localStorage.removeItem(STORAGE_KEY);
    } catch (e) {}
  }

  function initStepper(containerId, steps) {
    const root = document.getElementById(containerId);
    if (!root || !steps || !steps.length) return;
    let idx = 0;

    function render() {
      const s = steps[idx];
      root.innerHTML =
        '<div class="stepper-nav">' +
          '<div class="stepper-dots" role="tablist" aria-label="Derivation steps">' +
            steps.map(function (st, i) {
              return '<button type="button" class="stepper-dot' + (i === idx ? ' active' : '') + '" data-step="' + i + '" aria-label="Step ' + (i + 1) + '">' + (i + 1) + '. ' + st.label + '</button>';
            }).join("") +
          '</div>' +
          '<div style="display:flex;gap:8px;">' +
            '<button type="button" class="btn" data-act="prev" aria-label="Previous step">← 上一步</button>' +
            '<button type="button" class="btn btn-primary" data-act="next" aria-label="Next step">下一步 →</button>' +
            '<button type="button" class="btn btn-reset" data-act="reset" aria-label="Reset stepper">Reset</button>' +
          '</div>' +
        '</div>' +
        '<div class="stepper-panel">' +
          '<h3 style="margin-top:0;">Step ' + (idx + 1) + ' / ' + steps.length + ': ' + s.title + '</h3>' +
          s.html +
        '</div>';

      root.querySelectorAll(".stepper-dot").forEach(function (btn) {
        btn.addEventListener("click", function () {
          idx = Number(btn.getAttribute("data-step"));
          render();
        });
      });
      root.querySelector('[data-act="prev"]').addEventListener("click", function () {
        idx = (idx - 1 + steps.length) % steps.length;
        render();
      });
      root.querySelector('[data-act="next"]').addEventListener("click", function () {
        idx = (idx + 1) % steps.length;
        render();
      });
      root.querySelector('[data-act="reset"]').addEventListener("click", function () {
        idx = 0;
        render();
      });
    }
    render();
  }

  function initFlashcards(containerId, cards) {
    const root = document.getElementById(containerId);
    if (!root || !cards || !cards.length) return;

    function render() {
      root.innerHTML =
        '<div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;gap:8px;flex-wrap:wrap;">' +
          '<span style="font-size:13.5px;color:#475569;">点击卡片先主动回忆，再核对标准答案（Active Recall）</span>' +
          '<button type="button" class="btn btn-reset" data-act="reset-fc" aria-label="Reset flashcards">Reset Cards</button>' +
        '</div>' +
        '<div class="flashcards-grid">' +
          cards.map(function (c, i) {
            return '<button type="button" class="flashcard" data-fc="' + i + '" aria-label="Flashcard ' + (i + 1) + '">' +
              '<span class="fc-tag">' + (c.tag || 'Recall') + '</span>' +
              '<div class="fc-q">' + c.q + '</div>' +
              '<div class="fc-a">' + c.a + '</div>' +
            '</button>';
          }).join("") +
        '</div>';

      root.querySelectorAll(".flashcard").forEach(function (el) {
        el.addEventListener("click", function () {
          el.classList.toggle("flipped");
        });
      });
      root.querySelector('[data-act="reset-fc"]').addEventListener("click", function () {
        root.querySelectorAll(".flashcard").forEach(function (el) { el.classList.remove("flipped"); });
      });
    }
    render();
  }

  function initQuiz(containerId, questions, dayKey) {
    const root = document.getElementById(containerId);
    if (!root || !questions || !questions.length) return;
    let answers = {};

    function render() {
      const letters = ["A", "B", "C", "D", "E"];
      let answeredCount = Object.keys(answers).length;
      let correctCount = 0;
      questions.forEach(function (q, i) {
        if (answers[i] === q.answer) correctCount++;
      });

      root.innerHTML =
        questions.map(function (q, qi) {
          const picked = answers[qi];
          const isAnswered = picked !== undefined;
          const isRight = picked === q.answer;
          return '<div class="quiz-item">' +
            '<p class="quiz-stem">Q' + (qi + 1) + '. ' + q.stem + '</p>' +
            '<div class="quiz-options">' +
              q.options.map(function (opt, oi) {
                let cls = "quiz-opt";
                if (isAnswered) {
                  if (oi === q.answer) cls += " correct";
                  else if (oi === picked) cls += " wrong";
                }
                return '<button type="button" class="' + cls + '" data-q="' + qi + '" data-o="' + oi + '" ' + (isAnswered ? 'disabled' : '') + ' aria-label="Question ' + (qi + 1) + ' option ' + letters[oi] + '">' +
                  '<strong>' + letters[oi] + '.</strong> ' + opt +
                '</button>';
              }).join("") +
            '</div>' +
            '<div class="quiz-feedback' + (isAnswered ? (' show ' + (isRight ? 'ok' : 'err')) : '') + '">' +
              (isAnswered ? ('<strong>' + (isRight ? '✓ 正确：' : '✗ 解析：') + '</strong>' + q.explain) : '') +
            '</div>' +
          '</div>';
        }).join("") +
        '<div class="quiz-summary">' +
          '<div><strong>当前得分：</strong>' + correctCount + ' / ' + questions.length +
            '（已答 ' + answeredCount + ' 题' + (answeredCount === questions.length ? (Math.round(correctCount / questions.length * 100) >= 85 ? ' · 达到 ≥85% 掌握线！' : ' · 建议复盘错题后 Reset 重测') : '') + '）</div>' +
          '<button type="button" class="btn btn-reset" data-act="reset-quiz" aria-label="Reset quiz">Reset Quiz</button>' +
        '</div>';

      root.querySelectorAll(".quiz-opt").forEach(function (btn) {
        btn.addEventListener("click", function () {
          const qi = Number(btn.getAttribute("data-q"));
          const oi = Number(btn.getAttribute("data-o"));
          answers[qi] = oi;
          let c = 0;
          questions.forEach(function (qq, idx) { if (answers[idx] === qq.answer) c++; });
          if (dayKey && Object.keys(answers).length === questions.length) {
            recordDayScore(dayKey, c, questions.length);
          }
          render();
        });
      });
      root.querySelector('[data-act="reset-quiz"]').addEventListener("click", function () {
        answers = {};
        render();
      });
    }
    render();
  }

  function initFeynman(containerId, prompts) {
    const root = document.getElementById(containerId);
    if (!root || !prompts || !prompts.length) return;
    root.innerHTML = prompts.map(function (p, i) {
      return '<div class="feynman-box">' +
        '<label for="feyn-' + containerId + '-' + i + '" style="font-weight:700;display:block;">' + (i + 1) + '. ' + p.prompt + '</label>' +
        '<textarea id="feyn-' + containerId + '-' + i + '" placeholder="先用自己的话写出核心步骤、公式或画图要点（闭合笔记作答）..."></textarea>' +
        '<div style="display:flex;gap:8px;flex-wrap:wrap;">' +
          '<button type="button" class="btn btn-primary" data-toggle="' + i + '" aria-label="Reveal model rubric">对照评分要点</button>' +
          '<button type="button" class="btn btn-reset" data-clear="' + i + '" aria-label="Reset Feynman response">Reset</button>' +
        '</div>' +
        '<div class="feynman-model" id="feyn-m-' + containerId + '-' + i + '">' + p.rubric + '</div>' +
      '</div>';
    }).join("");

    root.querySelectorAll("[data-toggle]").forEach(function (btn) {
      btn.addEventListener("click", function () {
        const i = btn.getAttribute("data-toggle");
        document.getElementById("feyn-m-" + containerId + "-" + i).classList.toggle("show");
      });
    });
    root.querySelectorAll("[data-clear]").forEach(function (btn) {
      btn.addEventListener("click", function () {
        const i = btn.getAttribute("data-clear");
        document.getElementById("feyn-" + containerId + "-" + i).value = "";
        document.getElementById("feyn-m-" + containerId + "-" + i).classList.remove("show");
      });
    });
  }

  return {
    loadProgress: loadProgress,
    recordDayScore: recordDayScore,
    resetAllProgress: resetAllProgress,
    initStepper: initStepper,
    initFlashcards: initFlashcards,
    initQuiz: initQuiz,
    initFeynman: initFeynman
  };
})();
