


#include "backend.h"
.text
.balign 4
.global MLD_ASM_NAMESPACE(pq_inv4)
MLD_ASM_FN_SYMBOL(pq_inv4)
        .cfi_startproc
        pushq %rbx
        pushq %rbp
        pushq %r12
        pushq %r13
        pushq %r14
        pushq %r15
        subq $464, %rsp
        movq pq_krc(%rip), %rbx
        movq %rbx, 456(%rsp)
        movq pq_kx(%rip), %rbx
        movq 0(%rbx), %rcx
        movq %rcx, 0(%rsp)
        movq 8(%rbx), %rcx
        movq %rcx, 8(%rsp)
        movq 16(%rbx), %rcx
        movq %rcx, 16(%rsp)
        movq 24(%rbx), %rcx
        movq %rcx, 24(%rsp)
        movq 32(%rbx), %rcx
        movq %rcx, 32(%rsp)
        movq 40(%rbx), %rcx
        movq %rcx, 40(%rsp)
        movq 48(%rbx), %rcx
        movq %rcx, 48(%rsp)
        movq 56(%rbx), %rcx
        movq %rcx, 56(%rsp)
        movq 64(%rbx), %rcx
        movq %rcx, 64(%rsp)
        movq 72(%rbx), %rcx
        movq %rcx, 72(%rsp)
        movq 80(%rbx), %rcx
        movq %rcx, 80(%rsp)
        movq 88(%rbx), %rcx
        movq %rcx, 88(%rsp)
        movq 96(%rbx), %rcx
        movq %rcx, 96(%rsp)
        movq 104(%rbx), %rcx
        movq %rcx, 104(%rsp)
        movq 112(%rbx), %rcx
        movq %rcx, 112(%rsp)
        movq 120(%rbx), %rcx
        movq %rcx, 120(%rsp)
        movq 128(%rbx), %rcx
        movq %rcx, 128(%rsp)
        movq 136(%rbx), %rcx
        movq %rcx, 136(%rsp)
        movq 144(%rbx), %rcx
        movq %rcx, 144(%rsp)
        movq 152(%rbx), %rcx
        movq %rcx, 152(%rsp)
        movq 160(%rbx), %rcx
        movq %rcx, 160(%rsp)
        movq 168(%rbx), %rcx
        movq %rcx, 168(%rsp)
        movq 176(%rbx), %rcx
        movq %rcx, 176(%rsp)
        movq 184(%rbx), %rcx
        movq %rcx, 184(%rsp)
        movq 192(%rbx), %rcx
        movq %rcx, 192(%rsp)
        
        leaq 128(%rdi), %r8
        leaq 128(%rdx), %r9
        leaq 3456(%rsi), %rdx
        addq $672, %rsi
        leaq 1152(%rdi), %r10
