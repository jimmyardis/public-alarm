"""Screen monthly page-hit counts for unusual attention. No causal or truth inference."""
import argparse,csv,json,math,statistics,collections

def detect(rows, window=12, min_hits=10, threshold=3):
    groups=collections.defaultdict(dict)
    for r in rows:
        key=(r['term'],r['panel']); y,m=map(int,r['month'].split('-')); t=y*12+m-1
        if not 1<=m<=12 or t in groups[key]: raise ValueError('invalid or duplicate month')
        n,d=int(r['hits']),int(r['pages'])
        if not 0<=n<=d: raise ValueError('invalid counts')
        groups[key][t]=(n,d,r.get('receipt',''))
    out=[]
    for (term,panel), series in sorted(groups.items()):
        for t,(n,d,receipt) in sorted(series.items()):
            prev=[series.get(i) for i in range(t-window,t)]
            if not d or n<min_hits or any(x is None or not x[1] for x in prev): continue
            base=sum(x[0] for x in prev)/sum(x[1] for x in prev)
            rates=[x[0]/x[1] for x in prev]
            # Conservative screening scale: historical variability or binomial sampling floor.
            scale=max(statistics.stdev(rates),math.sqrt(max(base*(1-base),1/d)/d))
            z=(n/d-base)/scale
            if z>=threshold:
                out.append(dict(term=term,panel=panel,month=f'{t//12:04d}-{t%12+1:02d}',hits=n,pages=d,share=n/d,baseline=base,screening_score=z,receipt=receipt,status='candidate_unreviewed'))
    return sorted(out,key=lambda r:-r['screening_score'])

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('csv');p.add_argument('--output',required=True);a=p.parse_args()
    with open(a.csv) as f: result=detect(csv.DictReader(f))
    with open(a.output,'w') as f: json.dump(result,f,indent=2)
