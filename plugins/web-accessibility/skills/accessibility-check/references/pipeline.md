# The launch gate: checks that must pass before the site goes live

Goal: every push runs the accessibility checks, and a failure blocks the deploy. Ask the user before adding any of this, and before committing or pushing.

## 1. Recon

- Where does the code live? (GitHub, or only inside an AI builder.) No repo → no CI gate; offer the manual routine in manual-checks.md instead, and suggest syncing to GitHub if the builder supports it.
- How is it deployed? (Vercel, Netlify, Cloudflare, the builder's own hosting.) Find out whether deploys happen on push to the main branch.
- Which lint, test, build and preview scripts the project already has, and any Playwright setup.

## 2. Add the layers

1. **Lint:** the framework's accessibility linter (tooling.md). Make the `lint` script include it.
2. **Page scans:** Playwright + axe-core's Playwright integration for the key pages and flows. One test per page, plus tests that open each menu/dialog/error state and scan again. Use Playwright's `webServer` setting to start the production build before tests.
3. **Optional second signals:** pa11y-ci over the sitemap; Lighthouse CI with `categories:accessibility` asserted. Don't let these replace the axe tests.

Example of scanning a state that's hidden by default:

```ts
test('mobile menu is accessible when open', async ({ page }) => {
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto('/');
  await page.getByRole('button', { name: /menu/i }).click();
  const results = await new AxeBuilder({ page })
    .withTags(['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa', 'wcag22aa'])
    .analyze();
  expect(results.violations).toEqual([]);
});
```

Keyboard behavior can be tested too (axe can't do this):

```ts
test('booking dialog keeps and returns focus', async ({ page }) => {
  await page.goto('/book');
  const trigger = page.getByRole('button', { name: 'Book now' });
  await trigger.focus();
  await page.keyboard.press('Enter');
  const dialog = page.getByRole('dialog');
  await expect(dialog).toBeVisible();
  await expect(dialog).toContainText(/./);           // it has content
  for (let i = 0; i < 15; i++) {                      // Tab never leaves the dialog
    await page.keyboard.press('Tab');
    expect(await dialog.evaluate(d => d.contains(document.activeElement))).toBe(true);
  }
  await page.keyboard.press('Escape');
  await expect(dialog).toBeHidden();
  await expect(trigger).toBeFocused();               // focus returns
});
```

## 3. The workflow

One CI job named "Accessibility" that runs on every push and every pull request. If the project already has a CI workflow, copy how it prepares the project and add a job beside it. If it has none, write one from the CI provider's current documentation.

The job, in this order (each step stops the job if it fails):

1. Check out the code and set up the project's Node.js version, with dependencies exactly as locked.
2. Run the linter, accessibility rules included.
3. Make the production build.
4. Run the Playwright tests against that build. The CI machine needs the browser Playwright uses; its CI documentation covers that.

Use the project's own scripts and tools. Show the user the finished workflow file before adding it. If Lighthouse CI is added, use the `filesystem` upload target unless the user agrees to public temporary storage.

## 4. Make it required

A check only protects the site if failing it stops the deploy. Tell the user how, but let them do it (it's their repository's settings):

- GitHub: Settings → Branches → a branch protection rule (or ruleset) for the main branch → "Require status checks to pass before merging" → select the Accessibility job. Work then goes through pull requests.
- If the host deploys every push to main directly, branch protection is what keeps a failing change off main.

## 5. Exceptions

`ACCESSIBILITY-EXCEPTIONS.md` in the repo root, one entry per exception, added only with the user's approval:

```
## [rule or selector] on [page/component]
- Why: [reason; e.g. third-party embed we don't control]
- Workaround for users: [what someone can do instead]
- Approved by: [name], [date]
- Revisit by: [date]
```

## 6. What green means

"No violations the automated tools could detect, on the pages and states the tests opened." Say that, not "accessible" or "compliant". Keep the manual routine (manual-checks.md) for new pages, big changes and every few months.
