#include "../../work/mldsa44-verify/src/x86_64/verify.c"
#include <stdio.h>
#include <stdlib.h>
#include <x86intrin.h>
uint64_t *pq_kx; const uint64_t *pq_krc;
typedef void (*FI)(pq_slot*,const int32_t*,mld_polyvecl*);
typedef void (*FS)(int32_t*,const uint8_t*,const uint16_t*,const uint16_t*,const uint8_t*);
#define DI(n) void MLD_NAMESPACE(n)(pq_slot*,const int32_t*,mld_polyvecl*);
#define DS(n) void MLD_NAMESPACE(n)(int32_t*,const uint8_t*,const uint16_t*,const uint16_t*,const uint8_t*);
DI(pq_inv0) DI(pq_invt) DI(pq_invw) DS(pq_sp0) DS(pq_spl)
static const uint64_t RC[24]={0x0000000000000001ULL,0x0000000000008082ULL,0x800000000000808aULL,0x8000000080008000ULL,0x000000000000808bULL,0x0000000080000001ULL,0x8000000080008081ULL,0x8000000000008009ULL,0x000000000000008aULL,0x0000000000000088ULL,0x0000000080008009ULL,0x000000008000000aULL,0x000000008000808bULL,0x800000000000008bULL,0x8000000000008089ULL,0x8000000000008003ULL,0x8000000000008002ULL,0x8000000000000080ULL,0x000000000000800aULL,0x800000008000000aULL,0x8000000080008081ULL,0x8000000000008080ULL,0x0000000080000001ULL,0x8000000080008008ULL};
static uint64_t RCX[24*16];
static const int RO[25]={0,1,62,28,27,36,44,6,55,20,3,10,43,25,39,41,45,15,21,8,18,2,61,56,14};
static uint64_t rol(uint64_t v,int n){return n?(v<<n)|(v>>(64-n)):v;}
static void round1(uint64_t*A,uint64_t rc){uint64_t C[5],D[5],B[25];
 for(int x=0;x<5;x++)C[x]=A[x]^A[x+5]^A[x+10]^A[x+15]^A[x+20];
 for(int x=0;x<5;x++)D[x]=C[(x+4)%5]^rol(C[(x+1)%5],1);
 for(int x=0;x<5;x++)for(int y=0;y<5;y++)B[y+5*((2*x+3*y)%5)]=rol(A[x+5*y]^D[x],RO[x+5*y]);
 for(int x=0;x<5;x++)for(int y=0;y<5;y++)A[x+5*y]=B[x+5*y]^(~B[(x+1)%5+5*y]&B[(x+2)%5+5*y]);
 A[0]^=rc;}
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
static MLD_ALIGN pq_slot row[8]; static mld_polyvecl z; static MLD_ALIGN int32_t acoef[256]; static MLD_ALIGN uint8_t win[1024],neg[1024]; static uint16_t off[39],msk[39];
static uint64_t st[25];
static void ci(FI f){f(row,pq_inverse_roots,&z);} 
static void cs(FS f){f(acoef,win,off,msk,neg);}
#define MED(stmt) ({ static uint64_t s_[3001]; for(int i_=0;i_<3001;i_++){uint64_t t0=__rdtsc(); stmt; s_[i_]=__rdtsc()-t0;} qsort(s_,3001,8,cmpu); s_[1500]; })
static int rounds_of(void (*call)(void)){ uint64_t a[25],r[25]; for(int i=0;i<25;i++)a[i]=r[i]=0x9e3779b97f4a7c15ULL*(i+1);
  pq_kx=a; pq_krc=RCX; call(); for(int n=1;n<=300;n++){ round1(r,RCX[n-1]); if(!memcmp(a,r,200)) return n; } return -1; }
static FI gi; static FS gs; static void callI(void){ci(gi);} static void callS(void){cs(gs);}
int main(void){ for(int i=0;i<24*16;i++)RCX[i]=RC[i%24];
  for(int k=0;k<39;k++){off[k]=320-6*k; msk[k]=0xffff;}
  pq_kx=st; pq_krc=RCX;
  gi=MLD_NAMESPACE(pq_invt); int ni=rounds_of(callI); gi=MLD_NAMESPACE(pq_invw); int nw=rounds_of(callI);
  gs=MLD_NAMESPACE(pq_spl); int ns=rounds_of(callS);
  printf("rounds: inv_tiles=%d inv_wide=%d sparse_loop=%d (-1 = mismatch)\n",ni,nw,ns);
  for(int rep=0;rep<2;rep++){ pq_kx=st; pq_krc=RCX;
    uint64_t ip=MED(MLD_NAMESPACE(pq_inverse)(row,pq_inverse_roots,&z)), i0=MED(ci(MLD_NAMESPACE(pq_inv0))), it=MED(ci(MLD_NAMESPACE(pq_invt))), iw=MED(ci(MLD_NAMESPACE(pq_invw)));
    uint64_t sp=MED(MLD_NAMESPACE(pq_sparse)(acoef,win,off,msk,neg)), s0=MED(cs(MLD_NAMESPACE(pq_sp0))), sl=MED(cs(MLD_NAMESPACE(pq_spl)));
    uint64_t one=MED(mld_keccakf1600_permute(st));
    printf("standalone/round=%.1f | inv plain=%lu copy=%lu tiles=%lu (%.1f/round) wide=%lu (%.1f/round) | sparse plain=%lu copy=%lu loop=%lu (%.1f/round)\n",
      one/24.0, ip,i0,it,(double)(it-i0)/ni,iw,(double)(iw-i0)/nw, sp,s0,sl,(double)(sl-s0)/ns); }
  return 0; }
