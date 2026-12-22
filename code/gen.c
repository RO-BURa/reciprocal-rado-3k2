// gen: read k, then N, then N sorted ints (set S). Output clauses with <=3 distinct x values.
// line format: y d x1 n1 ... xd nd     meaning 1/y = sum n_i/x_i, sum n_i = k
#include <stdio.h>
#include <stdlib.h>
typedef __int128 L;
static int idxof(long long*S,int N,long long v){int lo=0,hi=N-1;while(lo<=hi){int m=(lo+hi)/2;if(S[m]==v)return m;if(S[m]<v)lo=m+1;else hi=m-1;}return -1;}
static long long gcdll(long long a,long long b){while(b){long long t=a%b;a=b;b=t;}return a<0?-a:a;}
int main(){
  long long k; int N; if(scanf("%lld %d",&k,&N)!=2) return 1;
  long long *S=malloc(sizeof(long long)*N); for(int i=0;i<N;i++) if(scanf("%lld",&S[i])!=1) return 1;
  // optional: LIMIT then colouring (N values 0/1) -> print only monochromatic clauses, at most LIMIT
  int *col=NULL; long long LIMIT=-1, cnt=0;
  if(scanf("%lld",&LIMIT)==1){ col=malloc(sizeof(int)*N); for(int i=0;i<N;i++) if(scanf("%d",&col[i])!=1) return 2; }
  for(int iy=0;iy<N;iy++){ long long y=S[iy];
    for(int a=iy+1;a<N;a++){ long long x1=S[a]; if(x1>k*y) break;
      if(x1==k*y){ if(!col || (col[iy]==col[a])){ printf("%lld 1 %lld %lld\n",y,x1,k); if(col && ++cnt>=LIMIT) return 0;} }
      for(int b=a+1;b<N;b++){ long long x2=S[b];
        // 2 distinct: n1/x1+n2/x2=1/y, n1+n2=k -> n1 = (x1*(x2 - k*y)) / (y*(x2-x1))
        { L num=(L)x1*((L)x2-(L)k*y); L den=(L)y*(x2-x1);
          if(num>0 && num%den==0){ L n1=num/den; if(n1>=1 && n1<=k-1 && (!col || (col[iy]==col[a] && col[a]==col[b]))){ printf("%lld 2 %lld %lld %lld %lld\n",y,x1,(long long)n1,x2,k-(long long)n1); if(col && ++cnt>=LIMIT) return 0;}} }
        if(col && !(col[iy]==col[a] && col[a]==col[b])) continue;
        for(int c=b+1;c<N;c++){ long long x3=S[c]; if(col && col[c]!=col[a]) continue;
          for(long long n1=1;n1<=k-2;n1++){
            // r = 1/y - n1/x1 = (x1 - n1*y)/(y*x1)
            long long p=x1-n1*y; if(p<=0) break; long long q=y*x1; long long g=gcdll(p,q); p/=g; q/=g;
            long long m=k-n1;
            // n2 = (p*x3 - m*q)*x2 / (q*(x3-x2))
            L num=((L)p*x3-(L)m*q)*(L)x2; L den=(L)q*(x3-x2);
            if(num<=0) continue; if(num%den) continue; L n2=num/den;
            if(n2>=1 && n2<=m-1){ printf("%lld 3 %lld %lld %lld %lld %lld %lld\n",y,x1,n1,x2,(long long)n2,x3,m-(long long)n2); if(col && ++cnt>=LIMIT) return 0;}
          }
        }
      }
    }
  }
  return 0;
}
