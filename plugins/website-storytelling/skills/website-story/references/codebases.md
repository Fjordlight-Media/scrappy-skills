# Applying the story: the three paths

How to deliver and apply the work on each path. The notes on where text lives describe how these tools are usually laid out. Check the actual project; don't assume.

## Contents
- Path 1: existing site with code
- Where the text usually lives
- Path 2: live site without code access
- Path 3: no site yet
- After applying

## Path 1: existing site with code

What to deliver, in your reply, before any file changes:
1. **Section inventory** from the code: section · its job now · keep / rewrite / cut / move. Plus the **photo inventory**: which images are real, which are stock or AI-made.
2. **Page plan as a structure diff:** current order vs proposed order (mobile order), one reason per move ("Menu moved above the story: diners look for the menu first, R30").
3. **Copy changes** as before and after text, with the file each one belongs in. Copy changes and structure changes are separate proposals.
4. **Design changes inside the existing system** (tokens, theme, components). New fonts, libraries or images only after asking.

How to edit, once the owner has said yes (see "Before you change any file" in the main instructions):
- Edit in place, in the files where the text lives.
- Smallest change that does the job. Keep components, class names and layout unless the approved plan says otherwise.
- If the project keeps text in language or message files, edit those, not the components. Change every language the owner wants changed; flag the others.
- Don't edit generated files or files a component library owns. If text is hard-coded inside a shared component, ask before changing the component.
- If the text lives in a CMS or database, not the repo, treat that part as Path 2 and deliver a copy deck.
- In a git repo, suggest a new branch. Never commit or push without asking.
- After two failed attempts at the same change, stop and tell the owner what you tried.

## Where the text usually lives

| Stack | Look here first |
|---|---|
| React (Vite) | `src/pages`, `src/routes`, `src/components`; i18n files such as `src/locales/*.json` |
| Next.js | `app/**/page.tsx` or `pages/`; MDX content; message files for `next-intl` or similar |
| Astro | `src/pages/*.astro`; content collections in `src/content/`; MDX |
| Lovable, Bolt, v0 | React projects (often Vite or Next.js, with shadcn/ui); text in `src/pages`, `src/routes`, `src/components` or `app/`. If the owner keeps working in the builder, ask how their project syncs with manual edits before changing files |
| Shopify theme | `sections/*.liquid`, `templates/*.json` (text set in the theme editor), `locales/*.json`, `config/settings_data.json`. Product and page content lives in Shopify admin (Path 2) |
| WordPress | Content lives in the database: use Path 2 (paste into the editor). Theme templates only for fixed text in the theme |
| Hugo, Jekyll, Eleventy | Markdown in `content/` or similar, plus data files and layouts |
| Headless CMS (Sanity, Contentful and others) | The CMS, not the repo: Path 2 |

## Path 2: live site without code access

Deliver:
1. A read of the live pages and the same section and photo inventory.
2. A **paste-ready copy deck** keyed to each page and block:
   ```
   Home → Banner block → Heading: …
   Home → Banner block → Button: Book a table → links to: [booking page]
   Home → Text block 2 → …
   ```
3. A **builder-settings design brief** (design-translation.md): only what their builder can change.
4. A short **shot list** for missing photos.
5. A plain-language **check to run after editing**: the five-second check and the pressure-pattern list from page-check.md, written for someone who doesn't read code.

Don't log in, publish or change anything on their account.

## Path 3: no site yet

Deliver in your reply, as words. Don't build a page or save files unless the owner asks:
1. The story brief.
2. A **site map**: 3–5 pages for most small sites, matched to the site file.
3. A **wireframe in words** per page, in mobile order:
   ```
   Home (mobile order)
   1. Header: name · Menu · [Book a table]
   2. Hero: H1 "Wood-fired pizza in [town]" · line with one true detail · [Book a table]
      Photo: the oven at service (real, not stock)
   3. Facts: today's hours · address (map link) · phone (tap to call)
   4. Menu teaser: 3 dishes described by taste and method → [Full menu]
   5. Story paragraph: photo of the owners + about 80 words → "Our story"
   6. Reviews: link to Google reviews (count and rating, as of [date])
   7. Footer: hours, address, phone, socials
   Main action: Book · Second: See the menu
   ```
4. The copy deck and the design brief.
5. Only if the owner wants it: a **builder prompt** they paste themselves into Lovable, v0, Bolt or similar. It must include the site map, the copy, the photos to use, and this line: "Use only the facts, text and photos given here. Don't add testimonials, reviews, numbers, awards, stock photos of people, countdown timers, pop-ups or placeholder claims. Mark anything missing as [ASK]." Builders fill gaps with stock content unless told not to.

Never sign the owner up for a service, and never recommend a builder for any reason other than fit. "The one you already have" is usually the right answer.

## After applying

- Build or run the site. Look at each changed page at phone width and desktop width.
- Run page-check.md again on the real page.
- Check that no `[ASK: …]` marker reached a live page by accident. Open questions belong in the hand-off.
- Report the files changed, what you checked, and what's still open.
