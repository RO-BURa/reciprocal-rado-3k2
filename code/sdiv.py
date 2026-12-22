from sympy import divisors, primefactors
def S_div(k, B=3, J=3, I=3, smax=24):
    N3=3*k
    sm=[n for n in range(1,N3+1) if all(p<=B for p in primefactors(n))]
    base=set(sm)
    D=set()
    for j in range(1,J+1):
        for i in range(-I,I+1):
            v=j*k+i
            if v>0: D|=set(divisors(v))
    for p in primefactors(k): D.add(p)
    S=set(base)
    for d in D:
        for s in sm:
            if s>smax: break
            if d*s<=N3: S.add(d*s)
    return S|{k*c for c in S}
if __name__=='__main__':
    import sys
    k=int(sys.argv[1]); print(len(S_div(k)))
