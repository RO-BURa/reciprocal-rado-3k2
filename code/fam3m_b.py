# Final-identity families for k = 3m (H case):  1/y = a/c + n1/(j1 m) + n2/(j2 m) + (s m) * 1/(3k^2)
#   with n_i = u_i m + v_i (rational coefficients), a, c, y, j1<j2<=8, s constants.
from fractions import Fraction as F
from itertools import combinations
import math, json
fams=[]
Ys=range(3,13); Cs=sorted(set([27*e for e in range(1,9)]+[9*e for e in range(1,20)]+list(range(5,61))))
for y in Ys:
  for s in (1,2):
    for c in Cs:
      if c<=y: continue
      for a in range(1,40):
        R=F(1,y)-F(a,c)
        if R<=0: break
        for j1,j2 in combinations([1,2,3,4,6],2):
            # u1/j1+u2/j2 = R, u1+u2=3-s
            T=3-s
            u1=(R-F(T,j2))/(F(1,j1)-F(1,j2)); u2=T-u1
            if u1<=0 or u2<=0: continue
            v1=(F(27*a*j1-s*j1*j2))/(27*(j2-j1)); v2=-a-v1
            fams.append((y,s,c,a,j1,j2,u1,v1,u2,v2))
print('families',len(fams))
# coverage over m mod L
L=27*8*5*7*4
cover={}
for f in fams:
    y,s,c,a,j1,j2,u1,v1,u2,v2=f
    d=math.lcm(u1.denominator,v1.denominator,u2.denominator,v2.denominator)
    for r in range(d):
        if math.gcd(r,3)!=1 and d%3==0: pass
        n1=u1*r+v1; n2=u2*r+v2
        if n1.denominator==1 and n2.denominator==1:
            # residues mod L congruent to r mod d
            if L%d: continue
            for rr in range(r,L,d):
                cover.setdefault(rr,f)
need=[r for r in range(L) if r%2==1 and r%3!=0]
miss=[r for r in need if r not in cover]
print('L',L,'classes needed',len(need),'missing',len(miss), miss[:20])
used=set(cover[r][:6] for r in need if r in cover)
print('distinct families used',len(used))
# greedy small cover: prefer families with small c
order=sorted(set(f[:6] for f in fams), key=lambda t:(t[2],t[0],t[1]))
byk={}
for f in fams: byk.setdefault(f[:6],f)
cov2={}; chosen=[]
for key in order:
    f=byk[key]; y,s,c,a,j1,j2,u1,v1,u2,v2=f
    d=math.lcm(u1.denominator,v1.denominator,u2.denominator,v2.denominator)
    if L%d: continue
    new=[r for r in need if r not in cov2 and (u1*r+v1).denominator==1 and (u2*r+v2).denominator==1]
    if new:
        chosen.append(f)
        for r in new: cov2[r]=f
    if len(cov2)==len(need): break
print('greedy cover size',len(chosen),'covered',len(cov2),'/',len(need))
cs=sorted(set(f[2] for f in chosen)); js=sorted(set(j for f in chosen for j in f[4:6])); ys=sorted(set(f[0] for f in chosen))
print('constants c used',cs,'j used',js,'y used',ys)
json.dump([[str(x) for x in f] for f in chosen],open('../data/fam3m_final_j12346.json','w'))
