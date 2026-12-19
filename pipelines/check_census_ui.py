"""Optional browser smoke test. Run python -m pipelines.check_census_ui with Playwright and Edge."""
import json
import sqlite3
from contextlib import closing

from playwright.sync_api import sync_playwright

from pipelines import census


def check(browser, db, width):
    page = browser.new_page(viewport={"width": width, "height": 900})
    errors = []
    page.on("pageerror", lambda exc: errors.append(str(exc)))
    page.set_default_timeout(5000)
    page.goto((census.ROOT / "index.html").as_uri())
    page.get_by_text("Historical media census").click()

    page.wait_for_url("**/census.html")
    page.locator("#network-counts tr").first.wait_for(state="attached")

    def compare_directory(year, medium="", documented=False):
        expected = db.execute("""
            SELECT count(DISTINCT outlet_id) FROM media_presence p JOIN media_entity e ON e.id=p.outlet_id
            WHERE ? BETWEEN first_year AND last_year AND (?='' OR medium=?)
                  AND (NOT ? OR status='documented')
        """, (year, medium, medium, documented)).fetchone()[0]
        assert page.locator("#directory article").count() == expected, (year, medium, expected, page.locator("#status").inner_text())
        assert page.evaluate("document.documentElement.scrollWidth") <= width

    compare_directory(1988)
    page.locator("#show-ap").click()
    assert page.locator("#directory article").count() == 2
    assert {"WNWS", "WFTL"} == set(page.locator("#directory h3").all_text_contents())
    page.select_option("#connected", "cox")
    assert "WIOD" in page.locator("#directory").inner_text()
    page.select_option("#quality", "documented")
    assert "license held by" not in page.locator("#directory").inner_text()
    assert page.locator("#directory h3").all_text_contents() == ["WIOD"]
    audit = page.locator("#license-panels details").filter(has_text="Miami AM directory")
    audit.locator("summary").click()
    assert audit.locator("tbody tr").count() == 16
    assert "P07800" in audit.inner_text()
    assert page.evaluate("document.documentElement.scrollWidth") <= width
    total = db.execute("SELECT count(*) FROM station_crosswalk").fetchone()[0]
    assert page.locator("#comparisons tbody tr").count() == total
    page.locator('button[data-year="1972"]').click()
    compare_directory(1972)
    page.locator('button[data-year="1989"]').click()
    page.select_option("#quality", "documented")
    compare_directory(1989, documented=True)
    page.select_option("#medium", "radio")
    compare_directory(1989, "radio", True)
    assert "1140 kHz AM" in page.locator("#directory").inner_text()
    assert page.locator("#frames").get_by_text("This title ceased", exact=False).count() == 2
    conflict = page.locator("#comparisons details").filter(has_text="WVCG (1060)").filter(
        has_text="WVCG (1080)")
    conflict.locator("summary").click()
    assert "frequency conflict" in conflict.inner_text()
    assert page.evaluate("document.documentElement.scrollWidth") <= width
    network = page.locator("#network-table tbody")
    assert network.locator("tr").count() == 14
    page.locator("#try-wswn").click()
    assert network.locator("tr").count() == 4
    assert "WSWN 900 AM" in network.inner_text() and "WSWN 93.5 FM" in network.inner_text()
    page.select_option("#group-network", "signal")
    assert network.locator("tr").count() == 2
    page.locator("#network-reset").click()
    assert network.locator("tr").count() == 76
    page.fill("#network-query", "West Palm Beach")
    pages = network.locator("a").filter(has_text="p. ")
    assert pages.count() == 4
    assert pages.last.get_attribute("href").endswith("#page=169")
    page.fill("#network-query", "Arcadia")
    assert "Disputed label" in network.inner_text() and "Matched / La Belle" in network.inner_text()
    page.fill("#network-query", "Moore Haven")
    assert "Matched / WSWN AM" in network.inner_text() and "Matched / Belle Glade 93.5 FM" in network.inner_text()
    assert page.evaluate("document.documentElement.scrollWidth") <= width
    with page.expect_download() as event:
        page.locator("#download").click()
    assert json.loads(event.value.path().read_bytes()) == census.dataset(db)
    page.goto((census.ROOT / "broadcasts.html").as_uri() + "#sanibel")
    for day, pdf_page in [(2,37), (9,29), (16,33), (23,29), (30,33)]:
        issue = f"1993-07-{day:02d}"
        page.select_option("#issue", issue)
        assert page.locator("#grid tr").count() == 7
        assert page.locator("#grid tr").filter(has_text="Geraldo").count() == 2
        assert "4 distributors" in page.locator("#guide-status").inner_text()
        assert page.locator("#guide-page").get_attribute("href").endswith(f"{issue}.pdf#page={pdf_page}")
    sally = page.locator("#grid tr").filter(has_text="Sally Jessy Raphael")
    sally.locator("summary").click()
    assert sally.locator("a").count() == 2
    assert page.evaluate("document.documentElement.scrollWidth") <= width
    page.get_by_text("Oprah selections").click()
    page.wait_for_url("**/oprah.html")
    page.locator("#items tr").first.wait_for()
    assert page.locator("#items tr").count() == 38
    page.locator("#focus").click()
    assert page.locator("#items tr").count() == 4
    page.locator("#reset").click()
    assert page.locator("#items tr").count() == 87
    page.fill("#query", "handgun")
    assert page.locator("#items time").all_text_contents() == ["1989-06-27","2020-05-05"]
    assert page.evaluate("document.documentElement.scrollWidth") <= width
    page.goto((census.ROOT / "newshour.html").as_uri())
    assert page.locator("#items tr").count() == 107
    page.locator("#conflicts").click()
    assert page.locator("#items tr").count() == 3
    assert "NH-19880101" in page.locator("#items").inner_text()
    page.locator("#focus").click()
    assert page.locator("#items tr").count() == 17
    page.fill("#query", "NH-1122")
    assert page.locator("#items a").get_attribute("href").endswith("507-kk94747k1z")
    assert page.evaluate("document.documentElement.scrollWidth") <= width
    page.get_by_text("Coverage calendar").click()
    page.wait_for_url("**/nh_calendar.html")
    page.locator("#calendar button").first.wait_for()
    assert page.locator("#calendar button").count() == 261
    assert page.locator("#calendar .reviewed").count() == 2
    assert page.locator("#calendar button").evaluate_all(
        "(xs) => new Set(xs.map(x => x.offsetTop + ',' + x.offsetLeft)).size") == 261
    page.locator("#example").click()
    assert page.locator("#detail a").count() >= 2
    page.select_option("#panel","quarterly")
    for y in ("1985","1988","1999"):
        page.select_option("#year",y)
        assert page.locator("#calendar button").count() == 20
    page.select_option("#panel","fall-1988-pilot")
    assert page.locator("#calendar button").count() == 5
    assert page.evaluate("document.documentElement.scrollWidth") <= width
    page.goto((census.ROOT / "y2k.html").as_uri())
    assert page.locator("#waves tr").count() == 5
    assert page.locator("#waves tr").last.locator("td").all_text_contents() == ["67%", "7%", "3%"]
    assert page.locator("#events article").count() == 8
    page.select_option("#filter","incident")
    assert page.locator("#events article").count() == 3
    assert page.evaluate("document.documentElement.scrollWidth") <= width
    with page.expect_download() as download:
        page.locator("#download").click()
    assert download.value.suggested_filename == "atlas-y2k.json"
    assert len(json.loads(download.value.path().read_text())["polls"]) == 15
    page.goto((census.ROOT / "la-trauma.html").as_uri())
    assert page.locator("#rows tr").count() == 11
    assert "60.0 percentage points below" in page.locator("#summary").inner_text()
    page.select_option("#other","E880-E888")
    assert "8.6 percentage points below" in page.locator("#summary").inner_text()
    page.locator("summary").click()
    assert "5 implied out of 129" in page.locator("#counts").inner_text()
    assert page.evaluate("document.documentElement.scrollWidth") <= width
    with page.expect_download() as download:
        page.locator("#download").click()
    assert len(json.loads(download.value.path().read_text())["causes"]) == 11
    assert not errors, errors
    print(f"{width}px verified directory, {total} comparison rows, complete export, five guides, podcast, NewsHour, calendar, Y2K and LA trauma")
    page.close()


if __name__ == "__main__":
    with closing(sqlite3.connect(":memory:")) as db, sync_playwright() as p:
        census.load(db)
        for width in (390, 1280):
            browser = p.chromium.launch(channel="msedge", headless=True)
            try:
                check(browser, db, width)
            finally:
                browser.close()
