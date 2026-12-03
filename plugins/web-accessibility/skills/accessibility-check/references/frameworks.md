# Framework-specific checks

Read the section for the project's stack during recon. Each item says what to look for and the fix. Sources and how solid they are: research.md.

## Patterns AI tools repeat (any framework)

Search the code for these first. They're behind most of what WebAIM's 2026 scan found (low contrast, missing alt text, missing labels, empty links, empty buttons, missing page language).

| Look for | Problem | Fix |
|---|---|---|
| `onClick` on `div`, `span`, `li`, `img`, `svg` | Not reachable or operable by keyboard; no role | `<button type="button">` for actions, `<a href>` for navigation |
| `role="button"` / `tabIndex={0}` on a non-button | Half a button: still needs Enter/Space handling and focus styles | Replace with `<button>` |
| `outline: none`, `outline-none`, `focus:outline-none` with no `focus-visible` replacement | Focus invisible | A visible `:focus-visible` style, ≥2px, ≥3:1 contrast |
| `placeholder=` with no `<label>` / `aria-label` | Field has no lasting name | Visible `<label htmlFor>` connected to the input `id` |
| Hand-built modal (`fixed inset-0` overlay + `useState`) | Focus not moved in, not trapped, not returned; no Escape | The library's Dialog, or native `<dialog>` with `showModal()` |
| Icon-only `<button>` / `<a>` (lucide, heroicons, svg) with no text | "button" with no name | `aria-label="Close"` etc.; decorative icon `aria-hidden="true"` |
| `<img>` with no `alt`, or `alt="image"` / filename | Missing or useless alternative | Meaningful `alt`; `alt=""` for decorative |
| Headings chosen for size (`h1` in cards, `h4` after `h1`) | Broken outline for screen reader navigation | One `h1` per page, then `h2`, `h3` in order; restyle instead of re-level |
| `tabIndex` greater than 0 | Scrambled Tab order | Remove; fix DOM order |
| `autoFocus` / `autoplay` | Disorienting; audio over screen readers | Remove; if autoplay is kept, muted, with a visible pause control |
| Error shown only by red border | Color-only, not announced | Text message, `aria-invalid`, `aria-describedby` to the message |
| Toasts / "Saved!" that only appear visually | Not announced | `role="status"` or an `aria-live="polite"` region that exists before the message |
| `<html>` with no `lang` | Wrong pronunciation | `lang="en"` (or the site's language) in the root layout |

## React (any React app)

- **Component libraries.** shadcn/ui copies components into the project (look for `components/ui/`). It's built on Radix UI, Base UI or React Aria; check `package.json` (`@radix-ui/*` packages, a Base UI package, or `react-aria-components`). These handle roles, keyboard and focus for their components. You still supply:
  - a title for every dialog (Radix: `Dialog.Title`, wrap in `VisuallyHidden` if it shouldn't show; Radix says to pass `aria-describedby={undefined}` to `Dialog.Content` if there's no description);
  - names for icon-only triggers and buttons;
  - contrast: check the theme tokens (in shadcn projects, CSS variables such as `--muted-foreground`, `--primary`, `--ring` in the global CSS) against their backgrounds, in light and dark mode;
  - labels for form controls built from library parts.
- **Edited library files.** Diff `components/ui/*` against the library's current version if the AI has modified them; broken keyboard handling often starts there.
- **Focus management.** React re-renders can drop focus (React's legacy accessibility docs warn about focus "being lost or set to an unexpected element"). Check: after closing a dialog, focus returns to its trigger; after deleting a list item, focus goes somewhere sensible; after submitting a form with errors, focus moves to the first error or an error summary.
- **Client-side routing.** Page changes without a reload aren't announced unless the framework does it (Next.js does; see below). For React Router, TanStack Router and other SPAs, verify with a screen reader. If silent, on navigation set `document.title` and move focus to the new page's `h1` (give it `tabIndex={-1}`); Gatsby's 2019 user testing found focusing a heading "the best experience". A polite live region announcing the title is a second option.
- **Tailwind.** `sr-only` for visually hidden text; `focus-visible:` variants for focus rings; `motion-reduce:` to turn off animation for people who ask for reduced motion.
- **Forms.** With react-hook-form or similar, wire each error message to its field: `aria-invalid={!!error}` and `aria-describedby` pointing at the message's `id`.
- **Lint:** `eslint-plugin-jsx-a11y` (`flatConfigs.recommended` or `.strict`). Tests: Testing Library `getByRole` queries; `jest-axe` or `vitest-axe` (contrast checks are off in JSDOM).

## Next.js (v0 projects start here)

- v0 starts new chats with a Next.js app using shadcn/ui and Tailwind CSS (v0 docs).
- `next lint` was removed in Next.js 16; run ESLint directly (`npx eslint .`). `eslint-config-next` is the base config; Next's docs disagree on which jsx-a11y rules it includes, so add `eslint-plugin-jsx-a11y`'s recommended set explicitly and check for duplicate-plugin conflicts.
- Next.js has a built-in route announcer for client-side navigation. It reads `document.title`, then the `h1`, then the URL path. So every page needs a unique, descriptive title (App Router: `metadata` or `generateMetadata`).
- `next/image` requires an `alt` prop; check that it says something meaningful, or is `""` for decorative images.
- Root layout: `<html lang>`.
- Page scans: run against `next build && next start` (production), not the dev server.

## Lovable

- New Lovable apps since May 13, 2026 (June 22, 2026 for Enterprise) use TanStack Start; older apps use React + Vite (Lovable FAQ). Both are React: everything in the React section applies.
- Lovable's docs don't state a default component library. Check `package.json` and `components/ui/` rather than assuming shadcn/ui.
- Client-side routing: verify page-change announcements by hand (see React).
- Code changes made outside Lovable sync through GitHub; the CI gate runs on that GitHub repo. Put the project rules (below) in Lovable's project instructions as well, so Lovable's own edits follow them.

## Bolt and Replit

- Neither documents a single default stack. Detect it from `package.json` and config files, then use the matching section.
- Put the project rules in Bolt's project Knowledge, or in `replit.md` for Replit.

## Astro

- Mostly static pages: page scans (pa11y-ci with the sitemap, or Playwright + axe) work well.
- `eslint-plugin-astro` has `jsx-a11y-recommended` and `jsx-a11y-strict` configs for `.astro` files (needs `eslint-plugin-jsx-a11y` installed; the plugin's README calls itself experimental).
- Astro's dev toolbar has an Audit app for common accessibility issues; its docs say it's "not a replacement for dedicated tools like Pa11y or Lighthouse, or even better, humans!"
- Interactive islands (React, Vue, Svelte components): check them with the rules for their framework, and scan after hydration.
- `<html lang>` in the base layout; unique `<title>` per page.

## Vue and Nuxt

- Lint: `eslint-plugin-vuejs-accessibility`.
- Same patterns as React: `@click` on `div`, missing labels, hand-built modals, route changes in SPA mode.

## Svelte and SvelteKit

- The compiler emits `a11y_*` warnings (for example `a11y_click_events_have_key_events`, `a11y_missing_attribute`, `a11y_no_static_element_interactions`). Treat them as errors in review.
- Don't accept `<!-- svelte-ignore a11y_... -->` comments without a written reason in `ACCESSIBILITY-EXCEPTIONS.md`.

## Project rules to add

Offer to add these to the project's rules file (`CLAUDE.md`, `AGENTS.md`, `replit.md`, Lovable instructions, Bolt Knowledge) so future changes follow them:

```
Accessibility rules (WCAG 2.2 AA):
- Real <button> for actions, <a href> for navigation. Never a clickable div.
- Use the component library for dialogs, menus, selects, tabs and popovers. Don't edit its focus or keyboard code.
- Every form field has a visible, connected label. Placeholders are examples, not labels.
- Keep a visible focus style. Never remove outlines without a replacement.
- Contrast: 4.5:1 for text, 3:1 for large text, icons, borders and focus rings. Never color alone.
- One h1 per page; headings in order.
- Alt text on every image (empty for decorative); aria-label on icon-only controls.
- No autoplaying sound; moving content can be paused; respect prefers-reduced-motion.
- Don't disable accessibility lint rules or test checks; ask first and log exceptions in ACCESSIBILITY-EXCEPTIONS.md.
```
