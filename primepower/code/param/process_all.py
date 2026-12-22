# Verify every pfam_*.json, record its threshold k0, generate the Lean family files and Upper.lean.
import json, glob, sys, subprocess
sys.path.insert(0,'.')
from verify_pfam import check
from gen_pfam import gen
from gen_wrap import wrap
outdir=sys.argv[1]; entries=[]
for fn in sorted(glob.glob('/mnt/project-files/reciprocal-rado-primepower/data/pfam_*_36.json')):
    k0,uns=check(fn); assert uns
    d=json.load(open(fn)); d['k0']=k0; json.dump(d,open(fn,'w'),indent=0)
    name=f"Fam{d['fam'].upper()}{d['k1']%36}"
    txt,info=gen(fn,name); open(f'{outdir}/Fam/{name}.lean','w').write(txt)
    info['name']=name; entries.append(info)
json.dump(entries,open('/mnt/project-files/reciprocal-rado-primepower/data/pfam_entries.json','w'),indent=1)
open(f'{outdir}/Upper.lean','w').write(wrap(entries))
print('classes',sorted((e['fam'],e['r'],e['k0']) for e in entries))
