# Research phase 1

## Reproduce the current build

Use branch autonomous-research-phase-1. From the checkout run the following commands with Python 3.12 or newer.

```sh
python -m unittest discover -s tests
python -m pipelines.build_database
```

Open index.html for the local registry. After editing the data, regenerate the static assets with `python -m pipelines.export_site` before rerunning tests. The current database is runs/atlas.sqlite. The archived v0.3 snapshot in data/alarm.sqlite has a smaller schema.

## Current evidence

- Broadcast archive. One NBC special, two NewsHour transcripts reviewed in part, three unlocated NewsHour dates and seven recurring daytime listings from Sanibel. See sample_coverage and the separate schedule_listing table. Verify the original NBC tape before upgrading the Rivera attribution from the contemporary review.
- Missing children. Compare the five uses of 50,000 in claim and provenance against the 13 estimates in benchmark. The HHS calculation cited by Senator Pell remains unlocated.
- Youth crime. Query forecast_review for Fox's conditional projections and outcome for the arrest-event comparison. See youth-crime.html for the 1976 to 2005 series. Person counts, arrests and gang activity are distinct measures.
- Newspaper audit. The January 1918 inventory reproduced from 135 cached responses. October yielded 105 represented scans across 26 dates. Run python -m pipelines.star_panel 10 to reproduce October from the local cache. Full newspaper coverage is unknown. See BLOCKERS.md for the failed date filter and research/ for issue controls.

## Next priorities

1. Check the historical scan inventory against dated issue manifests, including editions and page images. Audit the OCR matches against full-page scans before expanding the series. The filtered American Stories collector accepts multiple months, for example `python -m pipelines.star_panel 2 3 --export`. It resumes from runs/star-1918 and writes only metadata to research/. Inspect failures.jsonl after transient failures.
2. Pursue dated talk-show listings, starting with the Sanibel guide and its local outlets. Preserve unknown dates and distinguish repeat airings. Locate the NBC recording and verify the reported claim with a timestamp and speaker attribution.
3. Verify the Y2K sources and pair readiness measurements with documented disruptions and remedial actions. Record public opinion only where a poll provides question wording, dates and population.

The original directive and evaluation rubric are in the sibling codex-public-alarm-handoff folder. Use RESEARCH_LOG.md and DECISIONS.md for the source trail and assumptions.
