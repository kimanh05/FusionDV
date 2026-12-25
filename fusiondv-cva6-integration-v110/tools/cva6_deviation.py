"""Conservative monitor parser. Zero summary is not architectural equivalence."""
import re
import hashlib
PREFIX = '[CVA6_COV][DEVIATION]'
def parse(log, differential_mismatch=False):
    events, summaries, counts, diagnostics, unknown = [], [], {}, [], []
    raw = []
    for line in log.splitlines():
        if PREFIX in line:
            raw.append(line)
            body = line.split(PREFIX, 1)[1].strip()
            summary = re.fullmatch(r'summary \(\s*(scenario|strict) mode\): (\d+) event\(s\)', body)
            event = re.fullmatch(r'(DEV_[A-Z0-9_]+) #([1-9]\d*) @([^:]+): (.+)', body)
            count = re.fullmatch(r'(DEV_[A-Z0-9_]+)\s+(\d+)', body)
            if summary: summaries.append(int(summary[2]))
            elif event: events.append((event[1], int(event[2])))
            elif count:
                if count[1] in counts: unknown.append(line)
                counts[count[1]] = int(count[2])
            else: unknown.append(line)
        elif re.search(r'dev[_ -]?\d+|deviation|mismatch|assert|fatal|error', line, re.I):
            diagnostics.append(line)
    issues = list(unknown)
    if len(summaries) > 1 or (summaries and summaries[0] != len(events)):
        issues.append('summary/event count conflict')
    observed = {}
    for name, ordinal in events:
        observed[name] = observed.get(name, 0) + 1
        if ordinal != observed[name]: issues.append('event ordinal conflict')
    if counts and counts != observed: issues.append('per-ID count conflict')
    review = bool(events or any(counts.values()) or any(summaries) or diagnostics or issues or differential_mismatch)
    return dict(deviation_lines=raw+diagnostics, deviation_ids=sorted(set(observed)|set(counts)),
        deviation_event_count=len(events), deviation_summary_counts=summaries,
        deviation_parse_issues=issues, deviation_log_sha256=hashlib.sha256(log.encode()).hexdigest(),
        deviation_review='REVIEW_REQUIRED' if review else 'NO_MATCH_IN_LOG_NOT_ISA_PROOF')

def has_differential_failure(result):
    """Retain structured differential failures even when monitor reports zero."""
    def failed(value):
        if isinstance(value, dict):
            return any((k in ('status', 'result') and v in ('FAIL', 'MISMATCH', 'FAILED')) or
                       (('mismatch' in k or k == 'register_write_differences') and bool(v)) or
                       (isinstance(v, (dict, list)) and failed(v)) for k, v in value.items())
        if isinstance(value, list): return any(failed(v) for v in value)
        return isinstance(value, str) and value in ('FAIL', 'MISMATCH', 'FAILED')
    return any((bool(v) if k in ('register_write_differences', 'mismatch') else failed(v)) for k, v in result.items() if 'differential' in k or k in ('register_write_differences', 'mismatch'))