Lpq_inverse_tiles:
        vmovdqa 1248(%rdx), %ymm15
        movq 456(%rsp), %rbx
        vmovshdup -128(%r8), %ymm11
        movq 0(%rbx), %rcx
        movq %rcx, 440(%rsp)
        vmovdqa 1216(%rdx), %ymm14
        movq 8(%rbx), %rcx
        vmovdqa -128(%r8), %ymm10
        movq %rcx, 448(%rsp)
        addq $16, 456(%rsp)
        vpmuldq -128(%r9), %ymm10, %ymm0
        movq 0(%rsp), %rbx
        xorq 40(%rsp), %rbx
        vmovdqa -96(%r8), %ymm10
        xorq 80(%rsp), %rbx
        vpmuldq -96(%r9), %ymm10, %ymm2
        xorq 120(%rsp), %rbx
        xorq 160(%rsp), %rbx
        vmovdqa 992(%r8), %ymm10
        movq 8(%rsp), %rcx
        xorq 48(%rsp), %rcx
        vpmuldq 896(%r9), %ymm10, %ymm12
        xorq 88(%rsp), %rcx
        vmovdqa 1024(%r8), %ymm10
        xorq 128(%rsp), %rcx
        xorq 168(%rsp), %rcx
        vpmuldq -124(%r9), %ymm11, %ymm1
        movq 16(%rsp), %rbp
        xorq 56(%rsp), %rbp
        vmovshdup -96(%r9), %ymm11
        xorq 96(%rsp), %rbp
        vpmuldq -92(%r8), %ymm11, %ymm3
        xorq 136(%rsp), %rbp
        xorq 176(%rsp), %rbp
        vmovdqu 996(%r8), %ymm11
        movq 24(%rsp), %r11
        xorq 64(%rsp), %r11
        vpmuldq 900(%r9), %ymm11, %ymm13
        xorq 104(%rsp), %r11
        vmovshdup %ymm10, %ymm11
        xorq 144(%rsp), %r11
        xorq 184(%rsp), %r11
        vpaddq %ymm12, %ymm0, %ymm0
        movq 32(%rsp), %r12
        xorq 72(%rsp), %r12
        vpmuldq 928(%r9), %ymm10, %ymm12
        xorq 112(%rsp), %r12
        vmovshdup 928(%r9), %ymm10
        xorq 152(%rsp), %r12
        xorq 192(%rsp), %r12
        vpaddq %ymm13, %ymm1, %ymm1
        rorxq $63, %rcx, %r13
        xorq %r12, %r13
        vpmuldq %ymm10, %ymm11, %ymm13
        movq %r13, 400(%rsp)
        vmovshdup 2112(%r8), %ymm11
        rorxq $63, %rbp, %r13
        xorq %rbx, %r13
        vmovdqa 2112(%r8), %ymm10
        movq %r13, 408(%rsp)
        rorxq $63, %r11, %r13
        vpaddq %ymm12, %ymm2, %ymm2
        xorq %rcx, %r13
        vpmuldq 1920(%r9), %ymm10, %ymm12
        movq %r13, 416(%rsp)
        rorxq $63, %r12, %r13
        vmovdqa 2144(%r8), %ymm10
        xorq %rbp, %r13
        vpaddq %ymm13, %ymm3, %ymm3
        movq %r13, 424(%rsp)
        rorxq $63, %rbx, %r13
        vpmuldq 1924(%r9), %ymm11, %ymm13
        xorq %r11, %r13
        movq %r13, 432(%rsp)
        vmovshdup 1952(%r9), %ymm11
        movq 0(%rsp), %rbx
        vpaddq %ymm13, %ymm1, %ymm1
        xorq 400(%rsp), %rbx
        movq 48(%rsp), %rcx
        vpmuldq 2148(%r8), %ymm11, %ymm13
        xorq 408(%rsp), %rcx
        rorxq $20, %rcx, %rcx
        vmovdqu 3236(%r8), %ymm11
        movq 96(%rsp), %rbp
        vpaddq %ymm12, %ymm0, %ymm0
        xorq 416(%rsp), %rbp
        rorxq $21, %rbp, %rbp
        vpmuldq 1952(%r9), %ymm10, %ymm12
        movq 144(%rsp), %r11
        xorq 424(%rsp), %r11
        vmovdqa 3232(%r8), %ymm10
        rorxq $43, %r11, %r11
        vpaddq %ymm12, %ymm2, %ymm2
        movq 192(%rsp), %r12
        xorq 432(%rsp), %r12
        vpmuldq 2944(%r9), %ymm10, %ymm12
        rorxq $50, %r12, %r12
        andnq %rbp, %rcx, %r13
        vmovdqa 3264(%r8), %ymm10
        xorq %rbx, %r13
        vpaddq %ymm12, %ymm0, %ymm0
        xorq 440(%rsp), %r13
        movq %r13, 200(%rsp)
        vpmuldq 2976(%r9), %ymm10, %ymm12
        andnq %r11, %rbp, %r13
        xorq %rcx, %r13
        vpaddq %ymm12, %ymm2, %ymm2
        movq %r13, 208(%rsp)
        vpmuldq %ymm2, %ymm14, %ymm12
        andnq %r12, %r11, %r13
        xorq %rbp, %r13
        vpmuldq %ymm12, %ymm15, %ymm12
        movq %r13, 216(%rsp)
        andnq %rbx, %r12, %r13
        vpsubd %ymm12, %ymm2, %ymm2
        xorq %r11, %r13
        vpaddq %ymm13, %ymm3, %ymm3
        movq %r13, 224(%rsp)
        andnq %rcx, %rbx, %r13
        vpmuldq 2948(%r9), %ymm11, %ymm13
        xorq %r12, %r13
        movq %r13, 232(%rsp)
        vmovshdup %ymm10, %ymm11
        movq 24(%rsp), %rbx
        vmovshdup 2976(%r9), %ymm10
        xorq 424(%rsp), %rbx
        rorxq $36, %rbx, %rbx
        vpaddq %ymm13, %ymm1, %ymm1
        movq 72(%rsp), %rcx
        xorq 432(%rsp), %rcx
        vpmuldq %ymm10, %ymm11, %ymm13
        rorxq $44, %rcx, %rcx
        vpmuldq %ymm1, %ymm14, %ymm11
        movq 80(%rsp), %rbp
        xorq 400(%rsp), %rbp
        vpmuldq %ymm0, %ymm14, %ymm10
        rorxq $61, %rbp, %rbp
        vpmuldq %ymm10, %ymm15, %ymm10
        movq 128(%rsp), %r11
        xorq 408(%rsp), %r11
        vpmuldq %ymm11, %ymm15, %ymm11
        rorxq $19, %r11, %r11
        movq 176(%rsp), %r12
        vpaddq %ymm13, %ymm3, %ymm3
        xorq 416(%rsp), %r12
        vpmuldq %ymm3, %ymm14, %ymm13
        rorxq $3, %r12, %r12
        andnq %rbp, %rcx, %r13
        vpsubd %ymm11, %ymm1, %ymm1
        xorq %rbx, %r13
        movq %r13, 240(%rsp)
        vmovshdup -64(%r8), %ymm11
        andnq %r11, %rbp, %r13
        vpmuldq %ymm13, %ymm15, %ymm13
        xorq %rcx, %r13
        movq %r13, 248(%rsp)
        vpsubd %ymm13, %ymm3, %ymm3
        andnq %r12, %r11, %r13
        xorq %rbp, %r13
        vshufps $0xdd, %ymm3, %ymm1, %ymm1
        movq %r13, 256(%rsp)
        vpmuldq -60(%r9), %ymm11, %ymm3
        andnq %rbx, %r12, %r13
        xorq %r11, %r13
        vmovshdup -32(%r9), %ymm11
        movq %r13, 264(%rsp)
        andnq %rcx, %rbx, %r13
        vpmuldq -28(%r8), %ymm11, %ymm5
        xorq %r12, %r13
        vmovdqu 1060(%r8), %ymm11
        movq %r13, 272(%rsp)
        movq 8(%rsp), %rbx
        vpmuldq 964(%r9), %ymm11, %ymm13
        xorq 408(%rsp), %rbx
        rorxq $63, %rbx, %rbx
        vpsubd %ymm10, %ymm0, %ymm0
        movq 56(%rsp), %rcx
        vmovdqa -64(%r8), %ymm10
        xorq 416(%rsp), %rcx
        rorxq $58, %rcx, %rcx
        vshufps $0xdd, %ymm2, %ymm0, %ymm0
        movq 104(%rsp), %rbp
        xorq 424(%rsp), %rbp
        vpmuldq -64(%r9), %ymm10, %ymm2
        rorxq $39, %rbp, %rbp
        vmovdqa -32(%r8), %ymm10
        movq 152(%rsp), %r11
        xorq 432(%rsp), %r11
        vpmuldq -32(%r9), %ymm10, %ymm4
        rorxq $56, %r11, %r11
        movq 160(%rsp), %r12
        vmovdqa 1056(%r8), %ymm10
        xorq 400(%rsp), %r12
        vpmuldq 960(%r9), %ymm10, %ymm12
        rorxq $46, %r12, %r12
        andnq %rbp, %rcx, %r13
        vmovdqa 1088(%r8), %ymm10
        xorq %rbx, %r13
        vmovshdup %ymm10, %ymm11
        movq %r13, 280(%rsp)
        andnq %r11, %rbp, %r13
        vpaddq %ymm13, %ymm3, %ymm3
        xorq %rcx, %r13
        movq %r13, 288(%rsp)
        vpaddq %ymm12, %ymm2, %ymm2
        andnq %r12, %r11, %r13
        vpmuldq 992(%r9), %ymm10, %ymm12
        xorq %rbp, %r13
        movq %r13, 296(%rsp)
        vmovshdup 992(%r9), %ymm10
        andnq %rbx, %r12, %r13
        xorq %r11, %r13
        vpmuldq %ymm10, %ymm11, %ymm13
        movq %r13, 304(%rsp)
        vmovshdup 2176(%r8), %ymm11
        andnq %rcx, %rbx, %r13
        xorq %r12, %r13
        vmovdqa 2176(%r8), %ymm10
        movq %r13, 312(%rsp)
        movq 32(%rsp), %rbx
        vpaddq %ymm13, %ymm5, %ymm5
        xorq 432(%rsp), %rbx
        vpmuldq 1988(%r9), %ymm11, %ymm13
        rorxq $37, %rbx, %rbx
        movq 40(%rsp), %rcx
        vmovshdup 2016(%r9), %ymm11
        xorq 400(%rsp), %rcx
        rorxq $28, %rcx, %rcx
        vpaddq %ymm12, %ymm4, %ymm4
        movq 88(%rsp), %rbp
        vpmuldq 1984(%r9), %ymm10, %ymm12
        xorq 408(%rsp), %rbp
        rorxq $54, %rbp, %rbp
        vmovdqa 2208(%r8), %ymm10
        movq 136(%rsp), %r11
        xorq 416(%rsp), %r11
        vpaddq %ymm13, %ymm3, %ymm3
        rorxq $49, %r11, %r11
        vpmuldq 2212(%r8), %ymm11, %ymm13
        movq 184(%rsp), %r12
        xorq 424(%rsp), %r12
        vmovdqu 3300(%r8), %ymm11
        rorxq $8, %r12, %r12
        andnq %rbp, %rcx, %r13
        vpaddq %ymm13, %ymm5, %ymm5
        xorq %rbx, %r13
        vpmuldq 3012(%r9), %ymm11, %ymm13
        movq %r13, 320(%rsp)
        andnq %r11, %rbp, %r13
        vpaddq %ymm13, %ymm3, %ymm3
        xorq %rcx, %r13
        movq %r13, 328(%rsp)
        vpaddq %ymm12, %ymm2, %ymm2
        andnq %r12, %r11, %r13
        vpmuldq 2016(%r9), %ymm10, %ymm12
        xorq %rbp, %r13
        movq %r13, 336(%rsp)
        vmovdqa 3296(%r8), %ymm10
        andnq %rbx, %r12, %r13
        xorq %r11, %r13
        vpaddq %ymm12, %ymm4, %ymm4
        movq %r13, 344(%rsp)
        vpmuldq 3008(%r9), %ymm10, %ymm12
        andnq %rcx, %rbx, %r13
        xorq %r12, %r13
        vmovdqa 3328(%r8), %ymm10
        movq %r13, 352(%rsp)
        vmovshdup %ymm10, %ymm11
        movq 16(%rsp), %rbx
        xorq 416(%rsp), %rbx
        vpaddq %ymm12, %ymm2, %ymm2
        rorxq $2, %rbx, %rbx
        movq 64(%rsp), %rcx
        vpmuldq 3040(%r9), %ymm10, %ymm12
        xorq 424(%rsp), %rcx
        vmovshdup 3040(%r9), %ymm10
        rorxq $9, %rcx, %rcx
        movq 112(%rsp), %rbp
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq 432(%rsp), %rbp
        rorxq $25, %rbp, %rbp
        vpmuldq %ymm3, %ymm14, %ymm11
        movq 120(%rsp), %r11
        vpmuldq %ymm2, %ymm14, %ymm10
        xorq 400(%rsp), %r11
        rorxq $23, %r11, %r11
        vpmuldq %ymm10, %ymm15, %ymm10
        movq 168(%rsp), %r12
        xorq 408(%rsp), %r12
        vpmuldq %ymm11, %ymm15, %ymm11
        rorxq $62, %r12, %r12
        vpsubd %ymm10, %ymm2, %ymm2
        andnq %rbp, %rcx, %r13
        xorq %rbx, %r13
        vmovdqa 0(%r8), %ymm10
        movq %r13, 360(%rsp)
        andnq %r11, %rbp, %r13
        vpsubd %ymm11, %ymm3, %ymm3
        xorq %rcx, %r13
        vmovshdup 0(%r8), %ymm11
        movq %r13, 368(%rsp)
        andnq %r12, %r11, %r13
        vpaddq %ymm13, %ymm5, %ymm5
        xorq %rbp, %r13
        movq %r13, 376(%rsp)
        vpmuldq %ymm5, %ymm14, %ymm13
        andnq %rbx, %r12, %r13
        vpmuldq %ymm13, %ymm15, %ymm13
        xorq %r11, %r13
        movq %r13, 384(%rsp)
        vpsubd %ymm13, %ymm5, %ymm5
        andnq %rcx, %rbx, %r13
        xorq %r12, %r13
        vshufps $0xdd, %ymm5, %ymm3, %ymm3
        movq %r13, 392(%rsp)
        vpmuldq 4(%r9), %ymm11, %ymm5
        movq 200(%rsp), %rbx
        xorq 240(%rsp), %rbx
        vmovshdup 32(%r9), %ymm11
        xorq 280(%rsp), %rbx
        xorq 320(%rsp), %rbx
        vpmuldq 36(%r8), %ymm11, %ymm7
        xorq 360(%rsp), %rbx
        vmovdqu 1124(%r8), %ymm11
        movq 208(%rsp), %rcx
        xorq 248(%rsp), %rcx
        vpmuldq 1028(%r9), %ymm11, %ymm13
        xorq 288(%rsp), %rcx
        vpaddq %ymm12, %ymm4, %ymm4
        xorq 328(%rsp), %rcx
        xorq 368(%rsp), %rcx
        vpmuldq %ymm4, %ymm14, %ymm12
        movq 216(%rsp), %rbp
        xorq 256(%rsp), %rbp
        vpmuldq %ymm12, %ymm15, %ymm12
        xorq 296(%rsp), %rbp
        vpsubd %ymm12, %ymm4, %ymm4
        xorq 336(%rsp), %rbp
        xorq 376(%rsp), %rbp
        vshufps $0xdd, %ymm4, %ymm2, %ymm2
        movq 224(%rsp), %r11
        xorq 264(%rsp), %r11
        vpmuldq 0(%r9), %ymm10, %ymm4
        xorq 304(%rsp), %r11
        vmovdqa 32(%r8), %ymm10
        xorq 344(%rsp), %r11
        xorq 384(%rsp), %r11
        vpmuldq 32(%r9), %ymm10, %ymm6
        movq 232(%rsp), %r12
        xorq 272(%rsp), %r12
        vmovdqa 1120(%r8), %ymm10
        xorq 312(%rsp), %r12
        vpmuldq 1024(%r9), %ymm10, %ymm12
        xorq 352(%rsp), %r12
        xorq 392(%rsp), %r12
        vmovdqa 1152(%r8), %ymm10
        rorxq $63, %rcx, %r13
        xorq %r12, %r13
        vmovshdup %ymm10, %ymm11
        movq %r13, 400(%rsp)
        vpaddq %ymm13, %ymm5, %ymm5
        rorxq $63, %rbp, %r13
        xorq %rbx, %r13
        vpaddq %ymm12, %ymm4, %ymm4
        movq %r13, 408(%rsp)
        rorxq $63, %r11, %r13
        vpmuldq 1056(%r9), %ymm10, %ymm12
        xorq %rcx, %r13
        vmovshdup 1056(%r9), %ymm10
        movq %r13, 416(%rsp)
        rorxq $63, %r12, %r13
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq %rbp, %r13
        movq %r13, 424(%rsp)
        vmovshdup 2240(%r8), %ymm11
        rorxq $63, %rbx, %r13
        vmovdqa 2240(%r8), %ymm10
        xorq %r11, %r13
        movq %r13, 432(%rsp)
        vpaddq %ymm13, %ymm7, %ymm7
        movq 200(%rsp), %rbx
        xorq 400(%rsp), %rbx
        vpmuldq 2052(%r9), %ymm11, %ymm13
        movq 248(%rsp), %rcx
        vmovshdup 2080(%r9), %ymm11
        xorq 408(%rsp), %rcx
        rorxq $20, %rcx, %rcx
        vpaddq %ymm13, %ymm5, %ymm5
        movq 296(%rsp), %rbp
        xorq 416(%rsp), %rbp
        vpmuldq 2276(%r8), %ymm11, %ymm13
        rorxq $21, %rbp, %rbp
        vmovdqu 3364(%r8), %ymm11
        movq 344(%rsp), %r11
        xorq 424(%rsp), %r11
        vpaddq %ymm12, %ymm6, %ymm6
        rorxq $43, %r11, %r11
        vpmuldq 2048(%r9), %ymm10, %ymm12
        movq 392(%rsp), %r12
        xorq 432(%rsp), %r12
        vmovdqa 2272(%r8), %ymm10
        rorxq $50, %r12, %r12
        andnq %rbp, %rcx, %r13
        vpaddq %ymm13, %ymm7, %ymm7
        xorq %rbx, %r13
        vpmuldq 3076(%r9), %ymm11, %ymm13
        xorq 448(%rsp), %r13
        movq %r13, 0(%rsp)
        vpaddq %ymm13, %ymm5, %ymm5
        andnq %r11, %rbp, %r13
        xorq %rcx, %r13
        vpaddq %ymm12, %ymm4, %ymm4
        movq %r13, 8(%rsp)
        vpmuldq 2080(%r9), %ymm10, %ymm12
        andnq %r12, %r11, %r13
        xorq %rbp, %r13
        vmovdqa 3360(%r8), %ymm10
        movq %r13, 16(%rsp)
        andnq %rbx, %r12, %r13
        vpaddq %ymm12, %ymm6, %ymm6
        xorq %r11, %r13
        vpmuldq 3072(%r9), %ymm10, %ymm12
        movq %r13, 24(%rsp)
        andnq %rcx, %rbx, %r13
        vmovdqa 3392(%r8), %ymm10
        xorq %r12, %r13
        movq %r13, 32(%rsp)
        vmovshdup %ymm10, %ymm11
        movq 224(%rsp), %rbx
        vpaddq %ymm12, %ymm4, %ymm4
        xorq 424(%rsp), %rbx
        rorxq $36, %rbx, %rbx
        vpmuldq 3104(%r9), %ymm10, %ymm12
        movq 272(%rsp), %rcx
        xorq 432(%rsp), %rcx
        vmovshdup 3104(%r9), %ymm10
        rorxq $44, %rcx, %rcx
        vpmuldq %ymm10, %ymm11, %ymm13
        movq 280(%rsp), %rbp
        xorq 400(%rsp), %rbp
        vpmuldq %ymm5, %ymm14, %ymm11
        rorxq $61, %rbp, %rbp
        movq 328(%rsp), %r11
        vpmuldq %ymm4, %ymm14, %ymm10
        xorq 408(%rsp), %r11
        vpmuldq %ymm11, %ymm15, %ymm11
        rorxq $19, %r11, %r11
        movq 376(%rsp), %r12
        vpsubd %ymm11, %ymm5, %ymm5
        xorq 416(%rsp), %r12
        rorxq $3, %r12, %r12
        vmovshdup 64(%r8), %ymm11
        andnq %rbp, %rcx, %r13
        vpaddq %ymm13, %ymm7, %ymm7
        xorq %rbx, %r13
        movq %r13, 40(%rsp)
        vpmuldq %ymm7, %ymm14, %ymm13
        andnq %r11, %rbp, %r13
        vpmuldq %ymm13, %ymm15, %ymm13
        xorq %rcx, %r13
        movq %r13, 48(%rsp)
        vpsubd %ymm13, %ymm7, %ymm7
        andnq %r12, %r11, %r13
        xorq %rbp, %r13
        vshufps $0xdd, %ymm7, %ymm5, %ymm5
        movq %r13, 56(%rsp)
        vpmuldq 68(%r9), %ymm11, %ymm7
        andnq %rbx, %r12, %r13
        xorq %r11, %r13
        vpmuldq %ymm10, %ymm15, %ymm10
        movq %r13, 64(%rsp)
        andnq %rcx, %rbx, %r13
        vpsubd %ymm10, %ymm4, %ymm4
        xorq %r12, %r13
        vmovdqa 64(%r8), %ymm10
        movq %r13, 72(%rsp)
        movq 208(%rsp), %rbx
        vpaddq %ymm12, %ymm6, %ymm6
        xorq 408(%rsp), %rbx
        rorxq $63, %rbx, %rbx
        vpmuldq %ymm6, %ymm14, %ymm12
        movq 256(%rsp), %rcx
        vpmuldq %ymm12, %ymm15, %ymm12
        xorq 416(%rsp), %rcx
        rorxq $58, %rcx, %rcx
        vpsubd %ymm12, %ymm6, %ymm6
        movq 304(%rsp), %rbp
        xorq 424(%rsp), %rbp
        vshufps $0xdd, %ymm6, %ymm4, %ymm4
        rorxq $39, %rbp, %rbp
        vpmuldq 64(%r9), %ymm10, %ymm6
        movq 352(%rsp), %r11
        xorq 432(%rsp), %r11
        vmovdqa 96(%r8), %ymm10
        rorxq $56, %r11, %r11
        movq 360(%rsp), %r12
        vpmuldq 96(%r9), %ymm10, %ymm8
        xorq 400(%rsp), %r12
        vmovshdup %ymm10, %ymm11
        rorxq $46, %r12, %r12
        andnq %rbp, %rcx, %r13
        vmovshdup 96(%r9), %ymm10
        xorq %rbx, %r13
        movq %r13, 80(%rsp)
        vpmuldq %ymm10, %ymm11, %ymm9
        andnq %r11, %rbp, %r13
        vmovdqu 1188(%r8), %ymm11
        xorq %rcx, %r13
        movq %r13, 88(%rsp)
        vmovdqa 1184(%r8), %ymm10
        andnq %r12, %r11, %r13
        xorq %rbp, %r13
        vpmuldq 1092(%r9), %ymm11, %ymm13
        movq %r13, 96(%rsp)
        vpmuldq 1088(%r9), %ymm10, %ymm12
        andnq %rbx, %r12, %r13
        xorq %r11, %r13
        vmovdqa 1216(%r8), %ymm10
        movq %r13, 104(%rsp)
        andnq %rcx, %rbx, %r13
        vmovshdup %ymm10, %ymm11
        xorq %r12, %r13
        vpaddq %ymm13, %ymm7, %ymm7
        movq %r13, 112(%rsp)
        movq 232(%rsp), %rbx
        vpaddq %ymm12, %ymm6, %ymm6
        xorq 432(%rsp), %rbx
        vpmuldq 1120(%r9), %ymm10, %ymm12
        rorxq $37, %rbx, %rbx
        movq 240(%rsp), %rcx
        vmovshdup 1120(%r9), %ymm10
        xorq 400(%rsp), %rcx
        rorxq $28, %rcx, %rcx
        vpmuldq %ymm10, %ymm11, %ymm13
        movq 288(%rsp), %rbp
        vmovshdup 2304(%r8), %ymm11
        xorq 408(%rsp), %rbp
        rorxq $54, %rbp, %rbp
        vmovdqa 2304(%r8), %ymm10
        movq 336(%rsp), %r11
        xorq 416(%rsp), %r11
        vpaddq %ymm13, %ymm9, %ymm9
        rorxq $49, %r11, %r11
        vpmuldq 2116(%r9), %ymm11, %ymm13
        movq 384(%rsp), %r12
        xorq 424(%rsp), %r12
        vpaddq %ymm13, %ymm7, %ymm7
        rorxq $8, %r12, %r12
        andnq %rbp, %rcx, %r13
        vpaddq %ymm12, %ymm8, %ymm8
        xorq %rbx, %r13
        vpmuldq 2112(%r9), %ymm10, %ymm12
        movq %r13, 120(%rsp)
        andnq %r11, %rbp, %r13
        vmovdqa 2336(%r8), %ymm10
        xorq %rcx, %r13
        movq %r13, 128(%rsp)
        vmovshdup %ymm10, %ymm11
        andnq %r12, %r11, %r13
        vpaddq %ymm12, %ymm6, %ymm6
        xorq %rbp, %r13
        movq %r13, 136(%rsp)
        vpmuldq 2144(%r9), %ymm10, %ymm12
        andnq %rbx, %r12, %r13
        xorq %r11, %r13
        vmovshdup 2144(%r9), %ymm10
        movq %r13, 144(%rsp)
        vpmuldq %ymm10, %ymm11, %ymm13
        andnq %rcx, %rbx, %r13
        xorq %r12, %r13
        vmovdqa 3424(%r8), %ymm10
        movq %r13, 152(%rsp)
        movq 216(%rsp), %rbx
        vmovdqu 3428(%r8), %ymm11
        xorq 416(%rsp), %rbx
        vpaddq %ymm13, %ymm9, %ymm9
        rorxq $2, %rbx, %rbx
        movq 264(%rsp), %rcx
        vpmuldq 3140(%r9), %ymm11, %ymm13
        xorq 424(%rsp), %rcx
        rorxq $9, %rcx, %rcx
        vmovshdup 3456(%r8), %ymm11
        movq 312(%rsp), %rbp
        vpaddq %ymm13, %ymm7, %ymm7
        xorq 432(%rsp), %rbp
        rorxq $25, %rbp, %rbp
        vpaddq %ymm12, %ymm8, %ymm8
        movq 320(%rsp), %r11
        vpmuldq 3136(%r9), %ymm10, %ymm12
        xorq 400(%rsp), %r11
        rorxq $23, %r11, %r11
        vmovdqa 3456(%r8), %ymm10
        movq 368(%rsp), %r12
        xorq 408(%rsp), %r12
        vpaddq %ymm12, %ymm6, %ymm6
        rorxq $62, %r12, %r12
        vpmuldq 3168(%r9), %ymm10, %ymm12
        andnq %rbp, %rcx, %r13
        xorq %rbx, %r13
        vmovshdup 3168(%r9), %ymm10
        movq %r13, 160(%rsp)
        andnq %r11, %rbp, %r13
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq %rcx, %r13
        vpmuldq %ymm6, %ymm14, %ymm10
        movq %r13, 168(%rsp)
        andnq %r12, %r11, %r13
        vpmuldq %ymm7, %ymm14, %ymm11
        xorq %rbp, %r13
        movq %r13, 176(%rsp)
        vpmuldq %ymm10, %ymm15, %ymm10
        andnq %rbx, %r12, %r13
        vpsubd %ymm10, %ymm6, %ymm6
        xorq %r11, %r13
        movq %r13, 184(%rsp)
        vshufps $0x88, %ymm3, %ymm1, %ymm10
        andnq %rcx, %rbx, %r13
        xorq %r12, %r13
        vpmuldq %ymm11, %ymm15, %ymm11
        movq %r13, 192(%rsp)
        vpsubd %ymm11, %ymm7, %ymm7
        movq 456(%rsp), %rbx
        movq 0(%rbx), %rcx
        vpaddq %ymm13, %ymm9, %ymm9
        movq %rcx, 440(%rsp)
        movq 8(%rbx), %rcx
        vpmuldq %ymm9, %ymm14, %ymm13
        movq %rcx, 448(%rsp)
        vpmuldq %ymm13, %ymm15, %ymm13
        addq $16, 456(%rsp)
        movq 0(%rsp), %rbx
        vpsubd %ymm13, %ymm9, %ymm9
        xorq 40(%rsp), %rbx
        xorq 80(%rsp), %rbx
        vshufps $0xdd, %ymm9, %ymm7, %ymm7
        xorq 120(%rsp), %rbx
        vshufps $0x88, %ymm2, %ymm0, %ymm9
        xorq 160(%rsp), %rbx
        movq 8(%rsp), %rcx
        vpaddq %ymm12, %ymm8, %ymm8
        xorq 48(%rsp), %rcx
        xorq 88(%rsp), %rcx
        vpmuldq %ymm8, %ymm14, %ymm12
        xorq 128(%rsp), %rcx
        vmovdqa 1312(%rdx), %ymm14
        xorq 168(%rsp), %rcx
        movq 16(%rsp), %rbp
        vpmuldq %ymm12, %ymm15, %ymm12
        xorq 56(%rsp), %rbp
        xorq 96(%rsp), %rbp
        vmovdqa 1280(%rdx), %ymm15
        xorq 136(%rsp), %rbp
        vpsubd %ymm12, %ymm8, %ymm8
        xorq 176(%rsp), %rbp
        movq 24(%rsp), %r11
        vshufps $0xdd, %ymm8, %ymm6, %ymm6
        xorq 64(%rsp), %r11
        vshufps $0xdd, %ymm2, %ymm0, %ymm8
        xorq 104(%rsp), %r11
        xorq 144(%rsp), %r11
        vshufps $0xdd, %ymm6, %ymm4, %ymm11
        xorq 184(%rsp), %r11
        movq 32(%rsp), %r12
        vshufps $0x88, %ymm6, %ymm4, %ymm2
        xorq 72(%rsp), %r12
        vperm2i128 $0x20, %ymm2, %ymm9, %ymm6
        xorq 112(%rsp), %r12
        xorq 152(%rsp), %r12
        vperm2i128 $0x31, %ymm2, %ymm9, %ymm2
        xorq 192(%rsp), %r12
        rorxq $63, %rcx, %r13
        vshufps $0xdd, %ymm3, %ymm1, %ymm0
        xorq %r12, %r13
        vshufps $0xdd, %ymm7, %ymm5, %ymm4
        movq %r13, 400(%rsp)
        rorxq $63, %rbp, %r13
        vshufps $0x88, %ymm7, %ymm5, %ymm3
        xorq %rbx, %r13
        movq %r13, 408(%rsp)
        vperm2i128 $0x20, %ymm3, %ymm10, %ymm7
        rorxq $63, %r11, %r13
        vperm2i128 $0x31, %ymm3, %ymm10, %ymm1
        xorq %rcx, %r13
        movq %r13, 416(%rsp)
        vperm2i128 $0x20, %ymm11, %ymm8, %ymm3
        rorxq $63, %r12, %r13
        xorq %rbp, %r13
        vperm2i128 $0x31, %ymm11, %ymm8, %ymm5
        movq %r13, 424(%rsp)
        vperm2i128 $0x20, %ymm4, %ymm0, %ymm8
        rorxq $63, %rbx, %r13
        xorq %r11, %r13
        vperm2i128 $0x31, %ymm4, %ymm0, %ymm0
        movq %r13, 432(%rsp)
        movq 0(%rsp), %rbx
        vpsubd %ymm1, %ymm2, %ymm10
        xorq 400(%rsp), %rbx
        vpsubd %ymm8, %ymm3, %ymm9
        movq 48(%rsp), %rcx
        xorq 408(%rsp), %rcx
        vpxor %ymm15, %ymm9, %ymm9
        rorxq $20, %rcx, %rcx
        movq 96(%rsp), %rbp
        vpsubd %ymm7, %ymm6, %ymm4
        xorq 416(%rsp), %rbp
        vpxor %ymm15, %ymm4, %ymm4
        rorxq $21, %rbp, %rbp
        movq 144(%rsp), %r11
        vpmaddwd 320(%rsi), %ymm4, %ymm12
        xorq 424(%rsp), %r11
        rorxq $43, %r11, %r11
        vpmaddwd 352(%rsi), %ymm4, %ymm4
        movq 192(%rsp), %r12
        vpaddd %ymm7, %ymm6, %ymm6
        xorq 432(%rsp), %r12
        rorxq $50, %r12, %r12
        vpmaddwd 384(%rsi), %ymm9, %ymm7
        andnq %rbp, %rcx, %r13
        vpsubd %ymm0, %ymm5, %ymm11
        xorq %rbx, %r13
        xorq 440(%rsp), %r13
        vpxor %ymm15, %ymm11, %ymm11
        movq %r13, 200(%rsp)
        andnq %r11, %rbp, %r13
        vpxor %ymm15, %ymm10, %ymm10
        xorq %rcx, %r13
        vpaddd %ymm1, %ymm2, %ymm1
        movq %r13, 208(%rsp)
        andnq %r12, %r11, %r13
        vpmaddwd 512(%rsi), %ymm11, %ymm2
        xorq %rbp, %r13
        movq %r13, 216(%rsp)
        vpaddd %ymm8, %ymm3, %ymm3
        andnq %rbx, %r12, %r13
        vpmaddwd 448(%rsi), %ymm10, %ymm8
        xorq %r11, %r13
        movq %r13, 224(%rsp)
        vpaddd %ymm0, %ymm5, %ymm0
        andnq %rcx, %rbx, %r13
        xorq %r12, %r13
        vpmaddwd 416(%rsi), %ymm9, %ymm5
        movq %r13, 232(%rsp)
        vpmaddwd 480(%rsi), %ymm10, %ymm9
        movq 24(%rsp), %rbx
        xorq 424(%rsp), %rbx
        vpmaddwd 544(%rsi), %ymm11, %ymm10
        rorxq $36, %rbx, %rbx
        movq 72(%rsp), %rcx
        vpxor %ymm15, %ymm7, %ymm7
        xorq 432(%rsp), %rcx
        vpmaddwd %ymm14, %ymm7, %ymm7
        rorxq $44, %rcx, %rcx
        movq 80(%rsp), %rbp
        vpxor %ymm15, %ymm12, %ymm12
        xorq 400(%rsp), %rbp
        rorxq $61, %rbp, %rbp
        vpmaddwd %ymm14, %ymm12, %ymm12
        movq 128(%rsp), %r11
        vpaddd %ymm12, %ymm4, %ymm4
        xorq 408(%rsp), %r11
        rorxq $19, %r11, %r11
        vmovdqa 192(%rsi), %ymm12
        movq 176(%rsp), %r12
        xorq 416(%rsp), %r12
        vpxor %ymm15, %ymm2, %ymm2
        rorxq $3, %r12, %r12
        vpmaddwd %ymm14, %ymm2, %ymm2
        andnq %rbp, %rcx, %r13
        xorq %rbx, %r13
        vpaddd %ymm7, %ymm5, %ymm5
        movq %r13, 240(%rsp)
        andnq %r11, %rbp, %r13
        vpsubd %ymm3, %ymm6, %ymm7
        xorq %rcx, %r13
        vpaddd %ymm3, %ymm6, %ymm3
        movq %r13, 248(%rsp)
        andnq %r12, %r11, %r13
        vmovdqa 256(%rsi), %ymm6
        xorq %rbp, %r13
        movq %r13, 256(%rsp)
        vpxor %ymm15, %ymm7, %ymm7
        andnq %rbx, %r12, %r13
        vpaddd %ymm2, %ymm10, %ymm2
        xorq %r11, %r13
        movq %r13, 264(%rsp)
        vpsubd %ymm0, %ymm1, %ymm10
        andnq %rcx, %rbx, %r13
        vpxor %ymm15, %ymm10, %ymm10
        xorq %r12, %r13
        movq %r13, 272(%rsp)
        vpaddd %ymm0, %ymm1, %ymm0
        movq 8(%rsp), %rbx
        xorq 408(%rsp), %rbx
        vpmaddwd %ymm6, %ymm10, %ymm1
        rorxq $63, %rbx, %rbx
        vpxor %ymm15, %ymm8, %ymm8
        movq 56(%rsp), %rcx
        xorq 416(%rsp), %rcx
        vpmaddwd %ymm14, %ymm8, %ymm8
        rorxq $58, %rcx, %rcx
        movq 104(%rsp), %rbp
        vpaddd %ymm8, %ymm9, %ymm8
        xorq 424(%rsp), %rbp
        vpsubd %ymm5, %ymm4, %ymm9
        rorxq $39, %rbp, %rbp
        movq 152(%rsp), %r11
        vpaddd %ymm5, %ymm4, %ymm4
        xorq 432(%rsp), %r11
        rorxq $56, %r11, %r11
        vpxor %ymm15, %ymm9, %ymm9
        movq 160(%rsp), %r12
        vpsubd %ymm2, %ymm8, %ymm11
        xorq 400(%rsp), %r12
        rorxq $46, %r12, %r12
        vpaddd %ymm2, %ymm8, %ymm2
        andnq %rbp, %rcx, %r13
        xorq %rbx, %r13
        vmovdqa 224(%rsi), %ymm8
        movq %r13, 280(%rsp)
        vpmaddwd %ymm12, %ymm7, %ymm5
        andnq %r11, %rbp, %r13
        xorq %rcx, %r13
        vpmaddwd %ymm12, %ymm9, %ymm12
        movq %r13, 288(%rsp)
        andnq %r12, %r11, %r13
        vpxor %ymm15, %ymm11, %ymm11
        xorq %rbp, %r13
        vpmaddwd %ymm6, %ymm11, %ymm6
        movq %r13, 296(%rsp)
        andnq %rbx, %r12, %r13
        vpxor %ymm15, %ymm12, %ymm12
        xorq %r11, %r13
        movq %r13, 304(%rsp)
        vpmaddwd %ymm14, %ymm12, %ymm12
        andnq %rcx, %rbx, %r13
        vpxor %ymm15, %ymm1, %ymm1
        xorq %r12, %r13
        movq %r13, 312(%rsp)
        vpmaddwd %ymm14, %ymm1, %ymm1
        movq 32(%rsp), %rbx
        xorq 432(%rsp), %rbx
        vpxor %ymm15, %ymm5, %ymm5
        rorxq $37, %rbx, %rbx
        vpmaddwd %ymm14, %ymm5, %ymm5
        movq 40(%rsp), %rcx
        xorq 400(%rsp), %rcx
        vpmaddwd %ymm8, %ymm7, %ymm7
        rorxq $28, %rcx, %rcx
        vpmaddwd %ymm8, %ymm9, %ymm8
        movq 88(%rsp), %rbp
        xorq 408(%rsp), %rbp
        vmovdqa 288(%rsi), %ymm9
        rorxq $54, %rbp, %rbp
        movq 136(%rsp), %r11
        vpxor %ymm15, %ymm6, %ymm6
        xorq 416(%rsp), %r11
        vpmaddwd %ymm14, %ymm6, %ymm6
        rorxq $49, %r11, %r11
        movq 184(%rsp), %r12
        vpaddd %ymm12, %ymm8, %ymm8
        xorq 424(%rsp), %r12
        rorxq $8, %r12, %r12
        vmovdqa 128(%rsi), %ymm12
        andnq %rbp, %rcx, %r13
        vpmaddwd %ymm9, %ymm10, %ymm10
        xorq %rbx, %r13
        movq %r13, 320(%rsp)
        vpmaddwd %ymm9, %ymm11, %ymm9
        andnq %r11, %rbp, %r13
        xorq %rcx, %r13
        vpaddd %ymm1, %ymm10, %ymm1
        movq %r13, 328(%rsp)
        vpaddd %ymm5, %ymm7, %ymm5
        andnq %r12, %r11, %r13
        xorq %rbp, %r13
        vpsubd %ymm0, %ymm3, %ymm7
        movq %r13, 336(%rsp)
        andnq %rbx, %r12, %r13
        vpxor %ymm15, %ymm7, %ymm7
        xorq %r11, %r13
        vpaddd %ymm0, %ymm3, %ymm0
        movq %r13, 344(%rsp)
        andnq %rcx, %rbx, %r13
        vpsubd %ymm1, %ymm5, %ymm10
        xorq %r12, %r13
        movq %r13, 352(%rsp)
        vpaddd %ymm1, %ymm5, %ymm1
        movq 16(%rsp), %rbx
        vpxor %ymm15, %ymm10, %ymm10
        xorq 416(%rsp), %rbx
        rorxq $2, %rbx, %rbx
        vpmaddwd %ymm12, %ymm10, %ymm5
        movq 64(%rsp), %rcx
        xorq 424(%rsp), %rcx
        vpmaddwd %ymm12, %ymm7, %ymm3
        rorxq $9, %rcx, %rcx
        vpxor %ymm15, %ymm3, %ymm3
        movq 112(%rsp), %rbp
        xorq 432(%rsp), %rbp
        vpmaddwd %ymm14, %ymm3, %ymm3
        rorxq $25, %rbp, %rbp
        movq 120(%rsp), %r11
        vpaddd %ymm6, %ymm9, %ymm6
        xorq 400(%rsp), %r11
        vpsubd %ymm2, %ymm4, %ymm9
        rorxq $23, %r11, %r11
        movq 168(%rsp), %r12
        vpxor %ymm15, %ymm9, %ymm9
        xorq 408(%rsp), %r12
        rorxq $62, %r12, %r12
        vpsubd %ymm6, %ymm8, %ymm11
        andnq %rbp, %rcx, %r13
        vpxor %ymm15, %ymm11, %ymm11
        xorq %rbx, %r13
        movq %r13, 360(%rsp)
        vpaddd %ymm2, %ymm4, %ymm2
        andnq %r11, %rbp, %r13
        vpmaddwd %ymm12, %ymm9, %ymm4
        xorq %rcx, %r13
        movq %r13, 368(%rsp)
        vpaddd %ymm6, %ymm8, %ymm6
        andnq %r12, %r11, %r13
        xorq %rbp, %r13
        vmovdqa 160(%rsi), %ymm8
        movq %r13, 376(%rsp)
        vpmaddwd %ymm12, %ymm11, %ymm12
        andnq %rbx, %r12, %r13
        xorq %r11, %r13
        vpmaddwd %ymm8, %ymm7, %ymm7
        movq %r13, 384(%rsp)
        andnq %rcx, %rbx, %r13
        vpxor %ymm15, %ymm5, %ymm5
        xorq %r12, %r13
        vpmaddwd %ymm14, %ymm5, %ymm5
        movq %r13, 392(%rsp)
        movq 200(%rsp), %rbx
        vpmaddwd %ymm8, %ymm9, %ymm9
        xorq 240(%rsp), %rbx
        xorq 280(%rsp), %rbx
        vpxor %ymm15, %ymm12, %ymm12
        xorq 320(%rsp), %rbx
        vpmaddwd %ymm14, %ymm12, %ymm12
        xorq 360(%rsp), %rbx
        movq 208(%rsp), %rcx
        vpaddd %ymm3, %ymm7, %ymm3
        xorq 248(%rsp), %rcx
        xorq 288(%rsp), %rcx
        vpunpckldq %ymm2, %ymm0, %ymm7
        xorq 328(%rsp), %rcx
        vpunpckhdq %ymm2, %ymm0, %ymm0
        xorq 368(%rsp), %rcx
        movq 216(%rsp), %rbp
        vpunpckldq %ymm6, %ymm1, %ymm2
        xorq 256(%rsp), %rbp
        xorq 296(%rsp), %rbp
        vpunpckhdq %ymm6, %ymm1, %ymm1
        xorq 336(%rsp), %rbp
        vpmaddwd %ymm8, %ymm10, %ymm10
        xorq 376(%rsp), %rbp
        movq 224(%rsp), %r11
        vpxor %ymm15, %ymm4, %ymm4
        xorq 264(%rsp), %r11
        xorq 304(%rsp), %r11
        vpmaddwd %ymm14, %ymm4, %ymm4
        xorq 344(%rsp), %r11
        vpmaddwd %ymm8, %ymm11, %ymm8
        xorq 384(%rsp), %r11
        movq 232(%rsp), %r12
        vpaddd %ymm12, %ymm8, %ymm8
        xorq 272(%rsp), %r12
        xorq 312(%rsp), %r12
        vpaddd %ymm5, %ymm10, %ymm5
        xorq 352(%rsp), %r12
        vpaddd %ymm4, %ymm9, %ymm4
        xorq 392(%rsp), %r12
        rorxq $63, %rcx, %r13
        vpunpckldq %ymm4, %ymm3, %ymm6
        xorq %r12, %r13
        vpunpckhdq %ymm4, %ymm3, %ymm3
        movq %r13, 400(%rsp)
        rorxq $63, %rbp, %r13
        vpunpckldq %ymm8, %ymm5, %ymm4
        xorq %rbx, %r13
        movq %r13, 408(%rsp)
        vpunpckhdq %ymm8, %ymm5, %ymm5
        rorxq $63, %r11, %r13
        vpunpcklqdq %ymm2, %ymm7, %ymm8
        xorq %rcx, %r13
        movq %r13, 416(%rsp)
        vpunpckhqdq %ymm2, %ymm7, %ymm2
        rorxq $63, %r12, %r13
        xorq %rbp, %r13
        vpunpcklqdq %ymm1, %ymm0, %ymm7
        movq %r13, 424(%rsp)
        vpunpckhqdq %ymm1, %ymm0, %ymm0
        rorxq $63, %rbx, %r13
        xorq %r11, %r13
        vpunpcklqdq %ymm4, %ymm6, %ymm1
        movq %r13, 432(%rsp)
        movq 200(%rsp), %rbx
        vpunpckhqdq %ymm4, %ymm6, %ymm4
        xorq 400(%rsp), %rbx
        vpunpcklqdq %ymm5, %ymm3, %ymm6
        movq 248(%rsp), %rcx
        xorq 408(%rsp), %rcx
        vpunpckhqdq %ymm5, %ymm3, %ymm3
        rorxq $20, %rcx, %rcx
        movq 296(%rsp), %rbp
        vperm2i128 $0x20, %ymm1, %ymm8, %ymm5
        xorq 416(%rsp), %rbp
        vperm2i128 $0x31, %ymm1, %ymm8, %ymm1
        rorxq $21, %rbp, %rbp
        movq 344(%rsp), %r11
        vperm2i128 $0x20, %ymm4, %ymm2, %ymm8
        xorq 424(%rsp), %r11
        rorxq $43, %r11, %r11
        vperm2i128 $0x31, %ymm4, %ymm2, %ymm2
        movq 392(%rsp), %r12
        vperm2i128 $0x20, %ymm6, %ymm7, %ymm4
        xorq 432(%rsp), %r12
        rorxq $50, %r12, %r12
        vperm2i128 $0x31, %ymm6, %ymm7, %ymm6
        andnq %rbp, %rcx, %r13
        xorq %rbx, %r13
        vperm2i128 $0x20, %ymm3, %ymm0, %ymm7
        xorq 448(%rsp), %r13
        vperm2i128 $0x31, %ymm3, %ymm0, %ymm0
        movq %r13, 0(%rsp)
        andnq %r11, %rbp, %r13
        vpsubd %ymm7, %ymm4, %ymm9
        xorq %rcx, %r13
        movq %r13, 8(%rsp)
        vpxor %ymm15, %ymm9, %ymm9
        andnq %r12, %r11, %r13
        vpsubd %ymm0, %ymm6, %ymm11
        xorq %rbp, %r13
        movq %r13, 16(%rsp)
        vpaddd %ymm0, %ymm6, %ymm0
        andnq %rbx, %r12, %r13
        xorq %r11, %r13
        vpmaddwd -32(%rsi), %ymm9, %ymm6
        movq %r13, 24(%rsp)
        vpsubd %ymm2, %ymm1, %ymm10
        andnq %rcx, %rbx, %r13
        xorq %r12, %r13
        vpxor %ymm15, %ymm10, %ymm10
        movq %r13, 32(%rsp)
        vpsubd %ymm8, %ymm5, %ymm3
        movq 224(%rsp), %rbx
        xorq 424(%rsp), %rbx
        vpxor %ymm15, %ymm3, %ymm3
        rorxq $36, %rbx, %rbx
        movq 272(%rsp), %rcx
        vpmaddwd -128(%rsi), %ymm3, %ymm12
        xorq 432(%rsp), %rcx
        vpmaddwd -96(%rsi), %ymm3, %ymm3
        rorxq $44, %rcx, %rcx
        movq 280(%rsp), %rbp
        vpaddd %ymm8, %ymm5, %ymm5
        xorq 400(%rsp), %rbp
        rorxq $61, %rbp, %rbp
        vpmaddwd -64(%rsi), %ymm9, %ymm8
        movq 328(%rsp), %r11
        vpmaddwd 32(%rsi), %ymm10, %ymm9
        xorq 408(%rsp), %r11
        rorxq $19, %r11, %r11
        vpaddd %ymm7, %ymm4, %ymm4
        movq 376(%rsp), %r12
        xorq 416(%rsp), %r12
        vpmaddwd 0(%rsi), %ymm10, %ymm7
        rorxq $3, %r12, %r12
        vpaddd %ymm2, %ymm1, %ymm1
        andnq %rbp, %rcx, %r13
        xorq %rbx, %r13
        vpxor %ymm15, %ymm11, %ymm11
        movq %r13, 40(%rsp)
        andnq %r11, %rbp, %r13
        vpmaddwd 96(%rsi), %ymm11, %ymm10
        xorq %rcx, %r13
        vpmaddwd 64(%rsi), %ymm11, %ymm2
        movq %r13, 48(%rsp)
        andnq %r12, %r11, %r13
        vpxor %ymm15, %ymm12, %ymm12
        xorq %rbp, %r13
        movq %r13, 56(%rsp)
        vpmaddwd %ymm14, %ymm12, %ymm12
        andnq %rbx, %r12, %r13
        vpaddd %ymm12, %ymm3, %ymm3
        xorq %r11, %r13
        movq %r13, 64(%rsp)
        vpbroadcastd -160(%rsi), %ymm12
        andnq %rcx, %rbx, %r13
        xorq %r12, %r13
        vpxor %ymm15, %ymm7, %ymm7
        movq %r13, 72(%rsp)
        vpmaddwd %ymm14, %ymm7, %ymm7
        movq 208(%rsp), %rbx
        xorq 408(%rsp), %rbx
        vpaddd %ymm7, %ymm9, %ymm7
        rorxq $63, %rbx, %rbx
        movq 256(%rsp), %rcx
        vpxor %ymm15, %ymm8, %ymm8
        xorq 416(%rsp), %rcx
        vpmaddwd %ymm14, %ymm8, %ymm8
        rorxq $58, %rcx, %rcx
        movq 304(%rsp), %rbp
        vpaddd %ymm8, %ymm6, %ymm6
        xorq 424(%rsp), %rbp
        vpsubd %ymm6, %ymm3, %ymm9
        rorxq $39, %rbp, %rbp
        movq 352(%rsp), %r11
        vpxor %ymm15, %ymm9, %ymm9
        xorq 432(%rsp), %r11
        rorxq $56, %r11, %r11
        vpsubd %ymm4, %ymm5, %ymm8
        movq 360(%rsp), %r12
        vpaddd %ymm6, %ymm3, %ymm3
        xorq 400(%rsp), %r12
        rorxq $46, %r12, %r12
        vpxor %ymm15, %ymm8, %ymm8
        andnq %rbp, %rcx, %r13
        xorq %rbx, %r13
        vpaddd %ymm4, %ymm5, %ymm4
        movq %r13, 80(%rsp)
        vpbroadcastd -152(%rsi), %ymm5
        andnq %r11, %rbp, %r13
        xorq %rcx, %r13
        vpmaddwd %ymm12, %ymm8, %ymm6
        movq %r13, 88(%rsp)
        andnq %r12, %r11, %r13
        vpmaddwd %ymm12, %ymm9, %ymm12
        xorq %rbp, %r13
        vpxor %ymm15, %ymm6, %ymm6
        movq %r13, 96(%rsp)
        andnq %rbx, %r12, %r13
        vpmaddwd %ymm14, %ymm6, %ymm6
        xorq %r11, %r13
        movq %r13, 104(%rsp)
        vpxor %ymm15, %ymm12, %ymm12
        andnq %rcx, %rbx, %r13
        vpmaddwd %ymm14, %ymm12, %ymm12
        xorq %r12, %r13
        movq %r13, 112(%rsp)
        vpxor %ymm15, %ymm2, %ymm2
        movq 232(%rsp), %rbx
        xorq 432(%rsp), %rbx
        vpmaddwd %ymm14, %ymm2, %ymm2
        rorxq $37, %rbx, %rbx
        vpaddd %ymm2, %ymm10, %ymm2
        movq 240(%rsp), %rcx
        xorq 400(%rsp), %rcx
        vpsubd %ymm0, %ymm1, %ymm10
        rorxq $28, %rcx, %rcx
        movq 288(%rsp), %rbp
        vpxor %ymm15, %ymm10, %ymm10
        xorq 408(%rsp), %rbp
        vpaddd %ymm0, %ymm1, %ymm0
        rorxq $54, %rbp, %rbp
        movq 336(%rsp), %r11
        vpmaddwd %ymm5, %ymm10, %ymm1
        xorq 416(%rsp), %r11
        rorxq $49, %r11, %r11
        vpsubd %ymm2, %ymm7, %ymm11
        movq 384(%rsp), %r12
        vpaddd %ymm2, %ymm7, %ymm2
        xorq 424(%rsp), %r12
        rorxq $8, %r12, %r12
        vpbroadcastd -156(%rsi), %ymm7
        andnq %rbp, %rcx, %r13
        xorq %rbx, %r13
        vpxor %ymm15, %ymm11, %ymm11
        movq %r13, 120(%rsp)
        vpmaddwd %ymm5, %ymm11, %ymm5
        andnq %r11, %rbp, %r13
        xorq %rcx, %r13
        vpxor %ymm15, %ymm5, %ymm5
        movq %r13, 128(%rsp)
        vpmaddwd %ymm14, %ymm5, %ymm5
        andnq %r12, %r11, %r13
        xorq %rbp, %r13
        vpxor %ymm15, %ymm1, %ymm1
        movq %r13, 136(%rsp)
        andnq %rbx, %r12, %r13
        vpmaddwd %ymm14, %ymm1, %ymm1
        xorq %r11, %r13
        vpmaddwd %ymm7, %ymm8, %ymm8
        movq %r13, 144(%rsp)
        andnq %rcx, %rbx, %r13
        vpmaddwd %ymm7, %ymm9, %ymm7
        xorq %r12, %r13
        movq %r13, 152(%rsp)
        vpbroadcastd -148(%rsi), %ymm9
        movq 216(%rsp), %rbx
        vmovdqa %ymm3, -96(%r8)
        xorq 416(%rsp), %rbx
        rorxq $2, %rbx, %rbx
        vpmaddwd %ymm9, %ymm10, %ymm10
        movq 264(%rsp), %rcx
        xorq 424(%rsp), %rcx
        vmovdqa %ymm4, -128(%r8)
        rorxq $9, %rcx, %rcx
        vpaddd %ymm6, %ymm8, %ymm6
        movq 312(%rsp), %rbp
        xorq 432(%rsp), %rbp
        vmovdqa %ymm6, -64(%r8)
        rorxq $25, %rbp, %rbp
        movq 320(%rsp), %r11
        vmovdqa %ymm0, 0(%r8)
        xorq 400(%rsp), %r11
        vpmaddwd %ymm9, %ymm11, %ymm9
        rorxq $23, %r11, %r11
        movq 368(%rsp), %r12
        vpaddd %ymm5, %ymm9, %ymm5
        xorq 408(%rsp), %r12
        rorxq $62, %r12, %r12
        vmovdqa %ymm2, 32(%r8)
        andnq %rbp, %rcx, %r13
        vmovdqa %ymm5, 96(%r8)
        xorq %rbx, %r13
        movq %r13, 160(%rsp)
        vpaddd %ymm12, %ymm7, %ymm7
        andnq %r11, %rbp, %r13
        xorq %rcx, %r13
        vmovdqa %ymm7, -32(%r8)
        movq %r13, 168(%rsp)
        vpaddd %ymm1, %ymm10, %ymm1
        andnq %r12, %r11, %r13
        xorq %rbp, %r13
        vmovdqa %ymm1, 64(%r8)
        movq %r13, 176(%rsp)
        andnq %rbx, %r12, %r13
        addq $256, %r8
        xorq %r11, %r13
        addq $256, %r9
        movq %r13, 184(%rsp)
        andnq %rcx, %rbx, %r13
        addq $736, %rsi
        xorq %r12, %r13
        movq %r13, 192(%rsp)
        cmpq %r10, %r8
        jne Lpq_inverse_tiles
        subq $3616, %rsi
        xorl %eax, %eax
