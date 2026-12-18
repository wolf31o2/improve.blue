#include "../../work/mldsa44-verify/src/x86_64/verify.c"
#include <stdio.h>
#include <stdlib.h>
#include <x86intrin.h>
uint64_t *pq_kx; const uint64_t *pq_krc;
typedef void (*FI)(pq_slot*,const int32_t*,mld_polyvecl*);
#define DI(n) void MLD_NAMESPACE(n)(pq_slot*,const int32_t*,mld_polyvecl*);
DI(pq_inv0) DI(pq_inv2) DI(pq_inv4) DI(pq_inv6)
static const uint64_t RC[24]={0x0000000000000001ULL,0x0000000000008082ULL,0x800000000000808aULL,0x8000000080008000ULL,0x000000000000808bULL,0x0000000080000001ULL,0x8000000080008081ULL,0x8000000000008009ULL,0x000000000000008aULL,0x0000000000000088ULL,0x0000000080008009ULL,0x000000008000000aULL,0x000000008000808bULL,0x800000000000008bULL,0x8000000000008089ULL,0x8000000000008003ULL,0x8000000000008002ULL,0x8000000000000080ULL,0x000000000000800aULL,0x800000008000000aULL,0x8000000080008081ULL,0x8000000000008080ULL,0x0000000080000001ULL,0x8000000080008008ULL};
static uint64_t RCX[24*64];
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
static MLD_ALIGN pq_slot row[8]; static mld_polyvecl z; static uint64_t st[25];
#define MED(stmt) ({ static uint64_t s_[4001]; for(int i_=0;i_<4001;i_++){pq_kx=st;pq_krc=RCX;uint64_t t0=__rdtsc(); stmt; s_[i_]=__rdtsc()-t0;} qsort(s_,4001,8,cmpu); s_[2000]; })
int main(void){ for(int i=0;i<24*64;i++)RCX[i]=RC[i%24];
  for(int rep=0;rep<5;rep++){
    uint64_t one=MED(mld_keccakf1600_permute(st));
    uint64_t c0=MED(MLD_NAMESPACE(pq_inv0)(row,pq_inverse_roots,&z)), c2=MED(MLD_NAMESPACE(pq_inv2)(row,pq_inverse_roots,&z)),
             c4=MED(MLD_NAMESPACE(pq_inv4)(row,pq_inverse_roots,&z)), c6=MED(MLD_NAMESPACE(pq_inv6)(row,pq_inverse_roots,&z));
    printf("standalone/round=%.1f inv copy=%lu | 8r %+ld (%.1f/r) | 16r %+ld (%.1f/r) | 24r %+ld (%.1f/r)\n", one/24.0, c0,
      (long)(c2-c0),(c2-c0)/8.0,(long)(c4-c0),(c4-c0)/16.0,(long)(c6-c0),(c6-c0)/24.0); }
  return 0; }
