#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <x86intrin.h>
typedef void (*fn)(void*,void*,void*,long,void*);
void nb_fwd_0(void*,void*,void*,long,void*);
void nb_fwd_1(void*,void*,void*,long,void*);
void nb_fwd_2(void*,void*,void*,long,void*);
void nb_fwd_3(void*,void*,void*,long,void*);
void nb_inv_0(void*,void*,void*,long,void*);
void nb_inv_1(void*,void*,void*,long,void*);
void nb_inv_2(void*,void*,void*,long,void*);
void nb_inv_3(void*,void*,void*,long,void*);
static _Alignas(4096) uint8_t buf[64*1024], stk[16*1024];
static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
static double t(fn f){ uint64_t s[31]; const long n=20000;
  for(int r=0;r<31;r++){ uint64_t t0=__rdtsc(); f(buf,0,stk+4096,n,0); s[r]=__rdtsc()-t0; }
  qsort(s,31,8,cmpu); return (double)s[15]/n; }
int main(void){ fn fs[]={nb_fwd_0,nb_fwd_1,nb_fwd_2,nb_fwd_3,nb_inv_0,nb_inv_1,nb_inv_2,nb_inv_3}; const char *nm[]={"nb_fwd_0","nb_fwd_1","nb_fwd_2","nb_fwd_3","nb_inv_0","nb_inv_1","nb_inv_2","nb_inv_3"};
  for(int rep=0;rep<2;rep++){ for(int k=0;k<8;k+=4){ double b=t(fs[k]); printf("%s:",nm[k]);
    for(int j=0;j<4;j++){ double v=t(fs[k+j]); printf(" r%d=%.1f(%+.1f%%)",j,v,100*(v/b-1)); } printf("\n"); } }
  return 0; }