Lpq_inverse_wide:
        
        vmovdqa 0(%rdi,%rax), %ymm0
        vmovdqa 128(%rdi,%rax), %ymm1
        vmovdqa 256(%rdi,%rax), %ymm2
        vmovdqa 384(%rdi,%rax), %ymm3
        vmovdqa 512(%rdi,%rax), %ymm4
        vmovdqa 640(%rdi,%rax), %ymm5
        vmovdqa 768(%rdi,%rax), %ymm6
        vmovdqa 896(%rdi,%rax), %ymm7
        vpsubd %ymm1, %ymm0, %ymm8
        vpxor %ymm15, %ymm8, %ymm8
        vpaddd %ymm1, %ymm0, %ymm0
        vpmaddwd 192(%rsi), %ymm8, %ymm1
        vpsubd %ymm3, %ymm2, %ymm9
        vpxor %ymm15, %ymm9, %ymm9
        vpsubd %ymm5, %ymm4, %ymm10
        vpxor %ymm15, %ymm10, %ymm10
        vpsubd %ymm7, %ymm6, %ymm11
        vpmaddwd 224(%rsi), %ymm8, %ymm8
        vpaddd %ymm3, %ymm2, %ymm2
        vpmaddwd 256(%rsi), %ymm9, %ymm3
        vpaddd %ymm5, %ymm4, %ymm4
        vpmaddwd 320(%rsi), %ymm10, %ymm5
        vpaddd %ymm7, %ymm6, %ymm6
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd 384(%rsi), %ymm11, %ymm7
        vpxor %ymm15, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm1, %ymm1
        vpxor %ymm15, %ymm3, %ymm3
        vpmaddwd %ymm14, %ymm3, %ymm3
        vpaddd %ymm1, %ymm8, %ymm1
        vpmaddwd 288(%rsi), %ymm9, %ymm8
        vpmaddwd 352(%rsi), %ymm10, %ymm9
        vpmaddwd 416(%rsi), %ymm11, %ymm10
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm14, %ymm5, %ymm5
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm7, %ymm7
        vpaddd %ymm3, %ymm8, %ymm3
        vpsubd %ymm2, %ymm0, %ymm8
        vpaddd %ymm2, %ymm0, %ymm0
        vpxor %ymm15, %ymm8, %ymm8
        vpmaddwd 4480(%rsi), %ymm8, %ymm2
        vpaddd %ymm5, %ymm9, %ymm5
        vpsubd %ymm3, %ymm1, %ymm9
        vpaddd %ymm3, %ymm1, %ymm1
        vpxor %ymm15, %ymm9, %ymm9
        vpmaddwd 64(%rsi), %ymm9, %ymm3
        vpaddd %ymm7, %ymm10, %ymm7
        vpsubd %ymm6, %ymm4, %ymm10
        vpmaddwd 4512(%rsi), %ymm8, %ymm8
        vpaddd %ymm6, %ymm4, %ymm4
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
        vpmaddwd 96(%rsi), %ymm9, %ymm9
        vpxor %ymm15, %ymm10, %ymm10
        vpmaddwd 4544(%rsi), %ymm10, %ymm6
        vpmaddwd 4576(%rsi), %ymm10, %ymm10
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd 128(%rsi), %ymm11, %ymm7
        vpmaddwd 160(%rsi), %ymm11, %ymm11
        vpsubd %ymm4, %ymm0, %ymm12
        vpaddd %ymm4, %ymm0, %ymm0
        vpsubd %ymm5, %ymm1, %ymm13
        vpxor %ymm15, %ymm2, %ymm2
        vpmaddwd %ymm14, %ymm2, %ymm2
        vpaddd %ymm5, %ymm1, %ymm1
        vpxor %ymm15, %ymm3, %ymm3
        vpmaddwd %ymm14, %ymm3, %ymm3
        vpxor %ymm15, %ymm0, %ymm0
        vpmaddwd 448(%rsi), %ymm0, %ymm4
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd 0(%rsi), %ymm12, %ymm5
        vpxor %ymm15, %ymm6, %ymm6
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm7, %ymm7
        vpmaddwd 480(%rsi), %ymm0, %ymm0
        vpaddd %ymm2, %ymm8, %ymm2
        vpaddd %ymm3, %ymm9, %ymm3
        vpmaddwd 32(%rsi), %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpaddd %ymm6, %ymm10, %ymm6
        vpmaddwd 4608(%rsi), %ymm13, %ymm10
        vpsubd %ymm6, %ymm2, %ymm8
        vpaddd %ymm6, %ymm2, %ymm2
        vpaddd %ymm7, %ymm11, %ymm7
        vpmaddwd 4640(%rsi), %ymm13, %ymm13
        vpsubd %ymm7, %ymm3, %ymm9
        vpaddd %ymm7, %ymm3, %ymm3
        vpxor %ymm15, %ymm8, %ymm8
        vpmaddwd 4608(%rsi), %ymm8, %ymm6
        vpmaddwd 4640(%rsi), %ymm8, %ymm8
        vpxor %ymm15, %ymm9, %ymm9
        vpmaddwd 4608(%rsi), %ymm9, %ymm7
        vpmaddwd 4640(%rsi), %ymm9, %ymm9
        vpxor %ymm15, %ymm4, %ymm4
        vpmaddwd %ymm14, %ymm4, %ymm4
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm14, %ymm5, %ymm5
        vpxor %ymm15, %ymm10, %ymm10
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpaddd 128(%rdx,%rax), %ymm1, %ymm1
        vpaddd 256(%rdx,%rax), %ymm2, %ymm2
        vpaddd 384(%rdx,%rax), %ymm3, %ymm3
        vpxor %ymm15, %ymm6, %ymm6
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpaddd %ymm4, %ymm0, %ymm0
        vpaddd 0(%rdx,%rax), %ymm0, %ymm0
        vpaddd %ymm5, %ymm12, %ymm12
        vpaddd 512(%rdx,%rax), %ymm12, %ymm12
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm7, %ymm7
        vpaddd %ymm10, %ymm13, %ymm13
        vpaddd 640(%rdx,%rax), %ymm13, %ymm13
        vpaddd %ymm6, %ymm8, %ymm8
        vpaddd 768(%rdx,%rax), %ymm8, %ymm8
        vpaddd %ymm7, %ymm9, %ymm9
        vpaddd 896(%rdx,%rax), %ymm9, %ymm9
        vmovdqa %ymm0, 0(%rdi,%rax)
        vmovdqa %ymm1, 128(%rdi,%rax)
        vmovdqa %ymm2, 256(%rdi,%rax)
        vmovdqa %ymm3, 384(%rdi,%rax)
        vmovdqa %ymm12, 512(%rdi,%rax)
        vmovdqa %ymm13, 640(%rdi,%rax)
        vmovdqa %ymm8, 768(%rdi,%rax)
        vmovdqa %ymm9, 896(%rdi,%rax)
        addq $32, %rax
        cmpq $128, %rax
        jne Lpq_inverse_wide
        vzeroupper
        movq pq_kx(%rip), %rbx
        movq 0(%rsp), %rcx
        movq %rcx, 0(%rbx)
        movq 8(%rsp), %rcx
        movq %rcx, 8(%rbx)
        movq 16(%rsp), %rcx
        movq %rcx, 16(%rbx)
        movq 24(%rsp), %rcx
        movq %rcx, 24(%rbx)
        movq 32(%rsp), %rcx
        movq %rcx, 32(%rbx)
        movq 40(%rsp), %rcx
        movq %rcx, 40(%rbx)
        movq 48(%rsp), %rcx
        movq %rcx, 48(%rbx)
        movq 56(%rsp), %rcx
        movq %rcx, 56(%rbx)
        movq 64(%rsp), %rcx
        movq %rcx, 64(%rbx)
        movq 72(%rsp), %rcx
        movq %rcx, 72(%rbx)
        movq 80(%rsp), %rcx
        movq %rcx, 80(%rbx)
        movq 88(%rsp), %rcx
        movq %rcx, 88(%rbx)
        movq 96(%rsp), %rcx
        movq %rcx, 96(%rbx)
        movq 104(%rsp), %rcx
        movq %rcx, 104(%rbx)
        movq 112(%rsp), %rcx
        movq %rcx, 112(%rbx)
        movq 120(%rsp), %rcx
        movq %rcx, 120(%rbx)
        movq 128(%rsp), %rcx
        movq %rcx, 128(%rbx)
        movq 136(%rsp), %rcx
        movq %rcx, 136(%rbx)
        movq 144(%rsp), %rcx
        movq %rcx, 144(%rbx)
        movq 152(%rsp), %rcx
        movq %rcx, 152(%rbx)
        movq 160(%rsp), %rcx
        movq %rcx, 160(%rbx)
        movq 168(%rsp), %rcx
        movq %rcx, 168(%rbx)
        movq 176(%rsp), %rcx
        movq %rcx, 176(%rbx)
        movq 184(%rsp), %rcx
        movq %rcx, 184(%rbx)
        movq 192(%rsp), %rcx
        movq %rcx, 192(%rbx)
        addq $464, %rsp
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        popq %rbp
        popq %rbx
        retq
        .cfi_endproc
MLD_ASM_FN_SIZE(pq_inv4)
#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
