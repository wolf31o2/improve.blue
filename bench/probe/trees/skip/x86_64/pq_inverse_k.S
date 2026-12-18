


#include "backend.h"
.text
.balign 4
.global MLD_ASM_NAMESPACE(pq_inverse_k)
MLD_ASM_FN_SYMBOL(pq_inverse_k)
        .cfi_startproc
        pushq %rbx
        pushq %rbp
        pushq %r12
        pushq %r13
        pushq %r14
        pushq %r15
        subq $1416, %rsp
        movq %r8, 64(%rsp)
        movq %rcx, 72(%rsp)
        leaq 128(%rsp), %r15
        movq 0(%rcx), %rbp
        movq %rbp, 0(%r15)
        movq 8(%rcx), %rbp
        movq %rbp, 8(%r15)
        movq 16(%rcx), %rbp
        movq %rbp, 16(%r15)
        movq 24(%rcx), %rbp
        movq %rbp, 24(%r15)
        movq 32(%rcx), %rbp
        movq %rbp, 32(%r15)
        movq 40(%rcx), %rbp
        movq %rbp, 40(%r15)
        movq 48(%rcx), %rbp
        movq %rbp, 48(%r15)
        movq 56(%rcx), %rbp
        movq %rbp, 56(%r15)
        movq 64(%rcx), %rbp
        movq %rbp, 64(%r15)
        movq 72(%rcx), %rbp
        movq %rbp, 72(%r15)
        movq 80(%rcx), %rbp
        movq %rbp, 80(%r15)
        movq 88(%rcx), %rbp
        movq %rbp, 88(%r15)
        movq 96(%rcx), %rbp
        movq %rbp, 96(%r15)
        movq 104(%rcx), %rbp
        movq %rbp, 104(%r15)
        movq 112(%rcx), %rbp
        movq %rbp, 112(%r15)
        movq 120(%rcx), %rbp
        movq %rbp, 120(%r15)
        movq 128(%rcx), %rbp
        movq %rbp, 128(%r15)
        movq 136(%rcx), %rbp
        movq %rbp, 136(%r15)
        movq 144(%rcx), %rbp
        movq %rbp, 144(%r15)
        movq 152(%rcx), %rbp
        movq %rbp, 152(%r15)
        movq 160(%rcx), %rbp
        movq %rbp, 160(%r15)
        movq 168(%rcx), %rbp
        movq %rbp, 168(%r15)
        movq 176(%rcx), %rbp
        movq %rbp, 176(%r15)
        movq 184(%rcx), %rbp
        movq %rbp, 184(%r15)
        movq 192(%rcx), %rbp
        movq %rbp, 192(%r15)
        
        leaq 128(%rdi), %r8
        leaq 128(%rdx), %r9
        leaq 3456(%rsi), %rdx
        addq $672, %rsi
        leaq 1152(%rdi), %r10
