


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
        subq $600, %rsp
        movq %r8, 56(%rsp)
        movq %rcx, 64(%rsp)
        movq 0(%rcx), %rbp
        movq %rbp, 128(%rsp)
        movq 8(%rcx), %rbp
        movq %rbp, 136(%rsp)
        movq 16(%rcx), %rbp
        movq %rbp, 144(%rsp)
        movq 24(%rcx), %rbp
        movq %rbp, 152(%rsp)
        movq 32(%rcx), %rbp
        movq %rbp, 160(%rsp)
        movq 40(%rcx), %rbp
        movq %rbp, 168(%rsp)
        movq 48(%rcx), %rbp
        movq %rbp, 176(%rsp)
        movq 56(%rcx), %rbp
        movq %rbp, 184(%rsp)
        movq 64(%rcx), %rbp
        movq %rbp, 192(%rsp)
        movq 72(%rcx), %rbp
        movq %rbp, 200(%rsp)
        movq 80(%rcx), %rbp
        movq %rbp, 208(%rsp)
        movq 88(%rcx), %rbp
        movq %rbp, 216(%rsp)
        movq 96(%rcx), %rbp
        movq %rbp, 224(%rsp)
        movq 104(%rcx), %rbp
        movq %rbp, 232(%rsp)
        movq 112(%rcx), %rbp
        movq %rbp, 240(%rsp)
        movq 120(%rcx), %rbp
        movq %rbp, 248(%rsp)
        movq 128(%rcx), %rbp
        movq %rbp, 256(%rsp)
        movq 136(%rcx), %rbp
        movq %rbp, 264(%rsp)
        movq 144(%rcx), %rbp
        movq %rbp, 272(%rsp)
        movq 152(%rcx), %rbp
        movq %rbp, 280(%rsp)
        movq 160(%rcx), %rbp
        movq %rbp, 288(%rsp)
        movq 168(%rcx), %rbp
        movq %rbp, 296(%rsp)
        movq 176(%rcx), %rbp
        movq %rbp, 304(%rsp)
        movq 184(%rcx), %rbp
        movq %rbp, 312(%rsp)
        movq 192(%rcx), %rbp
        movq %rbp, 320(%rsp)
        
        leaq 128(%rdi), %r8
        leaq 128(%rdx), %r9
        leaq 3456(%rsi), %rdx
        addq $672, %rsi
        leaq 1152(%rdi), %r10
