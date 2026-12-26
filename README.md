# WA — Website Agent (arjunraghuraman.me)

The Claude Code project that builds and grows my personal thought-leadership site, **arjunraghuraman.me**. It works as an "agent" because of one standing behavior: every session, it checks the latest output from the other agents against the site's current content and suggests new projects and content angles, with emphasis on life sciences and pharma.

`CLAUDE.md` is the source of truth for design decisions and site structure. This README is the human-facing summary and records how WA connects to the ecosystem. See `../agentic-collaboration/README.md` for the full picture.

## At a glance

| | |
|---|---|
| Domain | arjunraghuraman.me (registered via Cloudflare) |
| Generator | Astro |
| Design system | Quantitative Minimalism: near-white ground, charcoal text, a single teal/blue/red accent, IBM Plex Sans/Mono, data-axis motifs |
| Throughline | Statistics, math, and Wolfram Language, made explicit on every page |
| Audience | Hiring managers (applications with a "personal website" field), ACS/PMSE peers, collaborators, technical readers |
| Launch rule | Progress over perfection, but quality-gated. Launch when it's good enough to list on job applications. |
| Hosting / deploy | Cloudflare Workers static assets: `site/wrangler.jsonc` defines a Worker named `arjunraghuraman-me` serving the `./dist` build output (Astro's `npm run build` target) with no separate Worker script — the shape used by `wrangler deploy`, not `wrangler pages deploy`. Unconfirmed: `wrangler` isn't yet a project dependency or global install, and there's no deploy script or CI workflow, so the actual deploy command hasn't been run/scripted yet. |

## Running it

```bash
cd arjun-me-project/site
npm install
npm run dev      # local preview
npm run build    # production build
```
These match `site/package.json`'s scripts. Deploy target is Cloudflare Workers static assets (`site/wrangler.jsonc`: Worker `arjunraghuraman-me`, assets served from `./dist`) via `wrangler deploy` — but `wrangler` isn't installed as a dependency yet and there's no deploy script or CI, so the deploy step itself hasn't been run or automated.

Open the project folder in Claude Code to work on it. `CLAUDE.md` loads automatically, and the cross-agent check (below) runs as a standard first step.

## Project layout

```
arjun-me-project/
├── CLAUDE.md        # decisions, information architecture, standing cross-agent behavior
├── content/         # raw material, organized by interest area (notebooks, notes, drafts)
└── site/            # Astro codebase
```

## Content status

| Section | Status |
|---|---|
| Statistics, Math & Wolfram: Mixed Effects Models | Ready |
| Statistics, Math & Wolfram: Alpha-Pinene Estimation | Ready |
| Music (Spotify links + "now" text) | Ready |
| SDL / Automation / Sensors | Partial; waiting on the paper |
| Kinetics (`/kinetics`): Arrhenius Reparameterization | Ready. Light and dark figures exported from `content/kinetics/ArrheniusJacobianEigen_themed.wl` (`wolframscript -file ... light|dark`) |
| Kinetics: Structural and Practical Identifiability | Ready. Cross-listed on `/statistics` |
| Kinetics: Profile Likelihood | Ready. Cross-listed on `/statistics`. Figures exported from `content/kinetics/ProfileLikelihoodFigures.wl` |
| Kinetics: pharmacokinetics content | Not started (the Home page's Pharmacokinetics entry links to `/kinetics`) |
| Protein Folding & Design | Robert's blog plus my own commentary (no "coming soon") |
| Community blurbs (BIP Forum, The Lens, Varinia's course) | Not started |
| Publications / Patents | Live as two pages, `/publications` (papers) and `/patents` (grants). Patent counts (29 families, 115 individual grants, grants-issued basis) tracked in `content/publications_patents/granted_patents_register.md` + `granted_patents.csv`; PLSA Mode 3 refreshes land in the same folder (first run 2026-12-17) |
| Agentic Workflows | Excluded from launch until PLSA or JSA is presentable |

Unfinished sections are hidden entirely, with no "coming soon" indicators anywhere.

The site defaults to dark mode. Light is opt-in via the toggle and remembered per browser; the OS setting is ignored. Chart figures ship as `<name>.png` plus `<name>-dark.png`. A wide multi-panel figure can also pass `narrowSrc` to `Figure` (a stacked export, plus its `-dark` sibling), which replaces it below 640 px.

## Interfaces with other agents

| Direction | Mechanism | Status |
|---|---|---|
| **JSA → WA** | Every session, WA reads the latest report in `../job-search-agent/output/`, compares it with the `content/` inventory, and suggests new projects or angles | Working. Path fixed 2026-09-22 (`/Users/arjun/Documents/Python/job-search-agent/output/`). |
| **PLSA → WA** | WA reading PLSA reports | Not implemented. `CLAUDE.md` reads only JSA. Add it if WA should see PLSA themes directly. |
| **PLSA Mode 3 → WA** | Granted-patents delta for the Patents page (`site/src/content/pages/patents.md`) | Manual for now; steps in `content/publications_patents/granted_patents_register.md`. |
| **Wolfram work → WA** | Notebooks and write-ups placed in `content/` | Manual (file drop) |

This is a snapshot comparison made when a session runs, not a live sync. JSA's output only changes when I trigger it (about every 2 days).

## Known gaps (update as these get resolved)

- **PLSA isn't read**, even though the ecosystem description says WA uses PLSA reports.
- **Hosting/deploy command** isn't confirmed — `wrangler.jsonc` shows the target (Cloudflare Workers static assets) but `wrangler` isn't installed yet and no deploy script/CI exists.

## Ideas

- **Agentic Workflows section:** once presentable, the READMEs of PLSA, JSA, WA and the hub are ready-made source material. Architecture, data flow, and design decisions such as "LinkedIn is manual only" and "no unattended scheduling" all make good thought-leadership content.

## Changelog

One line per meaningful change. Mirror each entry in the hub README's changelog.

- 2026-12-25: Kinetics: third article published, "Profile Likelihood: A Bound Where There Is No Interval" (`/kinetics/profile-likelihood-one-sided-bound`), with two light/dark figure pairs (`profile_unobserved_rise`, `profile_lambda`), cross-listed on `/statistics`. One-line scope note added to "Structural and Practical Identifiability". Statistics: the split-plot (corrosion resistance) case study has a new introduction on why split-plot structure is the ordinary case in industrial experiments.
- 2026-12-25: Kinetics: second article published, "Structural and Practical Identifiability" (`/kinetics/structural-and-practical-identifiability`), cross-listed on `/statistics` with an "In Kinetics" note and cross-linked with the Arrhenius article. Home: "Pharmacokinetics" now links to `/kinetics` (replaces the rule that held the link until a PK project was finished).
- 2026-12-20: Publications: visible "Publications" heading restored (matches Patents); under it, "Click a topic in the Venn diagram" (only the circles and the center are clickable) in nav-tab monospace and the main text color, pulsing three times after load (off with reduced motion).
- 2026-12-20: Publications: "Click a topic in the Venn diagram" (only the circles and the center are clickable) is shown in place of the redundant "Publications" heading, in the same h1 style, no animation. "Publications" stays the h1, visually hidden, for screen readers and search engines.
- 2026-12-20: Publications: "Click a topic in the Venn diagram" now replaces the redundant "Publications" heading as the page's h1, in the normal heading style (the tab title and nav still say Publications); the pulse animation is gone.
- 2026-12-20: Publications hint reworded to "Click a topic in the Venn diagram" (the leadership frame and header aren't clickable, only the circles and the center); now in the main text color (white in dark theme) and pulses three times after load (off with reduced motion).
- 2026-12-20: SDL rename reverted: back to "SDL & Automation" at `/sdl-automation` (page, nav, Home card as before 2026-12-19); `_redirects` now sends `/sdl-pilot-plants` (with or without trailing slash) back to it with a 301.
- 2026-12-20: Publications: the row of area links under the title removed (the clickable diagram does that job); the hint now reads "Click an area of the diagram" under the page title, in nav-tab monospace (0.85rem) and the diagram's blue (`--color-link`, as in the Catalysis & Reaction Engineering circle).
- 2026-12-19: "SDL & Automation" renamed "Self-Driving Labs & Pilot Plants" (automation is part of both): page moved to `/sdl-pilot-plants` (content unchanged apart from title and description), nav label "SDL & Pilot Plants", Home card title, link and blurb updated (blurb now runs "from automated benchtop experiments to pilot plants"). `site/public/_redirects` sends the old `/sdl-automation` URL (with or without trailing slash) to the new page with a 301.
- 2026-12-18: Expertise diagram relabeled: green circle "Macromolecules & Biomacromolecules", blue circle "Catalysis & Reaction Engineering" (catalysis moved in from green; reaction engineering covers kinetics and transport). Script, all 24 images and alt text updated; desktop story text says "reaction engineering". Publications regrouped to match: Macromolecules & Biomacromolecules (16, with Synthetic macromolecules and Biomacromolecules & protein targets subgroups, the latter absorbing the former Pharmaceutical Sciences group), Catalysis & Reaction Engineering (8, now including Uno 2018), Process Chemistry & Scale-up (2), Modeling & Statistics. New anchors, old anchors kept as aliases.
- 2026-12-17: Patents list now has 29 entries, one per family: the Singapore grant SG11201603259WB folded into the EP3063199B1 entry (same 2013-10 family), and the missing 2016-01 sulfide-capture family added under 2020 as GC0010892A (plain text; no working Google Patents page). Counts (29 families, 115 grants) unchanged. Register: `on_site` means "lists", GC0010892A marked `yes`, and a new update step checks one list entry per family.
- 2026-12-17: Home: "Core Interest Areas" removed (the About page carries the core areas); the remaining section is now "Emerging Research Interests" (Self-Driving Labs & Automation, Pharmacokinetics); "About me →" is an outlined accent button. Loop icon arrows keep flowing slowly after the intro. About: BIP steering team now 2025–2026 (Now and Recent Talks).
- 2026-12-17: Home: experiment → parameter estimation → plant loop icon beside the tagline (`site/src/components/TaglineCycle.astro`; well plate, θ1–θ2 confidence ellipse, plant, in the theme's teal/blue/orange). Plays once on load; static with reduced motion or without JS. 190 px beside the tagline on desktop, 170 px below it on phones.
- 2026-12-17: About-page expertise diagram now links its circles and center to the matching Publications groups and still animates. `ExpertiseVenn`'s `links` values are now hrefs (`#group` same page, `/publications#group` cross-page), with a new `animate` prop (default: animate only without links).
- 2026-12-17: Publications page: clickable expertise diagram (`ExpertiseVenn` with the new optional `links` prop: static, with circles and center jumping to the paper groups, overlaps resolved to the nearer circle) plus a row of area links; target group heading briefly highlights, and each group ends with a "↑ Back to the top" link (to `#diagram`, just under the page title). Groups now carry stable anchors, and a new Mathematical Modeling & Statistics group (`#modeling-statistics`) lists the AIChE 2026 invited talk, the WTC 2025 talk video and the three site case studies; NASCRE-5 and AIChE co-author talks listed under Catalysis & Macromolecules. About-page usage of the diagram unchanged.
- 2026-12-17: Patents moved to their own page, `/patents` (`site/src/content/pages/patents.md` + `site/src/pages/patents.astro`), led by "Granted: 29 families (115 individual grants)"; `/publications` is papers only, with the four groups as main headings. Nav "Patents" now links to `/patents`; About's closing line links both pages. PLSA Mode 3 refreshes now update `patents.md`. Phone (tall) expertise diagram: caption set in the site's teal; tall images re-rendered.
- 2026-12-17: Publications: the 26 papers grouped (each once, newest first) by the About-diagram areas: Catalysis & Macromolecules (5), Reaction Kinetics (7), Process Chemistry & Scale-up (2), Pharmaceutical Sciences (12); patents unchanged. Nav: separate "Publications" and "Patents" (`/publications#patents`) links; the "Patents" jump link in the page heading removed. Kinetics: page renamed from "Kinetics & PK", back link updated, α-pinene case study cross-listed from Modeling & Statistics.
- 2026-12-17: About page: expertise diagram is now an animated, layered component (`site/src/components/ExpertiseVenn.astro`; circles and core build in once on scroll, static under reduced motion or without JS). Landscape layout above 900 px runs to the page wrapper's width; the tall layout is used below. Layers live in `site/public/images/about/venn/` (wide/tall × light/dark × base/c1/c2/c3/core); full static exports are `expertise_venn{,_wide}{,-dark}.png`. Regenerate with `wolframscript -file content/about/expertise_venn.wl light|dark site/public/images/about [wide] layers` (run for light and dark, with and without `wide`). Intro merged into one PhD/modeling paragraph with a Wolfram Language link. `Figure.astro` gained an optional `narrowMedia` prop (default unchanged).
- 2026-12-17: Home page restructured to mirror the About graphic: tagline under the name; "Core Interest Areas" (Mathematical Modeling & Statistics, Reaction Kinetics) and "Emerging Interest Areas" (Self-Driving Labs & Automation; Pharmacokinetics, unlinked until there's PK content); Music as its own block; old Home "Now" removed (About has the current one). Nav labels now "Modeling & Statistics" and "Kinetics". Music page: Tony Levin-signed StingRay photo (`site/public/images/music/tony-levin-signed-bass.webp`).
- 2026-12-17: About page: new opening text (pharma training, platform leadership, modeling/statistics throughline) and matching meta description; selection list replaced by a link to Publications & Patents; Now and Recent Talks & Engagements rewritten (BIP chair 2027, Texas A&M forum, BIP 2027 nominations); new expertise graphic (`site/public/images/about/expertise_venn{,-dark}.png`, built by `content/about/expertise_venn.wl`) under the title, capped at 520 px.
- 2026-12-17: About page: new "Recent Talks & Engagements" section (blog style, `#talks` anchor) with AIChE 2026, WTC 2026 (links the WTC 2025 talk video), the annual Texas A&M guest lecture, ACS Fall 2026 (BIP Forum, I&EC) and NASCRE-5; "Now" points to the Texas A&M Domestic Chemical Product Forum (Jan 2027) and BIP chair 2027; the selection list is papers and patents only; employer name removed ("Principal Research Scientist with 15 years of industry experience"). Public facts only; nothing taken from the hub's private `events/` reports beyond dates and roles.
- 2026-12-17: Publications & Patents: "Patents" in the page title links to a stable `#patents` anchor above the patents heading (independent of the counts in the heading text), so `/publications#patents` jumps straight to the patents list.
- 2026-12-17: Patent counts settled on two numbers, both grants issued (not legal status): 29 granted patent families (one per international application) and 115 individual grants, re-verified office by office on PatSnap (CJK-script name queries needed for CN/JP/KR). New register `content/publications_patents/granted_patents.csv` (one row per grant, `on_site` flag) + `granted_patents_register.md` (basis, counts, verification, update steps). Site heading now "Granted Patents: 29 families (115 individual grants)"; the old "78" is superseded.
- 2026-12-17: Publications & Patents updated from PLSA Mode 3's first granted-patents refresh (`content/publications_patents/granted_patents_refresh_2026-12-17.md`), re-verified against PatSnap bibliography/family/claims data: added EP4453065B1, EP4581041B1, US12624146B2 (2026) and US10435502B2 (2019); corrected the family labels on TWI863009B, the three Singapore polyol grants and US11186683B2; heading now "Selected Granted Patents (29)" (the list counts documents, not families). Same edits in the content copy and the site page.
- 2026-11-01: Arrhenius article: corrected the A–Ea estimate correlation to ρ = +0.99986 (−0.99986 is the cosine between the sensitivity columns); "in one line" → "in a couple of lines". Fig. 1 now has a stacked export (`Fig1_sensitivity_columns-stacked.png`) that `Figure` swaps in on phones via a new `narrowSrc` prop, so its panel labels stay readable.
- 2026-11-01: Publications & Patents links use a new `--color-link` token (Wolfram StandardBlue #6699ff in dark; same hue at 73% brightness, #4a70ba, in light for 4.5:1). α-pinene plots re-exported from `alpha_pinene_analysis.wl` at one width (640 pt), 13 pt labels, shared padding and legends below, so labels match on the page; dark exports now use the site's text/frame colors. Arrhenius article ends with a "Get in touch" line for the notebook.
- 2026-11-01: Publications & Patents: every publication title links to its DOI (checked against Crossref) and every patent number links to Google Patents (Singapore grants link to the `…A` publication, which is the one Google indexes); section headings use the accent green. Links were added to both `content/publications_patents/publications-patents.md` and the site copy.
- 2026-11-01: α-pinene case study: added a reaction-scheme figure (`content/stats-math-wolfram/alpha_pinene_scheme_themed.wl`, from `alpha-pinene-scheme.nb`) and a structures figure drawn in ChemDraw's ACS Document 1996 style by `alpha_pinene_structures.py` (RDKit + cairosvg; PubChem 2D coordinates in `pubchem_2d/`, hand-placed α-pinene). Removed the "What this page deliberately leaves out" section.
- 2026-11-01: Nav uses Wolfram StandardOrange (`--color-nav`); broader `/kinetics` intro and home-card copy.
- 2026-10-31: New interest area, Kinetics & PK (`/kinetics`, `kinetics` content collection). First article: Arrhenius reparameterization, cross-linked with α-pinene. Raw material in `content/kinetics/`, including `ArrheniusJacobianEigen_themed.wl`, which exports light and dark figures.
- 2026-10-31: Dark mode is now the default theme. Light is opt-in via the toggle; the OS preference is ignored. Added a `theme-color` meta tag.
- 2026-09-22: Added a Publications & Patents row to `CLAUDE.md`'s Content Status table (parity with README's own table).
- 2026-09-22: Filled in the deploy TODO (Cloudflare Workers static assets, per `site/wrangler.jsonc`); tightened `CLAUDE.md`'s JSA-read step to target `job_search_report_*.docx` and ignore `.DS_Store`/`.gitkeep`; noted `content/publications_patents/` already exists as PLSA Mode 3's destination folder.
- 2026-09-22: `CLAUDE.md` fixed: JSA path, stale generator line, old agent names; added source-of-truth rule.
- 2026-09-22: README created; WA named. Documented JSA → WA contract, broken path after folder rename, and PLSA → WA gap.
- 2026-09: Added standing cross-agent check (reads JSA output each session).
- 2026-09: Chose Astro, Quantitative Minimalism, hidden unfinished sections, and a duotone profile photo.
