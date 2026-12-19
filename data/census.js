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
      "id": "wcix",
      "label": "WCIX",
      "kind": "outlet",
      "medium": "television",
      "source_id": "aug"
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
  ]
};
