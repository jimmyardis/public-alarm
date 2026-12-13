"""Collect matched monthly page counts; preserve raw responses and query receipts."""
import argparse,calendar,datetime,hashlib,json,pathlib,time,urllib.parse,urllib.request,csv
BASE='https://www.loc.gov/collections/chronicling-america/'
def params(year,month,lccn,term=None):
    p={'dl':'page','start_date':f'{year:04d}-{month:02d}-01','end_date':f'{year:04d}-{month:02d}-{calendar.monthrange(year,month)[1]:02d}','fa':'number_lccn:'+lccn,'fo':'json','c':20,'at':'pagination,results'}
    if term: p.update(qs=term,ops='PHRASE')
    return p

def count(p,root):
    url=BASE+'?'+urllib.parse.urlencode(p); key=hashlib.sha256(url.encode()).hexdigest(); path=root/(key+'.json')
    if path.exists(): receipt=json.loads(path.read_text()); raw=(root/receipt['raw_file']).read_bytes(); assert hashlib.sha256(raw).hexdigest()==receipt['sha256']
    else:
        time.sleep(3)
        with urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'AtlasOfPublicAlarm research/0.3'}),timeout=45) as r: raw=r.read()
        digest=hashlib.sha256(raw).hexdigest(); raw_file=digest+'.raw.json'; (root/raw_file).write_bytes(raw)
        receipt={'url':url,'sha256':digest,'raw_file':raw_file,'retrieved_at':datetime.datetime.now(datetime.timezone.utc).isoformat()};path.write_text(json.dumps(receipt,indent=2))
    data=json.loads(raw); n=data['pagination']['of']
    if any(not p['start_date'] <= row.get('date', '') <= p['end_date'] for row in data['results']):
        raise ValueError('Archive returned pages outside the requested month')
    if not isinstance(n,int) or not 0<=n<100000: raise ValueError('invalid or capped count')
    return n,key

def main():
    p=argparse.ArgumentParser();p.add_argument('--lccn',required=True);p.add_argument('--term',required=True);p.add_argument('--year',type=int,required=True);p.add_argument('--output',required=True);p.add_argument('--month',type=int,choices=range(1,13),help='Collect one month of the specified year');a=p.parse_args();root=pathlib.Path(a.output);root.mkdir(parents=True,exist_ok=True)
    rows=[]
    for y in ([a.year] if a.month else [a.year-1,a.year]):
        for m in ([a.month] if a.month else range(1,13)):
            d,dr=count(params(y,m,a.lccn),root);n,nr=count(params(y,m,a.lccn,a.term),root)
            if n>d: raise ValueError('inconsistent matched counts')
            rows.append(dict(term=a.term,panel=a.lccn,month=f'{y:04d}-{m:02d}',hits=n,pages=d,receipt=nr+';'+dr))
    filename = f'monthly-{a.year:04d}-{a.month:02d}.csv' if a.month else 'monthly.csv'
    with (root/filename).open('w', newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
if __name__=='__main__':main()
