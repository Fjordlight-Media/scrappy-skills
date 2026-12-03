# Checks that need a browser or a person

Some of these you can run yourself with Playwright or a browser tool; mark which ones you ran. The rest go in the report under "Needs a person".

## You can run these (browser automation)

**Keyboard pass**, for each key page and flow:
1. Start at the top of the page. Press Tab repeatedly; after each press record the focused element's role, accessible name and whether a focus indicator is visible (compare a screenshot or computed `outline`/`box-shadow` before and after focus).
2. Flag: interactive elements never reached; elements reached with no visible focus; Tab order that jumps around the layout; focus landing on hidden or off-screen elements; focus disappearing (`document.activeElement` is `body` mid-page).
3. Operate every control with Enter/Space/arrows/Escape. Menus open and close; dialogs take focus in, keep it, close on Escape and return focus to the trigger.
4. Check nothing focused is completely hidden under a sticky header, cookie banner or chat widget (WCAG 2.4.11).

**Zoom and reflow:** set the viewport to 320 CSS px wide and check for horizontal scrolling (`document.documentElement.scrollWidth > innerWidth`), clipped text and an unreachable menu. Also emulate 200% text size.

**Forms:** submit each form empty and with invalid values. Each error is text, next to the field, says how to fix it, is connected with `aria-describedby`, and the field has `aria-invalid`. Typed values survive. Focus moves to the first error or a summary.

**Motion and media:** with `prefers-reduced-motion: reduce` emulated, animations stop or reduce. Nothing autoplays with sound. Carousels have a pause control.

**Page basics:** unique `<title>` per page, `<html lang>`, one `h1`, heading levels in order, a skip link as the first focusable element that moves focus to `<main>`.

**Client-side navigation:** navigate between pages without reload and check whether the title changes and focus moves (or an announcement is made). If unsure, list it for a person.

## Only a person can judge these

- **Screen reader pass** on the main flows (VoiceOver on Mac/iPhone, NVDA on Windows, TalkBack on Android): page title, heading list, every control's name, form errors, page changes.
- **Alt text and link text:** do they say what matters, in context?
- **Captions and transcripts:** accurate, especially names and numbers.
- **Plain language:** instructions and error messages a tired, distracted person can follow.
- **Contrast on images and gradients:** tools can't measure text over photos reliably.

Give the user these as a short checklist in the report, tied to their actual pages and flows, not a generic list.
