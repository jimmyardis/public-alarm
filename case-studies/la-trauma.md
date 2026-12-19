# Which deaths made the news?

[Explore the comparison](../la-trauma.html) · apa-0080 · Los Angeles County

## Evidence and chronology

McArthur, Magaña, Peek-Asa and Kraus, [Western Journal of Medicine, December 2001](https://pmc.ncbi.nlm.nih.gov/articles/PMC1275967/), Methods, Results and Table 1. [PubMed record](https://pubmed.ncbi.nlm.nih.gov/11733426/). DOI 10.1136/ewjm.175.6.380. One study, two locators. Accessed 2026-12-19 through indexed article text, including all 11 Table 1 death counts and portrayal percentages. The direct PMC page challenged the browser. A second transcription from a visual copy remains desirable. No archive tapes, individual mortality data or full text redistributed.

The comparison pools November 1996, March 1997 and May 1997. The registry's year span locates the case. No other months are observed. A bilingual researcher coded 1,134 broadcasts on 63 sampled weekdays. Nine channels included seven English and two Spanish outlets. The study reports a second review of 5% of stories. This does not constitute Atlas reviewer agreement. The channel identities and underlying broadcast dates remain unresolved here. These aggregates never add individual broadcasts to the Atlas.

## Why this match

The Atlas selects the two largest accidental categories by recorded deaths in Table 1, after seeing results. This exploratory rule avoids selecting a dramatic one-death comparison. It matches location, time, fatal severity, unintentional mechanism class, media panel and mortality coding system. Public visibility, investigative delay, privacy, event clustering and police involvement can differ. Deaths from nontraffic motor vehicle events were excluded by the study. The poisoning definition spans ICD-9-CM E850–E869. Do not equate it with a specific drug.

For each cause, use the published percentage of people depicted as dead relative to recorded deaths. No individual linkage is assumed. The researchers deduplicated reports and used the nearest report with duration as a tiebreaker. Within the same frame, subtract the comparator's percentage from the focal percentage. This gives 3.9 − 63.9 = −60.0 percentage points for poisoning versus traffic. Against falls it gives −8.6. Use the printed percentages directly. The study's labeled odds ratios are outside this calculation. Avoid generalizing from tiny cells or reconstructing overall percentages from an incomplete list of causes.

A check on rounding finds the integer counts compatible with the published percentages assuming half-up rounding to a tenth. For these two groups, 5 of 129 and 138 of 216 are compatible. Those numerator counts are inferred. The ratio of proportions uses rounded shares and remains unknown for a zero comparator. The arithmetic check cannot confirm the coding.

## Reproduction and limits

Run `python -m pipelines.build_database` then query runs/atlas.sqlite.

```sql
SELECT * FROM portrayal_bounds WHERE frame_id='la-tv-9697' ORDER BY deaths DESC;
SELECT * FROM portrayal_pairs WHERE frame_id='la-tv-9697' AND focal='E850-E869';
```

The paper supplies evidence of relative visibility. It cannot resolve appropriate editorial attention, public knowledge, institutional outcomes or causality. A replication should freeze comparison rules first, seek a time-stratified panel and explicitly track delayed identification, cause revisions, story repeats and person linkage. Until then, institutional response and attention trajectories remain unknown.
