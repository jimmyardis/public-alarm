# Y2K: a prevention-paradox pilot
Episode apa-0040. Preliminary source review, not a completed autopsy.

- Contemporary evidence: CDC, Assessment of Public Health Computer Readiness for 2000 (1999), https://www.cdc.gov/mmwr/preview/mmwrhtml/mm4817a5.htm . Survey respondents: 29 states representing 75% of US population; mean readiness across ten functional areas 77%. This is a respondent survey, not a national failure probability.
- Retrospective evidence: Senate final committee report, 2000-02-29, https://www.govinfo.gov/content/pkg/GOVPUB-Y1_3-PURL-LPS90964/pdf/GOVPUB-Y1_3-PURL-LPS90964.pdf . The committee characterized the transition as a crisis averted and documented legislative interventions. This is an institutional assessment, not independent causal identification.
- Open question: what failures would have occurred without remediation? Observed outcomes cannot identify that counterfactual alone.
- Attention series: missing. No claim about proportionality is warranted yet.

## December 19 evidence update

Open [Expecting Y2K](../y2k.html). The registry retains the original 1998–2000 candidate window. The timeline includes an earlier baseline for context.

[Gallup's December trend report](https://news.gallup.com/poll/3394/american-concern-about-y2k-continues-drop.aspx) supplies the first response in each of its first three trend tables. The original wave reports linked by field date supply total sample sizes. The first report has an unexpected URL slug and displays a date matching the start of fieldwork. We use it only for method details. Exact question wording and preceding prompts remain with Gallup. All five waves are cross-sectional. From the first to last wave, high awareness changed by +28 percentage points, expecting major problems generally by −27 points and expecting them personally by −11. These are differences of rounded estimates. No panel transitions, statistical significance or probabilities of failure are inferred.

[GAO AIMD-00-290](https://www.gao.gov/assets/aimd-00-290.pdf#page=8), printed pages 6–7, summarizes OMB, Defense and health agency reports. The government sources may share reporting chains. Keep event time separate from publication time. The February entry is an as-of month. Count distinct incident_id values for illustrated disruptions. The 50,475 lower bound cannot yield a rate. CDC and OMB figures have different frames. A rigorous mitigation estimate would need comparable systems, preintervention vulnerability, repair timing, testing and consistent incident surveillance. Neither survey responses nor observed failures supply that counterfactual.

Reproduce with python -m pipelines.build_database and query poll_series ordered by field_start,id and case_timeline ordered by event_date. Source retrieval dates are day precision. Manual transcription, public metadata and summary figures only. No full questionnaires or PDFs distributed.
