# Tools: what each one is for, and its limits

No single tool is enough. axe-core's own README says it finds "on average 57% of WCAG issues automatically"; the rest needs a person. Commands and snippets below follow each tool's documentation as checked on 2026-12-02. Confirm current versions before installing, and ask the user before adding dependencies.

## Layers

| Layer | Tool | Runs | Catches | Misses |
|---|---|---|---|---|
| Lint | eslint-plugin-jsx-a11y (React/JSX), eslint-plugin-astro jsx-a11y configs, eslint-plugin-vuejs-accessibility, Svelte compiler warnings | While coding; in CI | Missing alt, handlers on non-interactive elements, labels without controls, invalid ARIA, autofocus, positive tabindex | Anything that depends on the rendered page: contrast, real focus behavior, dynamic content |
| Component tests | Testing Library (`getByRole`), jest-axe / vitest-axe, Storybook a11y addon | On every test run | Missing names and roles per component | Contrast (off in JSDOM); page-level structure |
| Page scans | `@axe-core/playwright`, pa11y-ci, Lighthouse CI | On the built site, in CI | Contrast, labels, names, language, many ARIA errors | Correctness of alt and link text, focus order logic, anything hidden unless the test opens it |
| People | Keyboard, VoiceOver, NVDA, TalkBack, zoom | New pages, big changes, every few months | Whether it's actually usable | Nothing, but it's slow |

## eslint-plugin-jsx-a11y

- Static checks on JSX. Its README: it "only catches errors in static code", so combine it with a tool that tests the rendered DOM.
- Flat config, shareable preset (as documented):
  ```js
  import jsxA11y from 'eslint-plugin-jsx-a11y';
  export default [
    jsxA11y.flatConfigs.recommended, // or .strict
    // project configs and overrides
  ];
  ```
  The shareable configs don't set `files` or `languageOptions.globals`; keep the project's own.
- Notable rules: `alt-text`, `anchor-is-valid`, `click-events-have-key-events`, `no-static-element-interactions`, `label-has-associated-control`, `interactive-supports-focus`, `no-autofocus`, `role-has-required-aria-props`, `aria-props`, `media-has-caption`, `tabindex-no-positive`.

## Testing Library

- Query by role first: `getByRole('button', { name: 'Book now' })`. Its docs: if you can't find an element this way, "it's possible your UI is inaccessible." A test that can only find something by `data-testid` is a signal to check its role and name.

## jest-axe / vitest-axe

- `expect(await axe(container)).toHaveNoViolations()`. vitest-axe is a fork with the same API (`import "vitest-axe/extend-expect"` in setup).
- Limits from their READMEs: color contrast checks don't work in JSDOM and are off; axe doesn't work with mocked timers; vitest-axe doesn't work with the happy-dom environment. jest-axe's README: "This project does not guarantee that what you build is accessible."

## Storybook accessibility addon

- `npx storybook add @storybook/addon-a11y`. Built on axe-core. Default rules: WCAG 2.0 and 2.1 A and AA plus best practices.
- It only fails CI when `parameters.a11y.test` is `'error'`. With `'todo'` there's no CI output at all. CI runs through the Vitest addon, which needs a Vite-based framework.

## axe-core with Playwright

- Package `@axe-core/playwright`. Playwright's docs example:
  ```ts
  import { test, expect } from '@playwright/test';
  import AxeBuilder from '@axe-core/playwright';

  test('no detectable violations', async ({ page }) => {
    await page.goto('/');
    const results = await new AxeBuilder({ page })
      .withTags(['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa', 'wcag22aa'])
      .analyze();
    expect(results.violations).toEqual([]);
  });
  ```
  Playwright's own example stops at `wcag21aa`; add `wcag22aa` for WCAG 2.2 (target size and others). `best-practice` is a separate tag; include it as a warning, not a gate.
- axe "does not test hidden regions, such as inactive menus or modal windows." Open the mobile menu, each dialog, dropdowns and form error states in the test, then scan again.
- `.exclude(selector)` removes the element and all its descendants from every rule. Treat any `exclude` or `disableRules` as an exception that needs the user's approval and a line in `ACCESSIBILITY-EXCEPTIONS.md`.
- axe-core aims for zero false positives ("bugs notwithstanding", per its README), so a violation is almost always real; a pass is weaker evidence.

## pa11y-ci

- Tests a list of URLs or a sitemap: `pa11y-ci --sitemap https://example.com/sitemap.xml` (`--sitemap-find`/`--sitemap-replace` to point it at localhost in CI).
- Config `.pa11yci` (JSON). Defaults: runner HTML_CodeSniffer, standard `WCAG2AA`. Use both engines for a second opinion:
  ```json
  {
    "defaults": { "runners": ["axe", "htmlcs"] },
    "urls": ["http://localhost:3000/", "http://localhost:3000/contact"]
  }
  ```
- `actions` can click and wait before testing (e.g. open a menu). Exit code 2 means at least one page failed; `--threshold` defaults to 0. Pa11y 10 needs an even-numbered Node.js version, 22.13.0 or above.

## Lighthouse CI

- `npm install -g @lhci/cli@0.16.x` then `lhci autorun`. Collect from `staticDistDir` (built static files) or `url` + `startServerCommand`.
- The accessibility score is a weighted average of pass/fail audits (weights from axe impact). A page gets no credit for partly passing an audit. 100 means no failing audits, not "accessible".
- Assertion syntax (documented example):
  ```json
  { "ci": { "assert": { "assertions": {
    "categories:accessibility": ["error", { "minScore": 1 }]
  } } } }
  ```
- The quick start uploads to `temporary-public-storage`, which "anyone with the URL" can open. Ask the user before using it. The private alternative is `upload: { target: 'filesystem', outputDir: 'lhci' }`.
- Use Lighthouse CI as a second signal next to axe tests, not instead of them.

## Framework helpers

- Astro dev toolbar Audit app: quick checks while developing; not a gate.
- Svelte compiler `a11y_*` warnings: built in; make the build fail on them if the project allows.

## Browser and assistive technology (for the person)

- WAVE and axe DevTools browser extensions; WebAIM Contrast Checker.
- VoiceOver (Mac: Cmd+F5; iPhone: Settings → Accessibility), NVDA (free, Windows), Narrator (Ctrl+Windows+Enter), TalkBack (Android).
