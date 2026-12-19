'use strict';
const byId = id => document.getElementById(id);
const indexById = rows => new Map(rows.map(row => [row.id, row]));
const places = indexById(census.census_place);
const sources = indexById(census.census_source);
const entities = indexById(census.media_entity);
const readable = value => value.replaceAll('_', ' ');
function add(parent, tag, text) {
  const element = document.createElement(tag);
  if (text !== undefined) element.textContent = text;
  parent.append(element);
  return element;
}
function cite(parent, id) {
  const source = sources.get(id);
  const line = add(parent, 'small');
  add(line, 'a', source.title).href = source.url;
  line.append(' · ' + source.locator);
}
function inPlace(id, filter) {
  while (id) {
    if (!filter || id === filter) return true;
    id = places.get(id).parent_id;
  }
  return false;
}
for (const place of places.values()) {
  byId('place').add(new Option(place.name, place.id));
}
const media = new Set([...entities.values()].filter(e => e.kind === 'outlet').map(e => e.medium));
for (const medium of media) byId('medium').add(new Option(medium, medium));

const frequencyText = row => row.band === 'FM'
  ? (row.frequency_khz / 1000) + ' MHz FM' : row.frequency_khz + ' kHz AM';
function render() {
  const year = byId('year').valueAsNumber;
  const medium = byId('medium').value;
  const selectedPlace = byId('place').value;
  const all = byId('quality').value === 'all';
  const active = row => row.first_year <= year && year <= row.last_year;
  const visible = row => active(row) && (all || row.status === 'documented');
  const directory = byId('directory');
  directory.replaceChildren();
  if (!Number.isInteger(year) || !byId('year').validity.valid) {
    byId('status').textContent = 'Enter a year from 1800 to 2100.';
    return;
  }
  for (const entity of entities.values()) {
    if (entity.kind !== 'outlet' || (medium && medium !== entity.medium)) continue;
    const presence = census.media_presence.filter(p => p.outlet_id === entity.id &&
      visible(p) && inPlace(p.place_id, selectedPlace));
    if (!presence.length) continue;
    const identities = census.media_identity.filter(i => i.entity_id === entity.id && active(i) &&
      (all || sources.get(i.source_id).source_type !== 'retrospective'));
    const titles = identities.filter(i => i.scheme === 'title').map(i => i.identifier);
    const article = add(directory, 'article');
    const heading = add(article, 'div');
    add(heading, 'h3', [...new Set(titles)].join(' / ') || entity.label);
    add(heading, 'small', entity.medium + ' · ' + year);
    const body = add(article, 'div');
    for (const p of presence) {
      add(body, 'strong', readable(p.role) + ' ' + places.get(p.place_id).name + ' · ' + p.status);
      cite(body, p.source_id);
    }
    for (const event of census.outlet_event.filter(e => e.outlet_id === entity.id &&
        Number(e.event_date.slice(0,4)) === year)) {
      add(body, 'strong', event.event_date + ' / ' + event.event);
      cite(body, event.source_id);
    }
    for (const member of census.census_member.filter(m => m.entity_id === entity.id &&
        sources.get(m.source_id).published === String(year))) {
      const listing = census.directory_item.find(i => i.frame_id === member.frame_id && i.entry_key === member.entry_key);
      const reference = census.radio_reference.find(i => i.frame_id === member.frame_id && i.entry_key === member.entry_key);
      if (reference) {
        const line = add(body, 'div', member.entry_key + ' / ' + frequencyText(reference));
        cite(line, member.source_id);
      }
      if (listing?.frequency_khz) {
        const line = add(body, 'div', listing.frequency_khz + ' kHz AM / ' + listing.descriptor);
        cite(line, listing.source_id);
      }
    }
    const relations = census.media_link.filter(r => r.subject_id === entity.id && visible(r));
    for (const relation of relations) {
      const target = entities.get(relation.object_id);
      const line = add(body, 'div', readable(relation.relation) + ' → ' + target.label + ' · ');
      add(line, relation.status === 'documented' ? 'strong' : 'em', relation.status);
      add(line, 'small', relation.note);
      cite(line, relation.source_id);
      if (relation.relation === 'owned_by' && relation.status === 'documented') {
        for (const parent of census.media_link.filter(r => r.subject_id === target.id &&
            r.relation === 'owned_by' && visible(r))) {
          add(line, 'div', target.label + ' → ' + entities.get(parent.object_id).label + ' · ' + parent.status);
          cite(line, parent.source_id);
        }
      }
    }
    for (const slot of reportedSlots.filter(s => s.outlet_id === entity.id && Number(s.period.slice(0, 4)) === year)) {
      const link = add(body, 'a', slot.program_name + ' · ' + slot.period + ' · ' + slot.local_start + ' local');
      link.href = 'broadcasts.html#carriage';
    }
    const details = add(body, 'details');
    add(details, 'summary', 'Names and identifiers in this year');
    for (const identity of identities) {
      add(details, 'div', identity.scheme + ' · ' + identity.identifier);
      cite(details, identity.source_id);
    }
  }
  const count = directory.childElementCount;
  byId('status').textContent = count
    ? count + (count === 1 ? ' outlet' : ' distinct outlets') + ' represented during ' + year + '. Partial-year records included.'
    : 'No matching observations. Coverage is unknown for this selection.';
}

