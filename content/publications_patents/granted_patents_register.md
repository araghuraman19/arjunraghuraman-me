# Granted patents register

The patent counts on the website come from here. The full list is in `granted_patents.csv` (one row per grant).

**As of 2026-12-17: 29 granted patent families (115 individual grants).**

## Counting basis (decided 2026-12-17)

There are only two counts, and both use the same basis:

- **Individual grants.** Every patent *issued* by a patent office, counted once per document. This counts grants issued, not patents still in force. Lapses, expiries and abandonments after grant don't reduce it. Legal status is not tracked.
- **Granted patent families.** One family per international application (PCT/WO), or per priority filing where there was no PCT, that has at least one grant. PatSnap's own "family" groups several September 2017 Lewis-acid PCTs into a single merged family. We don't use that grouping.

What counts as one grant:

- **Counted:** US B1/B2, EP B1, CN B, JP B2, KR B1, BR B1, SG B, MX B, CA C, AU B2, IN B, ID B, TW B and AR B1. Also MY A and GC A: those two offices publish only at grant.
- **Not counted separately:** national validations of an EP grant (DE T2, AT T, ES T3, HU T2, PL T3, DK T3, NO B1). These are the same European patent.
- **Not counted:** applications (A1, A2 and so on), including Saudi SA…A1.

## Counts by office

| Office | Grants | | Office | Grants |
|---|---|---|---|---|
| US | 23 | | MX | 3 |
| EP | 18 | | GC | 3 |
| CN | 18 | | CA | 2 |
| JP | 13 | | IN | 2 |
| KR | 12 | | AU, ID, MY, TW, AR | 1 each |
| BR | 9 | | | |
| SG | 7 | | **Total** | **115** |

## CSV columns

`family` (1–29, oldest priority first) · `priority` (year-month) · `invention` · `office` · `office_name` · `grant_number` · `on_site` (`yes` if the website lists this grant) · `google_patents` (URL by number pattern. Google often has no page for SG B, GC, MY or ID grants, so the site links SG grants to their `…A` page).

The website list has 29 entries, one for each family. Some entries also name a second grant from the same family.

## How the counts were verified

- **2026-12-17, PLSA Mode 3** (`granted_patents_refresh_2026-12-17.md`): built the list.
- **2026-12-17, WA re-check on PatSnap:**
  - Searched `IN:(Raghuraman Arjun)` with `AUTHORITY:` and `KD:` filters per office. Results: US 23 (after removing Google's US8792374B1, a different Raghuraman), EP 18, and 31 across the other offices.
  - The English search finds **no** CN, JP or KR grants. Those are indexed only under local-script names, so they need separate queries:
    - Chinese: `A·拉古拉曼`, `A·A·拉古拉曼`. Found 18 (after removing Microsoft's CN113924538B).
    - Japanese: `ラグラマン、アルジュン`, `ラグラマン、アージュン`, `アルジュン·ラグラマン`. Found 13.
    - Korean: `라구라만, 아르준`, `라구라만, 아르준 에이.`, `리구라만, 알준`, `라구라만, 아준`. Found 12.
  - All 74 non-US/EP grant numbers matched the CSV exactly. For US and EP the counts matched. Family assignment was checked on each grant's PCT number for about a dozen families, including all the September 2017 ones. The rest were checked by title, inventor set and priority.
- **Earlier figure of 78 (2026-09, CV):** superseded. It most likely left out many of the CJK-script grants.
- **Treat 115 as a minimum:** a grant indexed under a name spelling nobody searched for would be missed.

## Updating

When a new PLSA Mode 3 refresh lands:

1. Add or remove rows in the CSV.
2. Update the counts in this file.
3. Check that the number of list entries equals the number of families, and that every family number in the CSV appears exactly once.
4. Update the website count line in `site/src/content/pages/patents.md` and its `description`. Then update `content/publications_patents/publications-patents.md` (the content copy) and the figure in `CLAUDE.md`.