Lpq_inverse_tiles:
        vmovdqa 1248(%rdx), %ymm15
        vmovshdup -128(%r8), %ymm11
        movq 56(%rsp), %rbx
        vmovdqa 1216(%rdx), %ymm14
        movq 0(%rbx), %rbp
        vmovdqa -128(%r8), %ymm10
        movq %rbp, 40(%rsp)
        vpmuldq -128(%r9), %ymm10, %ymm0
        movq 8(%rbx), %rbp
        vmovdqa -96(%r8), %ymm10
        vpmuldq -96(%r9), %ymm10, %ymm2
        movq %rbp, 48(%rsp)
        vmovdqa 992(%r8), %ymm10
        addq $16, 56(%rsp)
        vpmuldq 896(%r9), %ymm10, %ymm12
        movq 128(%rsp), %rbx
        vmovdqa 1024(%r8), %ymm10
        xorq 168(%rsp), %rbx
        vpmuldq -124(%r9), %ymm11, %ymm1
        xorq 208(%rsp), %rbx
        vmovshdup -96(%r9), %ymm11
        vpmuldq -92(%r8), %ymm11, %ymm3
        xorq 248(%rsp), %rbx
        vmovdqu 996(%r8), %ymm11
        xorq 288(%rsp), %rbx
        vpmuldq 900(%r9), %ymm11, %ymm13
        movq 136(%rsp), %rbp
        vmovshdup %ymm10, %ymm11
        xorq 176(%rsp), %rbp
        vpaddq %ymm12, %ymm0, %ymm0
        xorq 216(%rsp), %rbp
        vpmuldq 928(%r9), %ymm10, %ymm12
        vmovshdup 928(%r9), %ymm10
        xorq 256(%rsp), %rbp
        vpaddq %ymm13, %ymm1, %ymm1
        xorq 296(%rsp), %rbp
        vpmuldq %ymm10, %ymm11, %ymm13
        movq 144(%rsp), %r11
        vmovshdup 2112(%r8), %ymm11
        xorq 184(%rsp), %r11
        vmovdqa 2112(%r8), %ymm10
        xorq 224(%rsp), %r11
        vpaddq %ymm12, %ymm2, %ymm2
        vpmuldq 1920(%r9), %ymm10, %ymm12
        xorq 264(%rsp), %r11
        vmovdqa 2144(%r8), %ymm10
        xorq 304(%rsp), %r11
        vpaddq %ymm13, %ymm3, %ymm3
        movq 152(%rsp), %r12
        vpmuldq 1924(%r9), %ymm11, %ymm13
        xorq 192(%rsp), %r12
        vmovshdup 1952(%r9), %ymm11
        vpaddq %ymm13, %ymm1, %ymm1
        xorq 232(%rsp), %r12
        vpmuldq 2148(%r8), %ymm11, %ymm13
        xorq 272(%rsp), %r12
        vmovdqu 3236(%r8), %ymm11
        xorq 312(%rsp), %r12
        vpaddq %ymm12, %ymm0, %ymm0
        movq 160(%rsp), %r13
        vpmuldq 1952(%r9), %ymm10, %ymm12
        xorq 200(%rsp), %r13
        vmovdqa 3232(%r8), %ymm10
        vpaddq %ymm12, %ymm2, %ymm2
        xorq 240(%rsp), %r13
        vpmuldq 2944(%r9), %ymm10, %ymm12
        xorq 280(%rsp), %r13
        vmovdqa 3264(%r8), %ymm10
        xorq 320(%rsp), %r13
        vpaddq %ymm12, %ymm0, %ymm0
        rorxq $63, %rbp, %r14
        vpmuldq 2976(%r9), %ymm10, %ymm12
        xorq %r13, %r14
        vpaddq %ymm12, %ymm2, %ymm2
        vpmuldq %ymm2, %ymm14, %ymm12
        movq %r14, 0(%rsp)
        vpmuldq %ymm12, %ymm15, %ymm12
        rorxq $63, %r11, %r14
        vpsubd %ymm12, %ymm2, %ymm2
        xorq %rbx, %r14
        vpaddq %ymm13, %ymm3, %ymm3
        movq %r14, 8(%rsp)
        vpmuldq 2948(%r9), %ymm11, %ymm13
        rorxq $63, %r12, %r14
        vmovshdup %ymm10, %ymm11
        vmovshdup 2976(%r9), %ymm10
        xorq %rbp, %r14
        vpaddq %ymm13, %ymm1, %ymm1
        movq %r14, 16(%rsp)
        vpmuldq %ymm10, %ymm11, %ymm13
        rorxq $63, %r13, %r14
        vpmuldq %ymm1, %ymm14, %ymm11
        xorq %r11, %r14
        vpmuldq %ymm0, %ymm14, %ymm10
        vpmuldq %ymm10, %ymm15, %ymm10
        movq %r14, 24(%rsp)
        vpmuldq %ymm11, %ymm15, %ymm11
        rorxq $63, %rbx, %r14
        vpaddq %ymm13, %ymm3, %ymm3
        xorq %r12, %r14
        vpmuldq %ymm3, %ymm14, %ymm13
        movq %r14, 32(%rsp)
        vpsubd %ymm11, %ymm1, %ymm1
        movq 128(%rsp), %rbx
        vmovshdup -64(%r8), %ymm11
        vpmuldq %ymm13, %ymm15, %ymm13
        xorq 0(%rsp), %rbx
        vpsubd %ymm13, %ymm3, %ymm3
        movq 176(%rsp), %rbp
        vshufps $0xdd, %ymm3, %ymm1, %ymm1
        xorq 8(%rsp), %rbp
        vpmuldq -60(%r9), %ymm11, %ymm3
        rorxq $20, %rbp, %rbp
        vmovshdup -32(%r9), %ymm11
        movq 224(%rsp), %r11
        vpmuldq -28(%r8), %ymm11, %ymm5
        vmovdqu 1060(%r8), %ymm11
        xorq 16(%rsp), %r11
        vpmuldq 964(%r9), %ymm11, %ymm13
        rorxq $21, %r11, %r11
        vpsubd %ymm10, %ymm0, %ymm0
        movq 272(%rsp), %r12
        vmovdqa -64(%r8), %ymm10
        xorq 24(%rsp), %r12
        vshufps $0xdd, %ymm2, %ymm0, %ymm0
        rorxq $43, %r12, %r12
        vpmuldq -64(%r9), %ymm10, %ymm2
        vmovdqa -32(%r8), %ymm10
        movq 320(%rsp), %r13
        vpmuldq -32(%r9), %ymm10, %ymm4
        xorq 32(%rsp), %r13
        vmovdqa 1056(%r8), %ymm10
        rorxq $50, %r13, %r13
        vpmuldq 960(%r9), %ymm10, %ymm12
        andnq %r11, %rbp, %r14
        vmovdqa 1088(%r8), %ymm10
        vmovshdup %ymm10, %ymm11
        xorq %rbx, %r14
        vpaddq %ymm13, %ymm3, %ymm3
        xorq 40(%rsp), %r14
        vpaddq %ymm12, %ymm2, %ymm2
        movq %r14, 384(%rsp)
        vpmuldq 992(%r9), %ymm10, %ymm12
        andnq %r12, %r11, %r14
        vmovshdup 992(%r9), %ymm10
        xorq %rbp, %r14
        vpmuldq %ymm10, %ymm11, %ymm13
        vmovshdup 2176(%r8), %ymm11
        movq %r14, 392(%rsp)
        vmovdqa 2176(%r8), %ymm10
        andnq %r13, %r12, %r14
        vpaddq %ymm13, %ymm5, %ymm5
        xorq %r11, %r14
        vpmuldq 1988(%r9), %ymm11, %ymm13
        movq %r14, 400(%rsp)
        vmovshdup 2016(%r9), %ymm11
        andnq %rbx, %r13, %r14
        vpaddq %ymm12, %ymm4, %ymm4
        vpmuldq 1984(%r9), %ymm10, %ymm12
        xorq %r12, %r14
        vmovdqa 2208(%r8), %ymm10
        movq %r14, 408(%rsp)
        vpaddq %ymm13, %ymm3, %ymm3
        andnq %rbp, %rbx, %r14
        vpmuldq 2212(%r8), %ymm11, %ymm13
        xorq %r13, %r14
        vmovdqu 3300(%r8), %ymm11
        movq %r14, 416(%rsp)
        vpaddq %ymm13, %ymm5, %ymm5
        vpmuldq 3012(%r9), %ymm11, %ymm13
        movq 152(%rsp), %rbx
        vpaddq %ymm13, %ymm3, %ymm3
        xorq 24(%rsp), %rbx
        vpaddq %ymm12, %ymm2, %ymm2
        rorxq $36, %rbx, %rbx
        vpmuldq 2016(%r9), %ymm10, %ymm12
        movq 200(%rsp), %rbp
        vmovdqa 3296(%r8), %ymm10
        xorq 32(%rsp), %rbp
        vpaddq %ymm12, %ymm4, %ymm4
        vpmuldq 3008(%r9), %ymm10, %ymm12
        rorxq $44, %rbp, %rbp
        vmovdqa 3328(%r8), %ymm10
        movq 208(%rsp), %r11
        vmovshdup %ymm10, %ymm11
        xorq 0(%rsp), %r11
        vpaddq %ymm12, %ymm2, %ymm2
        rorxq $61, %r11, %r11
        vpmuldq 3040(%r9), %ymm10, %ymm12
        vmovshdup 3040(%r9), %ymm10
        movq 256(%rsp), %r12
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq 8(%rsp), %r12
        vpmuldq %ymm3, %ymm14, %ymm11
        rorxq $19, %r12, %r12
        vpmuldq %ymm2, %ymm14, %ymm10
        movq 304(%rsp), %r13
        vpmuldq %ymm10, %ymm15, %ymm10
        xorq 16(%rsp), %r13
        vpmuldq %ymm11, %ymm15, %ymm11
        vpsubd %ymm10, %ymm2, %ymm2
        rorxq $3, %r13, %r13
        vmovdqa 0(%r8), %ymm10
        andnq %r11, %rbp, %r14
        vpsubd %ymm11, %ymm3, %ymm3
        xorq %rbx, %r14
        vmovshdup 0(%r8), %ymm11
        movq %r14, 424(%rsp)
        vpaddq %ymm13, %ymm5, %ymm5
        andnq %r12, %r11, %r14
        vpmuldq %ymm5, %ymm14, %ymm13
        vpmuldq %ymm13, %ymm15, %ymm13
        xorq %rbp, %r14
        vpsubd %ymm13, %ymm5, %ymm5
        movq %r14, 432(%rsp)
        vshufps $0xdd, %ymm5, %ymm3, %ymm3
        andnq %r13, %r12, %r14
        vpmuldq 4(%r9), %ymm11, %ymm5
        xorq %r11, %r14
        vmovshdup 32(%r9), %ymm11
        movq %r14, 440(%rsp)
        vpmuldq 36(%r8), %ymm11, %ymm7
        vmovdqu 1124(%r8), %ymm11
        andnq %rbx, %r13, %r14
        vpmuldq 1028(%r9), %ymm11, %ymm13
        xorq %r12, %r14
        vpaddq %ymm12, %ymm4, %ymm4
        movq %r14, 448(%rsp)
        vpmuldq %ymm4, %ymm14, %ymm12
        andnq %rbp, %rbx, %r14
        vpmuldq %ymm12, %ymm15, %ymm12
        vpsubd %ymm12, %ymm4, %ymm4
        xorq %r13, %r14
        vshufps $0xdd, %ymm4, %ymm2, %ymm2
        movq %r14, 456(%rsp)
        vpmuldq 0(%r9), %ymm10, %ymm4
        movq 136(%rsp), %rbx
        vmovdqa 32(%r8), %ymm10
        xorq 8(%rsp), %rbx
        vpmuldq 32(%r9), %ymm10, %ymm6
        rorxq $63, %rbx, %rbx
        vmovdqa 1120(%r8), %ymm10
        vpmuldq 1024(%r9), %ymm10, %ymm12
        movq 184(%rsp), %rbp
        vmovdqa 1152(%r8), %ymm10
        xorq 16(%rsp), %rbp
        vmovshdup %ymm10, %ymm11
        rorxq $58, %rbp, %rbp
        vpaddq %ymm13, %ymm5, %ymm5
        movq 232(%rsp), %r11
        vpaddq %ymm12, %ymm4, %ymm4
        xorq 24(%rsp), %r11
        vpmuldq 1056(%r9), %ymm10, %ymm12
        vmovshdup 1056(%r9), %ymm10
        rorxq $39, %r11, %r11
        vpmuldq %ymm10, %ymm11, %ymm13
        movq 280(%rsp), %r12
        vmovshdup 2240(%r8), %ymm11
        xorq 32(%rsp), %r12
        vmovdqa 2240(%r8), %ymm10
        rorxq $56, %r12, %r12
        vpaddq %ymm13, %ymm7, %ymm7
        movq 288(%rsp), %r13
        vpmuldq 2052(%r9), %ymm11, %ymm13
        vmovshdup 2080(%r9), %ymm11
        xorq 0(%rsp), %r13
        vpaddq %ymm13, %ymm5, %ymm5
        rorxq $46, %r13, %r13
        vpmuldq 2276(%r8), %ymm11, %ymm13
        andnq %r11, %rbp, %r14
        vmovdqu 3364(%r8), %ymm11
        xorq %rbx, %r14
        vpaddq %ymm12, %ymm6, %ymm6
        vpmuldq 2048(%r9), %ymm10, %ymm12
        movq %r14, 464(%rsp)
        vmovdqa 2272(%r8), %ymm10
        andnq %r12, %r11, %r14
        vpaddq %ymm13, %ymm7, %ymm7
        xorq %rbp, %r14
        vpmuldq 3076(%r9), %ymm11, %ymm13
        movq %r14, 472(%rsp)
        vpaddq %ymm13, %ymm5, %ymm5
        andnq %r13, %r12, %r14
        vpaddq %ymm12, %ymm4, %ymm4
        vpmuldq 2080(%r9), %ymm10, %ymm12
        xorq %r11, %r14
        vmovdqa 3360(%r8), %ymm10
        movq %r14, 480(%rsp)
        vpaddq %ymm12, %ymm6, %ymm6
        andnq %rbx, %r13, %r14
        vpmuldq 3072(%r9), %ymm10, %ymm12
        xorq %r12, %r14
        vmovdqa 3392(%r8), %ymm10
        movq %r14, 488(%rsp)
        vmovshdup %ymm10, %ymm11
        vpaddq %ymm12, %ymm4, %ymm4
        andnq %rbp, %rbx, %r14
        vpmuldq 3104(%r9), %ymm10, %ymm12
        xorq %r13, %r14
        vmovshdup 3104(%r9), %ymm10
        movq %r14, 496(%rsp)
        vpmuldq %ymm10, %ymm11, %ymm13
        movq 160(%rsp), %rbx
        vpmuldq %ymm5, %ymm14, %ymm11
        xorq 32(%rsp), %rbx
        vpmuldq %ymm4, %ymm14, %ymm10
        vpmuldq %ymm11, %ymm15, %ymm11
        rorxq $37, %rbx, %rbx
        vpsubd %ymm11, %ymm5, %ymm5
        movq 168(%rsp), %rbp
        vmovshdup 64(%r8), %ymm11
        xorq 0(%rsp), %rbp
        vpaddq %ymm13, %ymm7, %ymm7
        rorxq $28, %rbp, %rbp
        vpmuldq %ymm7, %ymm14, %ymm13
        vpmuldq %ymm13, %ymm15, %ymm13
        movq 216(%rsp), %r11
        vpsubd %ymm13, %ymm7, %ymm7
        xorq 8(%rsp), %r11
        vshufps $0xdd, %ymm7, %ymm5, %ymm5
        rorxq $54, %r11, %r11
        vpmuldq 68(%r9), %ymm11, %ymm7
        movq 264(%rsp), %r12
        vpmuldq %ymm10, %ymm15, %ymm10
        xorq 16(%rsp), %r12
        vpsubd %ymm10, %ymm4, %ymm4
        vmovdqa 64(%r8), %ymm10
        rorxq $49, %r12, %r12
        vpaddq %ymm12, %ymm6, %ymm6
        movq 312(%rsp), %r13
        vpmuldq %ymm6, %ymm14, %ymm12
        xorq 24(%rsp), %r13
        vpmuldq %ymm12, %ymm15, %ymm12
        rorxq $8, %r13, %r13
        vpsubd %ymm12, %ymm6, %ymm6
        andnq %r11, %rbp, %r14
        vshufps $0xdd, %ymm6, %ymm4, %ymm4
        vpmuldq 64(%r9), %ymm10, %ymm6
        xorq %rbx, %r14
        vmovdqa 96(%r8), %ymm10
        movq %r14, 504(%rsp)
        vpmuldq 96(%r9), %ymm10, %ymm8
        andnq %r12, %r11, %r14
        vmovshdup %ymm10, %ymm11
        xorq %rbp, %r14
        vmovshdup 96(%r9), %ymm10
        movq %r14, 512(%rsp)
        vpmuldq %ymm10, %ymm11, %ymm9
        vmovdqu 1188(%r8), %ymm11
        andnq %r13, %r12, %r14
        vmovdqa 1184(%r8), %ymm10
        xorq %r11, %r14
        vpmuldq 1092(%r9), %ymm11, %ymm13
        movq %r14, 520(%rsp)
        vpmuldq 1088(%r9), %ymm10, %ymm12
        andnq %rbx, %r13, %r14
        vmovdqa 1216(%r8), %ymm10
        xorq %r12, %r14
        vmovshdup %ymm10, %ymm11
        vpaddq %ymm13, %ymm7, %ymm7
        movq %r14, 528(%rsp)
        vpaddq %ymm12, %ymm6, %ymm6
        andnq %rbp, %rbx, %r14
        vpmuldq 1120(%r9), %ymm10, %ymm12
        xorq %r13, %r14
        vmovshdup 1120(%r9), %ymm10
        movq %r14, 536(%rsp)
        vpmuldq %ymm10, %ymm11, %ymm13
        vmovshdup 2304(%r8), %ymm11
        movq 144(%rsp), %rbx
        vmovdqa 2304(%r8), %ymm10
        xorq 16(%rsp), %rbx
        vpaddq %ymm13, %ymm9, %ymm9
        rorxq $2, %rbx, %rbx
        vpmuldq 2116(%r9), %ymm11, %ymm13
        movq 192(%rsp), %rbp
        vpaddq %ymm13, %ymm7, %ymm7
        xorq 24(%rsp), %rbp
        vpaddq %ymm12, %ymm8, %ymm8
        vpmuldq 2112(%r9), %ymm10, %ymm12
        rorxq $9, %rbp, %rbp
        vmovdqa 2336(%r8), %ymm10
        movq 240(%rsp), %r11
        vmovshdup %ymm10, %ymm11
        xorq 32(%rsp), %r11
        vpaddq %ymm12, %ymm6, %ymm6
        rorxq $25, %r11, %r11
        vpmuldq 2144(%r9), %ymm10, %ymm12
        movq 248(%rsp), %r12
        vmovshdup 2144(%r9), %ymm10
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq 0(%rsp), %r12
        vmovdqa 3424(%r8), %ymm10
        rorxq $23, %r12, %r12
        vmovdqu 3428(%r8), %ymm11
        movq 296(%rsp), %r13
        vpaddq %ymm13, %ymm9, %ymm9
        xorq 8(%rsp), %r13
        vpmuldq 3140(%r9), %ymm11, %ymm13
        rorxq $62, %r13, %r13
        vmovshdup 3456(%r8), %ymm11
        vpaddq %ymm13, %ymm7, %ymm7
        andnq %r11, %rbp, %r14
        vpaddq %ymm12, %ymm8, %ymm8
        xorq %rbx, %r14
        vpmuldq 3136(%r9), %ymm10, %ymm12
        movq %r14, 544(%rsp)
        vmovdqa 3456(%r8), %ymm10
        andnq %r12, %r11, %r14
        vpaddq %ymm12, %ymm6, %ymm6
        vpmuldq 3168(%r9), %ymm10, %ymm12
        xorq %rbp, %r14
        vmovshdup 3168(%r9), %ymm10
        movq %r14, 552(%rsp)
        vpmuldq %ymm10, %ymm11, %ymm13
        andnq %r13, %r12, %r14
        vpmuldq %ymm6, %ymm14, %ymm10
        xorq %r11, %r14
        vpmuldq %ymm7, %ymm14, %ymm11
        movq %r14, 560(%rsp)
        vpmuldq %ymm10, %ymm15, %ymm10
        vpsubd %ymm10, %ymm6, %ymm6
        andnq %rbx, %r13, %r14
        vshufps $0x88, %ymm3, %ymm1, %ymm10
        xorq %r12, %r14
        vpmuldq %ymm11, %ymm15, %ymm11
        movq %r14, 568(%rsp)
        vpsubd %ymm11, %ymm7, %ymm7
        andnq %rbp, %rbx, %r14
        vpaddq %ymm13, %ymm9, %ymm9
        xorq %r13, %r14
        vpmuldq %ymm9, %ymm14, %ymm13
        vpmuldq %ymm13, %ymm15, %ymm13
        movq %r14, 576(%rsp)
        vpsubd %ymm13, %ymm9, %ymm9
        movq 384(%rsp), %rbx
        vshufps $0xdd, %ymm9, %ymm7, %ymm7
        xorq 424(%rsp), %rbx
        vshufps $0x88, %ymm2, %ymm0, %ymm9
        xorq 464(%rsp), %rbx
        vpaddq %ymm12, %ymm8, %ymm8
        xorq 504(%rsp), %rbx
        vpmuldq %ymm8, %ymm14, %ymm12
        vmovdqa 1312(%rdx), %ymm14
        xorq 544(%rsp), %rbx
        vpmuldq %ymm12, %ymm15, %ymm12
        movq 392(%rsp), %rbp
        vmovdqa 1280(%rdx), %ymm15
        xorq 432(%rsp), %rbp
        vpsubd %ymm12, %ymm8, %ymm8
        xorq 472(%rsp), %rbp
        vshufps $0xdd, %ymm8, %ymm6, %ymm6
        vshufps $0xdd, %ymm2, %ymm0, %ymm8
        xorq 512(%rsp), %rbp
        vshufps $0xdd, %ymm6, %ymm4, %ymm11
        xorq 552(%rsp), %rbp
        vshufps $0x88, %ymm6, %ymm4, %ymm2
        movq 400(%rsp), %r11
        vperm2i128 $0x20, %ymm2, %ymm9, %ymm6
        xorq 440(%rsp), %r11
        vperm2i128 $0x31, %ymm2, %ymm9, %ymm2
        xorq 480(%rsp), %r11
        vshufps $0xdd, %ymm3, %ymm1, %ymm0
        vshufps $0xdd, %ymm7, %ymm5, %ymm4
        xorq 520(%rsp), %r11
        vshufps $0x88, %ymm7, %ymm5, %ymm3
        xorq 560(%rsp), %r11
        vperm2i128 $0x20, %ymm3, %ymm10, %ymm7
        movq 408(%rsp), %r12
        vperm2i128 $0x31, %ymm3, %ymm10, %ymm1
        xorq 448(%rsp), %r12
        vperm2i128 $0x20, %ymm11, %ymm8, %ymm3
        xorq 488(%rsp), %r12
        vperm2i128 $0x31, %ymm11, %ymm8, %ymm5
        vperm2i128 $0x20, %ymm4, %ymm0, %ymm8
        xorq 528(%rsp), %r12
        vperm2i128 $0x31, %ymm4, %ymm0, %ymm0
        xorq 568(%rsp), %r12
        vpsubd %ymm1, %ymm2, %ymm10
        movq 416(%rsp), %r13
        vpsubd %ymm8, %ymm3, %ymm9
        xorq 456(%rsp), %r13
        vpxor %ymm15, %ymm9, %ymm9
        xorq 496(%rsp), %r13
        vpsubd %ymm7, %ymm6, %ymm4
        vpxor %ymm15, %ymm4, %ymm4
        xorq 536(%rsp), %r13
        vpmaddwd 320(%rsi), %ymm4, %ymm12
        xorq 576(%rsp), %r13
        vpmaddwd 352(%rsi), %ymm4, %ymm4
        rorxq $63, %rbp, %r14
        vpaddd %ymm7, %ymm6, %ymm6
        xorq %r13, %r14
        vpmaddwd 384(%rsi), %ymm9, %ymm7
        vpsubd %ymm0, %ymm5, %ymm11
        movq %r14, 0(%rsp)
        vpxor %ymm15, %ymm11, %ymm11
        rorxq $63, %r11, %r14
        vpxor %ymm15, %ymm10, %ymm10
        xorq %rbx, %r14
        vpaddd %ymm1, %ymm2, %ymm1
        movq %r14, 8(%rsp)
        vpmaddwd 512(%rsi), %ymm11, %ymm2
        rorxq $63, %r12, %r14
        vpaddd %ymm8, %ymm3, %ymm3
        vpmaddwd 448(%rsi), %ymm10, %ymm8
        xorq %rbp, %r14
        vpaddd %ymm0, %ymm5, %ymm0
        movq %r14, 16(%rsp)
        vpmaddwd 416(%rsi), %ymm9, %ymm5
        rorxq $63, %r13, %r14
        vpmaddwd 480(%rsi), %ymm10, %ymm9
        xorq %r11, %r14
        vpmaddwd 544(%rsi), %ymm11, %ymm10
        movq %r14, 24(%rsp)
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm7, %ymm7
        rorxq $63, %rbx, %r14
        vpxor %ymm15, %ymm12, %ymm12
        xorq %r12, %r14
        vpmaddwd %ymm14, %ymm12, %ymm12
        movq %r14, 32(%rsp)
        vpaddd %ymm12, %ymm4, %ymm4
        movq 384(%rsp), %rbx
        vmovdqa 192(%rsi), %ymm12
        xorq 0(%rsp), %rbx
        vpxor %ymm15, %ymm2, %ymm2
        vpmaddwd %ymm14, %ymm2, %ymm2
        movq 432(%rsp), %rbp
        vpaddd %ymm7, %ymm5, %ymm5
        xorq 8(%rsp), %rbp
        vpsubd %ymm3, %ymm6, %ymm7
        rorxq $20, %rbp, %rbp
        vpaddd %ymm3, %ymm6, %ymm3
        movq 480(%rsp), %r11
        vmovdqa 256(%rsi), %ymm6
        xorq 16(%rsp), %r11
        vpxor %ymm15, %ymm7, %ymm7
        vpaddd %ymm2, %ymm10, %ymm2
        rorxq $21, %r11, %r11
        vpsubd %ymm0, %ymm1, %ymm10
        movq 528(%rsp), %r12
        vpxor %ymm15, %ymm10, %ymm10
        xorq 24(%rsp), %r12
        vpaddd %ymm0, %ymm1, %ymm0
        rorxq $43, %r12, %r12
        vpmaddwd %ymm6, %ymm10, %ymm1
        vpxor %ymm15, %ymm8, %ymm8
        movq 576(%rsp), %r13
        vpmaddwd %ymm14, %ymm8, %ymm8
        xorq 32(%rsp), %r13
        vpaddd %ymm8, %ymm9, %ymm8
        rorxq $50, %r13, %r13
        vpsubd %ymm5, %ymm4, %ymm9
        andnq %r11, %rbp, %r14
        vpaddd %ymm5, %ymm4, %ymm4
        xorq %rbx, %r14
        vpxor %ymm15, %ymm9, %ymm9
        vpsubd %ymm2, %ymm8, %ymm11
        xorq 48(%rsp), %r14
        vpaddd %ymm2, %ymm8, %ymm2
        movq %r14, 128(%rsp)
        vmovdqa 224(%rsi), %ymm8
        andnq %r12, %r11, %r14
        vpmaddwd %ymm12, %ymm7, %ymm5
        xorq %rbp, %r14
        vpmaddwd %ymm12, %ymm9, %ymm12
        movq %r14, 136(%rsp)
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm6, %ymm11, %ymm6
        andnq %r13, %r12, %r14
        vpxor %ymm15, %ymm12, %ymm12
        xorq %r11, %r14
        vpmaddwd %ymm14, %ymm12, %ymm12
        movq %r14, 144(%rsp)
        vpxor %ymm15, %ymm1, %ymm1
        andnq %rbx, %r13, %r14
        vpmaddwd %ymm14, %ymm1, %ymm1
        xorq %r12, %r14
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm14, %ymm5, %ymm5
        movq %r14, 152(%rsp)
        vpmaddwd %ymm8, %ymm7, %ymm7
        andnq %rbp, %rbx, %r14
        vpmaddwd %ymm8, %ymm9, %ymm8
        xorq %r13, %r14
        vmovdqa 288(%rsi), %ymm9
        movq %r14, 160(%rsp)
        vpxor %ymm15, %ymm6, %ymm6
        vpmaddwd %ymm14, %ymm6, %ymm6
        movq 408(%rsp), %rbx
        vpaddd %ymm12, %ymm8, %ymm8
        xorq 24(%rsp), %rbx
        vmovdqa 128(%rsi), %ymm12
        rorxq $36, %rbx, %rbx
        vpmaddwd %ymm9, %ymm10, %ymm10
        movq 456(%rsp), %rbp
        vpmaddwd %ymm9, %ymm11, %ymm9
        xorq 32(%rsp), %rbp
        vpaddd %ymm1, %ymm10, %ymm1
        vpaddd %ymm5, %ymm7, %ymm5
        rorxq $44, %rbp, %rbp
        vpsubd %ymm0, %ymm3, %ymm7
        movq 464(%rsp), %r11
        vpxor %ymm15, %ymm7, %ymm7
        xorq 0(%rsp), %r11
        vpaddd %ymm0, %ymm3, %ymm0
        rorxq $61, %r11, %r11
        vpsubd %ymm1, %ymm5, %ymm10
        movq 512(%rsp), %r12
        vpaddd %ymm1, %ymm5, %ymm1
        vpxor %ymm15, %ymm10, %ymm10
        xorq 8(%rsp), %r12
        vpmaddwd %ymm12, %ymm10, %ymm5
        rorxq $19, %r12, %r12
        vpmaddwd %ymm12, %ymm7, %ymm3
        movq 560(%rsp), %r13
        vpxor %ymm15, %ymm3, %ymm3
        xorq 16(%rsp), %r13
        vpmaddwd %ymm14, %ymm3, %ymm3
        rorxq $3, %r13, %r13
        vpaddd %ymm6, %ymm9, %ymm6
        vpsubd %ymm2, %ymm4, %ymm9
        andnq %r11, %rbp, %r14
        vpxor %ymm15, %ymm9, %ymm9
        xorq %rbx, %r14
        vpsubd %ymm6, %ymm8, %ymm11
        movq %r14, 168(%rsp)
        vpxor %ymm15, %ymm11, %ymm11
        andnq %r12, %r11, %r14
        vpaddd %ymm2, %ymm4, %ymm2
        vpmaddwd %ymm12, %ymm9, %ymm4
        xorq %rbp, %r14
        vpaddd %ymm6, %ymm8, %ymm6
        movq %r14, 176(%rsp)
        vmovdqa 160(%rsi), %ymm8
        andnq %r13, %r12, %r14
        vpmaddwd %ymm12, %ymm11, %ymm12
        xorq %r11, %r14
        vpmaddwd %ymm8, %ymm7, %ymm7
        movq %r14, 184(%rsp)
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm14, %ymm5, %ymm5
        andnq %rbx, %r13, %r14
        vpmaddwd %ymm8, %ymm9, %ymm9
        xorq %r12, %r14
        vpxor %ymm15, %ymm12, %ymm12
        movq %r14, 192(%rsp)
        vpmaddwd %ymm14, %ymm12, %ymm12
        andnq %rbp, %rbx, %r14
        vpaddd %ymm3, %ymm7, %ymm3
        xorq %r13, %r14
        vpunpckldq %ymm2, %ymm0, %ymm7
        vpunpckhdq %ymm2, %ymm0, %ymm0
        movq %r14, 200(%rsp)
        vpunpckldq %ymm6, %ymm1, %ymm2
        movq 392(%rsp), %rbx
        vpunpckhdq %ymm6, %ymm1, %ymm1
        xorq 8(%rsp), %rbx
        vpmaddwd %ymm8, %ymm10, %ymm10
        rorxq $63, %rbx, %rbx
        vpxor %ymm15, %ymm4, %ymm4
        movq 440(%rsp), %rbp
        vpmaddwd %ymm14, %ymm4, %ymm4
        vpmaddwd %ymm8, %ymm11, %ymm8
        xorq 16(%rsp), %rbp
        vpaddd %ymm12, %ymm8, %ymm8
        rorxq $58, %rbp, %rbp
        vpaddd %ymm5, %ymm10, %ymm5
        movq 488(%rsp), %r11
        vpaddd %ymm4, %ymm9, %ymm4
        xorq 24(%rsp), %r11
        vpunpckldq %ymm4, %ymm3, %ymm6
        vpunpckhdq %ymm4, %ymm3, %ymm3
        rorxq $39, %r11, %r11
        vpunpckldq %ymm8, %ymm5, %ymm4
        movq 536(%rsp), %r12
        vpunpckhdq %ymm8, %ymm5, %ymm5
        xorq 32(%rsp), %r12
        vpunpcklqdq %ymm2, %ymm7, %ymm8
        rorxq $56, %r12, %r12
        vpunpckhqdq %ymm2, %ymm7, %ymm2
        movq 544(%rsp), %r13
        vpunpcklqdq %ymm1, %ymm0, %ymm7
        vpunpckhqdq %ymm1, %ymm0, %ymm0
        xorq 0(%rsp), %r13
        vpunpcklqdq %ymm4, %ymm6, %ymm1
        rorxq $46, %r13, %r13
        vpunpckhqdq %ymm4, %ymm6, %ymm4
        andnq %r11, %rbp, %r14
        vpunpcklqdq %ymm5, %ymm3, %ymm6
        xorq %rbx, %r14
        vpunpckhqdq %ymm5, %ymm3, %ymm3
        movq %r14, 208(%rsp)
        vperm2i128 $0x20, %ymm1, %ymm8, %ymm5
        vperm2i128 $0x31, %ymm1, %ymm8, %ymm1
        andnq %r12, %r11, %r14
        vperm2i128 $0x20, %ymm4, %ymm2, %ymm8
        xorq %rbp, %r14
        vperm2i128 $0x31, %ymm4, %ymm2, %ymm2
        movq %r14, 216(%rsp)
        vperm2i128 $0x20, %ymm6, %ymm7, %ymm4
        andnq %r13, %r12, %r14
        vperm2i128 $0x31, %ymm6, %ymm7, %ymm6
        xorq %r11, %r14
        vperm2i128 $0x20, %ymm3, %ymm0, %ymm7
        vperm2i128 $0x31, %ymm3, %ymm0, %ymm0
        movq %r14, 224(%rsp)
        vpsubd %ymm7, %ymm4, %ymm9
        andnq %rbx, %r13, %r14
        vpxor %ymm15, %ymm9, %ymm9
        xorq %r12, %r14
        vpsubd %ymm0, %ymm6, %ymm11
        movq %r14, 232(%rsp)
        vpaddd %ymm0, %ymm6, %ymm0
        andnq %rbp, %rbx, %r14
        vpmaddwd -32(%rsi), %ymm9, %ymm6
        vpsubd %ymm2, %ymm1, %ymm10
        xorq %r13, %r14
        vpxor %ymm15, %ymm10, %ymm10
        movq %r14, 240(%rsp)
        vpsubd %ymm8, %ymm5, %ymm3
        movq 416(%rsp), %rbx
        vpxor %ymm15, %ymm3, %ymm3
        xorq 32(%rsp), %rbx
        vpmaddwd -128(%rsi), %ymm3, %ymm12
        vpmaddwd -96(%rsi), %ymm3, %ymm3
        rorxq $37, %rbx, %rbx
        vpaddd %ymm8, %ymm5, %ymm5
        movq 424(%rsp), %rbp
        vpmaddwd -64(%rsi), %ymm9, %ymm8
        xorq 0(%rsp), %rbp
        vpmaddwd 32(%rsi), %ymm10, %ymm9
        rorxq $28, %rbp, %rbp
        vpaddd %ymm7, %ymm4, %ymm4
        movq 472(%rsp), %r11
        vpmaddwd 0(%rsi), %ymm10, %ymm7
        vpaddd %ymm2, %ymm1, %ymm1
        xorq 8(%rsp), %r11
        vpxor %ymm15, %ymm11, %ymm11
        rorxq $54, %r11, %r11
        vpmaddwd 96(%rsi), %ymm11, %ymm10
        movq 520(%rsp), %r12
        vpmaddwd 64(%rsi), %ymm11, %ymm2
        xorq 16(%rsp), %r12
        vpxor %ymm15, %ymm12, %ymm12
        rorxq $49, %r12, %r12
        vpmaddwd %ymm14, %ymm12, %ymm12
        vpaddd %ymm12, %ymm3, %ymm3
        movq 568(%rsp), %r13
        vpbroadcastd -160(%rsi), %ymm12
        xorq 24(%rsp), %r13
        vpxor %ymm15, %ymm7, %ymm7
        rorxq $8, %r13, %r13
        vpmaddwd %ymm14, %ymm7, %ymm7
        andnq %r11, %rbp, %r14
        vpaddd %ymm7, %ymm9, %ymm7
        xorq %rbx, %r14
        vpxor %ymm15, %ymm8, %ymm8
        vpmaddwd %ymm14, %ymm8, %ymm8
        movq %r14, 248(%rsp)
        vpaddd %ymm8, %ymm6, %ymm6
        andnq %r12, %r11, %r14
        vpsubd %ymm6, %ymm3, %ymm9
        xorq %rbp, %r14
        vpxor %ymm15, %ymm9, %ymm9
        movq %r14, 256(%rsp)
        vpsubd %ymm4, %ymm5, %ymm8
        vpaddd %ymm6, %ymm3, %ymm3
        andnq %r13, %r12, %r14
        vpxor %ymm15, %ymm8, %ymm8
        xorq %r11, %r14
        vpaddd %ymm4, %ymm5, %ymm4
        movq %r14, 264(%rsp)
        vpbroadcastd -152(%rsi), %ymm5
        andnq %rbx, %r13, %r14
        vpmaddwd %ymm12, %ymm8, %ymm6
        xorq %r12, %r14
        vpmaddwd %ymm12, %ymm9, %ymm12
        vpxor %ymm15, %ymm6, %ymm6
        movq %r14, 272(%rsp)
        vpmaddwd %ymm14, %ymm6, %ymm6
        andnq %rbp, %rbx, %r14
        vpxor %ymm15, %ymm12, %ymm12
        xorq %r13, %r14
        vpmaddwd %ymm14, %ymm12, %ymm12
        movq %r14, 280(%rsp)
        vpxor %ymm15, %ymm2, %ymm2
        movq 400(%rsp), %rbx
        vpmaddwd %ymm14, %ymm2, %ymm2
        vpaddd %ymm2, %ymm10, %ymm2
        xorq 16(%rsp), %rbx
        vpsubd %ymm0, %ymm1, %ymm10
        rorxq $2, %rbx, %rbx
        vpxor %ymm15, %ymm10, %ymm10
        movq 448(%rsp), %rbp
        vpaddd %ymm0, %ymm1, %ymm0
        xorq 24(%rsp), %rbp
        vpmaddwd %ymm5, %ymm10, %ymm1
        rorxq $9, %rbp, %rbp
        vpsubd %ymm2, %ymm7, %ymm11
        vpaddd %ymm2, %ymm7, %ymm2
        movq 496(%rsp), %r11
        vpbroadcastd -156(%rsi), %ymm7
        xorq 32(%rsp), %r11
        vpxor %ymm15, %ymm11, %ymm11
        rorxq $25, %r11, %r11
        vpmaddwd %ymm5, %ymm11, %ymm5
        movq 504(%rsp), %r12
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm14, %ymm5, %ymm5
        xorq 0(%rsp), %r12
        vpxor %ymm15, %ymm1, %ymm1
        rorxq $23, %r12, %r12
        vpmaddwd %ymm14, %ymm1, %ymm1
        movq 552(%rsp), %r13
        vpmaddwd %ymm7, %ymm8, %ymm8
        xorq 8(%rsp), %r13
        vpmaddwd %ymm7, %ymm9, %ymm7
        rorxq $62, %r13, %r13
        vpbroadcastd -148(%rsi), %ymm9
        vmovdqa %ymm3, -96(%r8)
        andnq %r11, %rbp, %r14
        vpmaddwd %ymm9, %ymm10, %ymm10
        xorq %rbx, %r14
        vmovdqa %ymm4, -128(%r8)
        movq %r14, 288(%rsp)
        vpaddd %ymm6, %ymm8, %ymm6
        andnq %r12, %r11, %r14
        vmovdqa %ymm6, -64(%r8)
        xorq %rbp, %r14
        vmovdqa %ymm0, 0(%r8)
        vpmaddwd %ymm9, %ymm11, %ymm9
        movq %r14, 296(%rsp)
        vpaddd %ymm5, %ymm9, %ymm5
        andnq %r13, %r12, %r14
        vmovdqa %ymm2, 32(%r8)
        xorq %r11, %r14
        vmovdqa %ymm5, 96(%r8)
        movq %r14, 304(%rsp)
        vpaddd %ymm12, %ymm7, %ymm7
        andnq %rbx, %r13, %r14
        vmovdqa %ymm7, -32(%r8)
        vpaddd %ymm1, %ymm10, %ymm1
        xorq %r12, %r14
        vmovdqa %ymm1, 64(%r8)
        movq %r14, 312(%rsp)
        addq $256, %r8
        andnq %rbp, %rbx, %r14
        addq $256, %r9
        xorq %r13, %r14
        addq $736, %rsi
        movq %r14, 320(%rsp)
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
        movq 64(%rsp), %rbx
        movq 128(%rsp), %rbp
        movq %rbp, 0(%rbx)
        movq 136(%rsp), %rbp
        movq %rbp, 8(%rbx)
        movq 144(%rsp), %rbp
        movq %rbp, 16(%rbx)
        movq 152(%rsp), %rbp
        movq %rbp, 24(%rbx)
        movq 160(%rsp), %rbp
        movq %rbp, 32(%rbx)
        movq 168(%rsp), %rbp
        movq %rbp, 40(%rbx)
        movq 176(%rsp), %rbp
        movq %rbp, 48(%rbx)
        movq 184(%rsp), %rbp
        movq %rbp, 56(%rbx)
        movq 192(%rsp), %rbp
        movq %rbp, 64(%rbx)
        movq 200(%rsp), %rbp
        movq %rbp, 72(%rbx)
        movq 208(%rsp), %rbp
        movq %rbp, 80(%rbx)
        movq 216(%rsp), %rbp
        movq %rbp, 88(%rbx)
        movq 224(%rsp), %rbp
        movq %rbp, 96(%rbx)
        movq 232(%rsp), %rbp
        movq %rbp, 104(%rbx)
        movq 240(%rsp), %rbp
        movq %rbp, 112(%rbx)
        movq 248(%rsp), %rbp
        movq %rbp, 120(%rbx)
        movq 256(%rsp), %rbp
        movq %rbp, 128(%rbx)
        movq 264(%rsp), %rbp
        movq %rbp, 136(%rbx)
        movq 272(%rsp), %rbp
        movq %rbp, 144(%rbx)
        movq 280(%rsp), %rbp
        movq %rbp, 152(%rbx)
        movq 288(%rsp), %rbp
        movq %rbp, 160(%rbx)
        movq 296(%rsp), %rbp
        movq %rbp, 168(%rbx)
        movq 304(%rsp), %rbp
        movq %rbp, 176(%rbx)
        movq 312(%rsp), %rbp
        movq %rbp, 184(%rbx)
        movq 320(%rsp), %rbp
        movq %rbp, 192(%rbx)
        addq $600, %rsp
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
