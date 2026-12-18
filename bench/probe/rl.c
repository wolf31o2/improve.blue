#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <x86intrin.h>
typedef void (*fn)(void*,void*,void*,long,void*);
#define F(n) void n(void*,void*,void*,long,void*);
F(r0) F(r125) F(r25) F(r333) F(r5) F(r625) F(r75)
static _Alignas(4096) uint8_t ws[3*4096], stk[3*4096];
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
static double t(fn f,long it){ uint64_t s[31]; uint8_t *rsp=stk+4096+128;
  for(int r=0;r<31;r++){ uint64_t t0=__rdtsc(); f(ws+256,ws+8192,rsp,it,rsp+700+96); s[r]=__rdtsc()-t0; }
  qsort(s,31,8,cmpu); return (double)s[15]/it; }
int main(void){ const long N=12000;
  struct {fn f; int k,m; const char*n;} c[]={{r125,4,1,"0.125"},{r25,2,1,"0.25"},{r333,3,2,"0.333"},{r5,1,1,"0.5"},{r625,4,5,"0.625"},{r75,2,3,"0.75"}};
  for(int rep=0;rep<3;rep++){ double p=t(r0,N); printf("plain/pair=%.1f |",p);
    for(int i=0;i<6;i++){ double v=t(c[i].f,N/c[i].k); double extra=v-p*c[i].k; printf(" rate %s: %.1f/scalar-round",c[i].n,extra/c[i].m);} printf("\n"); }
  return 0; }
