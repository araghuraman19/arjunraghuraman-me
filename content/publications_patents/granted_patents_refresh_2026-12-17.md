# Granted-patents refresh — 2026-12-17

PLSA Mode 3 (inventor-restricted search). First run of this mode.
Compared against the live list on arjunraghuraman.me (`../arjun-me-project/site/src/content/pages/publications.md`, "Granted Patent Families (25)", last edited 2026-11-01).

- **Backend:** PatSnap (9 calls). Patent text read free on Google Patents (4 pages).
- **Result:** 115 granted documents across 29 granted inventions, against 25 entries on the site.

## Summary

- **Three new granted inventions are missing from the site**, all granted in 2026: the semi-batch Lewis-acid alkylene oxide process (EP4453065B1, Nov 2026), the phosphonium dicatecholate alkoxylation catalysts (EP4581041B1, Aug 2026), and the polyurethane composition from Lewis-acid polyols (US12624146B2, May 2026; JP7895338B2, Jul 2026).
- **Six more 2026 grants (and one from Dec 2025) are foreign counterparts of inventions already on the site:** KR103053841B1, AR127412B1, CA3062140C, KR102914611B1, JP7895338B2, MX429541B.
- **The site list is selective, not complete.** Ten US grants are not on it, including two whole inventions (polyether-acetal polyols US10435502B2; subsea syntactic PU US10208178B2 — only its EP and SG members are listed). Section B lists them.
- **Corrections:** four "same invention as …" labels point at the wrong family (TWI863009B and SG11202002103VB confirmed by PatSnap family data), US11186683B2 is mislabeled as the US filing of EP3681931B1, and the "25 families" heading counts documents, several from the same family.
- **Sanity count:** 115 grant documents (EP validations in DE/AT/ES/HU/PL/DK/NO not counted separately) against the 78 in the run log. The gap is one of counting basis (which offices are included), not a name-variant miss: no false positives remain, and the English and CJK passes overlap where expected.

## Step 3.1 — Name strings used

**Inventor strings (confirmed):**
- English, all spelled-out forms PatSnap indexes under `IN:(Raghuraman Arjun)`: `RAGHURAMAN, ARJUN`, `RAGHURAMAN, ARJUN A.`, `ARJUN A. RAGHURAMAN`, `RAGHURAMAN ARJUN`. Plus the Arabic-script co-listing `أرجون راغورامان` on GCC and Saudi documents, which come with the English form.
- **Local-script-only strings (not reached by the English query):**
  - Chinese: `A·拉古拉曼`, `A·A·拉古拉曼`; Taiwan `拉格拉曼 艾俊`
  - Korean: `라구라만, 아르준`, `라구라만, 아르준 에이.`, `리구라만, 알준`, `라구라만, 아준`
  - Japanese: `ラグラマン、アルジュン`, `ラグラマン、アージュン`, `アルジュン·ラグラマン`

**Assignee strings seen:** DOW GLOBAL TECHNOLOGIES LLC (also `…, LLC`, 陶氏环球技术有限责任公司, 다우 글로벌 테크놀로지스 엘엘씨, ダウ グローバル テクノロジーズ エルエルシー, 美商陶氏全球科技有限責任公司), DOW SILICONES CORPORATION (formerly DOW CORNING CORPORATION), ROHM AND HAAS COMPANY, NORTHWESTERN UNIVERSITY (西北大学, 노쓰웨스턴유니버시티, ノースウェスタン ユニバーシティ). US provisionals sometimes list the inventors themselves as applicants.

**Same-name false positives removed:**
- CN113924538A/B (Microsoft, "adaptive heat dissipation frame", A·拉古拉曼)
- US8792374B1 (Google, Anand Raghuraman + Arjun Singh)
- Every non-Dow, non-Northwestern hit in the local-script pass (Visa, Intel, Qualcomm, Niantic, Mixx, Evonik, TVS, and others). These were excluded by restricting that pass to Dow, Rohm and Haas and Northwestern assignees.

`IN:(Raghuraman)` restricted to Dow, Northwestern or Rohm and Haas, minus `Arjun`, returned 0 hits, so no initial-only English variant exists.

---

## A. New grants since December 2025 (not on the site)

The newest grant on the site is EP4423168B1 (published 2025-12-10). Everything below was published after it. Items marked ★ were published after the site's last edit (2026-11-01).

### A1. New inventions — add to the site

