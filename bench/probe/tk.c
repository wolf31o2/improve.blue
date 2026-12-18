#include "../../work/mldsa44-verify/src/x86_64/verify.c"
#include <stdio.h>
#include <stdlib.h>
#include <x86intrin.h>
void MLD_NAMESPACE(pq_forward_k)(int32_t*,const int32_t*,uint64_t*,const uint64_t*,uint64_t*,const uint64_t*);
static const uint64_t RC[24]={0x0000000000000001ULL,0x0000000000008082ULL,0x800000000000808aULL,0x8000000080008000ULL,0x000000000000808bULL,0x0000000080000001ULL,0x8000000080008081ULL,0x8000000000008009ULL,0x000000000000008aULL,0x0000000000000088ULL,0x0000000080008009ULL,0x000000008000000aULL,0x000000008000808bULL,0x800000000000008bULL,0x8000000000008089ULL,0x8000000000008003ULL,0x8000000000008002ULL,0x8000000000000080ULL,0x000000000000800aULL,0x800000008000000aULL,0x8000000080008081ULL,0x8000000000008080ULL,0x0000000080000001ULL,0x8000000080008008ULL};
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
int main(void){
  static MLD_ALIGN int32_t z[3][256], r[3][256];
  uint64_t a[25],b[25],ra[25],rb[25];
  srand(1); int bad=0;
  for(int it=0;it<200;it++){
    for(int k=0;k<3;k++)for(int i=0;i<256;i++){ z[k][i]=r[k][i]=(rand()%(2*131072))-131072; }
    for(int i=0;i<25;i++){ ra[i]=a[i]=((uint64_t)rand()<<33)^rand(); rb[i]=b[i]=((uint64_t)rand()<<33)^rand(); }
    MLD_NAMESPACE(pq_forward_k)(z[0],pq_forward_roots,a,RC+0,a,RC+8);
    MLD_NAMESPACE(pq_forward_k)(z[1],pq_forward_roots,a,RC+16,b,RC+0);
    MLD_NAMESPACE(pq_forward_k)(z[2],pq_forward_roots,b,RC+8,b,RC+16);
    for(int k=0;k<3;k++) MLD_NAMESPACE(pq_forward)(r[k],pq_forward_roots);
    mld_keccakf1600_permute(ra); mld_keccakf1600_permute(rb);
    bad|=memcmp(z,r,sizeof z)!=0; bad|=memcmp(a,ra,200)!=0; bad|=memcmp(b,rb,200)!=0;
  }
  printf("correct=%d\n",!bad);
  uint64_t s1[2001],s2[2001];
  for(int rep=0;rep<3;rep++){
  for(int i=0;i<2001;i++){ uint64_t t=__rdtsc(); MLD_NAMESPACE(pq_forward)(r[0],pq_forward_roots); s1[i]=__rdtsc()-t;
    t=__rdtsc(); MLD_NAMESPACE(pq_forward_k)(z[0],pq_forward_roots,a,RC,a,RC+8); s2[i]=__rdtsc()-t; }
  qsort(s1,2001,8,cmpu); qsort(s2,2001,8,cmpu);
  printf("fwd=%lu fwd_k=%lu (+%ld ticks for 16 rounds; single perm ~= 24 rounds)\n",s1[1000],s2[1000],(long)s2[1000]-(long)s1[1000]); }
  return bad; }
