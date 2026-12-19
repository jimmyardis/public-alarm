'use strict';
const el = id => document.getElementById(id);
const panel = el('panel');
const year = el('year');
const calendar = el('calendar');
const detail = el('detail');
const weekdays = ['Mon','Tue','Wed','Thu','Fri'];
const months = 'January February March April May June July August September October November December'.split(' ');
const labels = {reviewed:'Excerpt reviewed', confirmed:'Air date supported', hold:'Held for review',
  candidate:'Creation date only', gap:'No match'};
const statusFor = row => row.any_review ? 'reviewed' : row.confirmed ? 'confirmed' :
  row.held ? 'hold' : row.candidates ? 'candidate' : 'gap';
function add(parent, tag, text) {
  const node = document.createElement(tag);
  node.textContent = text;
  parent.append(node);
  return node;
}
function inspect(row, button, focus) {
  const day = row.target_date;
  for (const other of calendar.querySelectorAll('button')) other.setAttribute('aria-pressed', String(other === button));
  detail.replaceChildren();
  add(detail, 'h3', day + ' / ' + labels[statusFor(row)]);
  for (const air of nhPanel.air.filter(item => item.air_date === day)) {
    add(detail, 'a', 'Broadcast evidence').href = air.url;
  }
  if (row.any_review) add(detail, 'p', '').append(Object.assign(document.createElement('a'),
    {href:'broadcasts.html#newshour', textContent:'Read the excerpt analysis'}));
  for (const record of newsIndex.filter(item => item.catalog_date === day && !item.broadcast_id)) {
    add(add(detail,'p',''), 'a', 'Catalog hold / ' + record.air_ids).href = record.url;
  }
  for (const record of nhPanel.records.filter(item => item.created === day)) {
    const p = add(detail, 'p', record.title + ' / ' + record.finding + ' / ');
    add(p,'a',record.archive_id).href = record.url;
  }
  if (statusFor(row) === 'gap') add(detail,'p','This date remains an open lookup.');
  if (focus) detail.focus();
}
function render(choice) {
  calendar.replaceChildren();
  if (panel.value !== 'quarterly') year.value = '1988';
  year.disabled = panel.value !== 'quarterly';
  const rows = nhPanel.dates.filter(row => row.panel === panel.value && row.target_date.startsWith(year.value));
  el('counts').textContent = rows.length + ' targets / ' + rows.filter(r => r.confirmed).length +
    ' air dates supported / ' + rows.filter(r => r.any_review).length + ' with excerpt review';
  let month, lastMonth, selected;
  for (const row of rows) {
    const date = new Date(row.target_date + 'T00:00:00Z');
    const m = date.getUTCMonth();
    if (lastMonth !== m) {
      lastMonth = m;
      month = add(calendar, 'div', '');
      month.className = 'month';
      add(month, 'h3', months[m]);
      for (const label of weekdays) add(month, 'small', label);
    }
    const b = add(month, 'button', date.getUTCDate());
    const firstDay = new Date(Date.UTC(date.getUTCFullYear(),m,1)).getUTCDay();
    const offset = firstDay >= 1 && firstDay <= 5 ? firstDay - 1 : firstDay === 6 ? -2 : -1;
    b.style.gridColumn = date.getUTCDay();
    b.style.gridRow = 3 + Math.floor((date.getUTCDate()-1+offset)/7);
    b.className = statusFor(row);
    b.title = row.target_date + ' / ' + labels[b.className];
    b.setAttribute('aria-label', b.title);
    b.onclick = () => inspect(row, b, true);
    if (choice === row.target_date || (!selected && !choice && row.confirmed)) selected = [row,b];
  }
  inspect(...(selected || [rows[0],calendar.querySelector('button')]), false);
}
for (let i=1985; i<=1999; i++) year.add(new Option(i,i));
year.value = '1988';
panel.onchange = year.onchange = () => render();
el('example').onclick = () => {panel.value='weekdays-1988';render('1988-08-17');detail.focus();};
const sample = nhPanel.dates.filter(r => r.panel === 'quarterly');
el('overview').textContent = 'Across all ' + sample.length + ' constructed-week targets, ' +
  sample.filter(r => r.confirmed).length + ' have air-date evidence and ' +
  sample.filter(r => r.any_review).length + ' have excerpt reviews. These counts measure retrieval progress.';
el('receipt').textContent = 'The metadata comparison uses the first ' + nhPanel.harvest.pages +
  ' pages of the public archive feed. Of ' + nhPanel.harvest.records + ' records processed, ' +
  nhPanel.records.length + ' met the series, institution and date criteria. This harvest is partial.';
render('1988-10-19');
