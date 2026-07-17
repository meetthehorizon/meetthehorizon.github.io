# Handoff — conart.github.io Portfolio

## Environment

Project: `/home/conart/Development/conart.github.io`
Nix flake: contains nodejs_22 + pnpm — run all commands inside `nix develop`:

```bash
cd ~/Development/conart.github.io
nix develop --command bash -c 'pnpm dev'
nix develop --command bash -c 'pnpm check'
nix develop --command bash -c 'pnpm add -D <pkg>'
```

Node v22.23.1, pnpm 11.11.0. No `npx` available (use `pnpm dlx`).

## Tech Stack

- Svelte 5 (runes mode enforced)
- SvelteKit
- TypeScript (strict)
- Tailwind CSS v4 (`@tailwindcss/vite`)
- shadcn-svelte (Bits UI v2, baseColor: neutral, style: vega)
- Icons: `@lucide/svelte` (generic) + `@icons-pack/svelte-simple-icons` (brands)
- Font: Inter Variable
- Dark theme only (`<html class="dark">` in app.html)

## Installed shadcn-svelte Components

card, avatar, button, badge, tooltip, separator, scroll-area

## Project Conventions

- All components in `src/lib/components/`
- shadcn UI in `src/lib/components/ui/`
- Static assets in `src/lib/assets/` or `static/`
- Svelte 5 syntax: `$props()`, `$bindable()`, `{@render children()}`
- Components use `<script lang="ts">` at top
- Card wrappers for all sections
- Section title style: `CardTitle class="text-xl font-semibold"` + `text-center` on Card
- Hover zoom on inner cards: `hover:scale-[1.02] transition-transform duration-200`
- `Badge variant="secondary"` for tags
- `text-muted-foreground` for secondary text
- No comments in components — teaching happens in chat, not in code

## Key Files

| File | Purpose |
|---|---|
| `src/routes/+page.svelte` | Main page — assembles all components |
| `src/routes/layout.css` | Tailwind + shadcn theme + Inter font |
| `src/app.html` | HTML shell with `class="dark"` |
| `src/lib/utils.ts` | `cn()` helper + type utilities |
| `components.json` | shadcn-svelte config |

## Components Built

### HeroProfile ✅
Top-left card. Large avatar (112px, `!/size-28` override), name (text-2xl font-bold), tagline, bio, GitHub + LinkedIn buttons with tooltips. Uses `border-2 border-accent`.

### CPStats ✅
2×2 grid of platform stat cards. Codeforces (Candidate Master/purple), CodeChef (5 Star/amber), AtCoder (6 Kyu/green), LeetCode (Knight/blue). Custom icons: CodeChef = ChefHat (Lucide), AtCoder = ChessKnight (Lucide), Codeforces/LeetCode = image assets with `brightness-0 invert` filter for white-on-dark. Handle names are clickable external links with `ExternalLink` icon.

### GithubProjects ✅
2×2 grid of project cards from GitHub. nixdots, conart.github.io, lbrs-india, comp-prog. Each has name, description, tech badges, "View" button (outline variant). Descriptions sourced from GitHub API.

### CareerTimeline ✅
Horizontal scrolling row using ScrollArea `orientation="horizontal"`. Cards are `w-56 shrink-0 text-left` in a `flex gap-4 min-w-max` row. Each card: icon (Briefcase/GraduationCap) + period, title + org, description. Data is static/mocked — update with real career info.

## Components Remaining

1. **MonkeyTypeStats** — WPM/typing stats with static mocked data
2. **Interests** — Piano, Chess, etc. (likely badges in a card)
3. **Languages** — Programming languages display
4. **Dotfiles/Setup** — Terminal-style dev environment (OS, Editor, WM, etc.) — use `Separator` like the reference SystemStatus
5. **Favorite Algorithm/Solve** — Spotlight card for a CP problem/algorithm
6. **FooterLinks** — Simple minimal footer

## Page Layout

```svelte
<div class="max-w-xl mt-8 ml-8 space-y-8">
  <HeroProfile />
  <CPStats />
  <GithubProjects />
  <CareerTimeline />
</div>
```

Top-left aligned, 32px margins, 32px vertical gap between sections. Each new component gets added to this stack in order. The `max-w-xl` constrains width to 576px.

## Reference Project

`~/Development/tutorials/profile-app-v2` — same conventions, style, and patterns. Reference components: Hero.svelte, TechStack.svelte, ProjectsGrid.svelte, SystemStatus.svelte. The SystemStatus component (key-value rows with Separator) is the template for Dotfiles/Setup.
