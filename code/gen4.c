// gen4: identities 1/y = n1/x1 + n2/x2 + n3/x3 + n4/X with (X,n4) from a given list (X not in the x1<x2<x3 loop).
// input: k N S[0..N-1] P (X_1 n4_1 ... X_P n4_P) LIMIT col[0..N-1] (col of S) colX[0..P-1]
// prints only monochromatic ones (all same colour) when LIMIT>=0.
#include <stdio.h>
#include <stdlib.h>
typedef __int128 L;
static long long gcdll(long long a,long long b){while(b){long long t=a%b;a=b;b=t;}return a<0?-a:a;}
int main(){
  long long k; int N; if(scanf("%lld %d",&k,&N)!=2) return 1;
  long long *S=malloc(sizeof(long long)*N); for(int i=0;i<N;i++) if(scanf("%lld",&S[i])!=1) return 1;
  int P; if(scanf("%d",&P)!=1) return 1;
  long long *X=malloc(sizeof(long long)*P), *Q=malloc(sizeof(long long)*P);
  for(int i=0;i<P;i++) if(scanf("%lld %lld",&X[i],&Q[i])!=2) return 1;
  long long LIMIT; if(scanf("%lld",&LIMIT)!=1) return 1;
  int *col=malloc(sizeof(int)*N); for(int i=0;i<N;i++) if(scanf("%d",&col[i])!=1) return 1;
  int *colX=malloc(sizeof(int)*P); for(int i=0;i<P;i++) if(scanf("%d",&colX[i])!=1) return 1;
  long long cnt=0;
  for(int pi=0;pi<P;pi++){ long long Xv=X[pi], q=Q[pi]; int cx=colX[pi];
   long long K=k-q; if(K<3) continue;
   for(int iy=0;iy<N;iy++){ long long y=S[iy]; if(col[iy]!=cx) continue;
    // r0 = 1/y - q/X = (X - q*y)/(y*X)
    long long p0=Xv-q*y; if(p0<=0) continue; long long q0=y*Xv; long long g0=gcdll(p0,q0); p0/=g0; q0/=g0;
    for(int a=0;a<N;a++){ long long x1=S[a]; if(x1<=y) continue; if(col[a]!=cx) continue;
      // smallest x must satisfy K/x1 >= r0 -> x1 <= K*q0/p0
      if((L)x1*p0>(L)K*q0) break;
      for(int b=a+1;b<N;b++){ long long x2=S[b]; if(col[b]!=cx) continue;
        for(int c=b+1;c<N;c++){ long long x3=S[c]; if(col[c]!=cx) continue;
          for(long long n1=1;n1<=K-2;n1++){
            // r = r0 - n1/x1 = (p0*x1 - n1*q0)/(q0*x1)
            L pn=(L)p0*x1-(L)n1*q0; if(pn<=0) break; L qn=(L)q0*x1;
            long long m=K-n1;
            // n2 = (pn*x3 - m*qn)*x2 / (qn*(x3-x2))
            L num=(pn*(L)x3-(L)m*qn)*(L)x2; L den=qn*(L)(x3-x2);
            if(num<=0) continue; if(num%den) continue; L n2=num/den;
            if(n2>=1 && n2<=m-1){ printf("%lld 4 %lld %lld %lld %lld %lld %lld %lld %lld\n",y,x1,n1,x2,(long long)n2,x3,m-(long long)n2,Xv,q);
              if(LIMIT>=0 && ++cnt>=LIMIT) return 0; }
          }
        }
      }
    }
   }
  }
  return 0;
}
