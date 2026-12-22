# Forcing by inflation: if t red then k t blue; look for blue identity
#   1/y = sum_{b in G} n_b/b + M/(k t),  y in G,  sum n_b + M = k
# with G = generic blue set in case H (k = 1 mod 4 backbone).
import sys
from fractions import Fraction as F
def G_of(k):
    lab=['3','4','5','6','7','8','9','10','11','12','k','2k']
    vals={3,4,5,6,7,8,9,10,11,12,k,2*k}
    for d in (-4,-3,-2,-1,1,2,3,4):
        vals.add(k+d); vals.add(2*(k+d))
        if (k+d)%2==0: vals.add((k+d)//2); vals.add(3*(k+d)//2)
    vals.add(3*(k-1)); vals.add(3*(k-3))
    return sorted(v for v in vals if v<3*k)
def find(k,t,G,maxd=3):
    for y in G:
        if y>12: break
        for M in range(1,k):
            V=F(1,y)-F(M,k*t)
            if V<=0: break
            N=k-M
            if N<1: break
            # one denominator
            for b in G:
                if F(N,b)==V: return (y,[(N,b)],M)
            # two
            for i,b1 in enumerate(G):
                for b2 in G[i+1:]:
                    n1=(V-F(N,b2))/(F(1,b1)-F(1,b2))
                    if n1.denominator==1 and 1<=n1<=N-1: return (y,[(int(n1),b1),(N-int(n1),b2)],M)
    return None
if __name__!="__main__": raise SystemExit
k=int(sys.argv[1]); G=G_of(k)
fails=[]
for t in range(5,3*k):
    if t in G: continue
    r=find(k,t,G)
    if r is None: fails.append(t)
print('k',k,'|G|',len(G),'t not forced by 2-denominator inflation:',fails[:50],len(fails))
