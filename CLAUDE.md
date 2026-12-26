# arjunraghuraman.me — Project Context

This file is read automatically at the start of every Claude Code session in this project. Keep it updated as decisions change. This project is WA (Website Agent) in Arjun's agent ecosystem (hub: `../agentic-collaboration/`).

## Source of truth and documentation (standing rule)

- **The files on disk are the source of truth.** This `CLAUDE.md`, the project's `README.md`, `config.yaml`, and the scripts as they exist in this folder are authoritative. Copies pasted into chats, or remembered from earlier sessions, may be out of date. If they conflict with what's on disk, the disk wins.
- **Keep the docs in step with the code.** When you change this agent's behavior, inputs, or outputs, then in the same session:
  - update this project's `README.md`
  - add a line to the changelog in `../agentic-collaboration/README.md` (format: `YYYY-MM-DD — Agent — change — impact on other agents`)
- If the change touches a file another agent reads or writes (see the Contracts table in the hub README), say so explicitly, and update that table too.

## What this is
A personal thought-leadership website for Arjun Raghuraman. The connective thread across every section is **statistics, math, and Wolfram Language** — it underlies the stats projects directly, and implicitly runs through SDL/automation, reaction engineering, and (eventually) protein folding.

## Audience
Hiring managers/interviewers (e.g., job applications with an optional "personal website" field — Anthropic, NVIDIA), ACS/PMSE peers, potential collaborators, and a general technical audience interested in DOE/statistics/chemistry.

## Key Decisions (locked in)
- **Platform**: static site generator (not a no-code builder), Astro (see Decisions (confirmed) below).
- **Design language**: modern portfolio look — not an academic/CV aesthetic.
- **Launch philosophy**: progress over perfection, but quality-gated. Goal is to reach a point where the site can be listed on job applications without risking quality — not a hard calendar deadline.
- **Domain**: arjunraghuraman.me (registered via Cloudflare).

## Information Architecture
- **Home** — intro, links to interest areas, recent activity
- **Interest Areas**:
  1. Statistics, Math & Wolfram
     - Mixed Effects Models (content ready)
     - Alpha-Pinene Estimation — WLS, rotated responses (content ready)
  2. Self-Driving Labs / Process Automation & Sensors
     - Sterling's course reference
     - Paper — placeholder until ready
  3. Kinetics (`/kinetics`; renamed from "Kinetics & PK" 2026-12-17)
     - Live 2026-10-31 with its first article, Arrhenius reparameterization (`site/src/content/kinetics/`, raw material in `content/kinetics/`).
     - Framing: one toolkit (nonlinear least squares, Jacobians, parameter identifiability, experimental design) across reaction kinetics and PK/PD models. No dedicated pharmacokinetics article yet. Since 2026-12-25 "Pharmacokinetics" under "Emerging Research Interests" on the Home page links to `/kinetics` (Arjun's decision; it replaces the 2026-12-17 rule that held the link back until a PK project was finished, so don't remove it). Don't announce PK as "coming soon" anywhere.
     - Second article (live 2026-12-25): Structural and Practical Identifiability (`structural-and-practical-identifiability.mdx`, `order: 2`). Native to Kinetics; cross-listed on `/statistics` with an "In Kinetics" note. It links to the Arrhenius article for the practical half instead of re-deriving it, and the two cross-link via "Related" lines.
     - Third article (live 2026-12-25): Profile Likelihood: A Bound Where There Is No Interval (`profile-likelihood-one-sided-bound.mdx`, `order: 3`), a simulated example of a one-sided bound, also cross-listed on `/statistics`. Its section on comparing Λ against an unconverted F cutoff is kept on purpose; don't tidy it away. Listing and figure script: `content/kinetics/profile_likelihood_listing.md` (local only, not committed), `ProfileLikelihoodFigures.wl`; figures published as `profile_*`.
     - Both identifiability articles carry a one-line scope note ("General exposition; the applied work is in preparation."). Keep it.
     - Kept deliberately simple for now (decided 2026-10-31); reorganize into a broader section with subsections later, as new work unfolds.
     - The α-pinene case study stays under Statistics (decided 2026-10-31); it and the Arrhenius article cross-link via "Related" lines, and since 2026-12-17 it is also cross-listed on the `/kinetics` index with an "In Modeling & Statistics" note.
  4. Protein Folding & Design
     - No original content yet. Do NOT use "coming soon" language. Instead: reference Robert's blog with Arjun's own commentary/notes layered on top.
  5. Agentic Workflows
     - Excluded from launch entirely (not just "coming soon") until the PLSA or JSA agents are presentable.
