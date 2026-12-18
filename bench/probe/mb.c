#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <x86intrin.h>
/* rdi lanes, rsi iota, rdx stack frame, rcx count, r8 scalar banks */
#define F(k) void mb_##k(void*,void*,void*,long,void*);
F(plain) F(orig) F(half) F(full)
static _Alignas(64) uint8_t lanes[4096], iota[4096], frame[4096], xs[2048];
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
typedef void (*fn)(void*,void*,void*,long,void*);
static double t(fn f){ uint64_t s[31]; const long n=20000;
  for(int r=0;r<31;r++){ uint64_t t0=__rdtsc(); f(lanes+256,iota+512,frame+1024,n,xs+512); s[r]=__rdtsc()-t0; }
  qsort(s,31,8,cmpu); return (double)s[15]/n; }
int main(void){ fn fs[]={mb_plain,mb_orig,mb_half,mb_full}; const char*nm[]={"plain","orig","half","full"};
  double v[4]; for(int i=0;i<4;i++) t(fs[i]);
  for(int rep=0;rep<3;rep++){ for(int i=0;i<4;i++) v[i]=t(fs[i]);
    printf("plain=%.1f orig=%.1f(%+.1f%%) half=%.1f(%+.1f%%) full=%.1f(%+.1f%%)\n",v[0],v[1],100*(v[1]/v[0]-1),v[2],100*(v[2]/v[0]-1),v[3],100*(v[3]/v[0]-1)); }
  return 0; }
