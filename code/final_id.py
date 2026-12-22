# For k (odd non-prime-power), find identities 1/y = sum_{i<=2} n_i/s_i + c/(3k^2), y,s_i in [3,3k-1],
# minimising max(y, s_i).
import sys
from fractions import Fraction as F
from sympy import factorint
def search(k, L):
    best=None
    for y in range(3,L+1):
        for c in range(1,k):
            rem=F(1,y)-F(c,3*k*k)
            if rem<=0: break
            cnt=k-c
            # two small denominators s1<=s2<=L (or one)
            for s1 in range(max(3,y+1), L+1):
                # n1/s1 + n2/s2 = rem, n1+n2=cnt
                if F(cnt,s1) < rem: break
                if F(cnt,s1)==rem:
                    return (y,[(cnt,s1)],c)
                for s2 in range(s1+1, L+1):
                    # n1 = (rem - cnt/s2)/(1/s1-1/s2)
                    n1=(rem-F(cnt,s2))/(F(1,s1)-F(1,s2))
                    if n1.denominator==1 and 1<=n1<=cnt-1:
                        return (y,[(int(n1),s1),(cnt-int(n1),s2)],c)
    return None
for k in map(int,sys.argv[1:]):
    f=factorint(k)
    for L in range(10,3*k):
        r=search(k,L)
        if r: print(k,f,'L=',L,'L/k=%.2f'%(L/k),r,flush=True); break