Lpq_inverse_tiles:
        vmovdqa 1248(%rdx), %ymm15
        movq 64(%rsp), %rbx
        vmovshdup -128(%r8), %ymm11
        movq 0(%rbx), %rbp
        vmovdqa 1216(%rdx), %ymm14
        movq %rbp, 40(%rsp)
        vmovdqa -128(%r8), %ymm10
        movq 8(%rbx), %rbp
        vpmuldq -128(%r9), %ymm10, %ymm0
        movq %rbp, 48(%rsp)
        movq 16(%rbx), %rbp
        vmovdqa -96(%r8), %ymm10
        movq %rbp, 56(%rsp)
        vpmuldq -96(%r9), %ymm10, %ymm2
        addq $24, 64(%rsp)
        vmovdqa 992(%r8), %ymm10
        movq 0(%r15), %rbx
        vpmuldq 896(%r9), %ymm10, %ymm12
        xorq 40(%r15), %rbx
        xorq 80(%r15), %rbx
        vmovdqa 1024(%r8), %ymm10
        xorq 120(%r15), %rbx
        vpmuldq -124(%r9), %ymm11, %ymm1
        xorq 160(%r15), %rbx
        vmovshdup -96(%r9), %ymm11
        movq 8(%r15), %rbp
        vpmuldq -92(%r8), %ymm11, %ymm3
        xorq 48(%r15), %rbp
        xorq 88(%r15), %rbp
        vmovdqu 996(%r8), %ymm11
        xorq 128(%r15), %rbp
        vpmuldq 900(%r9), %ymm11, %ymm13
        xorq 168(%r15), %rbp
        vmovshdup %ymm10, %ymm11
        movq 16(%r15), %r11
        vpaddq %ymm12, %ymm0, %ymm0
        xorq 56(%r15), %r11
        xorq 96(%r15), %r11
        vpmuldq 928(%r9), %ymm10, %ymm12
        xorq 136(%r15), %r11
        vmovshdup 928(%r9), %ymm10
        xorq 176(%r15), %r11
        vpaddq %ymm13, %ymm1, %ymm1
        movq 24(%r15), %r12
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq 64(%r15), %r12
        xorq 104(%r15), %r12
        vmovshdup 2112(%r8), %ymm11
        xorq 144(%r15), %r12
        vmovdqa 2112(%r8), %ymm10
        xorq 184(%r15), %r12
        vpaddq %ymm12, %ymm2, %ymm2
        movq 32(%r15), %r13
        vpmuldq 1920(%r9), %ymm10, %ymm12
        xorq 72(%r15), %r13
        vmovdqa 2144(%r8), %ymm10
        xorq 112(%r15), %r13
        xorq 152(%r15), %r13
        vpaddq %ymm13, %ymm3, %ymm3
        xorq 192(%r15), %r13
        vpmuldq 1924(%r9), %ymm11, %ymm13
        rorxq $63, %rbp, %r14
        vmovshdup 1952(%r9), %ymm11
        xorq %r13, %r14
        vpaddq %ymm13, %ymm1, %ymm1
        movq %r14, 0(%rsp)
        rorxq $63, %r11, %r14
        vpmuldq 2148(%r8), %ymm11, %ymm13
        xorq %rbx, %r14
        vmovdqu 3236(%r8), %ymm11
        movq %r14, 8(%rsp)
        vpaddq %ymm12, %ymm0, %ymm0
        rorxq $63, %r12, %r14
        vpmuldq 1952(%r9), %ymm10, %ymm12
        xorq %rbp, %r14
        movq %r14, 16(%rsp)
        vmovdqa 3232(%r8), %ymm10
        rorxq $63, %r13, %r14
        vpaddq %ymm12, %ymm2, %ymm2
        xorq %r11, %r14
        vpmuldq 2944(%r9), %ymm10, %ymm12
        movq %r14, 24(%rsp)
        vmovdqa 3264(%r8), %ymm10
        rorxq $63, %rbx, %r14
        xorq %r12, %r14
        vpaddq %ymm12, %ymm0, %ymm0
        movq %r14, 32(%rsp)
        vpmuldq 2976(%r9), %ymm10, %ymm12
        movq 0(%r15), %rbx
        vpaddq %ymm12, %ymm2, %ymm2
        xorq 0(%rsp), %rbx
        vpmuldq %ymm2, %ymm14, %ymm12
        movq 48(%r15), %rbp
        xorq 8(%rsp), %rbp
        vpmuldq %ymm12, %ymm15, %ymm12
        rorxq $20, %rbp, %rbp
        vpsubd %ymm12, %ymm2, %ymm2
        movq 96(%r15), %r11
        vpaddq %ymm13, %ymm3, %ymm3
        xorq 16(%rsp), %r11
        vpmuldq 2948(%r9), %ymm11, %ymm13
        rorxq $21, %r11, %r11
        movq 144(%r15), %r12
        vmovshdup %ymm10, %ymm11
        xorq 24(%rsp), %r12
        vmovshdup 2976(%r9), %ymm10
        rorxq $43, %r12, %r12
        vpaddq %ymm13, %ymm1, %ymm1
        movq 192(%r15), %r13
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq 32(%rsp), %r13
        vpmuldq %ymm1, %ymm14, %ymm11
        rorxq $50, %r13, %r13
        andnq %r11, %rbp, %r14
        vpmuldq %ymm0, %ymm14, %ymm10
        xorq %rbx, %r14
        vpmuldq %ymm10, %ymm15, %ymm10
        xorq 40(%rsp), %r14
        vpmuldq %ymm11, %ymm15, %ymm11
        movq %r14, 256(%r15)
        vpaddq %ymm13, %ymm3, %ymm3
        andnq %r12, %r11, %r14
        xorq %rbp, %r14
        vpmuldq %ymm3, %ymm14, %ymm13
        movq %r14, 264(%r15)
        vpsubd %ymm11, %ymm1, %ymm1
        andnq %r13, %r12, %r14
        vmovshdup -64(%r8), %ymm11
        xorq %r11, %r14
        vpmuldq %ymm13, %ymm15, %ymm13
        movq %r14, 272(%r15)
        andnq %rbx, %r13, %r14
        vpsubd %ymm13, %ymm3, %ymm3
        xorq %r12, %r14
        vshufps $0xdd, %ymm3, %ymm1, %ymm1
        movq %r14, 280(%r15)
        vpmuldq -60(%r9), %ymm11, %ymm3
        andnq %rbp, %rbx, %r14
        vmovshdup -32(%r9), %ymm11
        xorq %r13, %r14
        movq %r14, 288(%r15)
        vpmuldq -28(%r8), %ymm11, %ymm5
        movq 24(%r15), %rbx
        vmovdqu 1060(%r8), %ymm11
        xorq 24(%rsp), %rbx
        vpmuldq 964(%r9), %ymm11, %ymm13
        rorxq $36, %rbx, %rbx
        vpsubd %ymm10, %ymm0, %ymm0
        movq 72(%r15), %rbp
        xorq 32(%rsp), %rbp
        vmovdqa -64(%r8), %ymm10
        rorxq $44, %rbp, %rbp
        vshufps $0xdd, %ymm2, %ymm0, %ymm0
        movq 80(%r15), %r11
        vpmuldq -64(%r9), %ymm10, %ymm2
        xorq 0(%rsp), %r11
        vmovdqa -32(%r8), %ymm10
        rorxq $61, %r11, %r11
        movq 128(%r15), %r12
        vpmuldq -32(%r9), %ymm10, %ymm4
        xorq 8(%rsp), %r12
        vmovdqa 1056(%r8), %ymm10
        rorxq $19, %r12, %r12
        vpmuldq 960(%r9), %ymm10, %ymm12
        movq 176(%r15), %r13
        vmovdqa 1088(%r8), %ymm10
        xorq 16(%rsp), %r13
        vmovshdup %ymm10, %ymm11
        rorxq $3, %r13, %r13
        andnq %r11, %rbp, %r14
        vpaddq %ymm13, %ymm3, %ymm3
        xorq %rbx, %r14
        vpaddq %ymm12, %ymm2, %ymm2
        movq %r14, 296(%r15)
        vpmuldq 992(%r9), %ymm10, %ymm12
        andnq %r12, %r11, %r14
        vmovshdup 992(%r9), %ymm10
        xorq %rbp, %r14
        movq %r14, 304(%r15)
        vpmuldq %ymm10, %ymm11, %ymm13
        andnq %r13, %r12, %r14
        vmovshdup 2176(%r8), %ymm11
        xorq %r11, %r14
        vmovdqa 2176(%r8), %ymm10
        movq %r14, 312(%r15)
        vpaddq %ymm13, %ymm5, %ymm5
        andnq %rbx, %r13, %r14
        xorq %r12, %r14
        vpmuldq 1988(%r9), %ymm11, %ymm13
        movq %r14, 320(%r15)
        vmovshdup 2016(%r9), %ymm11
        andnq %rbp, %rbx, %r14
        vpaddq %ymm12, %ymm4, %ymm4
        xorq %r13, %r14
        vpmuldq 1984(%r9), %ymm10, %ymm12
        movq %r14, 328(%r15)
        movq 8(%r15), %rbx
        vmovdqa 2208(%r8), %ymm10
        xorq 8(%rsp), %rbx
        vpaddq %ymm13, %ymm3, %ymm3
        rorxq $63, %rbx, %rbx
        vpmuldq 2212(%r8), %ymm11, %ymm13
        movq 56(%r15), %rbp
        vmovdqu 3300(%r8), %ymm11
        xorq 16(%rsp), %rbp
        rorxq $58, %rbp, %rbp
        vpaddq %ymm13, %ymm5, %ymm5
        movq 104(%r15), %r11
        vpmuldq 3012(%r9), %ymm11, %ymm13
        xorq 24(%rsp), %r11
        vpaddq %ymm13, %ymm3, %ymm3
        rorxq $39, %r11, %r11
        vpaddq %ymm12, %ymm2, %ymm2
        movq 152(%r15), %r12
        xorq 32(%rsp), %r12
        vpmuldq 2016(%r9), %ymm10, %ymm12
        rorxq $56, %r12, %r12
        vmovdqa 3296(%r8), %ymm10
        movq 160(%r15), %r13
        vpaddq %ymm12, %ymm4, %ymm4
        xorq 0(%rsp), %r13
        vpmuldq 3008(%r9), %ymm10, %ymm12
        rorxq $46, %r13, %r13
        vmovdqa 3328(%r8), %ymm10
        andnq %r11, %rbp, %r14
        xorq %rbx, %r14
        vmovshdup %ymm10, %ymm11
        movq %r14, 336(%r15)
        vpaddq %ymm12, %ymm2, %ymm2
        andnq %r12, %r11, %r14
        vpmuldq 3040(%r9), %ymm10, %ymm12
        xorq %rbp, %r14
        vmovshdup 3040(%r9), %ymm10
        movq %r14, 344(%r15)
        andnq %r13, %r12, %r14
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq %r11, %r14
        vpmuldq %ymm3, %ymm14, %ymm11
        movq %r14, 352(%r15)
        vpmuldq %ymm2, %ymm14, %ymm10
        andnq %rbx, %r13, %r14
        vpmuldq %ymm10, %ymm15, %ymm10
        xorq %r12, %r14
        movq %r14, 360(%r15)
        vpmuldq %ymm11, %ymm15, %ymm11
        andnq %rbp, %rbx, %r14
        vpsubd %ymm10, %ymm2, %ymm2
        xorq %r13, %r14
        vmovdqa 0(%r8), %ymm10
        movq %r14, 368(%r15)
        vpsubd %ymm11, %ymm3, %ymm3
        movq 32(%r15), %rbx
        xorq 32(%rsp), %rbx
        vmovshdup 0(%r8), %ymm11
        rorxq $37, %rbx, %rbx
        vpaddq %ymm13, %ymm5, %ymm5
        movq 40(%r15), %rbp
        vpmuldq %ymm5, %ymm14, %ymm13
        xorq 0(%rsp), %rbp
        vpmuldq %ymm13, %ymm15, %ymm13
        rorxq $28, %rbp, %rbp
        movq 88(%r15), %r11
        vpsubd %ymm13, %ymm5, %ymm5
        xorq 8(%rsp), %r11
        vshufps $0xdd, %ymm5, %ymm3, %ymm3
        rorxq $54, %r11, %r11
        vpmuldq 4(%r9), %ymm11, %ymm5
        movq 136(%r15), %r12
        vmovshdup 32(%r9), %ymm11
        xorq 16(%rsp), %r12
        rorxq $49, %r12, %r12
        vpmuldq 36(%r8), %ymm11, %ymm7
        movq 184(%r15), %r13
        vmovdqu 1124(%r8), %ymm11
        xorq 24(%rsp), %r13
        vpmuldq 1028(%r9), %ymm11, %ymm13
        rorxq $8, %r13, %r13
        vpaddq %ymm12, %ymm4, %ymm4
        andnq %r11, %rbp, %r14
        vpmuldq %ymm4, %ymm14, %ymm12
        xorq %rbx, %r14
        movq %r14, 376(%r15)
        vpmuldq %ymm12, %ymm15, %ymm12
        andnq %r12, %r11, %r14
        vpsubd %ymm12, %ymm4, %ymm4
        xorq %rbp, %r14
        vshufps $0xdd, %ymm4, %ymm2, %ymm2
        movq %r14, 384(%r15)
        vpmuldq 0(%r9), %ymm10, %ymm4
        andnq %r13, %r12, %r14
        xorq %r11, %r14
        vmovdqa 32(%r8), %ymm10
        movq %r14, 392(%r15)
        vpmuldq 32(%r9), %ymm10, %ymm6
        andnq %rbx, %r13, %r14
        vmovdqa 1120(%r8), %ymm10
        xorq %r12, %r14
        vpmuldq 1024(%r9), %ymm10, %ymm12
        movq %r14, 400(%r15)
        andnq %rbp, %rbx, %r14
        vmovdqa 1152(%r8), %ymm10
        xorq %r13, %r14
        vmovshdup %ymm10, %ymm11
        movq %r14, 408(%r15)
        vpaddq %ymm13, %ymm5, %ymm5
        movq 16(%r15), %rbx
        vpaddq %ymm12, %ymm4, %ymm4
        xorq 16(%rsp), %rbx
        rorxq $2, %rbx, %rbx
        vpmuldq 1056(%r9), %ymm10, %ymm12
        movq 64(%r15), %rbp
        vmovshdup 1056(%r9), %ymm10
        xorq 24(%rsp), %rbp
        vpmuldq %ymm10, %ymm11, %ymm13
        rorxq $9, %rbp, %rbp
        vmovshdup 2240(%r8), %ymm11
        movq 112(%r15), %r11
        xorq 32(%rsp), %r11
        vmovdqa 2240(%r8), %ymm10
        rorxq $25, %r11, %r11
        vpaddq %ymm13, %ymm7, %ymm7
        movq 120(%r15), %r12
        vpmuldq 2052(%r9), %ymm11, %ymm13
        xorq 0(%rsp), %r12
        vmovshdup 2080(%r9), %ymm11
        rorxq $23, %r12, %r12
        movq 168(%r15), %r13
        vpaddq %ymm13, %ymm5, %ymm5
        xorq 8(%rsp), %r13
        vpmuldq 2276(%r8), %ymm11, %ymm13
        rorxq $62, %r13, %r13
        vmovdqu 3364(%r8), %ymm11
        andnq %r11, %rbp, %r14
        vpaddq %ymm12, %ymm6, %ymm6
        xorq %rbx, %r14
        vpmuldq 2048(%r9), %ymm10, %ymm12
        movq %r14, 416(%r15)
        andnq %r12, %r11, %r14
        vmovdqa 2272(%r8), %ymm10
        xorq %rbp, %r14
        vpaddq %ymm13, %ymm7, %ymm7
        movq %r14, 424(%r15)
        vpmuldq 3076(%r9), %ymm11, %ymm13
        andnq %r13, %r12, %r14
        vpaddq %ymm13, %ymm5, %ymm5
        xorq %r11, %r14
        movq %r14, 432(%r15)
        vpaddq %ymm12, %ymm4, %ymm4
        andnq %rbx, %r13, %r14
        vpmuldq 2080(%r9), %ymm10, %ymm12
        xorq %r12, %r14
        vmovdqa 3360(%r8), %ymm10
        movq %r14, 440(%r15)
        vpaddq %ymm12, %ymm6, %ymm6
        andnq %rbp, %rbx, %r14
        xorq %r13, %r14
        vpmuldq 3072(%r9), %ymm10, %ymm12
        movq %r14, 448(%r15)
        vmovdqa 3392(%r8), %ymm10
        movq 256(%r15), %rbx
        vmovshdup %ymm10, %ymm11
        xorq 296(%r15), %rbx
        vpaddq %ymm12, %ymm4, %ymm4
        xorq 336(%r15), %rbx
        xorq 376(%r15), %rbx
        vpmuldq 3104(%r9), %ymm10, %ymm12
        xorq 416(%r15), %rbx
        vmovshdup 3104(%r9), %ymm10
        movq 264(%r15), %rbp
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq 304(%r15), %rbp
        vpmuldq %ymm5, %ymm14, %ymm11
        xorq 344(%r15), %rbp
        xorq 384(%r15), %rbp
        vpmuldq %ymm4, %ymm14, %ymm10
        xorq 424(%r15), %rbp
        vpmuldq %ymm11, %ymm15, %ymm11
        movq 272(%r15), %r11
        vpsubd %ymm11, %ymm5, %ymm5
        xorq 312(%r15), %r11
        vmovshdup 64(%r8), %ymm11
        xorq 352(%r15), %r11
        xorq 392(%r15), %r11
        vpaddq %ymm13, %ymm7, %ymm7
        xorq 432(%r15), %r11
        vpmuldq %ymm7, %ymm14, %ymm13
        movq 280(%r15), %r12
        vpmuldq %ymm13, %ymm15, %ymm13
        xorq 320(%r15), %r12
        vpsubd %ymm13, %ymm7, %ymm7
        xorq 360(%r15), %r12
        vshufps $0xdd, %ymm7, %ymm5, %ymm5
        xorq 400(%r15), %r12
        xorq 440(%r15), %r12
        vpmuldq 68(%r9), %ymm11, %ymm7
        movq 288(%r15), %r13
        vpmuldq %ymm10, %ymm15, %ymm10
        xorq 328(%r15), %r13
        vpsubd %ymm10, %ymm4, %ymm4
        xorq 368(%r15), %r13
        vmovdqa 64(%r8), %ymm10
        xorq 408(%r15), %r13
        xorq 448(%r15), %r13
        vpaddq %ymm12, %ymm6, %ymm6
        rorxq $63, %rbp, %r14
        vpmuldq %ymm6, %ymm14, %ymm12
        xorq %r13, %r14
        vpmuldq %ymm12, %ymm15, %ymm12
        movq %r14, 0(%rsp)
        vpsubd %ymm12, %ymm6, %ymm6
        rorxq $63, %r11, %r14
        xorq %rbx, %r14
        vshufps $0xdd, %ymm6, %ymm4, %ymm4
        movq %r14, 8(%rsp)
        vpmuldq 64(%r9), %ymm10, %ymm6
        rorxq $63, %r12, %r14
        vmovdqa 96(%r8), %ymm10
        xorq %rbp, %r14
        vpmuldq 96(%r9), %ymm10, %ymm8
        movq %r14, 16(%rsp)
        rorxq $63, %r13, %r14
        vmovshdup %ymm10, %ymm11
        xorq %r11, %r14
        vmovshdup 96(%r9), %ymm10
        movq %r14, 24(%rsp)
        vpmuldq %ymm10, %ymm11, %ymm9
        rorxq $63, %rbx, %r14
        vmovdqu 1188(%r8), %ymm11
        xorq %r12, %r14
        movq %r14, 32(%rsp)
        vmovdqa 1184(%r8), %ymm10
        movq 256(%r15), %rbx
        vpmuldq 1092(%r9), %ymm11, %ymm13
        xorq 0(%rsp), %rbx
        vpmuldq 1088(%r9), %ymm10, %ymm12
        movq 304(%r15), %rbp
        vmovdqa 1216(%r8), %ymm10
        xorq 8(%rsp), %rbp
        rorxq $20, %rbp, %rbp
        vmovshdup %ymm10, %ymm11
        movq 352(%r15), %r11
        vpaddq %ymm13, %ymm7, %ymm7
        xorq 16(%rsp), %r11
        vpaddq %ymm12, %ymm6, %ymm6
        rorxq $21, %r11, %r11
        vpmuldq 1120(%r9), %ymm10, %ymm12
        movq 400(%r15), %r12
        vmovshdup 1120(%r9), %ymm10
        xorq 24(%rsp), %r12
        rorxq $43, %r12, %r12
        vpmuldq %ymm10, %ymm11, %ymm13
        movq 448(%r15), %r13
        vmovshdup 2304(%r8), %ymm11
        xorq 32(%rsp), %r13
        vmovdqa 2304(%r8), %ymm10
        rorxq $50, %r13, %r13
        vpaddq %ymm13, %ymm9, %ymm9
        andnq %r11, %rbp, %r14
        xorq %rbx, %r14
        vpmuldq 2116(%r9), %ymm11, %ymm13
        xorq 48(%rsp), %r14
        vpaddq %ymm13, %ymm7, %ymm7
        movq %r14, 0(%r15)
        vpaddq %ymm12, %ymm8, %ymm8
        andnq %r12, %r11, %r14
        vpmuldq 2112(%r9), %ymm10, %ymm12
        xorq %rbp, %r14
        movq %r14, 8(%r15)
        vmovdqa 2336(%r8), %ymm10
        andnq %r13, %r12, %r14
        vmovshdup %ymm10, %ymm11
        xorq %r11, %r14
        vpaddq %ymm12, %ymm6, %ymm6
        movq %r14, 16(%r15)
        vpmuldq 2144(%r9), %ymm10, %ymm12
        andnq %rbx, %r13, %r14
        xorq %r12, %r14
        vmovshdup 2144(%r9), %ymm10
        movq %r14, 24(%r15)
        vpmuldq %ymm10, %ymm11, %ymm13
        andnq %rbp, %rbx, %r14
        vmovdqa 3424(%r8), %ymm10
        xorq %r13, %r14
        vmovdqu 3428(%r8), %ymm11
        movq %r14, 32(%r15)
        movq 280(%r15), %rbx
        vpaddq %ymm13, %ymm9, %ymm9
        xorq 24(%rsp), %rbx
        vpmuldq 3140(%r9), %ymm11, %ymm13
        rorxq $36, %rbx, %rbx
        vmovshdup 3456(%r8), %ymm11
        movq 328(%r15), %rbp
        vpaddq %ymm13, %ymm7, %ymm7
        xorq 32(%rsp), %rbp
        rorxq $44, %rbp, %rbp
        vpaddq %ymm12, %ymm8, %ymm8
        movq 336(%r15), %r11
        vpmuldq 3136(%r9), %ymm10, %ymm12
        xorq 0(%rsp), %r11
        vmovdqa 3456(%r8), %ymm10
        rorxq $61, %r11, %r11
        vpaddq %ymm12, %ymm6, %ymm6
        movq 384(%r15), %r12
        vpmuldq 3168(%r9), %ymm10, %ymm12
        xorq 8(%rsp), %r12
        rorxq $19, %r12, %r12
        vmovshdup 3168(%r9), %ymm10
        movq 432(%r15), %r13
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq 16(%rsp), %r13
        vpmuldq %ymm6, %ymm14, %ymm10
        rorxq $3, %r13, %r13
        vpmuldq %ymm7, %ymm14, %ymm11
        andnq %r11, %rbp, %r14
        xorq %rbx, %r14
        vpmuldq %ymm10, %ymm15, %ymm10
        movq %r14, 40(%r15)
        vpsubd %ymm10, %ymm6, %ymm6
        andnq %r12, %r11, %r14
        vshufps $0x88, %ymm3, %ymm1, %ymm10
        xorq %rbp, %r14
        vpmuldq %ymm11, %ymm15, %ymm11
        movq %r14, 48(%r15)
        andnq %r13, %r12, %r14
        vpsubd %ymm11, %ymm7, %ymm7
        xorq %r11, %r14
        vpaddq %ymm13, %ymm9, %ymm9
        movq %r14, 56(%r15)
        vpmuldq %ymm9, %ymm14, %ymm13
        andnq %rbx, %r13, %r14
        vpmuldq %ymm13, %ymm15, %ymm13
        xorq %r12, %r14
        movq %r14, 64(%r15)
        vpsubd %ymm13, %ymm9, %ymm9
        andnq %rbp, %rbx, %r14
        vshufps $0xdd, %ymm9, %ymm7, %ymm7
        xorq %r13, %r14
        vshufps $0x88, %ymm2, %ymm0, %ymm9
        movq %r14, 72(%r15)
        vpaddq %ymm12, %ymm8, %ymm8
        movq 264(%r15), %rbx
        xorq 8(%rsp), %rbx
        vpmuldq %ymm8, %ymm14, %ymm12
        rorxq $63, %rbx, %rbx
        vmovdqa 1312(%rdx), %ymm14
        movq 312(%r15), %rbp
        vpmuldq %ymm12, %ymm15, %ymm12
        xorq 16(%rsp), %rbp
        vmovdqa 1280(%rdx), %ymm15
        rorxq $58, %rbp, %rbp
        vpsubd %ymm12, %ymm8, %ymm8
        movq 360(%r15), %r11
        xorq 24(%rsp), %r11
        vshufps $0xdd, %ymm8, %ymm6, %ymm6
        rorxq $39, %r11, %r11
        vshufps $0xdd, %ymm2, %ymm0, %ymm8
        movq 408(%r15), %r12
        vshufps $0xdd, %ymm6, %ymm4, %ymm11
        xorq 32(%rsp), %r12
        vshufps $0x88, %ymm6, %ymm4, %ymm2
        rorxq $56, %r12, %r12
        movq 416(%r15), %r13
        vperm2i128 $0x20, %ymm2, %ymm9, %ymm6
        xorq 0(%rsp), %r13
        vperm2i128 $0x31, %ymm2, %ymm9, %ymm2
        rorxq $46, %r13, %r13
        vshufps $0xdd, %ymm3, %ymm1, %ymm0
        andnq %r11, %rbp, %r14
        vshufps $0xdd, %ymm7, %ymm5, %ymm4
        xorq %rbx, %r14
        movq %r14, 80(%r15)
        vshufps $0x88, %ymm7, %ymm5, %ymm3
        andnq %r12, %r11, %r14
        vperm2i128 $0x20, %ymm3, %ymm10, %ymm7
        xorq %rbp, %r14
        vperm2i128 $0x31, %ymm3, %ymm10, %ymm1
        movq %r14, 88(%r15)
        vperm2i128 $0x20, %ymm11, %ymm8, %ymm3
        andnq %r13, %r12, %r14
        xorq %r11, %r14
        vperm2i128 $0x31, %ymm11, %ymm8, %ymm5
        movq %r14, 96(%r15)
        vperm2i128 $0x20, %ymm4, %ymm0, %ymm8
        andnq %rbx, %r13, %r14
        vperm2i128 $0x31, %ymm4, %ymm0, %ymm0
        xorq %r12, %r14
        vpsubd %ymm1, %ymm2, %ymm10
        movq %r14, 104(%r15)
        andnq %rbp, %rbx, %r14
        vpsubd %ymm8, %ymm3, %ymm9
        xorq %r13, %r14
        vpxor %ymm15, %ymm9, %ymm9
        movq %r14, 112(%r15)
        vpsubd %ymm7, %ymm6, %ymm4
        movq 288(%r15), %rbx
        vpxor %ymm15, %ymm4, %ymm4
        xorq 32(%rsp), %rbx
        rorxq $37, %rbx, %rbx
        vpmaddwd 320(%rsi), %ymm4, %ymm12
        movq 296(%r15), %rbp
        vpmaddwd 352(%rsi), %ymm4, %ymm4
        xorq 0(%rsp), %rbp
        vpaddd %ymm7, %ymm6, %ymm6
        rorxq $28, %rbp, %rbp
        vpmaddwd 384(%rsi), %ymm9, %ymm7
        movq 344(%r15), %r11
        vpsubd %ymm0, %ymm5, %ymm11
        xorq 8(%rsp), %r11
        rorxq $54, %r11, %r11
        vpxor %ymm15, %ymm11, %ymm11
        movq 392(%r15), %r12
        vpxor %ymm15, %ymm10, %ymm10
        xorq 16(%rsp), %r12
        vpaddd %ymm1, %ymm2, %ymm1
        rorxq $49, %r12, %r12
        vpmaddwd 512(%rsi), %ymm11, %ymm2
        movq 440(%r15), %r13
        xorq 24(%rsp), %r13
        vpaddd %ymm8, %ymm3, %ymm3
        rorxq $8, %r13, %r13
        vpmaddwd 448(%rsi), %ymm10, %ymm8
        andnq %r11, %rbp, %r14
        vpaddd %ymm0, %ymm5, %ymm0
        xorq %rbx, %r14
        vpmaddwd 416(%rsi), %ymm9, %ymm5
        movq %r14, 120(%r15)
        andnq %r12, %r11, %r14
        vpmaddwd 480(%rsi), %ymm10, %ymm9
        xorq %rbp, %r14
        vpmaddwd 544(%rsi), %ymm11, %ymm10
        movq %r14, 128(%r15)
        vpxor %ymm15, %ymm7, %ymm7
        andnq %r13, %r12, %r14
        vpmaddwd %ymm14, %ymm7, %ymm7
        xorq %r11, %r14
        movq %r14, 136(%r15)
        vpxor %ymm15, %ymm12, %ymm12
        andnq %rbx, %r13, %r14
        vpmaddwd %ymm14, %ymm12, %ymm12
        xorq %r12, %r14
        vpaddd %ymm12, %ymm4, %ymm4
        movq %r14, 144(%r15)
        vmovdqa 192(%rsi), %ymm12
        andnq %rbp, %rbx, %r14
        xorq %r13, %r14
        vpxor %ymm15, %ymm2, %ymm2
        movq %r14, 152(%r15)
        vpmaddwd %ymm14, %ymm2, %ymm2
        movq 272(%r15), %rbx
        vpaddd %ymm7, %ymm5, %ymm5
        xorq 16(%rsp), %rbx
        vpsubd %ymm3, %ymm6, %ymm7
        rorxq $2, %rbx, %rbx
        movq 320(%r15), %rbp
        vpaddd %ymm3, %ymm6, %ymm3
        xorq 24(%rsp), %rbp
        vmovdqa 256(%rsi), %ymm6
        rorxq $9, %rbp, %rbp
        vpxor %ymm15, %ymm7, %ymm7
        movq 368(%r15), %r11
        vpaddd %ymm2, %ymm10, %ymm2
        xorq 32(%rsp), %r11
        vpsubd %ymm0, %ymm1, %ymm10
        rorxq $25, %r11, %r11
        movq 376(%r15), %r12
        vpxor %ymm15, %ymm10, %ymm10
        xorq 0(%rsp), %r12
        vpaddd %ymm0, %ymm1, %ymm0
        rorxq $23, %r12, %r12
        vpmaddwd %ymm6, %ymm10, %ymm1
        movq 424(%r15), %r13
        vpxor %ymm15, %ymm8, %ymm8
        xorq 8(%rsp), %r13
        rorxq $62, %r13, %r13
        vpmaddwd %ymm14, %ymm8, %ymm8
        andnq %r11, %rbp, %r14
        vpaddd %ymm8, %ymm9, %ymm8
        xorq %rbx, %r14
        vpsubd %ymm5, %ymm4, %ymm9
        movq %r14, 160(%r15)
        vpaddd %ymm5, %ymm4, %ymm4
        andnq %r12, %r11, %r14
        xorq %rbp, %r14
        vpxor %ymm15, %ymm9, %ymm9
        movq %r14, 168(%r15)
        vpsubd %ymm2, %ymm8, %ymm11
        andnq %r13, %r12, %r14
        vpaddd %ymm2, %ymm8, %ymm2
        xorq %r11, %r14
        vmovdqa 224(%rsi), %ymm8
        movq %r14, 176(%r15)
        andnq %rbx, %r13, %r14
        vpmaddwd %ymm12, %ymm7, %ymm5
        xorq %r12, %r14
        vpmaddwd %ymm12, %ymm9, %ymm12
        movq %r14, 184(%r15)
        vpxor %ymm15, %ymm11, %ymm11
        andnq %rbp, %rbx, %r14
        vpmaddwd %ymm6, %ymm11, %ymm6
        xorq %r13, %r14
        movq %r14, 192(%r15)
        vpxor %ymm15, %ymm12, %ymm12
        movq 0(%r15), %rbx
        vpmaddwd %ymm14, %ymm12, %ymm12
        xorq 40(%r15), %rbx
        vpxor %ymm15, %ymm1, %ymm1
        xorq 80(%r15), %rbx
        vpmaddwd %ymm14, %ymm1, %ymm1
        xorq 120(%r15), %rbx
        xorq 160(%r15), %rbx
        vpxor %ymm15, %ymm5, %ymm5
        movq 8(%r15), %rbp
        vpmaddwd %ymm14, %ymm5, %ymm5
        xorq 48(%r15), %rbp
        vpmaddwd %ymm8, %ymm7, %ymm7
        xorq 88(%r15), %rbp
        vpmaddwd %ymm8, %ymm9, %ymm8
        xorq 128(%r15), %rbp
        vmovdqa 288(%rsi), %ymm9
        xorq 168(%r15), %rbp
        movq 16(%r15), %r11
        vpxor %ymm15, %ymm6, %ymm6
        xorq 56(%r15), %r11
        vpmaddwd %ymm14, %ymm6, %ymm6
        xorq 96(%r15), %r11
        vpaddd %ymm12, %ymm8, %ymm8
        xorq 136(%r15), %r11
        vmovdqa 128(%rsi), %ymm12
        xorq 176(%r15), %r11
        movq 24(%r15), %r12
        vpmaddwd %ymm9, %ymm10, %ymm10
        xorq 64(%r15), %r12
        vpmaddwd %ymm9, %ymm11, %ymm9
        xorq 104(%r15), %r12
        vpaddd %ymm1, %ymm10, %ymm1
        xorq 144(%r15), %r12
        vpaddd %ymm5, %ymm7, %ymm5
        xorq 184(%r15), %r12
        movq 32(%r15), %r13
        vpsubd %ymm0, %ymm3, %ymm7
        xorq 72(%r15), %r13
        vpxor %ymm15, %ymm7, %ymm7
        xorq 112(%r15), %r13
        vpaddd %ymm0, %ymm3, %ymm0
        xorq 152(%r15), %r13
        vpsubd %ymm1, %ymm5, %ymm10
        xorq 192(%r15), %r13
        rorxq $63, %rbp, %r14
        vpaddd %ymm1, %ymm5, %ymm1
        xorq %r13, %r14
        vpxor %ymm15, %ymm10, %ymm10
        movq %r14, 0(%rsp)
        vpmaddwd %ymm12, %ymm10, %ymm5
        rorxq $63, %r11, %r14
        vpmaddwd %ymm12, %ymm7, %ymm3
        xorq %rbx, %r14
        movq %r14, 8(%rsp)
        vpxor %ymm15, %ymm3, %ymm3
        rorxq $63, %r12, %r14
        vpmaddwd %ymm14, %ymm3, %ymm3
        xorq %rbp, %r14
        vpaddd %ymm6, %ymm9, %ymm6
        movq %r14, 16(%rsp)
        vpsubd %ymm2, %ymm4, %ymm9
        rorxq $63, %r13, %r14
        xorq %r11, %r14
        vpxor %ymm15, %ymm9, %ymm9
        movq %r14, 24(%rsp)
        vpsubd %ymm6, %ymm8, %ymm11
        rorxq $63, %rbx, %r14
        vpxor %ymm15, %ymm11, %ymm11
        xorq %r12, %r14
        vpaddd %ymm2, %ymm4, %ymm2
        movq %r14, 32(%rsp)
        vpmaddwd %ymm12, %ymm9, %ymm4
        movq 0(%r15), %rbx
        xorq 0(%rsp), %rbx
        vpaddd %ymm6, %ymm8, %ymm6
        movq 48(%r15), %rbp
        vmovdqa 160(%rsi), %ymm8
        xorq 8(%rsp), %rbp
        vpmaddwd %ymm12, %ymm11, %ymm12
        rorxq $20, %rbp, %rbp
        vpmaddwd %ymm8, %ymm7, %ymm7
        movq 96(%r15), %r11
        xorq 16(%rsp), %r11
        vpxor %ymm15, %ymm5, %ymm5
        rorxq $21, %r11, %r11
        vpmaddwd %ymm14, %ymm5, %ymm5
        movq 144(%r15), %r12
        vpmaddwd %ymm8, %ymm9, %ymm9
        xorq 24(%rsp), %r12
        vpxor %ymm15, %ymm12, %ymm12
        rorxq $43, %r12, %r12
        movq 192(%r15), %r13
        vpmaddwd %ymm14, %ymm12, %ymm12
        xorq 32(%rsp), %r13
        vpaddd %ymm3, %ymm7, %ymm3
        rorxq $50, %r13, %r13
        vpunpckldq %ymm2, %ymm0, %ymm7
        andnq %r11, %rbp, %r14
        vpunpckhdq %ymm2, %ymm0, %ymm0
        xorq %rbx, %r14
        xorq 56(%rsp), %r14
        vpunpckldq %ymm6, %ymm1, %ymm2
        movq %r14, 256(%r15)
        vpunpckhdq %ymm6, %ymm1, %ymm1
        andnq %r12, %r11, %r14
        vpmaddwd %ymm8, %ymm10, %ymm10
        xorq %rbp, %r14
        vpxor %ymm15, %ymm4, %ymm4
        movq %r14, 264(%r15)
        andnq %r13, %r12, %r14
        vpmaddwd %ymm14, %ymm4, %ymm4
        xorq %r11, %r14
        vpmaddwd %ymm8, %ymm11, %ymm8
        movq %r14, 272(%r15)
        vpaddd %ymm12, %ymm8, %ymm8
        andnq %rbx, %r13, %r14
        vpaddd %ymm5, %ymm10, %ymm5
        xorq %r12, %r14
        movq %r14, 280(%r15)
        vpaddd %ymm4, %ymm9, %ymm4
        andnq %rbp, %rbx, %r14
        vpunpckldq %ymm4, %ymm3, %ymm6
        xorq %r13, %r14
        vpunpckhdq %ymm4, %ymm3, %ymm3
        movq %r14, 288(%r15)
        vpunpckldq %ymm8, %ymm5, %ymm4
        movq 24(%r15), %rbx
        vpunpckhdq %ymm8, %ymm5, %ymm5
        xorq 24(%rsp), %rbx
        rorxq $36, %rbx, %rbx
        vpunpcklqdq %ymm2, %ymm7, %ymm8
        movq 72(%r15), %rbp
        vpunpckhqdq %ymm2, %ymm7, %ymm2
        xorq 32(%rsp), %rbp
        vpunpcklqdq %ymm1, %ymm0, %ymm7
        rorxq $44, %rbp, %rbp
        vpunpckhqdq %ymm1, %ymm0, %ymm0
        movq 80(%r15), %r11
        xorq 0(%rsp), %r11
        vpunpcklqdq %ymm4, %ymm6, %ymm1
        rorxq $61, %r11, %r11
        vpunpckhqdq %ymm4, %ymm6, %ymm4
        movq 128(%r15), %r12
        vpunpcklqdq %ymm5, %ymm3, %ymm6
        xorq 8(%rsp), %r12
        vpunpckhqdq %ymm5, %ymm3, %ymm3
        rorxq $19, %r12, %r12
        movq 176(%r15), %r13
        vperm2i128 $0x20, %ymm1, %ymm8, %ymm5
        xorq 16(%rsp), %r13
        vperm2i128 $0x31, %ymm1, %ymm8, %ymm1
        rorxq $3, %r13, %r13
        vperm2i128 $0x20, %ymm4, %ymm2, %ymm8
        andnq %r11, %rbp, %r14
        vperm2i128 $0x31, %ymm4, %ymm2, %ymm2
        xorq %rbx, %r14
        movq %r14, 296(%r15)
        vperm2i128 $0x20, %ymm6, %ymm7, %ymm4
        andnq %r12, %r11, %r14
        vperm2i128 $0x31, %ymm6, %ymm7, %ymm6
        xorq %rbp, %r14
        vperm2i128 $0x20, %ymm3, %ymm0, %ymm7
        movq %r14, 304(%r15)
        vperm2i128 $0x31, %ymm3, %ymm0, %ymm0
        andnq %r13, %r12, %r14
        xorq %r11, %r14
        vpsubd %ymm7, %ymm4, %ymm9
        movq %r14, 312(%r15)
        vpxor %ymm15, %ymm9, %ymm9
        andnq %rbx, %r13, %r14
        vpsubd %ymm0, %ymm6, %ymm11
        xorq %r12, %r14
        vpaddd %ymm0, %ymm6, %ymm0
        movq %r14, 320(%r15)
        andnq %rbp, %rbx, %r14
        vpmaddwd -32(%rsi), %ymm9, %ymm6
        xorq %r13, %r14
        vpsubd %ymm2, %ymm1, %ymm10
        movq %r14, 328(%r15)
        vpxor %ymm15, %ymm10, %ymm10
        movq 8(%r15), %rbx
        vpsubd %ymm8, %ymm5, %ymm3
        xorq 8(%rsp), %rbx
        vpxor %ymm15, %ymm3, %ymm3
        rorxq $63, %rbx, %rbx
        movq 56(%r15), %rbp
        vpmaddwd -128(%rsi), %ymm3, %ymm12
        xorq 16(%rsp), %rbp
        vpmaddwd -96(%rsi), %ymm3, %ymm3
        rorxq $58, %rbp, %rbp
        vpaddd %ymm8, %ymm5, %ymm5
        movq 104(%r15), %r11
        vpmaddwd -64(%rsi), %ymm9, %ymm8
        xorq 24(%rsp), %r11
        rorxq $39, %r11, %r11
        vpmaddwd 32(%rsi), %ymm10, %ymm9
        movq 152(%r15), %r12
        vpaddd %ymm7, %ymm4, %ymm4
        xorq 32(%rsp), %r12
        vpmaddwd 0(%rsi), %ymm10, %ymm7
        rorxq $56, %r12, %r12
        vpaddd %ymm2, %ymm1, %ymm1
        movq 160(%r15), %r13
        xorq 0(%rsp), %r13
        vpxor %ymm15, %ymm11, %ymm11
        rorxq $46, %r13, %r13
        vpmaddwd 96(%rsi), %ymm11, %ymm10
        andnq %r11, %rbp, %r14
        vpmaddwd 64(%rsi), %ymm11, %ymm2
        xorq %rbx, %r14
        vpxor %ymm15, %ymm12, %ymm12
        movq %r14, 336(%r15)
        andnq %r12, %r11, %r14
        vpmaddwd %ymm14, %ymm12, %ymm12
        xorq %rbp, %r14
        vpaddd %ymm12, %ymm3, %ymm3
        movq %r14, 344(%r15)
        vpbroadcastd -160(%rsi), %ymm12
        andnq %r13, %r12, %r14
        vpxor %ymm15, %ymm7, %ymm7
        xorq %r11, %r14
        movq %r14, 352(%r15)
        vpmaddwd %ymm14, %ymm7, %ymm7
        andnq %rbx, %r13, %r14
        vpaddd %ymm7, %ymm9, %ymm7
        xorq %r12, %r14
        vpxor %ymm15, %ymm8, %ymm8
        movq %r14, 360(%r15)
        vpmaddwd %ymm14, %ymm8, %ymm8
        andnq %rbp, %rbx, %r14
        xorq %r13, %r14
        vpaddd %ymm8, %ymm6, %ymm6
        movq %r14, 368(%r15)
        vpsubd %ymm6, %ymm3, %ymm9
        movq 32(%r15), %rbx
        vpxor %ymm15, %ymm9, %ymm9
        xorq 32(%rsp), %rbx
        vpsubd %ymm4, %ymm5, %ymm8
        rorxq $37, %rbx, %rbx
        vpaddd %ymm6, %ymm3, %ymm3
        movq 40(%r15), %rbp
        xorq 0(%rsp), %rbp
        vpxor %ymm15, %ymm8, %ymm8
        rorxq $28, %rbp, %rbp
        vpaddd %ymm4, %ymm5, %ymm4
        movq 88(%r15), %r11
        vpbroadcastd -152(%rsi), %ymm5
        xorq 8(%rsp), %r11
        vpmaddwd %ymm12, %ymm8, %ymm6
        rorxq $54, %r11, %r11
        movq 136(%r15), %r12
        vpmaddwd %ymm12, %ymm9, %ymm12
        xorq 16(%rsp), %r12
        vpxor %ymm15, %ymm6, %ymm6
        rorxq $49, %r12, %r12
        vpmaddwd %ymm14, %ymm6, %ymm6
        movq 184(%r15), %r13
        vpxor %ymm15, %ymm12, %ymm12
        xorq 24(%rsp), %r13
        rorxq $8, %r13, %r13
        vpmaddwd %ymm14, %ymm12, %ymm12
        andnq %r11, %rbp, %r14
        vpxor %ymm15, %ymm2, %ymm2
        xorq %rbx, %r14
        vpmaddwd %ymm14, %ymm2, %ymm2
        movq %r14, 376(%r15)
        vpaddd %ymm2, %ymm10, %ymm2
        andnq %r12, %r11, %r14
        xorq %rbp, %r14
        vpsubd %ymm0, %ymm1, %ymm10
        movq %r14, 384(%r15)
        vpxor %ymm15, %ymm10, %ymm10
        andnq %r13, %r12, %r14
        vpaddd %ymm0, %ymm1, %ymm0
        xorq %r11, %r14
        vpmaddwd %ymm5, %ymm10, %ymm1
        movq %r14, 392(%r15)
        andnq %rbx, %r13, %r14
        vpsubd %ymm2, %ymm7, %ymm11
        xorq %r12, %r14
        vpaddd %ymm2, %ymm7, %ymm2
        movq %r14, 400(%r15)
        vpbroadcastd -156(%rsi), %ymm7
        andnq %rbp, %rbx, %r14
        vpxor %ymm15, %ymm11, %ymm11
        xorq %r13, %r14
        movq %r14, 408(%r15)
        vpmaddwd %ymm5, %ymm11, %ymm5
        movq 16(%r15), %rbx
        vpxor %ymm15, %ymm5, %ymm5
        xorq 16(%rsp), %rbx
        vpmaddwd %ymm14, %ymm5, %ymm5
        rorxq $2, %rbx, %rbx
        vpxor %ymm15, %ymm1, %ymm1
        movq 64(%r15), %rbp
        vpmaddwd %ymm14, %ymm1, %ymm1
        xorq 24(%rsp), %rbp
        rorxq $9, %rbp, %rbp
        vpmaddwd %ymm7, %ymm8, %ymm8
        movq 112(%r15), %r11
        vpmaddwd %ymm7, %ymm9, %ymm7
        xorq 32(%rsp), %r11
        vpbroadcastd -148(%rsi), %ymm9
        rorxq $25, %r11, %r11
        vmovdqa %ymm3, -96(%r8)
        movq 120(%r15), %r12
        xorq 0(%rsp), %r12
        vpmaddwd %ymm9, %ymm10, %ymm10
        rorxq $23, %r12, %r12
        vmovdqa %ymm4, -128(%r8)
        movq 168(%r15), %r13
        vpaddd %ymm6, %ymm8, %ymm6
        xorq 8(%rsp), %r13
        vmovdqa %ymm6, -64(%r8)
        rorxq $62, %r13, %r13
        andnq %r11, %rbp, %r14
        vmovdqa %ymm0, 0(%r8)
        xorq %rbx, %r14
        vpmaddwd %ymm9, %ymm11, %ymm9
        movq %r14, 416(%r15)
        vpaddd %ymm5, %ymm9, %ymm5
        andnq %r12, %r11, %r14
        vmovdqa %ymm2, 32(%r8)
        xorq %rbp, %r14
        movq %r14, 424(%r15)
        vmovdqa %ymm5, 96(%r8)
        andnq %r13, %r12, %r14
        vpaddd %ymm12, %ymm7, %ymm7
        xorq %r11, %r14
        vmovdqa %ymm7, -32(%r8)
        movq %r14, 432(%r15)
        vpaddd %ymm1, %ymm10, %ymm1
        andnq %rbx, %r13, %r14
        xorq %r12, %r14
        vmovdqa %ymm1, 64(%r8)
        movq %r14, 440(%r15)
        addq $256, %r8
        andnq %rbp, %rbx, %r14
        addq $256, %r9
        xorq %r13, %r14
        addq $736, %rsi
        movq %r14, 448(%r15)
        addq $256, %r15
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
        movq 72(%rsp), %rbx
        movq 0(%r15), %rbp
        movq %rbp, 0(%rbx)
        movq 8(%r15), %rbp
        movq %rbp, 8(%rbx)
        movq 16(%r15), %rbp
        movq %rbp, 16(%rbx)
        movq 24(%r15), %rbp
        movq %rbp, 24(%rbx)
        movq 32(%r15), %rbp
        movq %rbp, 32(%rbx)
        movq 40(%r15), %rbp
        movq %rbp, 40(%rbx)
        movq 48(%r15), %rbp
        movq %rbp, 48(%rbx)
        movq 56(%r15), %rbp
        movq %rbp, 56(%rbx)
        movq 64(%r15), %rbp
        movq %rbp, 64(%rbx)
        movq 72(%r15), %rbp
        movq %rbp, 72(%rbx)
        movq 80(%r15), %rbp
        movq %rbp, 80(%rbx)
        movq 88(%r15), %rbp
        movq %rbp, 88(%rbx)
        movq 96(%r15), %rbp
        movq %rbp, 96(%rbx)
        movq 104(%r15), %rbp
        movq %rbp, 104(%rbx)
        movq 112(%r15), %rbp
        movq %rbp, 112(%rbx)
        movq 120(%r15), %rbp
        movq %rbp, 120(%rbx)
        movq 128(%r15), %rbp
        movq %rbp, 128(%rbx)
        movq 136(%r15), %rbp
        movq %rbp, 136(%rbx)
        movq 144(%r15), %rbp
        movq %rbp, 144(%rbx)
        movq 152(%r15), %rbp
        movq %rbp, 152(%rbx)
        movq 160(%r15), %rbp
        movq %rbp, 160(%rbx)
        movq 168(%r15), %rbp
        movq %rbp, 168(%rbx)
        movq 176(%r15), %rbp
        movq %rbp, 176(%rbx)
        movq 184(%r15), %rbp
        movq %rbp, 184(%rbx)
        movq 192(%r15), %rbp
        movq %rbp, 192(%rbx)
        addq $1416, %rsp
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        popq %rbp
        popq %rbx
        retq
        .cfi_endproc
MLD_ASM_FN_SIZE(pq_inverse_k)
#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
