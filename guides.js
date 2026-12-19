'use strict';
(() => {
  const issue = document.querySelector('#issue');
  const grid = document.querySelector('#grid');
  const page = document.querySelector('#guide-page');
  const status = document.querySelector('#guide-status');
  const targets = guides.targets.filter(t => t.panel === 'san-july93');
  for (const target of targets) issue.add(new Option(target.issue_date, target.issue_date));

  function renderGuide() {
    const rows = guides.observations.filter(r => r.panel === 'san-july93' && r.issue_date === issue.value);
    grid.replaceChildren();
    page.hidden = !rows.length;
    if (!rows.length) {
      status.textContent = 'No reviewed listings available for this issue.';
      return;
    }
    page.href = rows[0].url;
    const programs = new Set(rows.map(r => r.program_id));
    const year = Number(issue.value.slice(0, 4));
    const sources = guides.sources.filter(s => s.reference_year === year && programs.has(s.program_id));
    const groups = new Set(sources.map(s => s.distributor_id));
    status.textContent = rows.length + ' listings / ' + programs.size + ' programs / ' + groups.size + ' distributors';
    for (const row of rows) {
      const tr = grid.insertRow();
      tr.insertCell().textContent = row.local_start;
      tr.insertCell().textContent = row.channel_label;
      tr.insertCell().textContent = row.program_name;
      const cell = tr.insertCell();
      const evidence = sources.filter(s => s.program_id === row.program_id);
      cell.textContent = [...new Set(evidence.map(s => s.distributor))].join(' / ') || 'Unknown';
      if (!evidence.length) continue;
      const links = document.createElement('details');
      const summary = document.createElement('summary');
      summary.textContent = evidence.length === 1 ? 'Source' : 'Sources';
      links.append(summary);
      for (const source of evidence) {
        const note = document.createElement('small');
        const link = document.createElement('a');
        link.textContent = source.publication;
        link.href = source.url;
        note.append(link, ' / ' + source.locator);
        links.append(note);
      }
      cell.append(links);
    }
  }
  issue.onchange = renderGuide;
  renderGuide();
})();
