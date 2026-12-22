# b*(k): largest b such that blue = [3,3k-1] ∪ [3k^2, 3k^2+b] has no blue solution.
import sys; sys.path.insert(0,'.')
from check import Checker
def bstar(k, bmax=500):
    small=list(range(3,3*k))
    for b in range(0,bmax):
        C=small+list(range(3*k*k,3*k*k+b+1)); ch=Checker(k,C)
        # only need to check solutions involving the new element 3k^2+b: check all y (cheap)
        for y in C:
            _,r=ch.find(y)
            if r and (3*k*k+b) in r: return b-1,(y,r)
            if r and b==0: return -1,(y,r)
    return None
if __name__=='__main__':
    for k in map(int,sys.argv[1:]):
        b,w=bstar(k); print(k,'b*=',b,'offset',b+1,'blocked by',w,flush=True)
