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

    if (!header || !toggle || !menu) return;

    const setMenuOpen = (open) => {
      header.classList.toggle("nav-open", open);
      toggle.setAttribute("aria-expanded", String(open));
      toggle.setAttribute("aria-label", open ? "Close menu" : "Open menu");
      document.body.style.overflow = open ? "hidden" : "";
    };

    toggle.addEventListener("click", () => {
      setMenuOpen(!header.classList.contains("nav-open"));
    });

    menu.querySelectorAll("a").forEach((link) => {
      link.addEventListener("click", () => setMenuOpen(false));
    });

    document.addEventListener("keydown", (event) => {
      if (event.key === "Escape") setMenuOpen(false);
    });

    window.addEventListener("resize", () => {
      if (window.matchMedia("(min-width: 721px)").matches) {
        setMenuOpen(false);
      }
    });
  };

  const initContactForm = () => {
    const form = document.getElementById("contact-form");
    const status = document.getElementById("form-status");

    if (!form || !status) return;

    const setStatus = (message, state = "") => {
      status.textContent = message;
      if (state) {
        status.dataset.state = state;
      } else {
        delete status.dataset.state;
      }
    };

    form.addEventListener("submit", (event) => {
      event.preventDefault();

      const honeypot = form.elements.namedItem("company");
      if (honeypot && "value" in honeypot && String(honeypot.value).trim()) {
        setStatus("Thanks — your message has been received.");
        form.reset();
        return;
      }

      if (!form.checkValidity()) {
        setStatus("Please fill in all required fields correctly.", "error");
        form.reportValidity();
        return;
      }

      // Replace this with your form endpoint (Formspree, Netlify Forms, API, etc.)
      setStatus(
        "Thanks — your message is ready. Connect this form to your email service to go live."
      );
      form.reset();
    });
  };

  setCurrentYear();
  initMobileNav();
  initContactForm();
})();
