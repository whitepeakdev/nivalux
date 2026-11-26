(() => {
  "use strict";

  const setCurrentYear = () => {
    const year = String(new Date().getFullYear());
    document.querySelectorAll("[data-year]").forEach((el) => {
      el.textContent = year;
    });
  };

  const initMobileNav = () => {
    const header = document.querySelector(".site-header");
    const toggle = document.querySelector(".nav-toggle");
    const menu = document.getElementById("nav-menu");
    const desktop = window.matchMedia("(min-width: 721px)");

    if (!header || !toggle || !menu) return;

    const syncInert = () => {
      const open = header.classList.contains("nav-open");
      if (desktop.matches || open) {
        menu.removeAttribute("inert");
      } else {
        menu.setAttribute("inert", "");
      }
    };

    const setMenuOpen = (open, focusToggle) => {
      const wasOpen = header.classList.contains("nav-open");
      header.classList.toggle("nav-open", open);
      toggle.setAttribute("aria-expanded", String(open));
      toggle.setAttribute("aria-label", open ? "Close menu" : "Open menu");
      document.body.style.overflow = open ? "hidden" : "";
      syncInert();
      if (!open && wasOpen && focusToggle) {
        toggle.focus();
      }
    };

    toggle.addEventListener("click", () => {
      const willOpen = !header.classList.contains("nav-open");
      setMenuOpen(willOpen, !willOpen);
    });

    menu.querySelectorAll("a").forEach((link) => {
      link.addEventListener("click", () => setMenuOpen(false, false));
    });

    document.addEventListener("keydown", (event) => {
      if (event.key === "Escape") setMenuOpen(false, true);
    });

    desktop.addEventListener("change", () => {
      if (desktop.matches) setMenuOpen(false, false);
    });

    syncInert();
  };

  setCurrentYear();
  initMobileNav();
})();
