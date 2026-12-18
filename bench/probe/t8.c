#include "../../work/mldsa44-verify/src/x86_64/verify.c"
#include <stdio.h>
#include <stdlib.h>
#include <x86intrin.h>
#include "vec.h"
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
int main(void){ static uint64_t s[20001]; int r=0;
  for(int i=0;i<20001;i++){ _mm_lfence(); uint64_t t=__rdtsc(); r+=mldsa44_verify_x86_64(PK,MSG,SIG); _mm_lfence(); s[i]=__rdtsc()-t; }
  qsort(s,20001,8,cmpu); printf("ok=%d full=%lu\n",r==20001,s[10000]); return 0; }
