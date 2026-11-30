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
- Research: [SOURCE NAME, LINK, YEAR]
- How solid it is: [solid study / expert practice / marketing claim]
- Last checked: [DATE]
- Full notes: [plugins/video-hooks/skills/video-script/references/research.md](plugins/video-hooks/skills/video-script/references/research.md)

### website-storytelling

**Stub.** Website storytelling copy. The method and research are still to be researched, so the skill (`website-story`) only runs when called by name.

```
claude plugin install website-storytelling@scrappy-skills
```

## Where this comes from
- Research: [SOURCE NAME, LINK, YEAR]
- How solid it is: [solid study / expert practice / marketing claim]
- Last checked: [DATE]
- Full notes: [plugins/website-storytelling/skills/website-story/references/research.md](plugins/website-storytelling/skills/website-story/references/research.md)

## License

No license yet. Choose one before making this repo public.
