#include "../../work/mldsa44-verify/src/x86_64/verify.c"
#include <stdio.h>
#include <stdlib.h>
#include <x86intrin.h>
#include "vec.h"
static inline uint64_t tic(void){_mm_lfence();return __rdtsc();}
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
#define MED(N,stmt) ({static uint64_t s_[N];for(int i_=0;i_<N;i_++){uint64_t t0=tic();stmt;s_[i_]=tic()-t0;}qsort(s_,N,8,cmpu);s_[N/2];})
static pq_workspace w;
static void pre(void){pq_hints(&w,SIG+MLDSA_SIG_H_OFFSET); pq_unpack(&w.z,SIG+MLDSA_SIG_Z_OFFSET); for(int i=0;i<4;i++)MLD_NAMESPACE(pq_forward)(w.z.vec[i].coeffs,pq_forward_roots);}
int main(void){
  int r=0;
  uint64_t full=MED(20001,r+=mldsa44_verify_x86_64(PK,MSG,SIG));
  uint64_t tpre=MED(20001,pre());
  uint64_t fwd=MED(20001,MLD_NAMESPACE(pq_forward)(w.z.vec[0].coeffs,pq_forward_roots));
  pre();
  uint64_t run=MED(20001,pq_run(&w,PK,MSG,SIG));
  uint64_t fin=MED(20001,pq_finish(&w,SIG));
  uint64_t row=MED(20001,pq_row(&w,3,PK));
  uint64_t one=MED(20001,pq_single(w.matrix.tape));
  printf("ok=%d full=%lu pre=%lu fwd1=%lu run=%lu finish=%lu row=%lu single=%lu\n",r==20001,full,tpre,fwd,run,fin,row,one);
  return 0;}
