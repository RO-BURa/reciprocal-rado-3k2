# Clause generation restricted to a candidate set S, solutions with <=3 distinct x values.
# 1/y = sum n_i/x_i, sum n_i = k, n_i >= 1.
from fractions import Fraction as F
from itertools import combinations
from pysat.solvers import Cadical153

def clauses(S, k, maxdist=3):
    S = sorted(set(S))
    out = []
    Sset=set(S)
    for y in S:
        t = F(1, y)
        cand = [x for x in S if x > y and x <= k*y]  # each x in (y, ky] (x=y impossible for k>=2)
        # 1 distinct: x = k*y
        if k*y in Sset: out.append(((y,), (k*y,), (k,)))
        # 2 distinct: n1/x1 + n2/x2 = t, n1+n2=k  -> n1(1/x1-1/x2) = t - k/x2
        for x1, x2 in combinations(cand, 2):
            d = F(1, x1) - F(1, x2)
            n1 = (t - F(k, x2)) / d
            if n1.denominator == 1 and 1 <= n1 <= k-1:
                out.append(((y,), (x1, x2), (int(n1), k-int(n1))))
        if maxdist >= 3:
            for x1, x2, x3 in combinations(cand, 3):
                # n1/x1+n2/x2+n3/x3 = t, n1+n2+n3=k ; loop n1
                for n1 in range(1, k-1):
                    r = t - F(n1, x1)
                    m = k - n1
                    d = F(1, x2) - F(1, x3)
                    n2 = (r - F(m, x3)) / d
                    if n2.denominator == 1 and 1 <= n2 <= m-1:
                        out.append(((y,), (x1, x2, x3), (n1, int(n2), m-int(n2))))
    return out

def solve(S, k, fixed=None, maxdist=3, core=False):
    S = sorted(set(S)); idx = {v: i+1 for i, v in enumerate(S)}
    cls = clauses(S, k, maxdist)
    sol = Cadical153()
    sel = []
    for i, (ys, xs, ns) in enumerate(cls):
        vs = [idx[v] for v in ys + xs]
        a = len(S) + 1 + i
        sel.append(a)
        sol.add_clause([v for v in vs] + [-a])
        sol.add_clause([-v for v in vs] + [-a])
    assum = list(sel)
    if fixed:
        for v, c in fixed.items(): assum.append(idx[v] if c else -idx[v])
    r = sol.solve(assumptions=assum)
    res = {'sat': r, 'nclauses': len(cls)}
    if r:
        m = sol.get_model(); res['model'] = {v: m[idx[v]-1] > 0 for v in S}
    elif core:
        c = set(sol.get_core()); res['core'] = [cls[i] for i, a in enumerate(sel) if a in c]
        res['corefix'] = [v for v in (fixed or {}) if idx[v] in c or -idx[v] in c]
    return res
