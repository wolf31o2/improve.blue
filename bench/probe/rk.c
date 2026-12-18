#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <x86intrin.h>
typedef void (*fn)(void*,void*,void*,long,void*);
#define F(k) void rk_##k(void*,void*,void*,long,void*);
F(plain) F(orig) F(full) F(k2) F(k3) F(k4) F(k6) F(k8)
static _Alignas(4096) uint8_t ws[3*4096], stk[3*4096];
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
/* returns ticks per 2-vector-round iteration */
static double t(fn f,long groups,long iters){ uint64_t s[31]; uint8_t *rsp=stk+4096+128, *x=rsp+700;
  for(int r=0;r<31;r++){ uint64_t t0=__rdtsc(); f(ws+256,ws+8192,rsp,groups,x+96); s[r]=__rdtsc()-t0; }
  qsort(s,31,8,cmpu); return (double)s[15]/iters; }
int main(void){ const long N=20160;
  for(int rep=0;rep<3;rep++){
    double p=t(rk_plain,N,N), o=t(rk_orig,N,N), f=t(rk_full,N,N);
    double k2=t(rk_k2,N/2,N), k3=t(rk_k3,N/3,N), k4=t(rk_k4,N/4,N), k6=t(rk_k6,N/6,N), k8=t(rk_k8,N/8,N);
    printf("plain=%.1f orig(0.5)=%+.1f%% k8(0.5625)=%+.1f%% k6(0.583)=%+.1f%% k4(0.625)=%+.1f%% k3(0.667)=%+.1f%% k2(0.75)=%+.1f%% full(1.0)=%+.1f%%  [vs orig: k8 %+.1f%% k6 %+.1f%% k4 %+.1f%%]\n",
      p,100*(o/p-1),100*(k8/p-1),100*(k6/p-1),100*(k4/p-1),100*(k3/p-1),100*(k2/p-1),100*(f/p-1),100*(k8/o-1),100*(k6/o-1),100*(k4/o-1)); }
  return 0; }
