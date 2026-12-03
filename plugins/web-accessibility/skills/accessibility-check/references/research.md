# Research notes: website accessibility check

Each entry records the claim, the source, how solid it is, when it was last checked, and how the skill uses it. Sources are paraphrased and linked; none of the authors or publishers has reviewed or endorsed this skill. The legal background (lawsuits, the ADA, Robles v. Domino's, government deadlines) is in Gjallar Studio's workbook "Usable by Everyone" (https://gjallarstudio.com/downloads), with every source dated, not here: this skill gives no legal advice.

Strength labels:
- **Standard**: the published standard or official guidance the work is measured against.
- **Solid study**: a published method applied at scale, or peer-reviewed research.
- **Expert practice**: what experienced practitioners and tool makers document, without controlled data.
- **Marketing claim**: a maker describing its own product, or data from a publisher that sells a related tool.
- **Unchecked**: not yet confirmed against the source. Don't lean on it.

## Summary

| # | Claim | Strength | Status |
|---|---|---|---|
| 1 | WCAG 2.2 is the current W3C Recommendation; AA is the usual target; contrast 4.5:1 / 3:1 | Standard | Checked |
| 2 | Prefer native HTML over ARIA; bad ARIA is worse than none; roles add no behavior | Standard / expert practice | Checked |
| 3 | 95.9% of top-million home pages had detectable WCAG failures in 2026; six error types are 96% of errors | Solid study | Checked |
| 4 | Pages with ARIA averaged 59.1 errors vs 42 without | Solid study, with WebAIM's own caveat | Checked |
| 5 | Automated tools find only part of the issues (axe: "on average 57%") | Marketing claim (vendor's own figure) | Checked |
| 6 | Tool behavior: jsx-a11y is static only; axe skips hidden regions; jest-axe has no contrast; Storybook fails CI only with test: 'error'; LHCI temporary storage is public | Expert practice (tool docs) | Checked |
| 7 | Component libraries handle roles, keyboard and focus; labels stay with the developer | Marketing claim (makers' docs) | Checked |
| 8 | v0 starts with Next.js + shadcn/ui + Tailwind; new Lovable apps use TanStack Start | Expert practice (tool docs) | Checked |
| 9 | Next.js 16 removed `next lint`; Next.js has a route announcer | Expert practice (framework docs) | Checked, with a doc conflict noted |
| 10 | Focusing a heading after client-side navigation tested best with disabled users | Expert practice (5 sessions) | Checked |
| 11 | FTC order against an overlay maker for WCAG-compliance claims | Standard (regulator order) | Checked |

---

## 1. WCAG 2.2
- **Claim:** WCAG 2.2 became a W3C Recommendation on 12 December 2024. SC 1.4.3 requires 4.5:1 contrast for text, 3:1 for large-scale text. New AA criteria in 2.2 include 2.4.11 Focus Not Obscured (Minimum), 2.5.8 Target Size (Minimum) and 3.3.8 Accessible Authentication (Minimum).
- **Source:** https://www.w3.org/TR/WCAG22/
- **Strength:** Standard.
- **Last checked:** 2026-12-02 (date and 1.4.3 wording read from the page).
- **How the skill uses it:** The target (WCAG 2.2 AA), the severity table, the contrast numbers.

## 2. Native HTML before ARIA
- **Claim:** "If you can use a native HTML element or attribute with the semantics and behavior you require already built in … then do so" (first rule of ARIA use). The APG: "No ARIA is better than Bad ARIA"; "ARIA roles do not cause browsers to provide keyboard behaviors or styling."
- **Sources:** W3C, "Using ARIA," https://www.w3.org/TR/using-aria/ (now marked a discontinued draft, February 2026, pointing to the APG); APG "Read Me First," https://www.w3.org/WAI/ARIA/apg/practices/read-me-first/
- **Strength:** Standard / expert practice (W3C guidance).
- **Last checked:** 2026-12-02.
- **How the skill uses it:** Ground rule 3 and the "role=button" pattern.

## 3. The state of the web, 2026
- **Claim:** In February 2026, 95.9% of the top 1,000,000 home pages had detectable WCAG 2 failures (94.8% in 2025), 56.1 errors per page on average. Most common: low-contrast text (83.9% of pages), missing alt text (53.1%), missing form labels (51%), empty links (46.3%), empty buttons (30.6%), missing document language (13.5%); these six are 96% of errors found. WebAIM says the trends "likely reflect" more framework use and "automated or AI-assisted coding practices ('vibe coding')."
- **Source:** WebAIM, "The WebAIM Million: The 2026 report," https://webaim.org/projects/million/ (updated 30 March 2026).
- **Strength:** Solid study for what it measures: one automated tool (WAVE) on home pages only. The AI explanation is WebAIM's interpretation, not a measurement.
- **Last checked:** 2026-12-02.
- **How the skill uses it:** The "patterns AI tools repeat" list in frameworks.md, and the order of the code review.

## 4. ARIA and errors
- **Claim:** "Home pages with ARIA present had significantly more errors (59.1 on average) than pages without ARIA (42 on average)." WebAIM: "This does not necessarily mean that ARIA introduced these errors (these pages were also more complex)." Over 133 ARIA attributes per page on average; 82.7% of home pages used ARIA.
- **Source:** WebAIM Million 2026, as above.
- **Strength:** Solid study, correlation only.
- **Last checked:** 2026-12-02.
- **How the skill uses it:** As support for caution with ARIA, never as proof that ARIA causes errors.

## 5. How much automated tools find
- **Claims:** axe-core README: "With axe-core, you can find on average 57% of WCAG issues automatically"; it aims for "zero false positives (bugs notwithstanding)." Deque's 2021 study of 2,000+ audits gives the same 57% figure. jest-axe's README cites a GDS finding that about 30% of access barriers are missed by automated testing.
- **Sources:** https://github.com/dequelabs/axe-core ; https://www.deque.com/blog/automated-testing-study-identifies-57-percent-of-digital-accessibility-issues/ ; https://github.com/NickColley/jest-axe
- **Strength:** Marketing claim. Deque makes axe and measured its own tool; "57%" counts issues by volume, not by WCAG criterion.
- **Last checked:** 2026-12-02.
- **How the skill uses it:** As the reason every report has a "Needs a person" section and why green never means "accessible."

## 6. Tool behavior
- **Claims and sources (all read 2026-12-02):**
  - eslint-plugin-jsx-a11y "only catches errors in static code"; use with a runtime tool. https://github.com/jsx-eslint/eslint-plugin-jsx-a11y
  - Playwright docs: automated tests "can detect some common accessibility problems"; "many accessibility problems can only be discovered through manual testing." Its example tags stop at wcag21aa. https://playwright.dev/docs/accessibility-testing
  - axe-core API: tags include `wcag22aa`; "Axe does not test hidden regions, such as inactive menus or modal windows." https://github.com/dequelabs/axe-core/blob/develop/doc/API.md
  - jest-axe: contrast off in JSDOM; doesn't work with mocked timers. vitest-axe: fork, not with happy-dom. https://github.com/chaance/vitest-axe
  - Testing Library: `getByRole` first; if you can't find it by role, "it's possible your UI is inaccessible." https://testing-library.com/docs/queries/about/#priority
  - Storybook a11y addon: axe-based; fails CI only when `parameters.a11y.test` is `'error'`. https://storybook.js.org/docs/writing-tests/accessibility-testing
  - Lighthouse: accessibility score is a weighted average of pass/fail audits. https://developer.chrome.com/docs/lighthouse/accessibility/scoring . Lighthouse CI: assertion syntax, `staticDistDir`, `temporary-public-storage` readable by "anyone with the URL"; a `filesystem` upload target exists (PR #328). https://github.com/GoogleChrome/lighthouse-ci
  - pa11y / pa11y-ci: default runner HTML_CodeSniffer, `axe` available, default standard WCAG2AA, sitemap support. https://github.com/pa11y/pa11y , https://github.com/pa11y/pa11y-ci
  - Astro dev toolbar audits are "not a replacement for dedicated tools like Pa11y or Lighthouse, or even better, humans!" https://docs.astro.build/en/guides/dev-toolbar/ ; eslint-plugin-astro has `jsx-a11y-recommended`/`jsx-a11y-strict` and calls itself experimental. https://github.com/ota-meshi/eslint-plugin-astro
  - Svelte compiler warns about inaccessible markup. https://svelte.dev/docs/svelte/compiler-warnings
- **Strength:** Expert practice (tool makers' docs).
- **How the skill uses it:** tooling.md and pipeline.md.
- **Unchecked:** the `filesystem` target's exact option names were confirmed from a PR and secondary search results, not the current configuration doc. Verify before relying on it.

## 7. Component libraries
- **Claims:** shadcn/ui calls itself "a set of beautifully-designed, accessible components"; its component pages offer Base UI, React Aria and Radix UI variants. Radix: follows the WAI-ARIA authoring practices and handles "aria and role attributes, focus management, and keyboard navigation"; "Ultimately it's up to you to provide those labels." React Aria: focus "automatically contained within overlays, restored on close"; tested with popular screen readers. Base UI: follows APG patterns and complies with WCAG 2.2 for component behavior. Headless UI: "fully accessible UI components."
- **Sources:** https://ui.shadcn.com/docs ; https://www.radix-ui.com/primitives/docs/overview/accessibility ; https://www.radix-ui.com/primitives/docs/components/dialog ; https://react-aria.adobe.com/ ; https://base-ui.com ; https://headlessui.com
- **Strength:** Marketing claim (makers about their own products). Not tested independently here.
- **Last checked:** 2026-12-02.
- **How the skill uses it:** Ground rule 4: prefer the library, but still check labels, contrast and anything edited.

## 8. AI builders' stacks
- **Claims:** v0: "New v0 chats start with a Next.js app that uses shadcn/ui and Tailwind CSS." Lovable: new apps from 13 May 2026 (22 June 2026 for Enterprise) use TanStack Start; older apps React + Vite; no framework choice. Bolt and Replit docs don't state a default stack.
- **Sources:** https://v0.app/docs/design-systems-2 ; https://docs.lovable.dev/introduction/faq
- **Strength:** Expert practice (vendors' docs about their own defaults).
- **Last checked:** 2026-12-02.
- **How the skill uses it:** frameworks.md, so the skill detects the stack instead of assuming shadcn/ui.

## 9. Next.js
- **Claims:** "Starting with Next.js 16, `next lint` is removed." Next.js "includes a route announcer by default," reading `document.title`, then the `h1`, then the pathname.
- **Sources:** https://nextjs.org/docs/app/api-reference/config/eslint (updated 2026-11-06); https://nextjs.org/docs/architecture/accessibility (updated 2024-11-06)
- **Strength:** Expert practice (framework docs).
- **Conflict:** the accessibility page says Next.js includes `eslint-plugin-jsx-a11y`; the newer ESLint config page lists only `@next/eslint-plugin-next`, `eslint-plugin-react` and `eslint-plugin-react-hooks`. The skill therefore adds jsx-a11y explicitly.
- **Last checked:** 2026-12-02.

## 10. Client-side routing
- **Claim:** In Gatsby's June 2019 user testing (5 sessions with Fable Tech Labs; NVDA, JAWS, magnification, voice, keyboard, switch users), "Focusing on a heading was found to be the best experience"; resetting focus to the top was overwhelming. The post later adds a skip link and a live region to its advice.
- **Source:** Marcy Sutton, Gatsby blog, 2019-07-11, https://www.gatsbyjs.com/blog/2019-07-11-user-testing-accessible-client-routing/
- **Strength:** Expert practice (small qualitative study).
- **Last checked:** 2026-12-02.
- **How the skill uses it:** The route-change fix in frameworks.md.

## 11. Overlays
- **Claim:** On 22 April 2025 the FTC finalized an order requiring accessiBe to pay $1 million and barring it from claiming its automated products can make any website WCAG-compliant without evidence.
- **Source:** FTC, "FTC Approves Final Order Requiring accessiBe to pay $1 Million," https://www.ftc.gov/news-events/news/press-releases/2025/04/ftc-approves-final-order-requiring-accessibe-pay-1-million
- **Strength:** Standard (regulator order).
- **Last checked:** 2026-12-02 (via FTC search results; the page itself wasn't fetched).
- **How the skill uses it:** Ground rule 7.

---

## To research next
- Evidence on which fixes matter most to disabled users (user studies rather than error counts).
- Current React Router and TanStack Router behavior on route announcements.
- Whether Lovable, Bolt and v0 generated apps pass axe out of the box (a small test of our own, with method published).
