# UX plugins

Plugins that change how user interfaces look and feel.

Also in this folder: [user-default-instructions.markdown](user-default-instructions.markdown), an
archived copy of the old `skills/ui` skill (HC2-UI / Next.js agent instructions). It is not an
active skill — `skills/setup.sh` will not list or install it — just kept here to read when needed.

Each plugin sits under one status heading. Move a plugin to a different heading when its status changes.

## Trying (installed)

### unslop

Changes AI-looking user interfaces into designed interfaces.

- Install: `claude plugin install unslop --marketplace heydamir/unslop`
- Source: https://github.com/heydamir/unslop

### UI UX Pro Max

A design-intelligence catalog: 80 styles, 194 color palettes, 74 font pairings. From the blog below: use it when you know the feeling you want ("calm and expensive," "loud and playful") but not how to turn that into actual type and color choices.

- Install: `npx skills add nextlevelbuilder/ui-ux-pro-max-skill`
- Source: https://github.com/nextlevelbuilder/ui-ux-pro-max-skill

## Rejected

None yet.

## Loved it

None yet.

## Yet to try

From [*The 9 Claude Skills I Install Before I Let It Build a Single Webpage*](https://medium.com/write-a-catalyst/the-9-claude-skills-i-install-before-i-let-it-build-a-single-webpage-a884da968b40) (Sokaina Kanwal Shah, *Write A Catalyst*, Dec 2026): install with `npx skills add <owner>/<repo>` (add `--agent codex` for Codex) unless noted otherwise. The author's order is design first, motion second, prebuilt parts last. Her top habit: before prompting, show Claude a real site you like (she hunts on [Awwwards](https://www.awwwards.com), [Codrops](https://tympanus.net/codrops), [SiteInspire](https://www.siteinspire.com)) and ask it to study the feel — fonts, color, spacing, motion — without copying the content or brand. Her caveat: repos move, so if an install command fails, trust that repo's own README over this list. `UI UX Pro Max` from the same article is above, under Trying.

### Frontend Design (Anthropic)

The official Anthropic skill. Makes Claude write a short design plan before touching code — what the site is about, which fonts, which colors, and the one thing a visitor should remember — for you to approve or reject first. Per the author, "that single step is what steers it off the gradient-and-three-cards path"; her pick if you only have time to install one of the nine.

- Install: `npx skills add anthropics/skills --skill frontend-design`
- Source: https://github.com/anthropics/skills

### Taste (Leonxlnx)

Works while the code is being written rather than before: pushes real photos and real product screens instead of stock filler, keeps animation to a few deliberate moments, and opens the finished page in a browser to check desktop and phone. Per the author, "the practical payoff: your first draft already looks designed, not drafted."

- Install: `npx skills add Leonxlnx/taste-skill --skill design-taste-frontend`
- Source: https://github.com/Leonxlnx/taste-skill

### Impeccable (Paul Bakaus)

A reviewer, not a builder — run it on a page you already have. Knows 68 specific patterns that make a site read as AI-made, finds and fixes them, and also takes one-word notes like "bolder" or "quieter." The author's final pass on every build, new or old.

- Install: `npx impeccable install`
- Source: https://github.com/pbakaus/impeccable

### GSAP skills (official)

Teaches Claude the current GSAP animation API (scroll animations, timelines, performance) instead of the outdated version it tends to write from memory. This is the one behind scrolling text, parallax, and pinned sections.

- Install: `npx skills add greensock/gsap-skills`
- Source: https://github.com/greensock/gsap-skills

### Emil Kowalski's skills

Design-engineer skills (Emil has worked at Vercel and Linear) about the small stuff: how a button reacts when pressed, how a menu enters, and the underrated skill of knowing when not to animate at all. The author calls this "the polish on the moments people actually click."

- Install: `npx skills@latest add emilkowalski/skills`
- Source: https://github.com/emilkowalski/skills

### Three.js skills (CloudAI-X)

Keeps Claude on the current Three.js API and off common mistakes for real 3D on a page: a model that rotates toward the mouse, a slowly spinning planet, objects floating in the hero. This is the one for the follow-your-cursor effect.

- Install: `npx skills add cloudai-x/threejs-skills`
- Source: https://github.com/cloudai-x/threejs-skills

### ThreeUI (Meng To)

A catalog of 160+ ready-made 3D sections, backgrounds, and full landing pages. Browse it, open the one you like, play with its controls, then hand Claude the link or the source to drop into your site in your own fonts and colors. The Community edition is free; nothing to install just to browse — the install line below is for React projects.

- Install: `npm install @designcodeio/threeui`
- Source: https://github.com/MengTo/threeui

### Meng To's Skills

A much larger collection (~270 skills) of premium-site effects: 3D sky backgrounds, ink that paints itself as you scroll, rain running down glass, a dozen-plus illustration styles, and a "No AI Design Slop" skill. The author's advice: grab the single skill you need rather than installing all of them.

- Install: `npx skills add MengTo/Skills`
- Source: https://github.com/MengTo/Skills

### hallmark

A design skill. It makes a UI look designed, not AI-generated. It works in Claude Code, Codex, Cursor, and OpenCode.

- Install in Claude Code: `/plugin marketplace add Nutlope/hallmark`. Then run `/plugin install`. Confirm the install name in the repo README, because the search results did not show it.
- Source: https://github.com/Nutlope/hallmark

### thinking-orbs

Adds animated thinking indicators for Claude Code. This entry covers the Claude Code skill, not the React library.

- Manual install: download `SKILL.md` into `~/.claude/skills/thinking-orbs/`. Claude Code loads it in the next session.
- Source: not confirmed. The directory listing gives no upstream repo. Check the file before you install.
- Other match: a `thinking-orbs` React component library for animated AI loading indicators, for developers building a UI. Install it from npm as `thinking-orbs`.
