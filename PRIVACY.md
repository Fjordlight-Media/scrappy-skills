# Privacy policy: scrappy-skills

Last updated: December 26, 2026

This covers the Claude Code plugins in this repository: video-hooks, web-accessibility and website-storytelling. They are published by Fjordlight Media LLC (Gjallar Studio).

## The short version

The plugins are instructions for Claude. They contain no code that runs on its own and no servers. They run inside your own Claude Code session, on your own machine. Fjordlight Media receives nothing from them: no usage data, no files, no personal information.

## What the plugins read

Only what you point them at in your session: your project's files, a site you ask them to check, and what you type. They don't look for personal data. If your site or notes contain personal details, the skills keep them vague in anything they write and ask before using another person's name or story.

## What the plugins write

Files in your own project, and only after you approve: page copy, video scripts, code fixes, plans, reports, test files, a CI job, and for web-accessibility an `ACCESSIBILITY-EXCEPTIONS.md` file if you agree to an exception. You can edit or delete these like any other file.

website-storytelling also works from the owner's own story. If the owner agrees, it saves a story brief (their story in their words, the facts and their sources, and which people may be named) as a file in their project, and the page copy it writes can name the owner and people who have agreed to be named. Nothing is saved anywhere else.

## What can leave your machine

Nothing goes to Fjordlight Media. Two things can go elsewhere, and only if you say yes:

- **Lighthouse CI reports** (web-accessibility, optional). Lighthouse CI's quick start uploads reports to Google's temporary public storage, where anyone with the link can open them. The skill asks first and otherwise keeps reports in your project.
- **Package downloads** (web-accessibility). Installing test tools fetches them from your package manager's registry. The skill asks before installing anything.

Your conversation with Claude itself is handled by Anthropic under its own terms and privacy policy, not by these plugins.

## Retention

We receive no data, so we retain none.

## Children

The plugins are not intended for anyone under 18.

## Changes

Changes to this policy are made in this file, and the repository's history shows every change.

## Contact

Fjordlight Media LLC, Parker, CO. Questions: open an issue at https://github.com/Fjordlight-Media/scrappy-skills/issues or use the contact details in Gjallar Studio's privacy policy, https://gjallarstudio.com/legal/privacy.
