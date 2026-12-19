# Historical media census · protocol 1

The census is a reusable inventory of outlets and relationships with dated evidence. It also records what is missing from a specified list. The initial data exercise edge cases. They cannot support estimates of nationwide completeness.

## Define the population before searching

For every panel, register a dated reference list, geography, medium, eligibility rule, unit, exclusions, and source edition with a page or table locator. Preserve the original entry key. Record which research question determined selection. Freeze the frame before searching the archive for a topic. A national license table, a newspaper directory and a cable guide each describe different populations.

| Design | Allowed interpretation |
| --- | --- |
| Aggregate | Published benchmark only. No fraction until a compatible roster exists. |
| Roster | An enumerated source list. Record the expected size independently of successful matches. |
| Purposive | Selected cases. Report progress inside the selection only. |
| Open | Discovery list with unknown size. Suppress percentages. |

Start with annual US snapshots from 1985 through 1999 and dated changes between them. Prioritize 1988. Keep separate strata for newspapers, magazines, television, radio, wire services and digital publishers. Include noncommercial, ethnic, non-English, religious, Indigenous, community and small-market media. Document omissions by language, ownership, region, distribution, frequency and market size before aggregating. A city directory cannot establish national inclusion.

## Identity and history

The outlet is a continuing public editorial or programming service. A station license, transmission facility, brand, newsroom, network, owner, operator, syndicator, program and distribution platform can have different lifetimes. Use a stable internal ID. Treat call signs, LCCNs and external registry IDs as dated crosswalks. A recycled call sign or shared owner is insufficient evidence for merging rows.

Use an explicit successor edge for mergers. Preserve predecessors. Carry a name change on the same outlet only with continuity evidence. The Washington pilot uses a successor for the 1972 merger and treats later title changes as one lineage. Count titles separately when surveying a catalog. Review disputed identities using a second directory, legal record or masthead. Store alternatives with their status and source. Never overwrite a conflict with the latest observation.

The date of publication, historical observation period and retrieval date are distinct. Annual ranges are inclusive and indicate presence during some part of each year. A single-year observation cannot establish year-round operation. A transition year can include both old and new titles. Snapshots with a day identify the reference source. Identity matching is year-resolution in v1. Use finer effective dates before claiming same-day ownership or carriage.

The geography tree is a navigation aid. Multiple presence rows distinguish publication, licensing, service, headquarters and local carriage. Treat cross-border markets as independent areas linked through explicit presence evidence. Avoid adding overlapping places. The starter geography contains no historical market polygons or inferred signal footprints.

## Coverage and independence

Measure resolution as matched entries divided by the declared scope size for a bounded list. Show distinct mapped entities separately. A repeat outlet is invalid in an outlet roster. Multiple channel labels may resolve to one outlet. The same material can circulate through each.

Assess survival, access, acquisition and review separately. A positive finding covers the full defined scope. Mark partial material explicitly. Reserve a negative finding for supported absence. Unknown includes untested or missing entries. For each stage, complete + partial + negative + unknown equals the expected size. Never multiply stage fractions or treat accessible fragments as whole runs. Assess content at the relevant unit, such as an issue page, a broadcast minute or a segment. A series inventory alone supplies no airtime denominator.

Link content through edition or program, item or segment, claim, speaker and source. Record wires, explicit credits, shared scripts, reprints and corrections separately from ownership. Preserve three counts for replication studies, covering appearances, distinct outlets and independently established reporting origins. A common owner, shared text or simultaneous publication supplies a lead. Trace an explicit attribution or documented distribution path before assigning origin. Allow unresolved origins.

## Readiness gate before scaling

1. Reconcile a bounded source list against a second independent inventory. Review unmatched records in both directions, including closures and newly opened services. Confirm unit definitions, date and geography first.
2. Audit false merges and splits on a stratified sample. Have a second person code ambiguous links when available. Record disagreements and adjudication. No independent reliability estimate is available in this pilot.
3. Compare the full repeated cross-section with a fixed surviving panel. Publish archive missingness by stratum and report how conclusions change when provisional assignments or high-gap periods are excluded. Apply weights only when inclusion probabilities are known.
4. Validate each release with database constraints, census_violations, geography checks, coverage totals and reproducible exports. Record dated corrections and preserve prior releases in Git. Add explicit bridge tables for issue and station identifiers before bulk ingestion. No national coverage claim until an independent audit reconciles each frame.

## Source order

For broadcast licenses begin with dated FCC records. Check operators and affiliations separately in contemporary trade directories, local listings and station records. Start print identity resolution with Library of Congress catalog records, then compare publisher directories and mastheads. Seek audited circulation, carriage and audience data separately. Audience size and distinct ownership answer different questions.

