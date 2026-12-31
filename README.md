# Nivalux Inc

Clean, static website built with HTML5, CSS3, and vanilla JavaScript.

## Structure

```
├── index.html          Home
├── about.html          About
├── contact.html        Contact
├── 404.html            Not found
├── css/style.css       Global styles
├── js/main.js          Shared interactivity
├── images/             Photos, logos, icons
├── pages/              Optional extra pages
├── favicon.svg
├── robots.txt
└── sitemap.xml
```

## Local preview

```bash
npm start
```

Then open [http://localhost:3000](http://localhost:3000).

Pages use clean URLs such as `/about` and `/contact`. Use the local server to preview, because links won't work when an `.html` file is opened directly in a browser.

## Before you launch

1. Replace the placeholder domain `https://www.nivalux.ca` in `sitemap.xml` and page `<link rel="canonical">` / Open Graph tags if needed.
2. Add your logo and photos to `images/`.
3. Connect the contact form to your email service or backend.
4. Update copy on Home, About, and Contact.

## Stack

- HTML5 — structure & semantics
- CSS3 — styling (no build step)
- Vanilla JS — navigation & form handling
