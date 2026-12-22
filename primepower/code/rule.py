# Test a simple rule: rho = first t>=1 with a red y=3k solution in [3k,3k^2-1] ∪ [3k^2+1,3k^2+t];
# sigma = first t>=rho with a blue solution in [3,3k-1] ∪ {3k^2} ∪ [3k^2+rho, 3k^2+t].
import sys; sys.path.insert(0,'.')
from valsearch import Val, get_spf
def rho(k,tmax=200):
    N=3*k*k; spf=get_spf(N+tmax+10)
    for t in range(1,tmax):
        C=list(range(3*k,N))+list(range(N+1,N+t+1)); V=Val(C,spf)
        r=V.find(3*k,k)
        if r: return t,r
def sigma(k,rh,tmax=300):
    N=3*k*k; spf=get_spf(N+tmax+10)
    for t in range(rh,tmax):
        C=list(range(3,3*k))+[N]+list(range(N+rh,N+t+1)); V=Val(C,spf)
        for y in range(3,3*k):
            r=V.find(y,k)
            if r: return t,(y,r)
if __name__=='__main__':
    for k in map(int,sys.argv[1:]):
        rh,w=rho(k); sg,w2=sigma(k,rh)
        print(k,'rho',rh,'sigma',sg,'rule f-3k^2 =',sg, ' red sol',sorted(set(w)), ' blue sol',w2[0],sorted(set(w2[1])),flush=True)