**★ Semi-batch alkylene oxide polymerization process using a Lewis acid catalyst**
- Grant: **EP4453065B1**, published 2026-11-18 (validated in DE: DE602022046519T2)
- Priority: US 63/291,969, 2021-12-21; filed (PCT) 2022-12-13
- Link: https://patents.google.com/patent/EP4453065B1/en
- Website line: *Semi-batch process that feeds alkylene oxide and fresh Lewis-acid catalyst in separate streams to make polyether polyols.*
- Co-inventors: Julibeth M. Martinez, Carlos M. Villa, Sukaran Singh Arora, Ankita Majumder (Dow)
- Still pending in the family: US20250034334A1, CN118488984A, KR1020240122525A, JP2025501491A, IN, SG, SA

**Alkoxylation processes using phosphonium dicatecholate catalysts**
- Grant: **EP4581041B1**, published 2026-08-26 (DE602023021820T2)
- Priority: US 63/417,013, 2022-10-18; filed 2023-10-13
- Link: https://patents.google.com/patent/EP4581041B1/en
- Website line: *Metal-free phosphonium dicatecholate catalysts for adding cyclic oxides to alcohols and thiols (alkoxylation).*
- Co-inventors: Peter J. Waller, Sandra Varinia Bernales Candia, Robert Kennedy, Clark H. Cummins, Matthew E. Belowich (Dow; Rohm and Haas co-assignee)
- Pending: US20260109662A1, CN120035597A

**Polyurethane composition**
- Grants: **US12624146B2**, published 2026-05-12; **JP7895338B2**, published 2026-07-27
- Priority: US 63/104,558, 2020-10-23; filed 2021-10-19
- Links: https://patents.google.com/patent/US12624146B2/en · https://patents.google.com/patent/JP7895338B2/en
- Website line: *Polyurethane coatings, adhesives, sealants and elastomers made from low-molecular-weight, Lewis-acid-made polyether polyols rich in primary hydroxyl groups.*
- Co-inventors: Masayuki Suzuki, John W. Weston, An Kaga, Richard J. Keaton, Adrian J. Birch, Maria José Cotanda Santapau (Dow; Dow Silicones co-assignee)
- Pending: EP4232493A1, CN116323734A, KR1020230095982A, IN, BR

### A2. New foreign grants of inventions already on the site

