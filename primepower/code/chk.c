// chk: complete search for 1/y = 1/x_1+...+1/x_k with y < x_i, all x_i and y in a set C (repetition allowed).
// input: k N C[0..N-1] (sorted ascending) M y_1..y_M BUDGET
// output per y:  F y x1 ... xk  (solution) | N y (no solution) | B y (budget exceeded) | O y (overflow, inconclusive)
// Two complete strategies: descending x with prefix valuation test, then ascending x with suffix valuation test.
// Valuation test: remaining sum a/q, p^e || q  =>  some still-allowed element has v_p >= e.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned __int128 U;
static int k,N; static long long *C; static long long BUDGET, nodes; static int ovf, bud;
static int NP,*primes,*pidx,**pre,**suf,*maxe;
static long long xs[1024]; static int depth, lo_idx; static long long xmin,xmax;
static int cand[8192], ncand;
static const U LIM=((U)1)<<100;
static U gcdU(U a,U b){ while(b){U t=a%b;a=b;b=t;} return a; }
static int isin(long long v){ int lo=0,hi=N-1; while(lo<=hi){int m=(lo+hi)/2; if(C[m]==v) return 1; if(C[m]<v) lo=m+1; else hi=m-1;} return 0; }
static int ub(long long v){ int lo=0,hi=N; while(lo<hi){int m=(lo+hi)/2; if(C[m]<=v) lo=m+1; else hi=m;} return lo; } // first idx with C>v
static int lb(long long v){ int lo=0,hi=N; while(lo<hi){int m=(lo+hi)/2; if(C[m]<v) lo=m+1; else hi=m;} return lo; }  // first idx with C>=v
static void addc(int pi){ for(int j=0;j<ncand;j++) if(cand[j]==pi) return; cand[ncand++]=pi; }
static void addcand(long long v){ for(int i=0;i<NP && (long long)primes[i]*primes[i]<=v;i++) if(v%primes[i]==0){ addc(i); while(v%primes[i]==0) v/=primes[i]; } if(v>1) addc(pidx[v]); }
static int testq(U q,int idx,int desc){
  for(int j=0;j<ncand && q>1;j++){ int pi=cand[j]; long long p=primes[pi]; int e=0; while(q%p==0){q/=p;e++;}
    if(e){ if(e>maxe[pi]) return 0; if(desc){ if(pre[pi][e]>idx) return 0; } else { if(suf[pi][e]<idx) return 0; } } }
  if(q!=1){ fprintf(stderr,"internal: stray prime\n"); exit(3);} return 1; }
// failure memo
#define HB 21
typedef struct { U a,q; int j,i; int used; } E; static E *H; static int GEN=0; static long long ycur;
static unsigned long long hsh(U a,U q,int j,int i){ unsigned long long h=(unsigned long long)a*0x9E3779B97F4A7C15ULL ^ (unsigned long long)(a>>64)*0xC2B2AE3D27D4EB4FULL; h^=(unsigned long long)q*0x165667B19E3779F9ULL ^ (unsigned long long)(q>>64)*0x27D4EB2F165667C5ULL; h^=(unsigned long long)j*0x85EBCA77ULL ^ (unsigned long long)i*0xC2B2AE3DULL*31; h^=h>>29; h*=0xBF58476D1CE4E5B9ULL; h^=h>>32; return h&((1ULL<<HB)-1); }
static int memo_has(U a,U q,int j,int i){ E*e=&H[hsh(a,q,j,i)]; return e->used==GEN && e->a==a && e->q==q && e->j==j && e->i==i; }
static void memo_put(U a,U q,int j,int i){ E*e=&H[hsh(a,q,j,i)]; e->a=a; e->q=q; e->j=j; e->i=i; e->used=GEN; }
static int desc(U a,U q,int j,int hi){
  if(++nodes>BUDGET){ bud=1; return 0; }
  if(hi<lo_idx) return 0;
  if(a*(U)C[hi] < (U)j*q) return 0;            // r >= j/C[hi]
  if(a*(U)xmin > (U)j*q) return 0;             // r <= j/xmin
  int sc=ncand;
  if(!testq(q,hi,1)) return 0;
  if(j==1){ if(a==1 && q<=(U)C[hi] && q>(U)ycur && isin((long long)q)){ xs[depth++]=(long long)q; return 1;} return 0; }
  if(memo_has(a,q,j,hi)) return 0;
  U lo=((U)j*q + a-1)/a; U hiv;
  if(a*(U)xmin > (U)(j-1)*q) hiv=(q*(U)xmin)/(a*(U)xmin-(U)(j-1)*q); else hiv=(U)C[hi];
  int i=hi; if(hiv<(U)C[hi]){ int t=ub((long long)hiv)-1; if(t<i) i=t; }
  for(;i>=lo_idx && (U)C[i]>=lo;i--){ long long x=C[i]; U na=a*(U)x-q, nq=q*(U)x; if(nq>=LIM){ ovf=1; continue; }
    U g=gcdU(na,nq); na/=g; nq/=g; xs[depth++]=x; addcand(x);
    if(desc(na,nq,j-1,i)) return 1; depth--; ncand=sc; if(bud) return 0; }
  memo_put(a,q,j,hi); return 0; }
