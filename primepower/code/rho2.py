# rho2(k): least t>=1 with a two-value red solution a/(N-u) + (k-a)/(N+t) = 1/(3k), N=3k^2, 1<=a<=k-1, N-u>=3k
import sys
def rho2(k):
    N=3*k*k
    for t in range(1,10*k):
        for u in range(1,N-3*k+1):
            num=t*(N-u); den=3*k*(u+t)
            if num%den==0:
                a=num//den
                if 1<=a<=k-1: return t,u,a
if __name__=='__main__':
    for k in map(int,sys.argv[1:]): print(k,rho2(k))
