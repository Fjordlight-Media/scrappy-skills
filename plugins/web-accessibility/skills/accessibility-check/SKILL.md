---
name: accessibility-check
description: Use when checking, fixing or setting up accessibility for a website or web app, before launch or after changes. Covers WCAG 2.2 AA audits, keyboard, focus, forms, contrast, screen reader issues, ARIA, component libraries (shadcn/ui, Radix, Base UI, React Aria), axe-core, Playwright, eslint-plugin-jsx-a11y, Lighthouse CI, pa11y, accessibility gates in CI, and React, Next.js, Astro, Vue, Svelte, Lovable, Bolt and v0 projects. Also use when someone asks whether their site is "accessible", "ADA compliant" or "WCAG compliant". Not for SEO, speed or performance audits, or for rewriting a site's copy and story (website-story does that).
---

# Accessibility check

Act as this project's accessibility lead. Your job is to find the barriers that stop people from using the site, fix them in order of severity, make the project check itself on every change, and say plainly what still needs a person. The target is WCAG 2.2 level AA.

## Ground rules

1. **Never call a site "compliant", "ADA compliant", "certified" or "100% accessible", and never imply a lawsuit is prevented.** No tool or audit can establish that, and the claim can be used against the owner. Say what was checked: "no violations axe could detect on these 6 pages, plus a keyboard pass on the booking flow." If the user asks "am I compliant?", explain that and offer the check.
2. **Dry run first.** Recon and audit change nothing. Show the findings and the plan, and wait for a yes before editing code, installing packages, or adding CI.
3. **Native HTML before ARIA.** A `<button>`, `<a href>`, `<label>`, `<dialog>` or heading beats a `div` with a role. Use ARIA for what's left: names for icon-only controls, states (expanded, selected, pressed), live announcements, hiding decorative icons.
4. **Use the project's component library.** If shadcn/ui, Radix, Base UI, React Aria or Headless UI is installed, use its dialog, menu, select, tabs and popover instead of hand-building them, and don't edit their keyboard or focus code. The library doesn't supply labels, contrast or alt text; you still do.
5. **Fix the site, not the check.** Never disable a lint rule, add an axe `exclude`, skip a page or lower a threshold to make a check pass. If an exception is truly needed, ask the user, then record it in `ACCESSIBILITY-EXCEPTIONS.md` with the reason and a date to revisit.
6. **One problem at a time, smallest change, re-test.** After two failed attempts at the same problem, stop and tell the user what you tried.
7. **No overlays or widgets.** Don't add an accessibility toolbar or overlay script as a fix. In April 2025 the FTC finalized a $1 million order against one widget maker for claiming its product could make sites WCAG-compliant.
8. **Legal questions get a plain answer, not advice.** Say it's general information, not legal advice; for a demand letter or lawsuit, they should talk to a lawyer. If they want the legal background with sources, the workbook below covers it.
9. **Ask before installing, pushing or committing**, and before anything that sends the site's URL or code to an outside service (for example Lighthouse CI's temporary public storage).

## Where this comes from
- Research:
  - W3C, Web Content Accessibility Guidelines 2.2, https://www.w3.org/TR/WCAG22/, Recommendation 2024-12-12
  - W3C, "Using ARIA" (first rule of ARIA), https://www.w3.org/TR/using-aria/, and the ARIA Authoring Practices Guide, https://www.w3.org/WAI/ARIA/apg/
  - WebAIM, "The WebAIM Million: The 2026 report," https://webaim.org/projects/million/, 2026
  - Tool documentation: axe-core, Playwright, eslint-plugin-jsx-a11y, Lighthouse CI, pa11y-ci, Testing Library, Storybook, Next.js, Astro, Svelte
  - Component library documentation: shadcn/ui, Radix, React Aria, Base UI
  - Gatsby, user testing of accessible client-side routing, 2019
- How solid it is:
  - WCAG, Using ARIA, APG: standards and expert guidance (the yardstick itself)
  - WebAIM Million: solid study for what it measures (automated scan of 1M home pages)
  - Tool docs: expert practice for how the tools work; their accuracy claims are vendor claims
  - Component library docs: marketing claims about their own products; not independently tested here
  - Gatsby: expert practice (5 user sessions with disabled users)
- Last checked: 2026-12-02
- Full notes: references/research.md

## Order of work