for (const id of ['year', 'place', 'medium', 'quality']) byId(id).oninput = render;
for (const button of document.querySelectorAll('[data-year]')) {
  button.onclick = () => {
    byId('year').value = button.dataset.year;
    byId('place').value = byId('medium').value = '';
    byId('quality').value = 'all';
    render();
  };
}
function showFrame(frame) {
  const article = add(byId('frames'), 'article');
  const heading = add(article, 'div');
  add(heading, 'h3', frame.label);
  add(heading, 'small', places.get(frame.place_id).name + ' · ' + frame.snapshot);
  add(heading, 'small', frame.design + ' · unit = ' + readable(frame.unit));
  const body = add(article, 'div');
  if (frame.design === 'aggregate') {
    add(body, 'strong', frame.expected.toLocaleString('en-US') + ' licenses · roster unavailable here');
  } else {
    add(body, 'strong', frame.matched + ' matched of ' + (frame.expected ?? 'unknown') + ' expected');
  }
  add(body, 'p', frame.scope);
  cite(body, frame.source_id);
  if (frame.design === 'aggregate') return;
  const details = add(body, 'details');
  add(details, 'summary', 'Inspect entries and archive coverage');
  const list = add(details, 'ul');
  for (const member of census.census_member.filter(m => m.frame_id === frame.id)) {
    const item = add(list, 'li', member.entry_key + ' → ' + (entities.get(member.entity_id)?.label || member.resolution));
    const matches = row => row.frame_id === frame.id && row.entry_key === member.entry_key;
    const reference = census.radio_reference.find(matches);
    if (reference) add(item, 'small', frequencyText(reference) + ' / ' + places.get(reference.place_id).name);
    const listing = census.directory_item.find(matches);
    if (listing) {
      const section = census.directory_section.find(s => s.source_id === listing.source_id);
      const labels = [section.heading, 'row ' + listing.row_no + ' of ' + section.row_count,
        'name ' + listing.position, listing.descriptor, listing.frequency_khz && listing.frequency_khz + ' kHz AM'];
      add(item, 'small', labels.filter(Boolean).join(' / '));
    }
    cite(item, member.source_id);
    for (const dispute of census.directory_dispute.filter(matches)) {
      add(item, 'strong', dispute.reason);
      cite(item, dispute.source_id);
    }
    for (const audit of census.census_audit.filter(a => a.frame_id === frame.id && a.entry_key === member.entry_key)) {
      add(item, 'small', audit.stage + ' · ' + audit.finding + ' · ' + audit.note);
      cite(item, audit.source_id);
    }
  }
  if (frame.expected === null) return;
  const table = add(add(details, 'div'), 'table');
  table.parentNode.className = 'scroll';
  const header = table.createTHead().insertRow();
  for (const name of ['Stage','Complete','Partial','No','Unknown']) add(header,'th',name);
  const tbody = table.createTBody();
  for (const row of census.census_stages.filter(r => r.frame_id === frame.id)) {
    const tr = tbody.insertRow();
    add(tr,'th',row.stage);
    for (const key of ['complete','partial','negative','unknown']) add(tr,'td',row[key]);
  }
}
census.census_coverage.forEach(showFrame);
byId('download').onclick = () => {
  const file = new Blob([JSON.stringify(census, null, 2)], {type:'application/json'});
  const link = document.createElement('a');
  link.href = URL.createObjectURL(file);
  link.download = 'media-census-v1.json';
  link.click();
  setTimeout(() => URL.revokeObjectURL(link.href), 1000);
};
render();

function compareRosters(comparison) {
  const container = add(byId('comparisons'), 'div');
  const frames = indexById(census.census_coverage);
  const primary = frames.get(comparison.primary_frame);
  const secondary = frames.get(comparison.comparison_frame);
  const rows = census.station_crosswalk.filter(row => row.id === comparison.id);
  const radio = primary.medium === 'radio';
  const field = radio ? '_khz' : '_channel';
  const unit = radio ? 'frequency' : 'channel';
  add(container, 'h3', (radio ? 'AM radio' : 'Television') + ' / ' + primary.snapshot + ' / ' + secondary.snapshot);
  const matches = rows.filter(row => row.result === 'agreement').length;
  add(container, 'strong', matches + ' of ' + primary.expected + ' primary entries match by call sign, identity and ' + unit + '.');
  add(container, 'p', comparison.interpretation);
  const details = add(container, 'details');
  add(details, 'summary', 'Compare ' + rows.length + ' station rows');
  const table = add(add(details, 'div'), 'table');
  table.parentNode.className = 'scroll';
  const header = table.createTHead().insertRow();
  for (const label of [primary.label, secondary.label, 'Comparison']) add(header, 'th', label);
  const body = table.createTBody();
  for (const row of rows) {
    const tr = body.insertRow();
    for (const side of ['primary', 'comparison']) {
      const key = row[side + '_entry'];
      const value = key ? key + ' (' + row[side + field] + ')' : 'Absent from list';
      const cell = add(tr, side === 'primary' ? 'th' : 'td', value);
      if (row[side + '_description']) add(cell, 'small', row[side + '_description']);
    }
    add(tr, 'td', row.result);
  }
  add(details, 'small', radio
    ? 'AM frequencies in kHz. A frequency conflict can reflect transcription error. Absence applies only to the named list.'
    : 'Numbers in parentheses are channels. Matching ignores a terminal -TV suffix. Absence applies only to the named list.');
  cite(container, primary.source_id);
  cite(container, secondary.source_id);
}
census.roster_comparison.forEach(compareRosters);

