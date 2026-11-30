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

### website-storytelling

**Stub.** Website storytelling copy. The method and research are still to be researched, so the skill (`website-story`) only runs when called by name.

```
claude plugin install website-storytelling@scrappy-skills
```

## Where this comes from
- Research: none yet (to be researched)
- How solid it is: not rated yet
- Last checked: 2026-11-30
- Full notes: [plugins/website-storytelling/skills/website-story/references/research.md](plugins/website-storytelling/skills/website-story/references/research.md)

## License

No license yet. Choose one before making this repo public.
