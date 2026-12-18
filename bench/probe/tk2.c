#include "../../work/mldsa44-verify/src/x86_64/verify.c"
#include <stdio.h>
#include <stdlib.h>
#include <x86intrin.h>
#define D(n) void MLD_NAMESPACE(n)(int32_t*,const int32_t*,uint64_t*,const uint64_t*,uint64_t*,const uint64_t*);
D(pq_forward_k) D(pq_fw) D(pq_ft) D(pq_f0)
static uint64_t RC[64];
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
typedef void (*F)(int32_t*,const int32_t*,uint64_t*,const uint64_t*,uint64_t*,const uint64_t*);
static MLD_ALIGN int32_t z[256]; static uint64_t a[25];
static uint64_t med(F f){ static uint64_t s[2001]; for(int i=0;i<2001;i++){ uint64_t t=__rdtsc(); f(z,pq_forward_roots,a,RC,a,RC+8); s[i]=__rdtsc()-t;} qsort(s,2001,8,cmpu); return s[1000]; }
int main(void){ for(int r=0;r<3;r++){ uint64_t p=0; { static uint64_t s[2001]; for(int i=0;i<2001;i++){uint64_t t=__rdtsc(); MLD_NAMESPACE(pq_forward)(z,pq_forward_roots); s[i]=__rdtsc()-t;} qsort(s,2001,8,cmpu); p=s[1000]; }
  printf("plain=%lu copy-only=%lu wide2=%lu tiles2=%lu both=%lu\n",p,med(MLD_NAMESPACE(pq_f0)),med(MLD_NAMESPACE(pq_fw)),med(MLD_NAMESPACE(pq_ft)),med(MLD_NAMESPACE(pq_forward_k))); } }