- **Music** — content ready: Spotify links + short "what I'm doing now" text (practice, listening)
- **About / Now** — bio, current role, current focus
- **Community / Affiliations** — light-touch mentions, not hard sells: BIP Forum (ACS PMSE), The Lens, Varinia's agentic workflow course
- **Publications** and **Patents** — separate pages since 2026-12-17, each with its own nav link.
  - `/publications` (`site/src/content/pages/publications.md`, rendered by `site/src/pages/publications.astro`): the 26 papers, each listed once, grouped by the About-diagram areas. Groups and their stable anchors (keep these ids; the diagram targets them): Macromolecules & Biomacromolecules `#macromolecules-biomacromolecules` (16: subgroups Synthetic macromolecules, with the NASCRE-5 and AIChE co-author talks, and Biomacromolecules & protein targets `#biomacromolecules`, which holds the PhD/postdoc medicinal chemistry papers), Catalysis & Reaction Engineering `#catalysis-reaction-engineering` (8), Process Chemistry & Scale-up `#process-chemistry-scale-up` (2), Mathematical Modeling & Statistics `#modeling-statistics` (no standalone papers: the AIChE invited talk, the WTC 2025 talk video and the three site case studies). The old ids `#catalysis-macromolecules`, `#reaction-kinetics` and `#pharmaceutical-sciences` are kept as aliases so earlier links still land.
  - Under the "Publications" h1 (visible, as on Patents), a monospace hint in the main text color that pulses three times after load, none with reduced motion ("Click a topic in the Venn diagram", `id="diagram"`; it is the target of the "↑ Back to the top" links), then the expertise diagram in clickable mode (see Working Notes); the group a click lands on briefly highlights.
  - `/patents` (`site/src/content/pages/patents.md`, rendered by `site/src/pages/patents.astro`): led by "Granted: 29 families (115 individual grants)", then selected grants by year.
  - `content/publications_patents/` holds the granted-patents register and receives PLSA's Mode 3 (granted-patents refresh) output; first run consumed 2026-12-17. A Mode 3 refresh updates `site/src/content/pages/patents.md` (not `publications.md`); the steps are in `granted_patents_register.md`.

## Content Status
| Content | Status |
|---|---|
| Mixed Effects Models | Ready |
| Alpha-Pinene Estimation | Ready |
| Music (links + text) | Ready |
| SDL / Automation / Sensors | Partial — waiting on paper |
| Kinetics: Arrhenius Reparameterization | Ready |
| Kinetics: Structural and Practical Identifiability | Ready |
| Kinetics: Profile Likelihood | Ready |
| Kinetics: pharmacokinetics content | Not started |
| Protein Folding & Design | No original content — reference Robert's blog + commentary |
| Agentic Workflows | Not ready — excluded from launch |
| BIP / Lens / Varinia's course blurbs | Not started |
| Publications / Patents | Live as two pages (`/publications`, `/patents`) — patents updated 2026-12-17 from PLSA Mode 3's first refresh; counts tracked in `content/publications_patents/granted_patents_register.md` |

