"""Metrics require explicit denominators and verified lineage; missing is not zero."""
def attention_share(matches,total):
    if total is None or matches is None or total==0: return None
    if not 0<=matches<=total: raise ValueError('invalid counts')
    return matches/total

def redundancy(origins):
    """One origin ID per claim mention; unknown lineage blocks estimate."""
    if not origins or any(not x for x in origins): return None
    return 1-len(set(origins))/len(origins)

def evidence_density(labels):
    if not labels or any(x not in ('supported','unsupported','unreviewed') for x in labels): return None
    if 'unreviewed' in labels: return None
    return labels.count('supported')/len(labels)
