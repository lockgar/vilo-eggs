from pathlib import Path
import json,re
meta=dict(line.split('|',1) for line in Path('catalog/apps.txt').read_text().splitlines() if line)
dig=json.load(open('tested-images.json'))
out=[]
for p in sorted(Path('.').glob('*/egg-*.json'),key=lambda p:list(meta).index(p.parent.name) if p.parent.name in meta else 999):
 k=p.parent.name
 assert re.fullmatch('[a-z0-9-]+',k) and p.name=='egg-'+k+'.json'
 e=json.loads(p.read_text())
 name,cat,desc=meta[k].split('|',2) if k in meta else (e['name'],'Egyéb',e['description'])
 read=p.with_name('README.md')
 hu=re.split(r'^## (?:EN|English)\b',read.read_text(),flags=re.M)[0] if read.exists() else ''
 hu=re.split(r'^## (?:HU|Magyar)\b',hu,flags=re.M)[-1].strip()
 out.append(dict(id=k,name=name,cat=cat,desc=desc,guide=hu,image=next(iter(e['docker_images'].values())),digest=dig.get(k),variables=[v['env_variable'] for v in e['variables']],format=e['meta']['version'],startup=e['startup']))
assert out and len(set(a['id'] for a in out))==len(out)
Path('catalog.json').write_text(json.dumps(out,ensure_ascii=False,indent=2))
