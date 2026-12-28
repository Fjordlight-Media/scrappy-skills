# Design translation: from the story to the look

**Honesty first.** There is almost no evidence on typography, color, whitespace or motion and their effect on trust or action (R45). What exists: real photos beat stock (R25, R26), restraint reads as credible (R23), and interruptions break absorption (R1). Everything else here is design judgment. Present it to the owner as suggestions, never as "proven".

## Contents
- Only what the owner can change
- Three story words
- Photos (the strongest lever)
- The three depths on the page
- Type
- Color
- Space and pacing
- Motion
- Weight
- Design brief format

## Only what the owner can change

- **Code with a design system** (tokens, a theme, a component library): work inside it. Suggest at most five changes, each with a reason tied to the story.
- **Live site without code** (Squarespace, Wix, WordPress admin, Shopify admin): only builder settings: theme colors, fonts from its list, section order, section types it offers, image swaps. No custom code unless they ask.
- **No site yet:** a short brief a designer or builder can follow.
- Never add fonts, animation libraries, image services or paid assets without asking.

## Three story words

Ask: "If your place or work were a room, what would it feel like?" Pick three plain words from the owner's answer and the story ("warm, unhurried, handmade" or "precise, calm, trustworthy"). Every visual choice serves those words. This ties the look to the owner's story instead of a trend or a template.

## Photos (the strongest lever)

- **Real over stock** whenever people are shown. Users study real people and products and ignore stock models (R26; R25).
- **Shot list** for the owner:
  - People: the owner at work (not posing), the team, customers only with permission.
  - Place: the room, the street, the land, the river, at the right time of day.
  - Process: hands, tools, ingredients, the work in progress. For makers, showing care is evidence-backed (R29).
  - Result: the dish, the product in use, the restored creek, the finished job.
- **Phone photos are fine** if in focus, in natural light, and honest. Many owners think they need a photographer; say plainly that they don't.
- **For causes:** dignified images; nothing staged for pity; a group shown as one unit (R7); any hard image paired with what is being done (R15). Text alone did better than guilt text plus image (R17).
- **Never** AI-generated images presented as the real place, people or product. An illustration should look like an illustration.

## The three depths on the page

- **The line** (about 5 seconds): in the hero. Heading says what it is; one line holds the story seed with one true detail; one button. On a phone, all three visible without scrolling. Not a tagline ("Crafted with passion"), not a question.
- **The paragraph** (about 30 seconds): home page after the facts, or the top of About. About 60–120 words: a person, a moment, what changed, why it matters to the visitor. Layout: photo and paragraph side by side (photo first when stacked on a phone), or one pull line in the owner's real words, then the paragraph. Headings carry information.
- **The full story** (2–5 minutes): its own page. A 2–3 line summary on top, a readable column, informative subheadings, photos at the moment they illustrate with captions that add a fact. Nothing interrupts. One ending: a short invitation with the main and second actions.

| Type | Line on home | Paragraph on home | Full story |
|---|---|---|---|
| Shop, maker | yes | yes, with a hands-at-work photo | About |
| Restaurant | yes | no (menu first); a short block lower down | Short About, plus the menu language |
| Nonprofit | yes | yes: one real story plus what a gift does | Stories or Our work |
| Creator | yes | yes, the largest | About |
| Local service | yes | a short owner block | Short About |
| SaaS | the customer's problem | a customer story | About (founder), case studies |
| Portfolio | yes | no; a work grid instead | Each case study |
| Stays | a place line | place and neighborhood | About or The area |

The word counts and the table are judgment built on R21, R22 and R25.

## Type

- One family for text, at most one more for headings. Readable first.
- Body 18px or larger on content pages; 60–75 characters per line on story pages.
- Starting points only:
  - warm, crafted, rooted: a humanist sans or a soft serif;
  - precise, technical, calm: a clean grotesque sans;
  - literary, reflective, heritage: a text serif for long reading;
  - playful, local, loud by nature: a characterful display face, for headings only.
- No script or decorative fonts for body text or buttons.

## Color

- Take color from the story's real world: the bakery's terracotta, the river's green, the brand's existing color. A palette from a photo of the place beats a trend palette.
- One accent color, reserved for the main action, so the next step is easy to find without shouting.
- Contrast must pass (R43). Pretty and unreadable fails the story.
- Red or countdown-orange "alert" styling only for real alerts.

## Space and pacing

- Generous space around the story, tighter around practical facts.
- Pace the page like a conversation: fact block (dense, scannable), story block (open, one image, one paragraph), proof block, action. Alternate dense and open.
- One idea per section. If a section needs three cards and a carousel, it's two sections, or one too many.
- A simple vertical stack beats clever grids for story pages. Vary section shapes (a full-width photo, a narrow text column, a two-column proof block) while keeping alignment consistent.
- Repeat the main action at natural stopping points (after the paragraph, at the end), not in every section.

## Motion

- Default: no motion is needed. Still photos and good copy carry a story.
- Allowed: small, quick transitions that help understanding (a menu opening, a fade as an image loads).
- Not by default: parallax storytelling, scroll-jacking, text animating in word by word, autoplay video with sound, carousels that move on their own. They break absorption (R1) and hurt people with motion sensitivity.
- Respect `prefers-reduced-motion`; anything moving on its own for more than 5 seconds needs a pause control (R43).
- Background video: muted, short, with a still poster frame and a pause button, and never the only place the story lives.

## Weight

- The hero photo usually decides how fast the page feels. Aim for a good Largest Contentful Paint, 2.5 s or less (R44): resize to the largest displayed size, use modern formats with fallbacks, don't lazy-load the hero, lazy-load the rest, set width and height.
- Background video: a poster image, loaded only on larger screens or on request.
- Fonts: at most two families, a few weights.
- Flag heavy assets the skill adds or recommends. Don't run a full performance audit.

## Design brief format

- Design brief: [site]
- Path: code with design system / builder settings only / no site yet
- Three words: warm · unhurried · handmade (from: "owner's words")
- Keep: [existing tokens, fonts, colors that already fit]
- Change: [at most 5 suggestions, each with a one-line reason]
- Type: [heading and body suggestion, or "keep current"]
- Color: [base, text, accent for the main action only] · contrast checked: yes/no
- Photos: keep [ ] · drop [ ] · shoot [people / place / process / result]
- Motion: none needed / [specific, with reduced-motion fallback]
- Evidence: real photos = expert practice; the rest is design judgment
