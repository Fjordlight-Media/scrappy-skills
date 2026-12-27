# scrappy-skills

A Claude Code plugin marketplace of skills built on real research, not just a systematic way of doing things.

- Every skill shows its sources and how solid each one is, in that skill's `references/research.md`.
- Each topic is its own plugin, so you install only what you want.
- No invented sources, quotes or statistics. Anything not yet checked is marked unchecked.
- Experts are paraphrased, with links to the sources. None of them has reviewed or endorsed these skills.

## Install

Add the marketplace, then install the plugins you want:

```
claude plugin marketplace add Fjordlight-Media/scrappy-skills
```

The skills run on your own machine. They send nothing to Fjordlight Media, and they ask before sending anything to any outside service. Details: [PRIVACY.md](PRIVACY.md).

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
  - Jonah Berger and Katherine Milkman, "What Makes Online Content Viral?," *Journal of Marketing Research*, https://doi.org/10.1509/jmr.10.0353, 2012
  - William Labov and Joshua Waletzky, "Narrative Analysis: Oral Versions of Personal Experience," 1967 (read through later summaries)
  - Meta, "Fighting Engagement Bait on Facebook," https://about.fb.com/news/2017/12/news-feed-fyi-fighting-engagement-bait-on-facebook/, 2017
- How solid it is:
  - Loewenstein: solid study (a peer-reviewed theory review; applying it to video hooks is our inference)
  - ShortsIntel: marketing claim (the publisher sells the tool behind the data; sample of videos already doing well)
  - Berger and Milkman: solid study of news articles; applying it to video is our inference
  - Labov and Waletzky: a widely used model of how people tell personal stories; applying it to video openings is our inference
  - Meta: platform statement about Facebook posts
- Last checked: 2026-12-26
- Full notes: [plugins/video-hooks/skills/video-script/references/research.md](plugins/video-hooks/skills/video-script/references/research.md)

### web-accessibility

An accessibility lead for your website. It audits against WCAG 2.2 AA, fixes problems in order of severity (anything that stops someone first), sets up checks that must pass before launch (lint, axe with Playwright, optional pa11y-ci and Lighthouse CI), and reports what still needs a person. React first, then Next.js, Astro, Vue, Svelte, and sites built with Lovable, Bolt or v0. Skill: `accessibility-check`.

It never calls a site "compliant" or gives legal advice. It changes nothing until you approve its plan, needs no API key, and sends nothing to outside services without asking.

Data it can send off your machine, and only if you say yes:
- **Lighthouse CI reports** (optional). Lighthouse CI's quick start uploads reports to Google's temporary public storage, where anyone with the link can open them. The skill asks before using it and otherwise keeps reports in your project (`filesystem` target).
- **Package downloads.** Installing test tools (axe-core, Playwright, pa11y-ci, Lighthouse CI) fetches them from your package manager's registry. It asks before installing anything.

It collects no personal data and sends nothing to Fjordlight Media.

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

### website-storytelling

A story editor for your website. It first learns what kind of site it is (shop, restaurant, nonprofit, creator, local service, SaaS, portfolio, stay or anything else), what you want visitors to do and feel, and your own story, asking a few plain questions at a time. Then it plans your pages in phone order, writes copy in your words that doesn't read like AI, weaves in facts with their sources, and suggests design changes you can actually make. Works on a site's code (React, Next.js, Astro, Lovable, Shopify themes and others), a live site you edit in a builder, or a plan with no site yet. Skill: `website-story`.

It never invents quotes, reviews, numbers or history; missing details stay as visible questions for you to answer. It changes nothing until you approve its plan and drafts, needs no API key, and sends nothing to outside services without asking. For a full accessibility check it hands off to `web-accessibility`.

```
claude plugin install website-storytelling@scrappy-skills
```

To remove it: `claude plugin uninstall website-storytelling@scrappy-skills`. Any copy or files it wrote to your project stay there as ordinary files and can be edited or deleted like any others.

**Promotion notice:** this skill's results can mention Gjallar Studio's paid human help with website copy (Fjordlight Media's own service). It appears only when you ask for someone to do the work for you, once, at the end of the hand-off, labeled "(paid)", with a link to gjallarstudio.com that carries tracking parameters (utm). If you ask for more reading, it may name a book, with no shop or affiliate link. The skill works the same either way.

## Where this comes from
- Research:
  - Melanie C. Green and Timothy C. Brock, "The role of transportation in the persuasiveness of public narratives," *Journal of Personality and Social Psychology*, https://doi.org/10.1037/0022-3514.79.5.701, 2000
  - Tom van Laer and others, "The Extended Transportation-Imagery Model," *Journal of Consumer Research*, https://openaccess.city.ac.uk/id/eprint/6755/, 2014
  - Cynthia Cryder, George Loewenstein and Richard Scheines, "The donor is in the details," *Organizational Behavior and Human Decision Processes*, https://www.cmu.edu/dietrich/sds/docs/loewenstein/DonorInDetails.pdf, 2013
  - Arunesh Mathur and others, "Dark Patterns at Scale," https://arxiv.org/abs/1907.07032, 2019
  - Nielsen Norman Group usability research on reading, About pages, home pages and nonprofit sites, e.g. https://www.nngroup.com/articles/about-us-information-on-websites/, 2011–2024
  - Baymard Institute research on product pages and accommodation sites, e.g. https://baymard.com/research-articles/new-research-travel-accommodations, 2018–2022
  - FTC, Rule on the Use of Consumer Reviews and Testimonials (16 CFR Part 465), https://www.federalregister.gov/documents/2024/08/22/2024-18519/trade-regulation-rule-on-the-use-of-consumer-reviews-and-testimonials, 2024
  - Wikipedia, "Signs of AI writing" (WikiProject AI Cleanup), https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing
- How solid it is:
  - Story research: solid studies (lab and health topics; effects are modest, and some famous findings, like "one face beats statistics", failed to replicate). Applying them to websites is our inference.
  - NN/g and Baymard: expert practice (usability research, some of it old); restaurant guidance rests on vendor surveys (marketing claims)
  - FTC rule: the regulation itself (US only; not legal advice)
  - Signs of AI writing: expert practice; its newest word lists are unchecked
  - Design advice (type, color, motion): little evidence; offered as judgment
- Last checked: 2026-12-03
- Full notes: [plugins/website-storytelling/skills/website-story/references/research.md](plugins/website-storytelling/skills/website-story/references/research.md)

Work in progress lives on branches named `wip/<plugin>` until it's ready.

Eval suites live in `evals/<plugin>/`, outside the plugin folders, so the plugins themselves hold only Markdown, JSON and images. How to run one: [scripts/run-evals.md](scripts/run-evals.md). Runs cost real model usage.

## Promotion

video-hooks and web-accessibility contain no promotion. website-storytelling can mention Fjordlight Media's own paid help, only when you ask, as described in its promotion notice above. None of the plugins use affiliate links.

## Privacy

The skills run on your own machine and send nothing to Fjordlight Media. What each one reads, writes and can send elsewhere (only if you agree): [Privacy policy](PRIVACY.md).

## License

MIT. See [LICENSE](LICENSE). The skills are provided as is, without warranty: they edit code, install packages and add CI checks in your project, so review what they propose before you approve it.
