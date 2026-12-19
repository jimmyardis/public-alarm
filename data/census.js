const census = {
  "schema_version": 1,
  "census_source": [
    {
      "id": "aug",
      "title": "Broadcasting, CBS purchases WCIX",
      "url": "https://www.worldradiohistory.com/Archive-All-BC/Broadcasting-Magazine/BC-1988/BC-1988-08-15.pdf#page=65",
      "published": "1988-08-15",
      "retrieved": "2026-12-18",
      "locator": "Page 65, current Miami affiliations and sale agreement",
      "source_type": "trade",
      "rights": "Metadata and links only"
    },
    {
      "id": "dolphins88",
      "title": "Miami Dolphins Media Guide, 1988",
      "url": "https://library.sfo2.cdn.digitaloceanspaces.com/publications/football/yearbooks/FMIADMG-1988-miami-dolphins-media-guide.pdf#page=158",
      "published": "1988",
      "retrieved": "2026-12-19",
      "locator": "Covering the Dolphins, printed page 311, Television Stations, all eight entries.",
      "source_type": "listing",
      "rights": "Metadata and links only"
    },
    {
      "id": "fact88",
      "title": "Television Factbook, 1988 edition",
      "url": "https://www.worldradiohistory.com/Archive-TV-Digest/Factbook-80%27s/1988-TV-Factbook/TV-Factbook-1988-Index.pdf#page=33",
      "published": "1988",
      "retrieved": "2026-12-19",
      "locator": "Television Market Rankings, Miami row, rank 14. Household ranks use 1986-87 Arbitron data.",
      "source_type": "trade",
      "rights": "Metadata and links only"
    },
    {
      "id": "fcc",
      "title": "FCC broadcast station totals",
      "url": "https://docs.fcc.gov/public/attachments/DOC-301965A1.pdf",
      "published": "1991-01-07",
      "retrieved": "2026-12-18",
      "locator": "Page 1, radio and television totals as of December 31, 1990",
      "source_type": "regulator",
      "rights": "Metadata and links only"
    },
    {
      "id": "guide",
      "title": "Island Reporter, Sanibel",
      "url": "https://www.digifind-it.com/sanibel/DATA/newspapers/IslandReporter/1993/1993-07-02.pdf#page=37",
      "published": "1993-07-02",
      "retrieved": "2026-12-18",
      "locator": "Page 9C, morning and afternoon rows for the pilot talk shows",
      "source_type": "listing",
      "rights": "Metadata and links only"
    },
    {
      "id": "news",
      "title": "Library of Congress, Washington Daily News",
      "url": "https://www.loc.gov/item/sn82016181/",
      "published": null,
      "retrieved": "2026-12-18",
      "locator": "Dates and succeeding titles",
      "source_type": "catalog",
      "rights": "Metadata and links only"
    },
    {
      "id": "oct",
      "title": "Broadcasting, Miami affiliation agreements",
      "url": "https://www.worldradiohistory.com/Archive-All-BC/Broadcasting-Magazine/BC-1988/BC-1988-10-17.pdf#page=31",
      "published": "1988-10-17",
      "retrieved": "2026-12-18",
      "locator": "Page 31, WSVN signs with Fox and January plans",
      "source_type": "trade",
      "rights": "Metadata and links only"
    },
    {
      "id": "retro",
      "title": "1989 South Florida television affiliation switch",
      "url": "https://en.wikipedia.org/wiki/1989_South_Florida_television_affiliation_switch",
      "published": null,
      "retrieved": "2026-12-18",
      "locator": "Miami rows of the before and after table. Secondary lead.",
      "source_type": "retrospective",
      "rights": "Metadata and links only"
    },
    {
      "id": "star",
      "title": "Library of Congress, Evening Star",
      "url": "https://www.loc.gov/item/sn83045462/",
      "published": null,
      "retrieved": "2026-12-18",
      "locator": "Dates, notes and history of the 1972 merger",
      "source_type": "catalog",
      "rights": "Metadata and links only"
    }
  ],
  "census_place": [
    {
      "id": "dc",
      "name": "District of Columbia",
      "scale": "state",
      "parent_id": "us"
    },
    {
      "id": "fl",
      "name": "Florida",
      "scale": "state",
      "parent_id": "us"
    },
    {
      "id": "mia",
      "name": "Miami / Fort Lauderdale",
      "scale": "metro",
      "parent_id": "fl"
    },
    {
      "id": "san",
      "name": "Sanibel",
      "scale": "local",
      "parent_id": "fl"
    },
    {
      "id": "us",
      "name": "United States",
      "scale": "national",
      "parent_id": null
    },
    {
      "id": "wash",
      "name": "Washington, D.C.",
      "scale": "local",
      "parent_id": "dc"
    }
  ],
  "media_entity": [
    {
      "id": "abc-net",
      "label": "ABC",
      "kind": "network",
      "medium": "television",
      "source_id": "dolphins88"
    },
    {
      "id": "cbs",
      "label": "CBS",
      "kind": "network",
      "medium": "television",
      "source_id": "aug"
    },
    {
      "id": "daily",
      "label": "Washington Daily News",
      "kind": "outlet",
      "medium": "newspaper",
      "source_id": "news"
    },
    {
      "id": "fox",
      "label": "Fox",
      "kind": "network",
      "medium": "television",
      "source_id": "aug"
    },
    {
      "id": "ge",
      "label": "General Electric",
      "kind": "organization",
      "medium": null,
      "source_id": "oct"
    },
    {
      "id": "merged",
      "label": "Washington Star lineage after merger",
      "kind": "outlet",
      "medium": "newspaper",
      "source_id": "star"
    },
    {
      "id": "nbc",
      "label": "NBC",
      "kind": "network",
      "medium": "television",
      "source_id": "aug"
    },
    {
      "id": "star",
      "label": "Evening Star",
      "kind": "outlet",
      "medium": "newspaper",
      "source_id": "star"
    },
    {
      "id": "wbfs",
      "label": "WBFS-TV",
      "kind": "outlet",
      "medium": "television",
      "source_id": "fact88"
    },
    {
      "id": "wcix",
      "label": "WCIX",
      "kind": "outlet",
      "medium": "television",
      "source_id": "aug"
    },
    {
      "id": "wdzl",
      "label": "WDZL",
      "kind": "outlet",
      "medium": "television",
      "source_id": "fact88"
    },
    {
      "id": "whft",
      "label": "WHFT",
      "kind": "outlet",
      "medium": "television",
      "source_id": "fact88"
    },
    {
      "id": "wltv",
      "label": "WLTV",
      "kind": "outlet",
      "medium": "television",
      "source_id": "fact88"
    },
    {
      "id": "wplg",
      "label": "WPLG",
      "kind": "outlet",
      "medium": "television",
      "source_id": "fact88"
    },
    {
      "id": "wscv",
      "label": "WSCV",
      "kind": "outlet",
      "medium": "television",
      "source_id": "fact88"
    },
    {
      "id": "wsvn",
      "label": "WSVN",
      "kind": "outlet",
      "medium": "television",
      "source_id": "aug"
    },
    {
      "id": "wtvj",
      "label": "WTVJ",
      "kind": "outlet",
      "medium": "television",
      "source_id": "aug"
    }
  ],
  "media_identity": [
    {
      "id": "daily-lccn",
      "entity_id": "daily",
      "scheme": "LCCN",
      "identifier": "sn82016181",
      "first_year": 1921,
      "last_year": 1972,
      "source_id": "news"
    },
    {
      "id": "daily-title",
      "entity_id": "daily",
      "scheme": "title",
      "identifier": "Washington Daily News",
      "first_year": 1921,
      "last_year": 1972,
      "source_id": "news"
    },
    {
      "id": "fact88-wbfs",
      "entity_id": "wbfs",
      "scheme": "directory call sign",
      "identifier": "WBFS-TV",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88"
    },
    {
      "id": "fact88-wcix",
      "entity_id": "wcix",
      "scheme": "directory call sign",
      "identifier": "WCIX",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88"
    },
    {
      "id": "fact88-wdzl",
      "entity_id": "wdzl",
      "scheme": "directory call sign",
      "identifier": "WDZL",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88"
    },
    {
      "id": "fact88-whft",
      "entity_id": "whft",
      "scheme": "directory call sign",
      "identifier": "WHFT",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88"
    },
    {
      "id": "fact88-wltv",
      "entity_id": "wltv",
      "scheme": "directory call sign",
      "identifier": "WLTV",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88"
    },
    {
      "id": "fact88-wplg",
      "entity_id": "wplg",
      "scheme": "directory call sign",
      "identifier": "WPLG",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88"
    },
    {
      "id": "fact88-wscv",
      "entity_id": "wscv",
      "scheme": "directory call sign",
      "identifier": "WSCV",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88"
    },
    {
      "id": "fact88-wsvn",
      "entity_id": "wsvn",
      "scheme": "directory call sign",
      "identifier": "WSVN",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88"
    },
    {
      "id": "fact88-wtvj",
      "entity_id": "wtvj",
      "scheme": "directory call sign",
      "identifier": "WTVJ",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88"
    },
    {
      "id": "merged-lccn",
      "entity_id": "merged",
      "scheme": "LCCN",
      "identifier": "sn83045463",
      "first_year": 1972,
      "last_year": 1973,
      "source_id": "star"
    },
    {
      "id": "merged-title",
      "entity_id": "merged",
      "scheme": "title",
      "identifier": "The Evening Star and the Washington Daily News",
      "first_year": 1972,
      "last_year": 1973,
      "source_id": "news"
    },
    {
      "id": "star-lccn",
      "entity_id": "star",
      "scheme": "LCCN",
      "identifier": "sn83045462",
      "first_year": 1854,
      "last_year": 1972,
      "source_id": "star"
    },
    {
      "id": "star-title",
      "entity_id": "star",
      "scheme": "title",
      "identifier": "Evening Star",
      "first_year": 1854,
      "last_year": 1972,
      "source_id": "star"
    },
    {
      "id": "starnews-title",
      "entity_id": "merged",
      "scheme": "title",
      "identifier": "Washington Star-News",
      "first_year": 1973,
      "last_year": 1975,
      "source_id": "star"
    },
    {
      "id": "washstar-title",
      "entity_id": "merged",
      "scheme": "title",
      "identifier": "Washington Star",
      "first_year": 1975,
      "last_year": 1981,
      "source_id": "star"
    },
    {
      "id": "wcix-call-1988",
      "entity_id": "wcix",
      "scheme": "call sign",
      "identifier": "WCIX",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "aug"
    },
    {
      "id": "wcix-call-1989",
      "entity_id": "wcix",
      "scheme": "call sign",
      "identifier": "WCIX",
      "first_year": 1989,
      "last_year": 1989,
      "source_id": "retro"
    },
    {
      "id": "wsvn-call-1988",
      "entity_id": "wsvn",
      "scheme": "call sign",
      "identifier": "WSVN",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "aug"
    },
    {
      "id": "wsvn-call-1989",
      "entity_id": "wsvn",
      "scheme": "call sign",
      "identifier": "WSVN",
      "first_year": 1989,
      "last_year": 1989,
      "source_id": "retro"
    },
    {
      "id": "wtvj-call-1988",
      "entity_id": "wtvj",
      "scheme": "call sign",
      "identifier": "WTVJ",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "aug"
    },
    {
      "id": "wtvj-call-1989",
      "entity_id": "wtvj",
      "scheme": "call sign",
      "identifier": "WTVJ",
      "first_year": 1989,
      "last_year": 1989,
      "source_id": "retro"
    }
  ],
  "media_link": [
    {
      "id": "cix-88",
      "subject_id": "wcix",
      "relation": "affiliated_with",
      "object_id": "fox",
      "first_year": 1988,
      "last_year": 1988,
      "status": "documented",
      "source_id": "aug",
      "note": "Reported as an independent carrying Fox."
    },
    {
      "id": "cix-sale",
      "subject_id": "wcix",
      "relation": "owned_by",
      "object_id": "cbs",
      "first_year": 1988,
      "last_year": 1988,
      "status": "announced",
      "source_id": "aug",
      "note": "Purchase agreement. Closing date unverified."
    },
    {
      "id": "daily-merger",
      "subject_id": "daily",
      "relation": "merged_into",
      "object_id": "merged",
      "first_year": 1972,
      "last_year": 1972,
      "status": "documented",
      "source_id": "news",
      "note": "Both predecessor records point to the same successor."
    },
    {
      "id": "nbc-parent",
      "subject_id": "nbc",
      "relation": "owned_by",
      "object_id": "ge",
      "first_year": 1988,
      "last_year": 1988,
      "status": "documented",
      "source_id": "oct",
      "note": "NBC parent identified in trade reporting."
    },
    {
      "id": "star-merger",
      "subject_id": "star",
      "relation": "merged_into",
      "object_id": "merged",
      "first_year": 1972,
      "last_year": 1972,
      "status": "documented",
      "source_id": "star",
      "note": "Merger recorded in the title history."
    },
    {
      "id": "svn-88",
      "subject_id": "wsvn",
      "relation": "affiliated_with",
      "object_id": "nbc",
      "first_year": 1988,
      "last_year": 1988,
      "status": "documented",
      "source_id": "aug",
      "note": "August observation before the switch."
    },
    {
      "id": "tvj-88",
      "subject_id": "wtvj",
      "relation": "affiliated_with",
      "object_id": "cbs",
      "first_year": 1988,
      "last_year": 1988,
      "status": "documented",
      "source_id": "aug",
      "note": "August observation before the switch."
    },
    {
      "id": "tvj-owner",
      "subject_id": "wtvj",
      "relation": "owned_by",
      "object_id": "nbc",
      "first_year": 1988,
      "last_year": 1988,
      "status": "documented",
      "source_id": "aug",
      "note": "Completed purchase reported. Licensee unverified."
    },
    {
      "id": "wcix-later",
      "subject_id": "wcix",
      "relation": "affiliated_with",
      "object_id": "cbs",
      "first_year": 1989,
      "last_year": 1989,
      "status": "provisional",
      "source_id": "retro",
      "note": "Retrospective account. Seek a post-switch record."
    },
    {
      "id": "wcix-plan",
      "subject_id": "wcix",
      "relation": "affiliated_with",
      "object_id": "cbs",
      "first_year": 1989,
      "last_year": 1989,
      "status": "announced",
      "source_id": "oct",
      "note": "Prospective agreement reported in October 1988."
    },
    {
      "id": "wplg-88",
      "subject_id": "wplg",
      "relation": "affiliated_with",
      "object_id": "abc-net",
      "first_year": 1988,
      "last_year": 1988,
      "status": "documented",
      "source_id": "dolphins88",
      "note": "Listed as ABC on channel 10."
    },
    {
      "id": "wsvn-later",
      "subject_id": "wsvn",
      "relation": "affiliated_with",
      "object_id": "fox",
      "first_year": 1989,
      "last_year": 1989,
      "status": "provisional",
      "source_id": "retro",
      "note": "Retrospective account. Seek a post-switch record."
    },
    {
      "id": "wsvn-plan",
      "subject_id": "wsvn",
      "relation": "affiliated_with",
      "object_id": "fox",
      "first_year": 1989,
      "last_year": 1989,
      "status": "announced",
      "source_id": "oct",
      "note": "Prospective agreement reported in October 1988."
    },
    {
      "id": "wtvj-later",
      "subject_id": "wtvj",
      "relation": "affiliated_with",
      "object_id": "nbc",
      "first_year": 1989,
      "last_year": 1989,
      "status": "provisional",
      "source_id": "retro",
      "note": "Retrospective account. Seek a post-switch record."
    },
    {
      "id": "wtvj-plan",
      "subject_id": "wtvj",
      "relation": "affiliated_with",
      "object_id": "nbc",
      "first_year": 1989,
      "last_year": 1989,
      "status": "announced",
      "source_id": "oct",
      "note": "Prospective agreement reported in October 1988."
    }
  ],
  "media_presence": [
    {
      "outlet_id": "daily",
      "place_id": "wash",
      "role": "published_in",
      "first_year": 1921,
      "last_year": 1972,
      "source_id": "news",
      "status": "documented"
    },
    {
      "outlet_id": "merged",
      "place_id": "wash",
      "role": "published_in",
      "first_year": 1972,
      "last_year": 1981,
      "source_id": "star",
      "status": "documented"
    },
    {
      "outlet_id": "star",
      "place_id": "wash",
      "role": "published_in",
      "first_year": 1854,
      "last_year": 1972,
      "source_id": "star",
      "status": "documented"
    },
    {
      "outlet_id": "wbfs",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88",
      "status": "documented"
    },
    {
      "outlet_id": "wcix",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "aug",
      "status": "documented"
    },
    {
      "outlet_id": "wcix",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1989,
      "last_year": 1989,
      "source_id": "retro",
      "status": "provisional"
    },
    {
      "outlet_id": "wdzl",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88",
      "status": "documented"
    },
    {
      "outlet_id": "whft",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88",
      "status": "documented"
    },
    {
      "outlet_id": "wltv",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88",
      "status": "documented"
    },
    {
      "outlet_id": "wplg",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88",
      "status": "documented"
    },
    {
      "outlet_id": "wscv",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "fact88",
      "status": "documented"
    },
    {
      "outlet_id": "wsvn",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "aug",
      "status": "documented"
    },
    {
      "outlet_id": "wsvn",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1989,
      "last_year": 1989,
      "source_id": "retro",
      "status": "provisional"
    },
    {
      "outlet_id": "wtvj",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1988,
      "last_year": 1988,
      "source_id": "aug",
      "status": "documented"
    },
    {
      "outlet_id": "wtvj",
      "place_id": "mia",
      "role": "serves",
      "first_year": 1989,
      "last_year": 1989,
      "source_id": "retro",
      "status": "provisional"
    }
  ],
  "census_coverage": [
    {
      "id": "dc72",
      "label": "Washington newspaper merger",
      "place_id": "wash",
      "snapshot": "1972-07-12",
      "medium": "newspaper",
      "unit": "title",
      "design": "purposive",
      "expected": 2,
      "scope": "Two predecessor titles in the merger. Date anchors the final Evening Star issue.",
      "source_id": "star",
      "listed": 2,
      "matched": 2,
      "distinct_entities": 2,
      "resolution_share": 1.0
    },
    {
      "id": "fl-team88",
      "label": "Dolphins television contacts",
      "place_id": "fl",
      "snapshot": "1988",
      "medium": "television",
      "unit": "channel_label",
      "design": "roster",
      "expected": 8,
      "scope": "All eight television entries in the team guide. Includes two Palm Beach contacts outside the Miami comparison. Other Florida stations are outside the guide.",
      "source_id": "dolphins88",
      "listed": 8,
      "matched": 6,
      "distinct_entities": 6,
      "resolution_share": 0.75
    },
    {
      "id": "mia-fact88",
      "label": "Miami commercial TV directory",
      "place_id": "mia",
      "snapshot": "1988",
      "medium": "television",
      "unit": "outlet",
      "design": "roster",
      "expected": 9,
      "scope": "All nine commercial stations in the Miami row of the 1988 edition. The directory gives no exact observation day here. Public TV is outside this list.",
      "source_id": "fact88",
      "listed": 9,
      "matched": 9,
      "distinct_entities": 9,
      "resolution_share": 1.0
    },
    {
      "id": "mia88",
      "label": "Miami affiliation study",
      "place_id": "mia",
      "snapshot": "1988-08-15",
      "medium": "television",
      "unit": "outlet",
      "design": "purposive",
      "expected": 3,
      "scope": "Three stations selected for the CBS, NBC and Fox realignment. Other local stations fall outside this panel.",
      "source_id": "aug",
      "listed": 3,
      "matched": 3,
      "distinct_entities": 3,
      "resolution_share": 1.0
    },
    {
      "id": "san93",
      "label": "Sanibel guide crosswalk",
      "place_id": "san",
      "snapshot": "1993-07-02",
      "medium": "television",
      "unit": "channel_label",
      "design": "purposive",
      "expected": 4,
      "scope": "Distinct labels for the six pilot talk shows in the daytime grid. Seven listings share four labels.",
      "source_id": "guide",
      "listed": 4,
      "matched": 0,
      "distinct_entities": 0,
      "resolution_share": 0.0
    },
    {
      "id": "us-radio90",
      "label": "AM, FM and educational FM",
      "place_id": "us",
      "snapshot": "1990-12-31",
      "medium": "radio",
      "unit": "license",
      "design": "aggregate",
      "expected": 10819,
      "scope": "Licensed AM, FM and educational FM stations. Translators and boosters excluded.",
      "source_id": "fcc",
      "listed": 0,
      "matched": 0,
      "distinct_entities": 0,
      "resolution_share": null
    },
    {
      "id": "us-tv90",
      "label": "Commercial and educational television",
      "place_id": "us",
      "snapshot": "1990-12-31",
      "medium": "television",
      "unit": "license",
      "design": "aggregate",
      "expected": 1470,
      "scope": "UHF and VHF commercial and educational stations. The FCC separately counts low-power television, translators and boosters.",
      "source_id": "fcc",
      "listed": 0,
      "matched": 0,
      "distinct_entities": 0,
      "resolution_share": null
    }
  ],
  "census_member": [
    {
      "frame_id": "dc72",
      "entry_key": "sn82016181",
      "entity_id": "daily",
      "resolution": "matched",
      "source_id": "news"
    },
    {
      "frame_id": "dc72",
      "entry_key": "sn83045462",
      "entity_id": "star",
      "resolution": "matched",
      "source_id": "star"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WCIX-TV",
      "entity_id": "wcix",
      "resolution": "matched",
      "source_id": "dolphins88"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WLTV-TV",
      "entity_id": "wltv",
      "resolution": "matched",
      "source_id": "dolphins88"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WPEC-TV",
      "entity_id": null,
      "resolution": "unresolved",
      "source_id": "dolphins88"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WPLG-TV",
      "entity_id": "wplg",
      "resolution": "matched",
      "source_id": "dolphins88"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WPTV-TV",
      "entity_id": null,
      "resolution": "unresolved",
      "source_id": "dolphins88"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WSCV-TV",
      "entity_id": "wscv",
      "resolution": "matched",
      "source_id": "dolphins88"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WSVN-TV",
      "entity_id": "wsvn",
      "resolution": "matched",
      "source_id": "dolphins88"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WTVJ-TV",
      "entity_id": "wtvj",
      "resolution": "matched",
      "source_id": "dolphins88"
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WBFS-TV",
      "entity_id": "wbfs",
      "resolution": "matched",
      "source_id": "fact88"
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WCIX",
      "entity_id": "wcix",
      "resolution": "matched",
      "source_id": "fact88"
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WDZL",
      "entity_id": "wdzl",
      "resolution": "matched",
      "source_id": "fact88"
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WHFT",
      "entity_id": "whft",
      "resolution": "matched",
      "source_id": "fact88"
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WLTV",
      "entity_id": "wltv",
      "resolution": "matched",
      "source_id": "fact88"
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WPLG",
      "entity_id": "wplg",
      "resolution": "matched",
      "source_id": "fact88"
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WSCV",
      "entity_id": "wscv",
      "resolution": "matched",
      "source_id": "fact88"
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WSVN",
      "entity_id": "wsvn",
      "resolution": "matched",
      "source_id": "fact88"
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WTVJ",
      "entity_id": "wtvj",
      "resolution": "matched",
      "source_id": "fact88"
    },
    {
      "frame_id": "mia88",
      "entry_key": "WCIX",
      "entity_id": "wcix",
      "resolution": "matched",
      "source_id": "aug"
    },
    {
      "frame_id": "mia88",
      "entry_key": "WSVN",
      "entity_id": "wsvn",
      "resolution": "matched",
      "source_id": "aug"
    },
    {
      "frame_id": "mia88",
      "entry_key": "WTVJ",
      "entity_id": "wtvj",
      "resolution": "matched",
      "source_id": "aug"
    },
    {
      "frame_id": "san93",
      "entry_key": "2 NBC",
      "entity_id": null,
      "resolution": "unresolved",
      "source_id": "guide"
    },
    {
      "frame_id": "san93",
      "entry_key": "5 CBS",
      "entity_id": null,
      "resolution": "unresolved",
      "source_id": "guide"
    },
    {
      "frame_id": "san93",
      "entry_key": "7 ABC",
      "entity_id": null,
      "resolution": "unresolved",
      "source_id": "guide"
    },
    {
      "frame_id": "san93",
      "entry_key": "9 WGN",
      "entity_id": null,
      "resolution": "unresolved",
      "source_id": "guide"
    }
  ],
  "census_audit": [
    {
      "frame_id": "dc72",
      "entry_key": "sn83045462",
      "stage": "access",
      "finding": "partial",
      "source_id": "star",
      "note": "Catalog documents digital access to selected issues."
    },
    {
      "frame_id": "dc72",
      "entry_key": "sn83045462",
      "stage": "survival",
      "finding": "partial",
      "source_id": "star",
      "note": "Digitized issues survive. Completeness of the run remains unknown."
    }
  ],
  "census_stages": [
    {
      "frame_id": "dc72",
      "stage": "access",
      "complete": 0,
      "partial": 1,
      "negative": 0,
      "unknown": 1
    },
    {
      "frame_id": "dc72",
      "stage": "acquisition",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 2
    },
    {
      "frame_id": "dc72",
      "stage": "review",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 2
    },
    {
      "frame_id": "dc72",
      "stage": "survival",
      "complete": 0,
      "partial": 1,
      "negative": 0,
      "unknown": 1
    },
    {
      "frame_id": "fl-team88",
      "stage": "access",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 8
    },
    {
      "frame_id": "fl-team88",
      "stage": "acquisition",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 8
    },
    {
      "frame_id": "fl-team88",
      "stage": "review",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 8
    },
    {
      "frame_id": "fl-team88",
      "stage": "survival",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 8
    },
    {
      "frame_id": "mia-fact88",
      "stage": "access",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 9
    },
    {
      "frame_id": "mia-fact88",
      "stage": "acquisition",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 9
    },
    {
      "frame_id": "mia-fact88",
      "stage": "review",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 9
    },
    {
      "frame_id": "mia-fact88",
      "stage": "survival",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 9
    },
    {
      "frame_id": "mia88",
      "stage": "access",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 3
    },
    {
      "frame_id": "mia88",
      "stage": "acquisition",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 3
    },
    {
      "frame_id": "mia88",
      "stage": "review",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 3
    },
    {
      "frame_id": "mia88",
      "stage": "survival",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 3
    },
    {
      "frame_id": "san93",
      "stage": "access",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 4
    },
    {
      "frame_id": "san93",
      "stage": "acquisition",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 4
    },
    {
      "frame_id": "san93",
      "stage": "review",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 4
    },
    {
      "frame_id": "san93",
      "stage": "survival",
      "complete": 0,
      "partial": 0,
      "negative": 0,
      "unknown": 4
    }
  ],
  "station_listing": [
    {
      "frame_id": "fl-team88",
      "entry_key": "WCIX-TV",
      "channel": 6,
      "description": "Independent"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WLTV-TV",
      "channel": 23,
      "description": "Spanish"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WPEC-TV",
      "channel": 12,
      "description": "ABC, West Palm Beach"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WPLG-TV",
      "channel": 10,
      "description": "ABC"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WPTV-TV",
      "channel": 5,
      "description": "NBC, Palm Beach"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WSCV-TV",
      "channel": 51,
      "description": "Spanish"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WSVN-TV",
      "channel": 7,
      "description": "NBC"
    },
    {
      "frame_id": "fl-team88",
      "entry_key": "WTVJ-TV",
      "channel": 4,
      "description": "CBS"
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WBFS-TV",
      "channel": 33,
      "description": null
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WCIX",
      "channel": 6,
      "description": null
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WDZL",
      "channel": 39,
      "description": null
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WHFT",
      "channel": 45,
      "description": null
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WLTV",
      "channel": 23,
      "description": null
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WPLG",
      "channel": 10,
      "description": null
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WSCV",
      "channel": 51,
      "description": null
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WSVN",
      "channel": 7,
      "description": null
    },
    {
      "frame_id": "mia-fact88",
      "entry_key": "WTVJ",
      "channel": 4,
      "description": null
    }
  ],
  "roster_comparison": [
    {
      "id": "miami-1988",
      "primary_frame": "mia-fact88",
      "comparison_frame": "fl-team88",
      "interpretation": "The team guide covers sports contacts and includes Palm Beach stations. Differences reflect list scope and may also reflect omissions. The sources have different publishers, but shared upstream material remains possible."
    }
  ],
  "station_crosswalk": [
    {
      "id": "miami-1988",
      "primary_entry": null,
      "primary_channel": null,
      "comparison_entry": "WPTV-TV",
      "comparison_channel": 5,
      "primary_id": null,
      "comparison_id": null,
      "result": "comparison only"
    },
    {
      "id": "miami-1988",
      "primary_entry": null,
      "primary_channel": null,
      "comparison_entry": "WPEC-TV",
      "comparison_channel": 12,
      "primary_id": null,
      "comparison_id": null,
      "result": "comparison only"
    },
    {
      "id": "miami-1988",
      "primary_entry": "WBFS-TV",
      "primary_channel": 33,
      "comparison_entry": null,
      "comparison_channel": null,
      "primary_id": "wbfs",
      "comparison_id": null,
      "result": "primary only"
    },
    {
      "id": "miami-1988",
      "primary_entry": "WCIX",
      "primary_channel": 6,
      "comparison_entry": "WCIX-TV",
      "comparison_channel": 6,
      "primary_id": "wcix",
      "comparison_id": "wcix",
      "result": "agreement"
    },
    {
      "id": "miami-1988",
      "primary_entry": "WDZL",
      "primary_channel": 39,
      "comparison_entry": null,
      "comparison_channel": null,
      "primary_id": "wdzl",
      "comparison_id": null,
      "result": "primary only"
    },
    {
      "id": "miami-1988",
      "primary_entry": "WHFT",
      "primary_channel": 45,
      "comparison_entry": null,
      "comparison_channel": null,
      "primary_id": "whft",
      "comparison_id": null,
      "result": "primary only"
    },
    {
      "id": "miami-1988",
      "primary_entry": "WLTV",
      "primary_channel": 23,
      "comparison_entry": "WLTV-TV",
      "comparison_channel": 23,
      "primary_id": "wltv",
      "comparison_id": "wltv",
      "result": "agreement"
    },
    {
      "id": "miami-1988",
      "primary_entry": "WPLG",
      "primary_channel": 10,
      "comparison_entry": "WPLG-TV",
      "comparison_channel": 10,
      "primary_id": "wplg",
      "comparison_id": "wplg",
      "result": "agreement"
    },
    {
      "id": "miami-1988",
      "primary_entry": "WSCV",
      "primary_channel": 51,
      "comparison_entry": "WSCV-TV",
      "comparison_channel": 51,
      "primary_id": "wscv",
      "comparison_id": "wscv",
      "result": "agreement"
    },
    {
      "id": "miami-1988",
      "primary_entry": "WSVN",
      "primary_channel": 7,
      "comparison_entry": "WSVN-TV",
      "comparison_channel": 7,
      "primary_id": "wsvn",
      "comparison_id": "wsvn",
      "result": "agreement"
    },
    {
      "id": "miami-1988",
      "primary_entry": "WTVJ",
      "primary_channel": 4,
      "comparison_entry": "WTVJ-TV",
      "comparison_channel": 4,
      "primary_id": "wtvj",
      "comparison_id": "wtvj",
      "result": "agreement"
    }
  ]
};