| Grant | Published | Same invention as (on site) | Website line (if listed) |
|---|---|---|---|
| ★ [KR103053841B1](https://patents.google.com/patent/KR103053841B1/en) | 2026-11-27 | US12441844B2 (polyfunctional organosiloxanes) | Korean grant, same invention as US12441844B2 |
| [AR127412B1](https://patents.google.com/patent/AR127412B1/en) | 2026-08-28 | TWI863009B (polyether polymerization; see correction C1) | Argentine grant, same invention as TWI863009B |
| [CA3062140C](https://patents.google.com/patent/CA3062140C/en) | 2026-08-25 | US10844280B2 (PU-based proppant coatings) | Canadian grant, same invention as US10844280B2 |
| [KR102914611B1](https://patents.google.com/patent/KR102914611B1/en) | 2026-01-20 | EP4007788B1 (polyether polyol purification) | Korean grant, same invention as EP4007788B1 |
| [MX429541B](https://patents.google.com/patent/MX429541B/en) | 2025-12-15 | US11667830B2 (in-line proppant coating) | Mexican grant, same invention as US11667830B2 |

(JP7895338B2 is listed under A1 with its US counterpart.)

---

## B. Earlier grants not on the site

The site lists 25 documents. These grants were published before 2025-12-10 and are absent. **US and EP grants first**, because those are the ones most readers check.

### B1. US grants missing (10)

| Grant | Published | Invention | Website line |
|---|---|---|---|
| [US12473404B2](https://patents.google.com/patent/US12473404B2/en) | 2025-11-18 | Silyl hydride reaction, fluorinated arylborane (US of EP4172242B1) | US grant, same invention as EP4172242B1 |
| [US12398241B2](https://patents.google.com/patent/US12398241B2/en) | 2025-08-26 | Organosilicon + silyl hydride coupling (US of EP4172241B1) | US grant, same invention as EP4172241B1 |
| [US12221514B2](https://patents.google.com/patent/US12221514B2/en) | 2025-02-11 | Polyether polyol purification (US of EP4007788B1) | US grant, same invention as EP4007788B1 |
| [US11993675B2](https://patents.google.com/patent/US11993675B2/en) | 2024-05-28 | Lewis-acid polymerization catalyst, Northwestern (US of EP3931236B1) | US grant, same invention as EP3931236B1 |
| [US11970574B2](https://patents.google.com/patent/US11970574B2/en) | 2024-04-30 | Surfactants and lubricants, Dow (US of EP3681931B1) | US grant, same invention as EP3681931B1 |
| [US11958936B2](https://patents.google.com/patent/US11958936B2/en) | 2024-04-16 | Polyols, Lewis acid process (WO2019055727; with Gies, Paradkar) | Lewis-acid route to polyether polyols with controlled end-group chemistry |
| [US11912822B2](https://patents.google.com/patent/US11912822B2/en) | 2024-02-27 | Polyols, Lewis acid process (WO2019055734) | Lewis-acid-catalyzed process for polyether polyols |
| [US11479642B2](https://patents.google.com/patent/US11479642B2/en) | 2022-10-25 | Polyols, Northwestern co-owned (WO2019055725) | Lewis-acid polyol process (with Northwestern University) |
| [US10435502B2](https://patents.google.com/patent/US10435502B2/en) | 2019-10-08 | **Polyether-acetal polyol compositions** (no member on site) | Polyether polyols containing acetal linkages, for polyurethanes |
| [US10208178B2](https://patents.google.com/patent/US10208178B2/en) | 2019-02-19 | Syntactic PU subsea insulation (US of EP3063199B1) | US grant, same invention as EP3063199B1 |

The B1 one-line descriptions for the four "Polyols" and "polyether-acetal" grants come from titles and inventor sets only. Read their claims before publishing them; the four Sept-2017 polyol families differ in claim scope, not title.

### B2. EP grants missing (9)

EP3209706B1 (2018, dual DMC/Lewis-acid catalyst) · EP3242901B1 (2020, polyether-acetal polyols) · EP3681932B1 (2021, Lewis-acid polymerization catalyst) · EP3681930B1, EP3681928B1 (2024, polyols, Dow) · EP3681929B1, EP3681927B1 (2024, polyols, Northwestern) · EP3681926B1 (2024, surfactants and lubricants, Northwestern) · EP3856811B1 (2025-09-10, one-shot PU; EP of US12071505B2).

### B3. Other foreign grants missing

- **CN (18):** CN105637005B, CN107075108B, CN107108846B, CN110557951B, CN111094390B, CN111212866B, CN111225937B, CN111225938B, CN111263784B, CN111263785B, CN111344331B, CN112689647B, CN112703215B, CN113597441B, CN114174381B, CN115698137B, CN116134074B, CN116234858B
- **JP (12, plus JP7895338B2 in A1):** JP6598855B2, JP7107920B2, JP7263322B2, JP7263323B2, JP7315539B2, JP7350721B2, JP7372636B2, JP7539371B2, JP7579240B2, JP7712962B2, JP7727666B2, JP7748400B2
- **KR (9 not on the site, plus 2 in A2):** KR102480802B1, KR102529691B1, KR102602895B1, KR102603117B1, KR102603166B1, KR102603181B1, KR102603979B1, KR102794662B1, KR102858357B1 (KR102529693B1 is already on the site)
- **SG (3):** SG11201703116TB, SG11202002071RB, SG11202002126WB
- **BR (9):** BR112016008504B1, BR112017007803B1, BR112017014303B1, BR112019004362B1, BR112019019542B1, BR112020004716B1, BR112020004888B1, BR112020004916B1, BR112021004617B1
- **Other:** MX388458B (2025), MX394671B (2025); CA2928691C; AU2015336243B2; IN362581B, IN446008B; IDP000068432B; MY178387A; GC0010892A, GC0011203A, GC0013565A (2025)

---

## C. Corrections to entries already on the site

| # | Site entry | Issue | Evidence | Fix |
|---|---|---|---|---|
| C1 | TWI863009B: "same invention as EP4423168B1" | **Wrong family.** It belongs to the companion polyether polymerization family (WO2023075988; EP4423170A2 still pending; AR127412B1 granted). EP4423168B1 is the separate family with Jean-Paul Masy (WO2023075987). | PatSnap `family` call: TWI863009B family = WO2023075988, EP4423170, US20250115711A1, AR127412, JP2024538460; EP4423168 absent. TW inventor list has no Masy. | "Taiwan grant: polyether polymerization process (companion family to EP4423168B1; also granted as AR127412B1)" |
| C2 | SG11202002103VB: "same invention as US11001669B2" | **Wrong family.** It is the Singapore member of WO2019055734 (US11912822B2, EP3681930B1, KR102603181B1). US11001669B2's Singapore member is SG11202002071RB. | PatSnap `family` call: SG11202002103VB family contains US11912822, EP3681930; US11001669 absent. | "Singapore grant, same invention as US11912822B2" |
| C3 | SG11202002055UB: "same invention as EP3681931B1 (alcohol ethoxylate surfactants)" | **Probably mislabeled.** Its title and 7-inventor list (incl. Gies, Paradkar) match WO2019055727 (US11958936B2, EP3681928B1). PatSnap groups the Sept-2017 Dow polyol and surfactant filings in one merged family via shared provisionals, so the link is not strictly false, but it points at the surfactant member. | Same `family` record as C2; inventor set. | "Singapore grant, same invention as US11958936B2" |
| C4 | SG11202002124VB: "same invention as US11198760B2" | **Probably mislabeled.** 9-inventor list (incl. Gies, Paradkar, Notestein, Nguyen) matches WO2019055725 (US11479642B2, EP3681927B1). US11198760B2 (7 inventors, no Gies/Paradkar) matches SG11202002126WB. | Inventor sets only (no family call spent). | "Singapore grant, same invention as US11479642B2" |
| C5 | US11186683B2: "…alcohol ethoxylate surfactants and lubricants (US filing)" of EP3681931B1 | **Different family.** US11186683B2 is the Northwestern co-owned surfactant family (WO2019055741, EP3681926B1). The US member of EP3681931B1 is US11970574B2. | Assignees and inventors: US11186683B2 lists Northwestern, Notestein, Nguyen; EP3681931B1 does not. | Relabel as "(with Northwestern University)", and add US11970574B2 if you want the Dow-only US member. |
| C6 | Heading "Granted Patent Families (25)" and description "25 granted patent families" | The list mixes family members (TW+EP, SG+US, EP+US), so it counts 25 documents, not 25 families. | — | Either "Selected granted patents (25)" or restate as 29 granted inventions |
| C7 | SG links | Labels say …UB/…VB (grant), but links go to the …UA/…VA (application) pages. | URLs in `publications.md` | Fine to keep (Google Patents often has no SG B page), but worth knowing |

No status changes found: nothing on the site has lapsed into an application, and all numbers and years match.

---

## D. Baseline: every granted invention (29)

One row per invention (international application). Grants are listed in this order: US, EP, then others. ✔ = at least one member is on the site.

| Priority | Invention | Grants | On site |
|---|---|---|---|
| 2013-10 | Syntactic PU elastomers, subsea pipeline insulation | US10208178B2, EP3063199B1, CN105637005B, CA2928691C, SG11201603259WB, BR112016008504B1, MX388458B | ✔ |
| 2014-10 | Dual DMC/Lewis-acid catalyst, high primary-OH polyols | US9896542B2, EP3209706B1, CN107075108B, JP6598855B2, KR102480802B1, AU2015336243B2, SG11201703116TB, BR112017007803B1, IN362581B, IDP000068432B, MY178387A | ✔ |
| 2015-01 | Polyether-acetal polyol compositions | US10435502B2, EP3242901B1, CN107108846B, KR102529691B1, BR112017014303B1 | — |
| 2015-03 | Proppant coating with preformed isocyanurate | US10703964B2 | ✔ |
| 2015-06 | Proppant coating for heavy-metal recovery | US10752830B2, GC0011203A | ✔ |
| 2016-01 | Coating for capturing sulfides | GC0010892A | — |
| 2016-06 | Amide-based coating | US12173233B2 | ✔ |
| 2016-09 | Polymer-coated particles for polymer concrete | KR102529693B1, JP7107920B2, BR112019004362B1, IN446008B | ✔ |
| 2017-03 | PU-based proppant coatings | US10844280B2, CN110557951B, CA3062140C, BR112019019542B1, MX394671B | ✔ |
| 2017-09 | Polyols, Lewis acid (WO2019055734) | US11912822B2, EP3681930B1, CN111263784B, KR102603181B1, SG11202002103VB | ✔ (mislabeled, C2) |
| 2017-09 | Polyols, Lewis acid (WO2019055727) | US11958936B2, EP3681928B1, CN111094390B, JP7315539B2, KR102602895B1, SG11202002055UB | ✔ (mislabeled, C3) |
| 2017-09 | Polyols, Northwestern (WO2019055725) | US11479642B2, EP3681927B1, CN111212866B, JP7263323B2, KR102603166B1, SG11202002124VB, BR112020004888B1 | ✔ (mislabeled, C4) |
| 2017-09 | Polyols, Northwestern (WO2019055731) | US11198760B2, EP3681929B1, CN111225937B, JP7372636B2, KR102603117B1, SG11202002126WB, BR112020004916B1 | ✔ |
| 2017-09 | Lewis-acid polymerization catalyst (WO2019055740) | US11001669B2, EP3681932B1, CN111263785B, JP7263322B2, KR102603979B1, SG11202002071RB, BR112020004716B1 | ✔ |
| 2018-02 | Surfactants and lubricants, Dow (WO2019055742) | US11970574B2, EP3681931B1, CN111225938B, JP7350721B2 | ✔ |
| 2018-02 | Surfactants and lubricants, Northwestern (WO2019055741) | US11186683B2, EP3681926B1, CN111344331B | ✔ (mislabeled, C5) |
| 2018-09 | One-shot polyurethanes (narrow-dispersity polyols) | US12071505B2, EP3856811B1, CN112703215B, JP7539371B2, KR102858357B1, BR112021004617B1 | ✔ |
| 2018-09 | PU cast elastomers from poly(butylene oxide) polyols | US12202931B2, CN112689647B, JP7579240B2, KR102794662B1 | ✔ |
| 2019-01 | In-line continuous proppant coating | US11667830B2, MX429541B, GC0013565A | ✔ |
| 2019-02 | Lewis-acid polymerization catalyst, Northwestern | US11993675B2, EP3931236B1, CN113597441B | ✔ |
| 2019-08 | Purifying polyether polyols | US12221514B2, EP4007788B1, CN114174381B, KR102914611B1 | ✔ |
| 2020-06 | Silyl hydride reaction, fluorinated arylborane | US12473404B2, EP4172242B1, CN116134074B, JP7712962B2 | ✔ |
| 2020-06 | Organosilicon + silyl hydride, fluorinated arylborane | US12398241B2, EP4172241B1, CN116234858B, JP7748400B2 | ✔ |
| 2020-06 | Polyfunctional organosiloxanes | US12441844B2, CN115698137B, JP7727666B2, KR103053841B1 | ✔ |
| 2020-10 | Polyurethane composition | US12624146B2, JP7895338B2 | **new (A1)** |
| 2021-10 | Polyether polymerization process (with Masy) | EP4423168B1 | ✔ |
| 2021-10 | Polyether polymerization process (companion) | TWI863009B, AR127412B1 | ✔ (mislabeled, C1) |
| 2021-12 | Semi-batch Lewis-acid alkylene oxide polymerization | EP4453065B1 | **new (A1)** |
| 2022-10 | Phosphonium dicatecholate alkoxylation | EP4581041B1 | **new (A1)** |

Pending families with no grant yet (watch at the next refresh): phosphonium catalysts and alkylene oxide polymerization using phosphonium catalysts (2022-10), phosphorus + DMC alkoxylation (2022-12), dipyridinium alkoxylation (2023-08), PU prepolymers (2024-09), low-odor polyols (2020-09), coated proppants (2018-11, 2019-03), coating for controlled release, sulfide-capture coating (Aguirre Vargas).

---

## Methods and caveats

- **Queries (9 PatSnap calls):**
  - 4 × `IN:(Raghuraman Arjun)`, all 386 publications, paged
  - 1 × local-script inventor names (CJK) minus the English hits (468, mostly other people)
  - 1 × the same, restricted to Dow, Rohm and Haas and Northwestern assignees (66)
  - 1 × English initial-only variant check (0)
  - 2 × `family` (SG11202002103VB, TWI863009B)
- **Grant kinds counted:** US B1/B2, EP B1, CN B, JP B2, KR B1, TW B, SG B, BR B1, MX B, CA C, AU B2, IN B, ID B, AR B1, MY A and GC A (both offices publish only at grant). EP national validations (DE T2, AT T, ES T3, HU T2, PL T3, DK T3, NO B1) are not counted as separate grants. Saudi SA…A1 is treated as an application.
- **Lesson for future runs:** PatSnap's inventor field for many CN, KR and JP grants holds only the local-script name. An English-only `IN:` query misses them all. This run's English query found zero CN, zero KR and zero JP grants. Always run the CJK-script pass, restricted by assignee.
- **Dates** are PatSnap publication dates. For JP and KR these are the grant-publication dates, a few weeks after registration.
- **Legal status:** not checked per patent (no calls spent). Some older grants may have lapsed for non-payment of fees. If the site should show only in-force patents, that needs a separate check.
- **Descriptions:** A1 lines are from claim 1 and the abstract (Google Patents). Other lines are from titles and inventor sets; verify them before publishing.
