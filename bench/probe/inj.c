#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <x86intrin.h>
typedef void (*fn)(void*,void*,void*,long,void*);
void inj0(void*,void*,void*,long,void*); void inj53(void*,void*,void*,long,void*); void inj106(void*,void*,void*,long,void*); void mix106(void*,void*,void*,long,void*);
static _Alignas(4096) uint8_t ws[3*4096], stk[3*4096];
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
static double t(fn f,long it){ uint64_t s[31]; uint8_t *rsp=stk+4096+128;
  for(int r=0;r<31;r++){ uint64_t t0=__rdtsc(); f(ws+256,ws+8192,rsp,it,rsp+700+96); s[r]=__rdtsc()-t0; }
  qsort(s,31,8,cmpu); return (double)s[15]/it; }
int main(void){ const long N=20160;
  for(int rep=0;rep<3;rep++){ double p=t(inj0,N), a=t(inj53,N), b=t(inj106,N), m=t(mix106,N);
    printf("mix-only=%.2f/op  plain=%.1f  +53 ops: %+.1f (%.2f/op)  +106 ops: %+.1f (%.2f/op)\n",m/106,p,a-p,(a-p)/53,b-p,(b-p)/106); }
  return 0; }