## Decisions (confirmed)
- Static site generator: Astro
- Design system: Quantitative Minimalism (near-white ground, charcoal text, single teal/blue/red accent, IBM Plex Sans/Mono, data-axis motifs) — Working Notebook explored as an alternative but not chosen
- Nav treatment for unfinished sections: fully hidden project-wide (no "coming soon" indicators anywhere), consistent with the protein-folding decision above
- Default theme: dark (decided 2026-10-31). `BaseLayout.astro` renders `data-theme="dark"` server-side and the base `:root` tokens in `global.css` are the dark ones; light is opt-in via the sun/moon toggle and persists in `localStorage`. The OS `prefers-color-scheme` setting is ignored.
- Chart exports: every `Figure` needs `<name>.png` (light) plus `<name>-dark.png` (dark: background #18191b, text #ece9e3, muted #9a988f, grid #2a2b2f).
- Patent counts (decided 2026-12-17): only two counts, both on a grants-issued basis (not legal status): granted patent families (one per international application) and individual grants, shown as "29 families (115 individual grants)". Source of truth: `content/publications_patents/granted_patents_register.md` + `granted_patents.csv`; the old "78" figure is superseded.
- Profile photo: duotone treatment (mapped to the site's own charcoal/near-white palette), chosen over sepia and black & white options

## Cross-Agent Awareness (standing behavior)

Every time this project is worked on, as a standard step — not something to be asked for separately:

1. Read the latest output from JSA (Job Search Agent)
   (/Users/arjun/Documents/Python/job-search-agent/output/) —
   specifically, the newest file matching `job_search_report_*.docx`.
   Ignore dotfiles and non-report files in that folder (e.g. `.DS_Store`,
   `.gitkeep`): their modification times can be newer than the actual
   newest report, which would fool a naive "most recently modified file"
   approach.
2. Compare that snapshot against the current state of this site
   (content/ inventory — what's published, what's drafted, what's
   just an idea).
3. Surface any potential new project ideas or content angles suggested
   by the overlap — e.g. a company/theme appearing in job-search-agent's
   leads that isn't well represented on the site yet, or an existing
   interest area that deserves more prominence given who's currently
   in the pipeline (life sciences / pharma companies and entrepreneurs
   in particular).

This is a comparison at the time the project is run, not a live sync —
job-search-agent's output only changes when Arjun manually triggers it
(currently a ~2-day reminder cadence), and this project only checks it
when Arjun is actually working in this session.

## Working Notes
- Home-page loop icon: `site/src/components/TaglineCycle.astro`, an inline SVG beside the tagline in `site/src/pages/index.astro` (190 px to its right on desktop; 170 px under it at 640 px and below). It draws the tagline as a cycle: a 24-well plate with a pipette (teal, `--color-accent`: experimentation) → a θ1–θ2 joint confidence ellipse (blue, `--color-link`: modeling and parameter estimation) → a plant (orange, `--color-nav`: scale-up), with arrows looping back to the plate. Theme colors come from CSS variables, so it follows dark/light. On load the steps fade in and the arrows draw (~4 s); after that the arrows keep flowing as slowly moving dashes (8 s per cycle). Static with reduced motion or without JavaScript.
- Expertise diagram: `site/src/components/ExpertiseVenn.astro` stacks layer PNGs from `site/public/images/about/venn/`.
  - `links` (`c1`, `c2`, `c3`, `core`) are hrefs: `#group` on the same page, `/publications#group` from another page. With links, the three circles and the center are clickable; a click in an overlap goes to the nearer circle center; the header and frame aren't clickable. The `animate` prop defaults to animating only when there are no links.
  - About: animated, with a `story`, and links to the matching Publications groups (no visible "clickable" hint; the closing line also links Publications). Publications: static, `#group` links. The overlay is mouse/touch only; the text link row that served keyboard and screen-reader users was removed 2026-12-20.
  - The click regions use circle centers and radii hard-coded in the component (`geo`), measured from the layer PNGs; re-measure them whenever the diagram geometry changes.
  - Source script: `content/about/expertise_venn.wl`. Regenerate with `wolframscript -file content/about/expertise_venn.wl light|dark site/public/images/about [wide] layers` (run for light and dark, with and without `wide`).
- Raw material lives in `content/`, organized by interest area, separate from the actual site codebase in `site/`.
- When drafting page copy from notebooks/notes, keep the stats/Wolfram throughline explicit even on non-stats pages (e.g., note where Wolfram Language was used in the SDL or reaction engineering work).
