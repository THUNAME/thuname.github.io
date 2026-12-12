// Expand THUNAME into its full name, one letter at a time, on hover.

(() => {
  const init = () => {
    const title = document.querySelector(".title-animated");
    if (!title) return;

    const tokens = Array.from(title.querySelectorAll(".title-token"));
    const link = title.closest("a");
    const wide = window.matchMedia("(min-width: 700px)");
    const hover = window.matchMedia("(hover: hover)");
    const motion = window.matchMedia("(prefers-reduced-motion: reduce)");

    let timers = [];
    let ready = false;

    const clearTimers = () => {
      timers.forEach(clearTimeout);
      timers = [];
    };

    const measure = () => {
      if (!ready) return;
      tokens.forEach((token) => {
        const letter = token.querySelector(".token-letter");
        const word = token.querySelector(".token-word");
        const letterWidth = letter.getBoundingClientRect().width;
        const wordWidth = word.getBoundingClientRect().width;
        token.dataset.letterWidth = `${letterWidth}px`;
        token.dataset.wordWidth = `${wordWidth}px`;
        token.style.width = `${letterWidth}px`;
      });
    };

    const reset = () => {
      clearTimers();
      ready = false;
      title.classList.remove("is-ready");
      tokens.forEach((token) => {
        token.classList.remove("show-word");
        token.style.width = "";
      });
    };

    const enable = () => {
      if (!wide.matches || !hover.matches || motion.matches) {
        reset();
        return;
      }
      ready = true;
      title.classList.add("is-ready");
      requestAnimationFrame(measure);
    };

    const expand = () => {
      if (!ready) return;
      clearTimers();
      tokens.forEach((token, index) => {
        timers.push(
          setTimeout(() => {
            token.style.width = token.dataset.wordWidth;
            token.classList.add("show-word");
          }, index * 70)
        );
      });
    };

    const collapse = () => {
      if (!ready) return;
      clearTimers();
      tokens.forEach((token, index) => {
        timers.push(
          setTimeout(() => {
            token.classList.remove("show-word");
            token.style.width = token.dataset.letterWidth;
          }, index * 35)
        );
      });
    };

    const refresh = () => {
      reset();
      enable();
    };

    wide.addEventListener("change", refresh);
    hover.addEventListener("change", refresh);
    motion.addEventListener("change", refresh);

    title.addEventListener("mouseenter", expand);
    title.addEventListener("mouseleave", collapse);
    if (link) {
      link.addEventListener("focus", expand);
      link.addEventListener("blur", collapse);
    }

    if (document.fonts && document.fonts.ready) {
      document.fonts.ready.then(measure);
    }

    window.addEventListener("resize", refresh);

    enable();
  };

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();