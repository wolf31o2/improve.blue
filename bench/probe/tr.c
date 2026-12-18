#include "../../work/mldsa44-verify/src/x86_64/verify.c"
#include <stdio.h>
#include <x86intrin.h>
#include "vec.h"
static uint64_t acc[200], last;
#define T(k) do{uint64_t t_=__rdtsc();acc[k]+=t_-last;last=__rdtsc();}while(0)
static uint64_t racc[8];
#define R(k) do{uint64_t t_=__rdtsc();racc[k]+=t_-rl;rl=__rdtsc();}while(0)
static void pq_rowT(pq_workspace *w, unsigned i, const uint8_t *pk)
{ uint64_t rl=__rdtsc();
  pq_slot *row = w->matrix.slot + 4*(i&1);
  mld_poly *a = &row[0].a;
  pq_collect(row,pk,i); R(0);
  MLD_NAMESPACE(pq_inverse)(row, pq_inverse_roots, &w->z); R(1);
  pq_subtract(a, pk + 32 + 320*i, w, (uint8_t *)&row[1].a); R(2);
  pq_pack(w->hash + 64 + 192*i, a, pq_hint_row(w,i)); R(3);
}
static void pq_runT(pq_workspace *w, const uint8_t *pk,
                               const uint8_t *msg, const uint8_t *sig)
{
  uint64_t *s = w->lanes, *t = w->matrix.tape;
  MLD_ALIGN uint64_t x[50];
  MLD_ALIGN uint64_t y[50], paused[50];
  unsigned k;
  memset(s,0,800);
  T(0);
  memcpy(x,sig,32);
  T(1);
  memset(x+4,0,168);
  T(2);
  x[4] = 31;
  T(3);
  x[16] = 1ULL << 63;
  T(4);
  MLD_NAMESPACE(pq_group)(s,pk,pq_headers[0]);
  T(5);
  pq_mixed(w,0,pk,2,x,0);
  T(6);
  pq_ball(w,x);
  T(7);
  pq_begin5(x,6,pk);
  T(8);
  pq_mixed(w,2,pk+272,2,x,0);
  T(9);
  pq_emit(w->matrix.slot+6,0,x);
  T(10);
  pq_mixed(w,4,pk+544,1,x,0);
  T(11);
  MLD_NAMESPACE(pq_group)(s,pk,pq_headers[1]);
  T(12);
  /* A7 begins at tick 10. Until then its 1120-byte slot holds
   * five SHAKE256 blocks and two intervening A6 rates. The fifth
   * block contains the final 88 key bytes and SHAKE padding. */
  {
    uint8_t *last = (uint8_t *)&w->matrix.slot[7];
    memcpy(last,pk+680,632);
    memset(last+632,0,48);
    last[632] = 31;
    last[679] = 128;
    pq_mixed(w,5,last,5,x,1);
    pq_emit(w->matrix.slot+6,1,(const uint64_t *)(last+680));
    pq_emit(w->matrix.slot+6,2,(const uint64_t *)(last+848));
  }
  T(13);
  pq_emit(w->matrix.slot+6,3,x);
  T(14);
  pq_rowT(w,0,pk);
  T(15);
  MLD_NAMESPACE(pq_group)(s,pk,pq_headers[2]);
  T(16);
  for (k = 8; k < 25; k++) s[4*k] = 0;
  T(17);
  for (k = 0; k < 4; k++)
  {
    uint64_t v;
    memcpy(&v,msg+8*k,8);
    s[4*(8+k)] |= v << 16;
    s[4*(9+k)] = v >> 48;
  }
  T(18);
  s[48] |= 31ULL << 16;
  T(19);
  s[64] = 1ULL << 63;
  T(20);
  pq_mixed(w,10,NULL,1,x,0);
  T(21);
  for (k = 0; k < 8; k++) memcpy(w->hash+8*k,s+4*k,8);
  T(22);
  pq_prepare(s,10,pk);
  T(23);
  pq_mixed(w,11,NULL,1,x,1);
  T(24);
  pq_emit(w->matrix.slot+6,4,x);
  T(25);
  pq_begin5(x,15,pk);
  T(26);
  pq_mixed(w,12,NULL,2,x,0);
  T(27);
  pq_step(w,14,NULL);
  T(28);
  pq_rowT(w,1,pk);
  T(29);
  pq_emit(w->matrix.slot+7,0,x);
  T(30);
  /* Finish A10 in the scalar path so all vector lanes can
   * start with the same rho and padding at tick 15. */
  pq_extract(y,s);
  T(31);
  for (k = 0; k < 4; k++)
  {
    uint64_t v;
    __m256i seed;
    memcpy(&v,pk+8*k,8);
    seed = _mm256_set1_epi64x((int64_t)v);
    memcpy(s+4*k,&seed,32);
  }
  T(32);
  memcpy(s+16,pq_headers[3],32);
  T(33);
  memset(s+20,0,640);
  T(34);
  for (k = 0; k < 4; k++) s[80+k] = 1ULL << 63;
  T(35);
  pq_mixed(w,15,NULL,2,y,0);
  T(36);
  pq_emit(w->matrix.slot+2,4,y);
  T(37);
  pq_step(w,17,NULL);
  T(38);
  /* Save A13 and A14 together. Resume A15 for its four
   * remaining blocks and absorb the first two digest blocks. */
  for (k = 0; k < 25; k++)
  {
    paused[2*k] = s[4*k];
    paused[2*k+1] = s[4*k+3];
    s[4*k+3] = x[k];
    s[4*k] = 0;
  }
  T(39);
  pq_steps(w,18,w->hash,2);
  T(40);
  pq_rowT(w,2,pk);
  T(41);
  for (k = 0; k < 25; k++) memcpy(s+4*k+1,paused+2*k,16);
  T(42);
  pq_steps(w,20,w->hash+272,2);
  T(43);
  pq_extract(t,s);
  T(44);
  pq_rowT(w,3,pk);
  T(45);
}

