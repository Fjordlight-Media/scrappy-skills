# scrappy-skills

A Claude Code plugin marketplace of skills built on real research, not just a systematic way of doing things.

- Every skill shows its sources and how solid each one is, in that skill's `references/research.md`.
- Each topic is its own plugin, so you install only what you want.
- No invented sources, quotes or statistics. Anything not yet checked is marked unchecked.
- Experts are paraphrased and linked. None of them has reviewed or endorsed these skills.

## Install

This repo is private for now. Claude Code clones it without prompting for a password, so give git your GitHub login first:

```
gh auth setup-git
```

Then add the marketplace and install the plugins you want:

```
claude plugin marketplace add Fjordlight-Media/scrappy-skills
```

## Plugins

### video-hooks

Brainstorm, write and sharpen short-form video scripts and hooks, starting from the creator's own story. Skill: `video-script`.

```
claude plugin install video-hooks@scrappy-skills
```

## Where this comes from
- Research:
  - George Loewenstein, "The Psychology of Curiosity: A Review and Reinterpretation," *Psychological Bulletin*, https://doi.org/10.1037/0033-2909.116.1.75, 1994
  - ShortsIntel, "TikTok Hook Benchmarks 2026," https://www.shortsintel.com/statistics/tiktok-hook-benchmarks, 2026
- How solid it is:
  - Loewenstein: solid study (a peer-reviewed theory review; applying it to video hooks is our inference)
  - ShortsIntel: marketing claim (the publisher sells the tool behind the data; sample of videos already doing well)
- Last checked: 2026-11-30
- Full notes: [plugins/video-hooks/skills/video-script/references/research.md](plugins/video-hooks/skills/video-script/references/research.md)

### web-accessibility

An accessibility lead for your website. It audits against WCAG 2.2 AA, fixes problems in order of severity (anything that stops someone first), sets up checks that must pass before launch (lint, axe with Playwright, optional pa11y-ci and Lighthouse CI), and reports what still needs a person. React first, then Next.js, Astro, Vue, Svelte, and sites built with Lovable, Bolt or v0. Skill: `accessibility-check`.

It never calls a site "compliant" or gives legal advice. It changes nothing until you approve its plan, needs no API key, and sends nothing to outside services without asking.

```
claude plugin install web-accessibility@scrappy-skills
```

To remove it: `claude plugin uninstall web-accessibility@scrappy-skills`. Any checks it added to your project stay there as ordinary files and can be deleted like any others.

## Where this comes from
- Research:
  - W3C, Web Content Accessibility Guidelines 2.2, https://www.w3.org/TR/WCAG22/, 2024
  - W3C, "Using ARIA" and the ARIA Authoring Practices Guide, https://www.w3.org/WAI/ARIA/apg/
  - WebAIM, "The WebAIM Million: The 2026 report," https://webaim.org/projects/million/, 2026
  - Documentation of axe-core, Playwright, eslint-plugin-jsx-a11y, Lighthouse CI, pa11y-ci, Testing Library, Storybook, Next.js, Astro, Svelte, shadcn/ui, Radix, React Aria and Base UI
- How solid it is:
  - WCAG and W3C guidance: the standard itself
  - WebAIM Million: solid study (automated scan of a million home pages; correlations only)
  - Tool and library docs: expert practice for how they work; their accuracy and accessibility claims are the makers' own
- Last checked: 2026-12-02
- Full notes: [plugins/web-accessibility/skills/accessibility-check/references/research.md](plugins/web-accessibility/skills/accessibility-check/references/research.md)

For why accessibility matters and the legal side, with every source dated, see the workbook "Usable by Everyone" at https://gjallarstudio.com/downloads.

Work in progress lives on branches named `wip/<plugin>` until it's ready.

## License

MIT. See [LICENSE](LICENSE). The skills are provided as is, without warranty: they edit code, install packages and add CI checks in your project, so review what they propose before you approve it.