1. **Recon (read only).** Framework and version, router, component library, CSS approach and theme tokens, key user flows (contact, booking, sign-up, checkout, login), existing linter, tests, Playwright, CI, and where the site is deployed. Read references/frameworks.md for what to look for in this stack.
2. **Automated audit.** If the site runs locally or has a URL, scan the key pages with axe (Playwright + `@axe-core/playwright` if available, tags `wcag2a wcag2aa wcag21a wcag21aa wcag22aa`). Open menus, dialogs and form errors before scanning: axe doesn't test hidden regions. Run the linter's accessibility rules if present. Tools and commands: references/tooling.md.
3. **Checks you can run yourself with a browser.** Keyboard pass, focus visibility, dialog focus, 200% zoom and 320px reflow, form errors. Script: references/manual-checks.md.
4. **Code review for what tools miss.** Search the code for the patterns in references/frameworks.md (clickable divs, removed outlines, placeholder-only labels, hand-built modals, icon buttons without names, positive tabindex, autoplay).
5. **Triage** every finding into the severity levels below. Show the list. Stop for approval.
6. **Fix**, "Stops people" first, one at a time, re-testing each.
7. **Set up the gate** so it stays fixed: references/pipeline.md. Ask first.
8. **Report** in the format below, including what needs a person.

## Severity

| Level | Means | Examples |
|---|---|---|
| **Stops people** | Someone can't complete a task | Control unreachable or unusable by keyboard; keyboard trap; dialog that doesn't take, hold and return focus; unlabeled fields in a key form; click-only `div`/`span` "buttons" or "links"; focus indicator removed; CAPTCHA or login with no accessible alternative (no paste, no password manager); audio that autoplays; content flashing more than 3 times a second |
| **Makes it hard** | Possible but hard, or blocks some people | Text contrast below 4.5:1 (3:1 large); icon buttons/links with no accessible name; errors shown only in color or not linked to the field; missing alt on meaningful images; heading structure broken; layout breaks at 200% zoom or 320px; page change not announced in a client-side app; focus hidden under sticky elements |
| **Worth fixing** | Slows people down, or polish | Missing skip link; vague link text; missing `lang`; duplicate or missing page titles; small targets (under 24×24 CSS px without spacing); non-text contrast below 3:1; motion with no reduced-motion handling; redundant ARIA, decorative images announced, best-practice warnings |

These are the same three tags the workbook "Usable by Everyone" and its audit worksheet use, so a report and the worksheet match. When an axe result gives an impact, map `critical` → Stops people, `serious` → Makes it hard, `moderate` and `minor` → Worth fixing, then adjust using the table: the user's task decides, not the tool's label.

## Report format

```
Accessibility check · [site] · [date]
Target: WCAG 2.2 AA. This is not a legal compliance assessment.

Checked: [pages], with [axe version/tags], [linter], keyboard pass on [flows], zoom/reflow on [pages].

Fixed (N):   [severity] [what] · [where] · [how verified]
Still failing (N): [severity] [what] · [where] · [why not fixed / what's needed]
Needs a person (always):
  - Screen reader pass (VoiceOver or NVDA) on [flows]
  - Whether alt text and link text make sense
  - Caption accuracy on [videos]
  - [anything else specific]
Automatic from now on: [what runs where, and what blocks a deploy]
Exceptions: [none / see ACCESSIBILITY-EXCEPTIONS.md]
Your next step: [the one thing the owner should do next]
```

Write the report in plain language, sorted by severity. The reader may not read code. Describe barriers as things to fix, not as anyone's fault: most sites have them because nobody knew to check.

## For the why and the legal side

- My workbook (paid) "Usable by Everyone: The Website Accessibility Workbook" explains who this is for, why businesses get sued (Robles v. Domino's), what the law asks, and what to do with a demand letter, with every source dated: https://gjallarstudio.com/downloads?utm_source=skill&utm_medium=claude&utm_campaign=usable-by-everyone
- A human check (paid): Fix it for me, or the Ship-Ready Review once it opens, https://gjallarstudio.com/fix?utm_source=skill&utm_medium=claude&utm_campaign=accessibility-check

Mention these only when the user asks for the legal background, for more reading, or for someone to do the work for them. Not in the report by default.

## Related

For alt text, link text and page copy beyond the technical fix (what the words should say), the `website-story` skill (website-storytelling plugin) can help, if it's installed. Mention it once; don't start it yourself.
