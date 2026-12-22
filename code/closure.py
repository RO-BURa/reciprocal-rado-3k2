# Case H closure with two simple engines (all-big identities), small numbers v in [1,3k].
#  colour(k*v) = not colour(v).
#  Blue engine: y blue small, r1,r2 red small, t unknown:  k/y = a/r1 + b/r2 + c/t,  a+b+c=k  (all big terms blue) -> t blue
#  Red engine:  y red small (1,2), t unknown (as small term), b1,b2 blue small: 1/y = alpha/t + n1/(k b1) + n2/(k b2)
#               i.e. k/y = k*alpha/t + n1/b1 + n2/b2  -> t blue
import sys
from fractions import Fraction as F
from math import gcd
def solve2(V, cnt, d1, d2):
    # n1/d1 + n2/d2 = V, n1+n2=cnt, n1,n2>=0 integers
    if d1==d2:
        return (cnt,0) if F(cnt,d1)==V else None
    n1=(V-F(cnt,d2))/(F(1,d1)-F(1,d2))
    if n1.denominator==1 and 0<=n1<=cnt: return (int(n1),cnt-int(n1))
    return None
def closure(k, ylimit=None, maxrounds=50):
    B={3,4}; R={1,2,3*k}
    # k-multiples inside [1,3k]: k=k*1 -> blue, 2k blue, 3k red
    B|={k,2*k}
    changed=True; rounds=0
    while changed and rounds<maxrounds:
        changed=False; rounds+=1
        Rl=sorted(R); Bl=sorted(B)
        for t in range(5,3*k):
            if t in B or t in R: continue
            ok=False
            # blue engine: k/y = a/r1 + b/r2 + c/t
            for y in Bl:
                if ylimit and y>ylimit: break
                V=F(k,y)
                for i,r1 in enumerate(Rl):
                    for r2 in Rl[i:]:
                        # a/r1+b/r2 + c/t = V, a+b+c=k ; loop c
                        for c in range(1,k+1):
                            s=solve2(V-F(c,t),k-c,r1,r2)
                            if s: ok=True;break
                        if ok:break
                    if ok:break
                if ok:break
            if not ok:
                # red engine: k/y = k*alpha/t + n1/b1 + n2/b2 , y in {1,2}
                for y in (1,2):
                    for alpha in range(1,k+1):
                        V=F(k,y)-F(k*alpha,t)
                        if V<0: break
                        for i,b1 in enumerate(Bl):
                            if b1>3*k: break
                            for b2 in Bl[i:]:
                                if solve2(V,k-alpha,b1,b2): ok=True;break
                            if ok:break
                        if ok:break
                    if ok:break
            if ok: B.add(t); changed=True
    return B,R
if __name__=='__main__':
    for k in map(int,sys.argv[1:]):
        B,R=closure(k)
        miss=[n for n in range(3,k+1) if n not in B]
        print(k,'not forced in [3,k]:',miss[:40],'count',len(miss),flush=True)
