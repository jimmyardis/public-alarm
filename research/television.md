# From Donahue to the algorithm: 1980–present

## Candidate program panel
Donahue, Geraldo, Oprah, Sally Jessy Raphael, Ricki Lake, Jerry Springer, 20/20, 60 Minutes, Inside Edition, A Current Affair, CNN, Fox News, MSNBC. Verify broadcast dates and archive coverage before sampling.

## Sources
- https://tvnews.library.vanderbilt.edu/ — network news abstracts since 1968; selected cable coverage from the 1990s onward. Video access restricted.
- https://archive.org/details/tv — modern TV news, from 2009; captions and coverage vary.
- https://www.paleycenter.org/ — candidate talk-show holdings; verify titles and access.
- https://www.worldradiohistory.com/ — candidate trade press and schedules.

## Sampling
Begin with 1985–1999. Construct a fixed program panel and sample constructed weeks per year, supplemented by event windows. Record missing episodes, distinguish reruns, and never interpret missing recordings as zero coverage. Use TV listings to estimate denominators; surviving viral clips are discovery leads only.

## Candidate topics
Satanic ritual abuse allegations; daycare abuse allegations; youth gangs; crack cocaine; missing children; Halloween candy tampering; AIDS; heavy metal; subliminal messages; violent video games; superpredator predictions; recovered memories; stranger danger; school violence; Y2K; tabloid celebrity scandals; later terrorism, pandemic controversies, online challenges and AI fears. These are research candidates, not judgments about legitimacy.

## Unit of analysis
Broadcast segment: program, original air date and precision, archive identifier, duration, topic, guest roles, claim text, attribution, evidence offered, counterclaims, emotional framing, transcript availability, rights and provenance. Separate host assertion from guest assertion. Preserve unknowns.

## Measures
Topic share by sampled airtime; claim repetition and independently documented origins; evidence density; correction coverage; attention lag relative to independent indicators; recurrence across media formats. Compare like denominators and report coverage gaps. Do not infer audience fear from airtime alone; triangulate with polls.

## First case
Satanic ritual abuse allegations: compare talk-show framing, network coverage, contemporaneous investigations and later findings. Separate specific documented abuse from unsupported claims of organized networks. Do not republish identifying allegations against private persons.

## Retrospective archive collection

The Oprah Winfrey Show podcast selection has two dates per item. Use the date prefixed by From for discovery only and the RSS pubDate for release chronology. Verify any proposed air date against an explicit broadcast record. A clip, audio adaptation or retrospective cannot establish original duration, scene order or a complete transcript. Search the publisher collection at https://shows.acast.com/the-oprah-winfrey-show-the-podcast and inspect source-level identifiers in data/oprah_snapshot.json. Use guid to join editorial labels. A mirrored description is the same evidence family. Avoid topic rates from this curated set.

## Indexed NewsHour date reconciliation

The 44 web queries are a discovery convenience sample. One October query per year for 1985-1999 was supplemented with January, April and July for 1985-1991 and all remaining months of 1988. Dates outside query months remain eligible because the search term is not a date filter. The results do not define a sampling denominator. January 4 and 5 had already surfaced in exploration. The default view includes only accepted series records, with the preexisting October pilot tracked separately.

Keep indexed records headed The MacNeil/Lehrer NewsHour with NewsHour Productions attribution and an AAPB 507 catalog ID. Normalize the slash, hyphen and underscore immediately after cpb-aacip to a single slash. Extract ISO dates from the Date field or dated Chicago citation and collect all contributor identifiers labeled NH Air Date. Preserve query result positions and any NH Show Code without assuming absence if not returned. Group by archive ID before applying the admission rule in pipelines/newshour_index.py. The source fields in data/newshour_index.json are frozen for reproducibility. Search positions are within returned blocks. No transcript text is redistributed. AAPB metadata caveats are at https://americanarchive.org/about-the-american-archive/metadata-transcripts.

The separate OAI-MODS collector uses the public reading-room inventory only. Run python -m pipelines.aapb --pages 3 for a bounded probe. Existing pages are verified and reused. The collector stops on authentication, rate limits, repeated pages or token loops. Its local checksums validate the retained metadata, with a separate hash of the original HTTP response. Harvested titles and dates are candidates for reconciliation, not proof of an air date.

## Constructed weeks and calendar coverage

For each year 1985 through 1999, each calendar quarter and each weekday Monday to Friday, list every matching date including holidays. For ISO date YYYY-MM-DD, rank the UTF-8 string atlas-newshour-week-v1|YYYY-MM-DD by its SHA-256 hexadecimal digest and select the minimum within that group. Preserve the eligible date count with the target. This gives 20 dates per year and 300 total. The draw uses no availability data. This is a deterministic audit after exploratory search. It does not measure a frequency or constitute a prospective preregistration.

In nh_target_evidence a target is located when at least one confirmed program edition has that air date. Excerpt review comes from explicit sample_target rows. Independently count MODS dateCreated candidates and holds on the catalog date. Only the matching archive identifier links a candidate to the broadcast source. Treat all matches within this repository as one archive family. Sparse and unequal discovery across time precludes attention comparisons.

The metadata prefix is defined by a page count in retrieval order, never as a complete inventory. Require the NewsHour Productions institution and either The MacNeil/Lehrer NewsHour or The NewsHour with Jim Lehrer as title or host series. Keep 1985-1999 records and preserve separate specials. Reject inconsistent archive URL and ID, ambiguous date fields, and conflicting repeated versions. Source URLs and response hashes are retained alongside the normalized records. A live feed may change order. Reproducing the dates does not require replaying the network requests.
