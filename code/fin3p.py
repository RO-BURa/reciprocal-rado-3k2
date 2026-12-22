# final blue identity for k=3p in the extremal colouring:
# 1/y = n1/(27 j) + n2/(a p) + n3/(b p) + c'p/(3k^2),   all denominators in [3,3k-1]
import sys
from fractions import Fraction as F
k=int(sys.argv[1]); p=k//3; N3=3*k
found=[]
for y in range(3,40):
  for cp in (1,2):
    rem0=F(1,y)-F(cp*p,3*k*k); cnt0=k-cp*p
    for j in range(1,N3//27):
      s1=27*j
      if s1<=y: continue
      for a in range(1,9):
        for b in range(a+1,9):
          s2=a*p; s3=b*p
          if s2<=y: continue
          # n1/s1 + n2/s2 + n3/s3 = rem0, n1+n2+n3=cnt0 ; loop n1
          for n1 in range(1,cnt0-1):
            r=rem0-F(n1,s1); m=cnt0-n1
            if r<=0: break
            n2=(r-F(m,s3))/(F(1,s2)-F(1,s3))
            if n2.denominator==1 and 1<=n2<=m-1:
              found.append((y,cp,(n1,s1),(int(n2),s2),(m-int(n2),s3))); break
        if len(found)>3: break
      if len(found)>3: break
    if len(found)>3: break
  if len(found)>3: break
for f in found: print(f)
print(len(found))
