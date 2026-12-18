# Handoff
Use autonomous-research-phase-1. Read STATUS.md, BLOCKERS.md and ROADMAP.md. Run python -m unittest discover -s tests and python -m pipelines.build_database from the checkout. Open index.html for the year filter and the linked broadcast record. Begin with the single-month validation in ROADMAP.md. Check RESEARCH_LOG.md before resolving another lead.

Run python -m pipelines.monthly_loc --year 1918 --month 1 --term influenza --lccn sn83045462 --output runs/pilot to reproduce the cached rejection. Reconcile the remaining January issues and editions against the nine dated checks in research/evening-star-1918-01-issue-checks.csv. Retrieve the applicable Chronicling America bulk OCR batch if the search API remains unavailable. Audit keyword hits against page scans. Use local listings when reconstructing NBC affiliate schedules.

The American Stories pilot is complete. Run python -m pipelines.american_stories_pilot to rebuild the scan CSV from cached or remote article records. Open newspaper-audit.html. Retrieve the original January 18 image 18 for visual review, reconcile the January 1 gap and check remaining editions, then compare full-page OCR to the article extraction.

December 18. The first local daytime grid is in schedule_grid and schedule_listing. Cross-check printed page 9C against the scan, then seek date-specific listings from the same market. Keep the grid separate from broadcast and sampling_frame counts.

For the NewsHour pilot, check missing dates against other catalog indexes. Inspect data/newshour.sql and sample_coverage. Verify the October 11 full transcript if accessible. A separate high-priority task is testing the NBC special claims against contemporary and later investigative sources.

NBC case. The episode ledger now includes the conditional claim reported by Tom Shales. Verify speaker, context and timing against the recording before adding a broadcast_claim. Query claim joined to evidence using claim.id = evidence.claim_id to inspect the two later assessments.

After source edits run python -m pipelines.export_site before the tests and database rebuild. Inspect missing-children.html for the first benchmark table. Trace the 1985 column's reported figures to their earliest attributable sources and look for comparable study definitions before testing changes over time.

The June 1981 Pell statement is the earliest use of 50,000 found in this pass. Treat the Monitor attributions as indexed excerpts. Seek the HHS calculation or Paul Simon committee files. The comparison links in provenance do not establish copying.

For youth crime, inspect SELECT * FROM forecast_review and the four-offense arrest rows in outcome. Next look for a contemporaneous local treatment of the forecasts, an independent youth victimization benchmark and dated state policy changes. Do not label the homicide data as gang offenses.
