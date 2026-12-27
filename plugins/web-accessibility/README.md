# web-accessibility

Claude Code plugin with one skill, `accessibility-check`: an accessibility lead for a website or web app. It audits against WCAG 2.2 AA, fixes problems in order of severity (anything that stops someone first), can set up checks that must pass before launch, and reports what still needs a person.

It changes nothing until you approve its plan. It never calls a site "compliant", and it gives no legal advice.

Published by Fjordlight Media LLC (Gjallar Studio). License: MIT. [Privacy policy](https://github.com/Fjordlight-Media/scrappy-skills/blob/main/PRIVACY.md).

## Data

It reads only what you point it at in your session, and sends nothing to Fjordlight Media. With your OK it writes fixes, tests, a CI job and an exceptions list into your own project. Two things can involve an outside service, and it asks first each time:

- Adding a test tool to your project fetches that tool from its usual public source.
- Lighthouse CI can upload reports to public temporary storage. The skill keeps reports in your project unless you choose otherwise.

## Promotion

No ads, paid products, paid links or affiliate links. The skill may mention one other free plugin from this repository, website-storytelling, once.

## Sources

Entry numbers match the skill's research notes, which say how solid each source is and when it was checked.

1. [WCAG 2.2](https://www.w3.org/TR/WCAG22/)
2. [Using ARIA](https://www.w3.org/TR/using-aria/), [ARIA Authoring Practices Guide: Read Me First](https://www.w3.org/WAI/ARIA/apg/practices/read-me-first/)
3. [The WebAIM Million, 2026](https://webaim.org/projects/million/)
4. [The WebAIM Million, 2026](https://webaim.org/projects/million/) (same report)
5. [axe-core](https://github.com/dequelabs/axe-core), [Deque's 57 percent study](https://www.deque.com/blog/automated-testing-study-identifies-57-percent-of-digital-accessibility-issues/), [jest-axe](https://github.com/NickColley/jest-axe)
6. [eslint-plugin-jsx-a11y](https://github.com/jsx-eslint/eslint-plugin-jsx-a11y), [Playwright accessibility testing](https://playwright.dev/docs/accessibility-testing), [axe-core API](https://github.com/dequelabs/axe-core/blob/develop/doc/API.md), [vitest-axe](https://github.com/chaance/vitest-axe), [Testing Library queries](https://testing-library.com/docs/queries/about/#priority), [Storybook accessibility tests](https://storybook.js.org/docs/writing-tests/accessibility-testing), [Lighthouse accessibility scoring](https://developer.chrome.com/docs/lighthouse/accessibility/scoring), [Lighthouse CI](https://github.com/GoogleChrome/lighthouse-ci), [pa11y](https://github.com/pa11y/pa11y), [pa11y-ci](https://github.com/pa11y/pa11y-ci), [Astro dev toolbar](https://docs.astro.build/en/guides/dev-toolbar/), [eslint-plugin-astro](https://github.com/ota-meshi/eslint-plugin-astro), [Svelte compiler warnings](https://svelte.dev/docs/svelte/compiler-warnings)
7. [shadcn/ui](https://ui.shadcn.com/docs), [Radix accessibility](https://www.radix-ui.com/primitives/docs/overview/accessibility), [Radix Dialog](https://www.radix-ui.com/primitives/docs/components/dialog), [React Aria](https://react-aria.adobe.com/), [Base UI](https://base-ui.com), [Headless UI](https://headlessui.com)
8. [v0 design systems](https://v0.app/docs/design-systems-2), [Lovable FAQ](https://docs.lovable.dev/introduction/faq)
9. [Next.js ESLint configuration](https://nextjs.org/docs/app/api-reference/config/eslint), [Next.js accessibility](https://nextjs.org/docs/architecture/accessibility)
10. [Gatsby routing user tests](https://www.gatsbyjs.com/blog/2019-07-11-user-testing-accessible-client-routing/)
11. [FTC order against accessiBe](https://www.ftc.gov/news-events/news/press-releases/2025/04/ftc-approves-final-order-requiring-accessibe-pay-1-million)