The pilot uses the FCC December 1990 notice as an aggregate control. The 1988 trade reports document existing Miami affiliations and future plans. The retrospective 1989 crosswalk stays provisional. Sanibel channel numbers remain unmatched pending a local lineup. Source locators are in data/census.sql and in the explorer.

## Miami directory reconciliation

The 1988 Television Factbook market table supplies the bounded primary frame. Take the entire Miami row in the commercial station column. Exclude household figures and market ranks, which refer to a different period. The comparison frame includes every TV entry on printed page 311 of the 1988 Miami Dolphins Media Guide. It covers a different area and editorial purpose. Dates are edition years.

Keep original call signs and channels. Remove a terminal -TV only when comparing labels. Require a matching channel and reviewed common entity ID for agreement. Keep disagreements and entries on either side. Reject duplicate normalized labels or incomplete frames. The comparison measures overlap between two publications. Each publication could reuse upstream sources. The data do not establish coverage of all newsrooms, all affiliates or all broadcasts.

## Shared contacts, stale names and archive scope

Freeze a section before splitting its rows. Number printed rows in order and names within each row. Count contact rows, title labels, wire services and weekly publications separately. Preserve the printed descriptor. AM means morning for newspaper labels and a transmission band for radio. The two radio headings form one ordered list with flagship entries first. Frequencies are stored in kHz. The game network distribution table belongs in a separate sample.

Only top-level News Organizations labels enter these frames. Keep writer affiliations, embedded editions and personal details outside the roster. Each year has 9 rows and 11 names, of which 8 are daily newspaper labels. A contact in both years can repeat an error. Keep the candidate and contrary source in directory_dispute. A disputed row stays in the denominator and contributes no matched outlet. A disappearance alone never supplies a closure date. A catalog record can identify a serial without confirming holdings or news production. Florida alone is used when location evidence is too weak to narrow a contact. A local presence can qualify for its parent geography, never the reverse.

## Compare broadcast lists

Match TV by call sign with a terminal -TV removed and by channel. Match AM by exact call sign and kHz. Require a reviewed entity match for agreement. Keep both sides, unmatched rows and conflicts. A discrepancy in dial position takes precedence over identity status in the comparison display. Inspect the underlying member before resolving it. Treat format labels as classifications by the source. Language, target audience and format are separate variables. The American Radio exercise includes the contiguous AM Stations section only. Separate ratings tables may include other stations and use different inclusion rules. Never infer audience coverage from a share of matching stations.

## Distribution across places

The network panel records each advertised place and dial option in source order. A second line under the same place inherits its label. Preserve call sign, band and integer kHz. Convert FM MHz by multiplying by 1,000. Distinguish a dial label, a call sign, a unique place label, a station identity and a measured audience. Compare exact sets by printed place and retain both one-sided lists. Record any place-name crosswalk separately before comparing renamed areas. The directory match requires same-season radio evidence, call, frequency and explicit review. A single confirmed identity can have many place listings and contributes once per panel to distinct outlets. No advertised place becomes a station address or an observed airing.

## Targeted radio identities

The distribution bridge also accepts targeted AM and FM references with explicit band. Use a dated independent listing and require agreement on call, band and integer kHz. The source locality and advertised place can differ. Compare evidence for the underlying service before linking. Preserve source city, market assignment, licensing and advertised distribution as separate roles. Store changes as reported within a year unless a source supplies effective dates. Neither a later name nor a matching frequency can repair a historical listing automatically. Preserve unmatched and disputed rows. Count matched labels and the place listings they describe separately.

## License and supplier audit

Freeze the station list independently of a licensing lookup. Review call, band and operating frequency in a dated source with a field key. Record the reference, licensee link, group link when supported and any contrary source. Directory-level acceptance means the yearbook names the licensee. It cannot establish a legal finding or current beneficial ownership. Count unchecked entries alongside disputes and accepted names. The group field is a separate observation. Do not assign the AM licensee to FM by proximity. Treat local licensing geography, the corporate licensee and the outlet as distinct fields. For radio record AP and UPI service mentions as supplier links. No story is attributed to a wire without item evidence. The organization selector follows direct edges only. Several pages of one publication count as a single evidence family.

## Series distribution and recurring schedules

A newspaper issue is the sampling unit for recurring grids. Record the issue date, page, digest and reviewed status independently of any broadcast. For each selected program record local grid start, daypart and printed label. No weekday expansion, implied end time or inferred transmission count. Check all dates in the frozen issue panel even if the schedule appears stable. Compare distribution references by series and reference year only. Count slots before joining sources. Several citations for a single distribution claim must never increase the number of observations. A common distributor does not demonstrate shared editorial decisions.
