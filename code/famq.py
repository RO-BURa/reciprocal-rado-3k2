# Final-identity families for k = q*m (q fixed odd prime power, gcd(m,q)=1, m odd), case H.
#   1/y = a/c + n1/(j1 m) + n2/(j2 m) + (s m)/(3k^2),  n_i = u_i m + v_i
# m-coefficient: 1/y = a/c + u1/j1 + u2/j2 ; constant: 0 = v1/j1 + v2/j2 + s/(3q^2)
# count: a + n1 + n2 + s m = q m  ->  u1+u2 = q - s ; a + v1 + v2 = 0
from fractions import Fraction as F
from itertools import combinations
import math, json, sys
def families(q, Cs, Js, Ys=(3,), Ss=(1,2,3,4)):
    out=[]
    for y in Ys:
      for s in Ss:
        if s>=q: continue
        for c in Cs:
          if c<=y: continue
          for a in range(1,60):
            R=F(1,y)-F(a,c)
            if R<=0: break
            for j1,j2 in combinations(Js,2):
                T=q-s
                u1=(R-F(T,j2))/(F(1,j1)-F(1,j2)); u2=T-u1
                if u1<=0 or u2<=0: continue
                # v1/j1 + v2/j2 = -s/(3q^2), v1+v2 = -a
                v1=(F(-s,3*q*q)+F(a,j2))/(F(1,j1)-F(1,j2)); v2=-a-v1
                out.append((y,s,c,a,j1,j2,u1,v1,u2,v2))
    return out
def cover(fams, q, L):
    need=[r for r in range(L) if r%2==1 and math.gcd(r,q)==1]
    cov={}; chosen=[]
    fams=sorted(fams,key=lambda f:(f[2],f[3]))
    for f in fams:
        y,s,c,a,j1,j2,u1,v1,u2,v2=f
        d=math.lcm(u1.denominator,v1.denominator,u2.denominator,v2.denominator)
        if L%d: continue
        new=[r for r in range(d) if (u1*r+v1).denominator==1 and (u2*r+v2).denominator==1]
        if not new: continue
        newr=[r for r in need if r not in cov and r%d in new]
        if newr:
            chosen.append(f)
            for r in newr: cov[r]=f
        if len(cov)==len(need): break
    return len(need), len(cov), chosen
if __name__=='__main__':
    q=int(sys.argv[1]); jmax=int(sys.argv[2])
    Cs=sorted(set([q*q*e for e in range(1,13)]+[3*q*q*e for e in range(1,7)]))
    Js=list(range(1,jmax+1))
    fams=families(q,Cs,Js)
    L=math.lcm(3*q*q, 8*9*5*7*11*13)  # generous
    L=math.lcm(L, 4)
    tot,cv,ch=cover(fams,q,L)
    print('q',q,'families',len(fams),'L',L,'covered',cv,'/',tot,'chosen',len(ch))
    print('constants',sorted(set(f[2] for f in ch)),'j',sorted(set(j for f in ch for j in f[4:6])))
    json.dump([[str(x) for x in f] for f in ch],open(f'../data/famq{q}_j{jmax}.json','w'))