static const char *lab[]={"memset(s,0,800);","memcpy(x,sig,32);","memset(x+4,0,168);","x[4] = 31;","x[16] = 1ULL << 63;","MLD_NAMESPACE(pq_group)(s,pk,pq_headers[0]);","pq_mixed(w,0,pk,2,x,0);","pq_ball(w,x);","pq_begin5(x,6,pk);","pq_mixed(w,2,pk+272,2,x,0);","pq_emit(w->matrix.slot+6,0,x);","pq_mixed(w,4,pk+544,1,x,0);","MLD_NAMESPACE(pq_group)(s,pk,pq_headers[1]);","block}","pq_emit(w->matrix.slot+6,3,x);","pq_row(w,0,pk);","MLD_NAMESPACE(pq_group)(s,pk,pq_headers[2]);","for (k = 8; k < 25; k++) s[4*k] = 0;","block}","s[48] |= 31ULL << 16;","s[64] = 1ULL << 63;","pq_mixed(w,10,NULL,1,x,0);","for (k = 0; k < 8; k++) memcpy(w->hash+8*k,s+4*k,8);","pq_prepare(s,10,pk);","pq_mixed(w,11,NULL,1,x,1);","pq_emit(w->matrix.slot+6,4,x);","pq_begin5(x,15,pk);","pq_mixed(w,12,NULL,2,x,0);","pq_step(w,14,NULL);","pq_row(w,1,pk);","pq_emit(w->matrix.slot+7,0,x);","pq_extract(y,s);","block}","memcpy(s+16,pq_headers[3],32);","memset(s+20,0,640);","for (k = 0; k < 4; k++) s[80+k] = 1ULL << 63;","pq_mixed(w,15,NULL,2,y,0);","pq_emit(w->matrix.slot+2,4,y);","pq_step(w,17,NULL);","block}","pq_steps(w,18,w->hash,2);","pq_row(w,2,pk);","for (k = 0; k < 25; k++) memcpy(s+4*k+1,paused+2*k,16);","pq_steps(w,20,w->hash+272,2);","pq_extract(t,s);","pq_row(w,3,pk);"};
int main(void){ static pq_workspace w; int N=20000;
 for(int it=0;it<N+1000;it++){ if(it==1000){ for(int k=0;k<200;k++)acc[k]=0; for(int k=0;k<8;k++)racc[k]=0;}
  pq_hints(&w,SIG+MLDSA_SIG_H_OFFSET); pq_unpack(&w.z,SIG+MLDSA_SIG_Z_OFFSET); for(int i=0;i<4;i++)MLD_NAMESPACE(pq_forward)(w.z.vec[i].coeffs,pq_forward_roots);
  last=__rdtsc(); pq_runT(&w,PK,MSG,SIG); if(pq_finish(&w,SIG)!=0){printf("BAD\n");return 1;} }
 uint64_t tot=0; for(int k=0;k<46;k++){tot+=acc[k]/N; printf("%3d %6lu  %s\n",k,acc[k]/N,lab[k]);} printf("total %lu\n",tot); for(int k=0;k<4;k++)printf("row part %d: %lu\n",k,racc[k]/N/4); }
