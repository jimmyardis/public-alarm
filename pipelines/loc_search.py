"""Bounded discovery, not a measure of newspaper attention. Standard library only."""
import argparse,json,time,urllib.request,urllib.parse,hashlib,datetime,pathlib

def acquire(query,output,pages=1):
    output=pathlib.Path(output); output.mkdir(parents=True,exist_ok=True)
    for page in range(1,pages+1):
        url='https://www.loc.gov/collections/chronicling-america/?'+urllib.parse.urlencode({'q':query,'fo':'json','c':25,'sp':page})
        req=urllib.request.Request(url,headers={'User-Agent':'AtlasOfPublicAlarm research prototype/0.2'})
        with urllib.request.urlopen(req,timeout=30) as r: raw=r.read()
        data=json.loads(raw)
        if not isinstance(data.get('results'),list): raise ValueError('unexpected response')
        digest=hashlib.sha256(raw).hexdigest(); (output/(digest+'.json')).write_bytes(raw)
        receipt={'url':url,'sha256':digest,'retrieved_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'result_count':len(data['results']),'purpose':'discovery_only'}
        with (output/'receipts.jsonl').open('a') as f: f.write(json.dumps(receipt)+'\n')
        if not data['results']: break
        time.sleep(2)
if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('query'); p.add_argument('output'); p.add_argument('--pages',type=int,choices=range(1,6),default=1); a=p.parse_args(); acquire(a.query,a.output,a.pages)