function showDistribution() {
  const panels = ['net88', 'net89'];
  const dial = d => d.call_sign + ' ' + (d.band === 'FM' ? d.frequency_khz / 1000 : d.frequency_khz) + ' ' + d.band;
  const pageSource = d => census.distribution_page.find(p => p.panel === d.panel && p.page === d.page).source_id;
  const evidence = byId('network-sources');
  for (const panel of panels) {
    const info = census.distribution_panel.find(p => p.id === panel);
    const counts = census.distribution_counts.find(c => c.panel === panel);
    const tr = byId('network-counts').insertRow();
    add(tr, 'th', info.season);
    for (const field of ['listings','places','calls','dial_labels','matched_labels']) add(tr, 'td', counts[field]);
    add(evidence, 'strong', info.season + ' / ' + info.service);
    const pages = census.distribution_page.filter(p => p.panel === panel);
    for (const source of new Set(pages.map(p => p.source_id))) cite(evidence, source);
    for (const dispute of census.distribution_dispute.filter(d => d.panel === panel)) {
      add(evidence, 'em', dial(dispute) + ' / ' + dispute.reason);
      cite(evidence, dispute.source_id);
    }
    for (const signal of census.distribution_signals.filter(s => s.panel === panel && s.entity_id)) {
      add(evidence, 'div', dial(signal) + ' / ' + signal.places + ' places. ' + signal.rationale);
      cite(evidence, signal.identity_source);
    }
  }
  const group = byId('group-network');
  const filter = byId('network-filter');
  const query = byId('network-query');
  const table = byId('network-table');
  function compare() {
    const byPlace = group.value === 'place';
    const term = query.value.toLowerCase().trim();
    table.tHead.rows[0].cells[0].textContent = byPlace ? 'Place' : 'Dial label';
    const body = table.tBodies[0];
    body.replaceChildren();
    const groups = new Map();
    for (const listing of census.distribution_listing) {
      const column = panels.indexOf(listing.panel);
      if (column < 0) continue;
      const key = byPlace ? listing.place_label : dial(listing);
      if (!groups.has(key)) groups.set(key, [[], []]);
      groups.get(key)[column].push(listing);
    }
    const label = d => byPlace ? dial(d) : d.place_label;
    const signature = rows => JSON.stringify(rows.map(label).sort());
    for (const key of [...groups.keys()].sort()) {
      const columns = groups.get(key);
      if (filter.value === 'changed' && signature(columns[0]) === signature(columns[1])) continue;
      if (term && !columns.flat().some(d => (d.place_label + ' ' + dial(d)).toLowerCase().includes(term))) continue;
      const tr = body.insertRow();
      add(tr, 'th', key).scope = 'row';
      for (const rows of columns) {
        const cell = tr.insertCell();
        if (!rows.length) cell.textContent = '\u2014';
        for (const d of rows) {
          const line = add(cell, 'div', label(d) + ' ');
          const link = add(line, 'a', 'p. ' + d.page + ', line ' + d.line_no);
          link.href = sources.get(pageSource(d)).url;
          const same = row => row.panel === d.panel && row.call_sign === d.call_sign &&
            row.band === d.band && row.frequency_khz === d.frequency_khz;
          const signal = census.distribution_signals.find(same);
          const dispute = census.distribution_dispute.find(same);
          const note = add(line, 'small');
          if (dispute) {
            add(note, 'a', 'Disputed label').href = sources.get(dispute.source_id).url;
          } else if (signal?.entity_id) {
            add(note, 'a', 'Matched / ' + entities.get(signal.entity_id).label).href = sources.get(signal.identity_source).url;
          } else {
            note.textContent = 'Identity unchecked';
          }
        }
      }
    }
    byId('network-status').textContent = body.rows.length + ' of ' + groups.size +
      (byPlace ? ' place labels' : ' dial labels') + ' shown across both editions.';
  }
  for (const control of [group, filter, query]) control.oninput = compare;
  function lookup(term) {
    query.value = term;
    filter.value = 'all';
    group.value = 'place';
    compare();
  }
  byId('try-wswn').onclick = () => lookup('WSWN');
  byId('network-reset').onclick = () => lookup('');
  compare();
}
showDistribution();
