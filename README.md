# Atlas of Public Alarm

An empirical history of collective attention, fear, controversy and outrage. Study claims, provenance, evidence, attention and outcomes separately. Candidate episodes are not verified findings.

## Flagship program: 1980–present
Compare syndicated daytime talk shows, network news, cable news and social platforms. Start with Satanic ritual abuse allegations, gangs and youth crime, crack cocaine, missing children, AIDS, video games and Y2K. Distinguish real harm, unsupported claims and successful mitigation.

See research/television.md for the initial research design.

## Explore locally

Open index.html directly to search the candidate registry by topic, title or year of overlap. The Broadcast archive link opens the sourced October 1988 record.

Run `python -m pipelines.build_database` from the repository root to create runs/atlas.sqlite. The build joins the historical registry and television schema in one database. The original data/alarm.sqlite is the archived release snapshot. Run `python -m unittest discover -s tests` for offline validation.

## Updating the offline site

Edit data/episodes.csv and the applicable source records. Run `python -m pipelines.export_site` to rebuild data/episodes.json and data/atlas.js from a temporary SQLite build. Keep data/atlas.js beside the HTML files in its data directory when copying the offline site. Run `python -m unittest discover -s tests` to check the committed exports against those inputs.

Open missing-children.html for the NISMART-2 estimates. In the benchmark table a lower_qualifier of below means the displayed lower bound is less than lower_95. Avoid aggregating overlapping categories.

## Historical media census

Open [the census](census.html) and [counting protocol](research/census.md). Run `python -m pipelines.census` to emit standalone JSON on stdout. The census also builds into runs/atlas.sqlite and the offline site. Use `python -m pipelines.export_site` after edits. The initial frames are a pilot. National roster completeness is unknown.