static int asc(U a,U q,int j,int i0){
  if(++nodes>BUDGET){ bud=1; return 0; }
  if(i0>=N) return 0;
  if(a*(U)C[i0] > (U)j*q) return 0;            // r <= j/C[i0]
  if(a*(U)xmax < (U)j*q) return 0;             // r >= j/xmax
  int sc=ncand;
  if(!testq(q,i0,0)) return 0;
  if(j==1){ if(a==1 && q>=(U)C[i0] && q<=(U)xmax && isin((long long)q)){ xs[depth++]=(long long)q; return 1;} return 0; }
  if(memo_has(a,q,j,-1-i0)) return 0;
  U lov; if(a*(U)xmax > (U)(j-1)*q){ U d=a*(U)xmax-(U)(j-1)*q; lov=(q*(U)xmax + d-1)/d; } else lov=(U)C[i0];
  U hiv=((U)j*q)/a;
  int i=i0; if(lov>(U)C[i0]){ if(lov>(U)xmax) return 0; int t=lb((long long)lov); if(t>i) i=t; }
  for(;i<N && (U)C[i]<=hiv;i++){ long long x=C[i]; U na=a*(U)x-q, nq=q*(U)x; if(nq>=LIM){ ovf=1; continue; }
    if(a*(U)x<=q) continue;
    U g=gcdU(na,nq); na/=g; nq/=g; xs[depth++]=x; addcand(x);
    if(asc(na,nq,j-1,i)) return 1; depth--; ncand=sc; if(bud) return 0; }
  memo_put(a,q,j,-1-i0); return 0; }
int main(){
  if(scanf("%d %d",&k,&N)!=2) return 1; C=malloc(sizeof(long long)*(N+1)); for(int i=0;i<N;i++) if(scanf("%lld",&C[i])!=1) return 1;
  int M; if(scanf("%d",&M)!=1) return 1; long long *Y=malloc(sizeof(long long)*(M+1)); for(int i=0;i<M;i++) if(scanf("%lld",&Y[i])!=1) return 1;
  if(scanf("%lld",&BUDGET)!=1) return 1;
  long long mx=C[N-1]; char*sv=calloc(mx+2,1); primes=malloc(sizeof(int)*(mx+2)); pidx=malloc(sizeof(int)*(mx+2)); NP=0;
  for(long long i=2;i<=mx;i++) if(!sv[i]){ pidx[i]=NP; primes[NP++]=i; for(long long j=i*i;j<=mx;j+=i) sv[j]=1; }
  maxe=calloc(NP,sizeof(int)); int **ve=malloc(sizeof(int*)*NP);
  // valuations per element
  int *vv=malloc(sizeof(int)*N);
  for(int pi=0;pi<NP;pi++){ long long p=primes[pi]; int me=0; for(int i=0;i<N;i++){ long long v=C[i]; int e=0; while(v%p==0){v/=p;e++;} vv[i]=e; if(e>me) me=e; }
    maxe[pi]=me;
    if(pi==0){ pre=malloc(sizeof(int*)*NP); suf=malloc(sizeof(int*)*NP); }
    pre[pi]=malloc(sizeof(int)*(me+2)); suf[pi]=malloc(sizeof(int)*(me+2));
    for(int e=0;e<=me+1;e++){ pre[pi][e]=N; suf[pi][e]=-1; }
    for(int i=0;i<N;i++) for(int e=0;e<=vv[i];e++){ if(pre[pi][e]>i) pre[pi][e]=i; if(suf[pi][e]<i) suf[pi][e]=i; } }
  H=calloc(1ULL<<HB,sizeof(E));
  for(int t=0;t<M;t++){ long long y=Y[t]; ycur=y; lo_idx=ub(y); if(lo_idx>=N){ printf("N %lld\n",y); continue; }
    xmin=C[lo_idx]; xmax=C[N-1]; int res=-1;
    for(int s=0;s<2 && res<0;s++){
      GEN++; nodes=0; bud=0; ovf=0; depth=0; ncand=0; addcand(y);
      int r = s==0 ? desc(1,(U)y,k,N-1) : asc(1,(U)y,k,lo_idx);
      if(r){ printf("F %lld",y); for(int i=0;i<depth;i++) printf(" %lld",xs[i]); printf("\n"); res=1; }
      else if(!bud && !ovf){ printf("N %lld\n",y); res=0; }
      else if(!bud && ovf){ res=-2; }
    }
    if(res==-1) printf("B %lld\n",y); else if(res==-2) printf("O %lld\n",y);
    fflush(stdout); }
  return 0; }
