// enum: exhaustive search for solutions of 1/y = 1/x_1+...+1/x_k (x_i in [1,n], repetition allowed).
// input: k n mode [col_1..col_n]
// mode 0: enumerate all solutions on [1,n] (no colouring), print distinct value set per solution (deduped by caller)
// mode 1: colouring given (0/1 for 1..n); print first monochromatic solution and exit; print NONE if none.
// mode 2: colouring given; print all monochromatic solutions.
// output line: y m v1 c1 ... vm cm  (distinct x values with multiplicities)
#include <stdio.h>
#include <stdlib.h>
typedef __int128 L;
static int k,n,mode,*col; static long long found=0;
static long long xs[256]; static int depth;
static L gcdL(L a,L b){ if(a<0)a=-a; while(b){L t=a%b;a=b;b=t;} return a; }
static int ycur, ccur;
static void out(){
  printf("%d",ycur); int m=0; for(int i=0;i<k;i++) if(i==0||xs[i]!=xs[i-1]) m++;
  printf(" %d",m);
  for(int i=0;i<k;){ int j=i; while(j<k&&xs[j]==xs[i]) j++; printf(" %lld %d",xs[i],j-i); i=j; }
  printf("\n"); found++;
  if(mode==1){ fflush(stdout); exit(0);} }
// remaining sum p/q with j terms, next x >= lo
static void rec(L p,L q,int j,long long lo){
  if(j==1){ if(q%p) return; L x=q/p; if(x<lo||x>n) return; if(col && col[x]!=ccur) return; xs[depth]=x; out(); return; }
  // x >= ceil(q/p), x <= floor(j*q/p)
  L a=(q+p-1)/p; if(a<lo) a=lo; L b=(L)j*q/p; if(b>n) b=n;
  for(L x=a;x<=b;x++){ if(col && col[x]!=ccur) continue;
    L np=p*x-q, nq=q*x; if(np<=0) continue; L g=gcdL(np,nq); np/=g; nq/=g;
    xs[depth]=x; depth++; rec(np,nq,j-1,x); depth--; }
}
int main(){ if(scanf("%d %d %d",&k,&n,&mode)!=3) return 1; col=NULL;
  if(mode>0){ col=malloc(sizeof(int)*(n+1)); for(int i=1;i<=n;i++) if(scanf("%d",&col[i])!=1) return 2; }
  for(int y=1;y<=n;y++){ ycur=y; if(col) ccur=col[y]; depth=0; rec(1,y,k,y+1); }
  if(mode==1) printf("NONE\n");
  return 0; }
