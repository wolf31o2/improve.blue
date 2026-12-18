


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
        movq %r8, 64(%rsp)
        movq %rcx, 72(%rsp)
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
        movq 64(%rsp), %rbx
        vmovshdup -128(%r8), %ymm11
        movq 0(%rbx), %rbp
        vmovdqa 1216(%rdx), %ymm14
        movq %rbp, 40(%rsp)
        movq 8(%rbx), %rbp
        vmovdqa -128(%r8), %ymm10
        movq %rbp, 48(%rsp)
        vpmuldq -128(%r9), %ymm10, %ymm0
        movq 16(%rbx), %rbp
        vmovdqa -96(%r8), %ymm10
        movq %rbp, 56(%rsp)
        addq $24, 64(%rsp)
        vpmuldq -96(%r9), %ymm10, %ymm2
        movq 128(%rsp), %rbx
        vmovdqa 992(%r8), %ymm10
        xorq 168(%rsp), %rbx
        vpmuldq 896(%r9), %ymm10, %ymm12
        xorq 208(%rsp), %rbx
        xorq 248(%rsp), %rbx
        vmovdqa 1024(%r8), %ymm10
        xorq 288(%rsp), %rbx
        vpmuldq -124(%r9), %ymm11, %ymm1
        movq 136(%rsp), %rbp
        vmovshdup -96(%r9), %ymm11
        xorq 176(%rsp), %rbp
        xorq 216(%rsp), %rbp
        vpmuldq -92(%r8), %ymm11, %ymm3
        xorq 256(%rsp), %rbp
        vmovdqu 996(%r8), %ymm11
        xorq 296(%rsp), %rbp
        vpmuldq 900(%r9), %ymm11, %ymm13
        movq 144(%rsp), %r11
        xorq 184(%rsp), %r11
        vmovshdup %ymm10, %ymm11
        xorq 224(%rsp), %r11
        vpaddq %ymm12, %ymm0, %ymm0
        xorq 264(%rsp), %r11
        vpmuldq 928(%r9), %ymm10, %ymm12
        xorq 304(%rsp), %r11
        movq 152(%rsp), %r12
        vmovshdup 928(%r9), %ymm10
        xorq 192(%rsp), %r12
        vpaddq %ymm13, %ymm1, %ymm1
        xorq 232(%rsp), %r12
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq 272(%rsp), %r12
        xorq 312(%rsp), %r12
        vmovshdup 2112(%r8), %ymm11
        movq 160(%rsp), %r13
        vmovdqa 2112(%r8), %ymm10
        xorq 200(%rsp), %r13
        vpaddq %ymm12, %ymm2, %ymm2
        xorq 240(%rsp), %r13
        xorq 280(%rsp), %r13
        vpmuldq 1920(%r9), %ymm10, %ymm12
        xorq 320(%rsp), %r13
        vmovdqa 2144(%r8), %ymm10
        rorxq $63, %rbp, %r14
        vpaddq %ymm13, %ymm3, %ymm3
        xorq %r13, %r14
        movq %r14, 0(%rsp)
        vpmuldq 1924(%r9), %ymm11, %ymm13
        rorxq $63, %r11, %r14
        vmovshdup 1952(%r9), %ymm11
        xorq %rbx, %r14
        vpaddq %ymm13, %ymm1, %ymm1
        movq %r14, 8(%rsp)
        rorxq $63, %r12, %r14
        vpmuldq 2148(%r8), %ymm11, %ymm13
        xorq %rbp, %r14
        vmovdqu 3236(%r8), %ymm11
        movq %r14, 16(%rsp)
        rorxq $63, %r13, %r14
        vpaddq %ymm12, %ymm0, %ymm0
        xorq %r11, %r14
        vpmuldq 1952(%r9), %ymm10, %ymm12
        movq %r14, 24(%rsp)
        vmovdqa 3232(%r8), %ymm10
        rorxq $63, %rbx, %r14
        xorq %r12, %r14
        vpaddq %ymm12, %ymm2, %ymm2
        movq %r14, 32(%rsp)
        vpmuldq 2944(%r9), %ymm10, %ymm12
        movq 128(%rsp), %rbx
        vmovdqa 3264(%r8), %ymm10
        xorq 0(%rsp), %rbx
        movq 176(%rsp), %rbp
        vpaddq %ymm12, %ymm0, %ymm0
        xorq 8(%rsp), %rbp
        vpmuldq 2976(%r9), %ymm10, %ymm12
        rorxq $20, %rbp, %rbp
        vpaddq %ymm12, %ymm2, %ymm2
        movq 224(%rsp), %r11
        xorq 16(%rsp), %r11
        vpmuldq %ymm2, %ymm14, %ymm12
        rorxq $21, %r11, %r11
        vpmuldq %ymm12, %ymm15, %ymm12
        movq 272(%rsp), %r12
        vpsubd %ymm12, %ymm2, %ymm2
        xorq 24(%rsp), %r12
        rorxq $43, %r12, %r12
        vpaddq %ymm13, %ymm3, %ymm3
        movq 320(%rsp), %r13
        vpmuldq 2948(%r9), %ymm11, %ymm13
        xorq 32(%rsp), %r13
        vmovshdup %ymm10, %ymm11
        rorxq $50, %r13, %r13
        andnq %r11, %rbp, %r14
        vmovshdup 2976(%r9), %ymm10
        xorq %rbx, %r14
        vpaddq %ymm13, %ymm1, %ymm1
        xorq 40(%rsp), %r14
        vpmuldq %ymm10, %ymm11, %ymm13
        movq %r14, 384(%rsp)
        andnq %r12, %r11, %r14
        vpmuldq %ymm1, %ymm14, %ymm11
        xorq %rbp, %r14
        vpmuldq %ymm0, %ymm14, %ymm10
        movq %r14, 392(%rsp)
        vpmuldq %ymm10, %ymm15, %ymm10
        andnq %r13, %r12, %r14
        xorq %r11, %r14
        vpmuldq %ymm11, %ymm15, %ymm11
        movq %r14, 400(%rsp)
        vpaddq %ymm13, %ymm3, %ymm3
        andnq %rbx, %r13, %r14
        vpmuldq %ymm3, %ymm14, %ymm13
        xorq %r12, %r14
        movq %r14, 408(%rsp)
        vpsubd %ymm11, %ymm1, %ymm1
        andnq %rbp, %rbx, %r14
        vmovshdup -64(%r8), %ymm11
        xorq %r13, %r14
        vpmuldq %ymm13, %ymm15, %ymm13
        movq %r14, 416(%rsp)
        movq 152(%rsp), %rbx
        vpsubd %ymm13, %ymm3, %ymm3
        xorq 24(%rsp), %rbx
        vshufps $0xdd, %ymm3, %ymm1, %ymm1
        rorxq $36, %rbx, %rbx
        movq 200(%rsp), %rbp
        vpmuldq -60(%r9), %ymm11, %ymm3
        xorq 32(%rsp), %rbp
        vmovshdup -32(%r9), %ymm11
        rorxq $44, %rbp, %rbp
        vpmuldq -28(%r8), %ymm11, %ymm5
        movq 208(%rsp), %r11
        xorq 0(%rsp), %r11
        vmovdqu 1060(%r8), %ymm11
        rorxq $61, %r11, %r11
        vpmuldq 964(%r9), %ymm11, %ymm13
        movq 256(%rsp), %r12
        vpsubd %ymm10, %ymm0, %ymm0
        xorq 8(%rsp), %r12
        rorxq $19, %r12, %r12
        vmovdqa -64(%r8), %ymm10
        movq 304(%rsp), %r13
        vshufps $0xdd, %ymm2, %ymm0, %ymm0
        xorq 16(%rsp), %r13
        vpmuldq -64(%r9), %ymm10, %ymm2
        rorxq $3, %r13, %r13
        andnq %r11, %rbp, %r14
        vmovdqa -32(%r8), %ymm10
        xorq %rbx, %r14
        vpmuldq -32(%r9), %ymm10, %ymm4
        movq %r14, 424(%rsp)
        vmovdqa 1056(%r8), %ymm10
        andnq %r12, %r11, %r14
        xorq %rbp, %r14
        vpmuldq 960(%r9), %ymm10, %ymm12
        movq %r14, 432(%rsp)
        vmovdqa 1088(%r8), %ymm10
        andnq %r13, %r12, %r14
        vmovshdup %ymm10, %ymm11
        xorq %r11, %r14
        movq %r14, 440(%rsp)
        vpaddq %ymm13, %ymm3, %ymm3
        andnq %rbx, %r13, %r14
        vpaddq %ymm12, %ymm2, %ymm2
        xorq %r12, %r14
        vpmuldq 992(%r9), %ymm10, %ymm12
        movq %r14, 448(%rsp)
        andnq %rbp, %rbx, %r14
        vmovshdup 992(%r9), %ymm10
        xorq %r13, %r14
        vpmuldq %ymm10, %ymm11, %ymm13
        movq %r14, 456(%rsp)
        vmovshdup 2176(%r8), %ymm11
        movq 136(%rsp), %rbx
        xorq 8(%rsp), %rbx
        vmovdqa 2176(%r8), %ymm10
        rorxq $63, %rbx, %rbx
        vpaddq %ymm13, %ymm5, %ymm5
        movq 184(%rsp), %rbp
        vpmuldq 1988(%r9), %ymm11, %ymm13
        xorq 16(%rsp), %rbp
        rorxq $58, %rbp, %rbp
        vmovshdup 2016(%r9), %ymm11
        movq 232(%rsp), %r11
        vpaddq %ymm12, %ymm4, %ymm4
        xorq 24(%rsp), %r11
        vpmuldq 1984(%r9), %ymm10, %ymm12
        rorxq $39, %r11, %r11
        movq 280(%rsp), %r12
        vmovdqa 2208(%r8), %ymm10
        xorq 32(%rsp), %r12
        vpaddq %ymm13, %ymm3, %ymm3
        rorxq $56, %r12, %r12
        movq 288(%rsp), %r13
        vpmuldq 2212(%r8), %ymm11, %ymm13
        xorq 0(%rsp), %r13
        vmovdqu 3300(%r8), %ymm11
        rorxq $46, %r13, %r13
        vpaddq %ymm13, %ymm5, %ymm5
        andnq %r11, %rbp, %r14
        xorq %rbx, %r14
        vpmuldq 3012(%r9), %ymm11, %ymm13
        movq %r14, 464(%rsp)
        vpaddq %ymm13, %ymm3, %ymm3
        andnq %r12, %r11, %r14
        vpaddq %ymm12, %ymm2, %ymm2
        xorq %rbp, %r14
        movq %r14, 472(%rsp)
        vpmuldq 2016(%r9), %ymm10, %ymm12
        andnq %r13, %r12, %r14
        vmovdqa 3296(%r8), %ymm10
        xorq %r11, %r14
        vpaddq %ymm12, %ymm4, %ymm4
        movq %r14, 480(%rsp)
        andnq %rbx, %r13, %r14
        vpmuldq 3008(%r9), %ymm10, %ymm12
        xorq %r12, %r14
        vmovdqa 3328(%r8), %ymm10
        movq %r14, 488(%rsp)
        vmovshdup %ymm10, %ymm11
        andnq %rbp, %rbx, %r14
        xorq %r13, %r14
        vpaddq %ymm12, %ymm2, %ymm2
        movq %r14, 496(%rsp)
        vpmuldq 3040(%r9), %ymm10, %ymm12
        movq 160(%rsp), %rbx
        vmovshdup 3040(%r9), %ymm10
        xorq 32(%rsp), %rbx
        rorxq $37, %rbx, %rbx
        vpmuldq %ymm10, %ymm11, %ymm13
        movq 168(%rsp), %rbp
        vpmuldq %ymm3, %ymm14, %ymm11
        xorq 0(%rsp), %rbp
        vpmuldq %ymm2, %ymm14, %ymm10
        rorxq $28, %rbp, %rbp
        movq 216(%rsp), %r11
        vpmuldq %ymm10, %ymm15, %ymm10
        xorq 8(%rsp), %r11
        vpmuldq %ymm11, %ymm15, %ymm11
        rorxq $54, %r11, %r11
        vpsubd %ymm10, %ymm2, %ymm2
        movq 264(%rsp), %r12
        xorq 16(%rsp), %r12
        vmovdqa 0(%r8), %ymm10
        rorxq $49, %r12, %r12
        vpsubd %ymm11, %ymm3, %ymm3
        movq 312(%rsp), %r13
        vmovshdup 0(%r8), %ymm11
        xorq 24(%rsp), %r13
        rorxq $8, %r13, %r13
        vpaddq %ymm13, %ymm5, %ymm5
        andnq %r11, %rbp, %r14
        vpmuldq %ymm5, %ymm14, %ymm13
        xorq %rbx, %r14
        vpmuldq %ymm13, %ymm15, %ymm13
        movq %r14, 504(%rsp)
        andnq %r12, %r11, %r14
        vpsubd %ymm13, %ymm5, %ymm5
        xorq %rbp, %r14
        vshufps $0xdd, %ymm5, %ymm3, %ymm3
        movq %r14, 512(%rsp)
        andnq %r13, %r12, %r14
        vpmuldq 4(%r9), %ymm11, %ymm5
        xorq %r11, %r14
        vmovshdup 32(%r9), %ymm11
        movq %r14, 520(%rsp)
        vpmuldq 36(%r8), %ymm11, %ymm7
        andnq %rbx, %r13, %r14
        xorq %r12, %r14
        vmovdqu 1124(%r8), %ymm11
        movq %r14, 528(%rsp)
        vpmuldq 1028(%r9), %ymm11, %ymm13
        andnq %rbp, %rbx, %r14
        vpaddq %ymm12, %ymm4, %ymm4
        xorq %r13, %r14
        movq %r14, 536(%rsp)
        vpmuldq %ymm4, %ymm14, %ymm12
        movq 144(%rsp), %rbx
        vpmuldq %ymm12, %ymm15, %ymm12
        xorq 16(%rsp), %rbx
        vpsubd %ymm12, %ymm4, %ymm4
        rorxq $2, %rbx, %rbx
        movq 192(%rsp), %rbp
        vshufps $0xdd, %ymm4, %ymm2, %ymm2
        xorq 24(%rsp), %rbp
        vpmuldq 0(%r9), %ymm10, %ymm4
        rorxq $9, %rbp, %rbp
        vmovdqa 32(%r8), %ymm10
        movq 240(%rsp), %r11
        xorq 32(%rsp), %r11
        vpmuldq 32(%r9), %ymm10, %ymm6
        rorxq $25, %r11, %r11
        vmovdqa 1120(%r8), %ymm10
        movq 248(%rsp), %r12
        vpmuldq 1024(%r9), %ymm10, %ymm12
        xorq 0(%rsp), %r12
        rorxq $23, %r12, %r12
        vmovdqa 1152(%r8), %ymm10
        movq 296(%rsp), %r13
        vmovshdup %ymm10, %ymm11
        xorq 8(%rsp), %r13
        vpaddq %ymm13, %ymm5, %ymm5
        rorxq $62, %r13, %r13
        andnq %r11, %rbp, %r14
        vpaddq %ymm12, %ymm4, %ymm4
        xorq %rbx, %r14
        vpmuldq 1056(%r9), %ymm10, %ymm12
        movq %r14, 544(%rsp)
        vmovshdup 1056(%r9), %ymm10
        andnq %r12, %r11, %r14
        xorq %rbp, %r14
        vpmuldq %ymm10, %ymm11, %ymm13
        movq %r14, 552(%rsp)
        vmovshdup 2240(%r8), %ymm11
        andnq %r13, %r12, %r14
        vmovdqa 2240(%r8), %ymm10
        xorq %r11, %r14
        movq %r14, 560(%rsp)
        vpaddq %ymm13, %ymm7, %ymm7
        andnq %rbx, %r13, %r14
        vpmuldq 2052(%r9), %ymm11, %ymm13
        xorq %r12, %r14
        vmovshdup 2080(%r9), %ymm11
        movq %r14, 568(%rsp)
        andnq %rbp, %rbx, %r14
        vpaddq %ymm13, %ymm5, %ymm5
        xorq %r13, %r14
        vpmuldq 2276(%r8), %ymm11, %ymm13
        movq %r14, 576(%rsp)
        movq 384(%rsp), %rbx
        vmovdqu 3364(%r8), %ymm11
        xorq 424(%rsp), %rbx
        vpaddq %ymm12, %ymm6, %ymm6
        xorq 464(%rsp), %rbx
        vpmuldq 2048(%r9), %ymm10, %ymm12
        xorq 504(%rsp), %rbx
        xorq 544(%rsp), %rbx
        vmovdqa 2272(%r8), %ymm10
        movq 392(%rsp), %rbp
        vpaddq %ymm13, %ymm7, %ymm7
        xorq 432(%rsp), %rbp
        vpmuldq 3076(%r9), %ymm11, %ymm13
        xorq 472(%rsp), %rbp
        xorq 512(%rsp), %rbp
        vpaddq %ymm13, %ymm5, %ymm5
        xorq 552(%rsp), %rbp
        vpaddq %ymm12, %ymm4, %ymm4
        movq 400(%rsp), %r11
        vpmuldq 2080(%r9), %ymm10, %ymm12
        xorq 440(%rsp), %r11
        xorq 480(%rsp), %r11
        vmovdqa 3360(%r8), %ymm10
        xorq 520(%rsp), %r11
        vpaddq %ymm12, %ymm6, %ymm6
        xorq 560(%rsp), %r11
        vpmuldq 3072(%r9), %ymm10, %ymm12
        movq 408(%rsp), %r12
        xorq 448(%rsp), %r12
        vmovdqa 3392(%r8), %ymm10
        xorq 488(%rsp), %r12
        vmovshdup %ymm10, %ymm11
        xorq 528(%rsp), %r12
        vpaddq %ymm12, %ymm4, %ymm4
        xorq 568(%rsp), %r12
        movq 416(%rsp), %r13
        vpmuldq 3104(%r9), %ymm10, %ymm12
        xorq 456(%rsp), %r13
        vmovshdup 3104(%r9), %ymm10
        xorq 496(%rsp), %r13
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq 536(%rsp), %r13
        xorq 576(%rsp), %r13
        vpmuldq %ymm5, %ymm14, %ymm11
        rorxq $63, %rbp, %r14
        vpmuldq %ymm4, %ymm14, %ymm10
        xorq %r13, %r14
        vpmuldq %ymm11, %ymm15, %ymm11
        movq %r14, 0(%rsp)
        rorxq $63, %r11, %r14
        vpsubd %ymm11, %ymm5, %ymm5
        xorq %rbx, %r14
        vmovshdup 64(%r8), %ymm11
        movq %r14, 8(%rsp)
        vpaddq %ymm13, %ymm7, %ymm7
        rorxq $63, %r12, %r14
        xorq %rbp, %r14
        vpmuldq %ymm7, %ymm14, %ymm13
        movq %r14, 16(%rsp)
        vpmuldq %ymm13, %ymm15, %ymm13
        rorxq $63, %r13, %r14
        vpsubd %ymm13, %ymm7, %ymm7
        xorq %r11, %r14
        movq %r14, 24(%rsp)
        vshufps $0xdd, %ymm7, %ymm5, %ymm5
        rorxq $63, %rbx, %r14
        vpmuldq 68(%r9), %ymm11, %ymm7
        xorq %r12, %r14
        movq %r14, 32(%rsp)
        vpmuldq %ymm10, %ymm15, %ymm10
        movq 384(%rsp), %rbx
        vpsubd %ymm10, %ymm4, %ymm4
        xorq 0(%rsp), %rbx
        vmovdqa 64(%r8), %ymm10
        movq 432(%rsp), %rbp
        xorq 8(%rsp), %rbp
        vpaddq %ymm12, %ymm6, %ymm6
        rorxq $20, %rbp, %rbp
        vpmuldq %ymm6, %ymm14, %ymm12
        movq 480(%rsp), %r11
        vpmuldq %ymm12, %ymm15, %ymm12
        xorq 16(%rsp), %r11
        rorxq $21, %r11, %r11
        vpsubd %ymm12, %ymm6, %ymm6
        movq 528(%rsp), %r12
        vshufps $0xdd, %ymm6, %ymm4, %ymm4
        xorq 24(%rsp), %r12
        vpmuldq 64(%r9), %ymm10, %ymm6
        rorxq $43, %r12, %r12
        movq 576(%rsp), %r13
        vmovdqa 96(%r8), %ymm10
        xorq 32(%rsp), %r13
        vpmuldq 96(%r9), %ymm10, %ymm8
        rorxq $50, %r13, %r13
        vmovshdup %ymm10, %ymm11
        andnq %r11, %rbp, %r14
        xorq %rbx, %r14
        vmovshdup 96(%r9), %ymm10
        xorq 48(%rsp), %r14
        vpmuldq %ymm10, %ymm11, %ymm9
        movq %r14, 128(%rsp)
        vmovdqu 1188(%r8), %ymm11
        andnq %r12, %r11, %r14
        xorq %rbp, %r14
        vmovdqa 1184(%r8), %ymm10
        movq %r14, 136(%rsp)
        vpmuldq 1092(%r9), %ymm11, %ymm13
        andnq %r13, %r12, %r14
        vpmuldq 1088(%r9), %ymm10, %ymm12
        xorq %r11, %r14
        movq %r14, 144(%rsp)
        vmovdqa 1216(%r8), %ymm10
        andnq %rbx, %r13, %r14
        vmovshdup %ymm10, %ymm11
        xorq %r12, %r14
        vpaddq %ymm13, %ymm7, %ymm7
        movq %r14, 152(%rsp)
        andnq %rbp, %rbx, %r14
        vpaddq %ymm12, %ymm6, %ymm6
        xorq %r13, %r14
        vpmuldq 1120(%r9), %ymm10, %ymm12
        movq %r14, 160(%rsp)
        vmovshdup 1120(%r9), %ymm10
        movq 408(%rsp), %rbx
        xorq 24(%rsp), %rbx
        vpmuldq %ymm10, %ymm11, %ymm13
        rorxq $36, %rbx, %rbx
        vmovshdup 2304(%r8), %ymm11
        movq 456(%rsp), %rbp
        vmovdqa 2304(%r8), %ymm10
        xorq 32(%rsp), %rbp
        rorxq $44, %rbp, %rbp
        vpaddq %ymm13, %ymm9, %ymm9
        movq 464(%rsp), %r11
        vpmuldq 2116(%r9), %ymm11, %ymm13
        xorq 0(%rsp), %r11
        rorxq $61, %r11, %r11
        vpaddq %ymm13, %ymm7, %ymm7
        movq 512(%rsp), %r12
        vpaddq %ymm12, %ymm8, %ymm8
        xorq 8(%rsp), %r12
        vpmuldq 2112(%r9), %ymm10, %ymm12
        rorxq $19, %r12, %r12
        movq 560(%rsp), %r13
        vmovdqa 2336(%r8), %ymm10
        xorq 16(%rsp), %r13
        vmovshdup %ymm10, %ymm11
        rorxq $3, %r13, %r13
        vpaddq %ymm12, %ymm6, %ymm6
        andnq %r11, %rbp, %r14
        xorq %rbx, %r14
        vpmuldq 2144(%r9), %ymm10, %ymm12
        movq %r14, 168(%rsp)
        vmovshdup 2144(%r9), %ymm10
        andnq %r12, %r11, %r14
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq %rbp, %r14
        movq %r14, 176(%rsp)
        vmovdqa 3424(%r8), %ymm10
        andnq %r13, %r12, %r14
        vmovdqu 3428(%r8), %ymm11
        xorq %r11, %r14
        vpaddq %ymm13, %ymm9, %ymm9
        movq %r14, 184(%rsp)
        andnq %rbx, %r13, %r14
        vpmuldq 3140(%r9), %ymm11, %ymm13
        xorq %r12, %r14
        vmovshdup 3456(%r8), %ymm11
        movq %r14, 192(%rsp)
        vpaddq %ymm13, %ymm7, %ymm7
        andnq %rbp, %rbx, %r14
        xorq %r13, %r14
        vpaddq %ymm12, %ymm8, %ymm8
        movq %r14, 200(%rsp)
        vpmuldq 3136(%r9), %ymm10, %ymm12
        movq 392(%rsp), %rbx
        vmovdqa 3456(%r8), %ymm10
        xorq 8(%rsp), %rbx
        rorxq $63, %rbx, %rbx
        vpaddq %ymm12, %ymm6, %ymm6
        movq 440(%rsp), %rbp
        vpmuldq 3168(%r9), %ymm10, %ymm12
        xorq 16(%rsp), %rbp
        vmovshdup 3168(%r9), %ymm10
        rorxq $58, %rbp, %rbp
        movq 488(%rsp), %r11
        vpmuldq %ymm10, %ymm11, %ymm13
        xorq 24(%rsp), %r11
        vpmuldq %ymm6, %ymm14, %ymm10
        rorxq $39, %r11, %r11
        vpmuldq %ymm7, %ymm14, %ymm11
        movq 536(%rsp), %r12
        xorq 32(%rsp), %r12
        vpmuldq %ymm10, %ymm15, %ymm10
        rorxq $56, %r12, %r12
        vpsubd %ymm10, %ymm6, %ymm6
        movq 544(%rsp), %r13
        vshufps $0x88, %ymm3, %ymm1, %ymm10
        xorq 0(%rsp), %r13
        rorxq $46, %r13, %r13
        vpmuldq %ymm11, %ymm15, %ymm11
        andnq %r11, %rbp, %r14
        vpsubd %ymm11, %ymm7, %ymm7
        xorq %rbx, %r14
        movq %r14, 208(%rsp)
        vpaddq %ymm13, %ymm9, %ymm9
        andnq %r12, %r11, %r14
        vpmuldq %ymm9, %ymm14, %ymm13
        xorq %rbp, %r14
        vpmuldq %ymm13, %ymm15, %ymm13
        movq %r14, 216(%rsp)
        andnq %r13, %r12, %r14
        vpsubd %ymm13, %ymm9, %ymm9
        xorq %r11, %r14
        vshufps $0xdd, %ymm9, %ymm7, %ymm7
        movq %r14, 224(%rsp)
        vshufps $0x88, %ymm2, %ymm0, %ymm9
        andnq %rbx, %r13, %r14
        xorq %r12, %r14
        vpaddq %ymm12, %ymm8, %ymm8
        movq %r14, 232(%rsp)
        vpmuldq %ymm8, %ymm14, %ymm12
        andnq %rbp, %rbx, %r14
        vmovdqa 1312(%rdx), %ymm14
        xorq %r13, %r14
        movq %r14, 240(%rsp)
        vpmuldq %ymm12, %ymm15, %ymm12
        movq 416(%rsp), %rbx
        vmovdqa 1280(%rdx), %ymm15
        xorq 32(%rsp), %rbx
        vpsubd %ymm12, %ymm8, %ymm8
        rorxq $37, %rbx, %rbx
        movq 424(%rsp), %rbp
        vshufps $0xdd, %ymm8, %ymm6, %ymm6
        xorq 0(%rsp), %rbp
        vshufps $0xdd, %ymm2, %ymm0, %ymm8
        rorxq $28, %rbp, %rbp
        vshufps $0xdd, %ymm6, %ymm4, %ymm11
        movq 472(%rsp), %r11
        xorq 8(%rsp), %r11
        vshufps $0x88, %ymm6, %ymm4, %ymm2
        rorxq $54, %r11, %r11
        vperm2i128 $0x20, %ymm2, %ymm9, %ymm6
        movq 520(%rsp), %r12
        vperm2i128 $0x31, %ymm2, %ymm9, %ymm2
        xorq 16(%rsp), %r12
        rorxq $49, %r12, %r12
        vshufps $0xdd, %ymm3, %ymm1, %ymm0
        movq 568(%rsp), %r13
        vshufps $0xdd, %ymm7, %ymm5, %ymm4
        xorq 24(%rsp), %r13
        vshufps $0x88, %ymm7, %ymm5, %ymm3
        rorxq $8, %r13, %r13
        andnq %r11, %rbp, %r14
        vperm2i128 $0x20, %ymm3, %ymm10, %ymm7
        xorq %rbx, %r14
        vperm2i128 $0x31, %ymm3, %ymm10, %ymm1
        movq %r14, 248(%rsp)
        vperm2i128 $0x20, %ymm11, %ymm8, %ymm3
        andnq %r12, %r11, %r14
        xorq %rbp, %r14
        vperm2i128 $0x31, %ymm11, %ymm8, %ymm5
        movq %r14, 256(%rsp)
        vperm2i128 $0x20, %ymm4, %ymm0, %ymm8
        andnq %r13, %r12, %r14
        vperm2i128 $0x31, %ymm4, %ymm0, %ymm0
        xorq %r11, %r14
        movq %r14, 264(%rsp)
        vpsubd %ymm1, %ymm2, %ymm10
        andnq %rbx, %r13, %r14
        vpsubd %ymm8, %ymm3, %ymm9
        xorq %r12, %r14
        movq %r14, 272(%rsp)
        vpxor %ymm15, %ymm9, %ymm9
        andnq %rbp, %rbx, %r14
        vpsubd %ymm7, %ymm6, %ymm4
        xorq %r13, %r14
        vpxor %ymm15, %ymm4, %ymm4
        movq %r14, 280(%rsp)
        movq 400(%rsp), %rbx
        vpmaddwd 320(%rsi), %ymm4, %ymm12
        xorq 16(%rsp), %rbx
        vpmaddwd 352(%rsi), %ymm4, %ymm4
        rorxq $2, %rbx, %rbx
        vpaddd %ymm7, %ymm6, %ymm6
        movq 448(%rsp), %rbp
        xorq 24(%rsp), %rbp
        vpmaddwd 384(%rsi), %ymm9, %ymm7
        rorxq $9, %rbp, %rbp
        vpsubd %ymm0, %ymm5, %ymm11
        movq 496(%rsp), %r11
        vpxor %ymm15, %ymm11, %ymm11
        xorq 32(%rsp), %r11
        rorxq $25, %r11, %r11
        vpxor %ymm15, %ymm10, %ymm10
        movq 504(%rsp), %r12
        vpaddd %ymm1, %ymm2, %ymm1
        xorq 0(%rsp), %r12
        vpmaddwd 512(%rsi), %ymm11, %ymm2
        rorxq $23, %r12, %r12
        movq 552(%rsp), %r13
        vpaddd %ymm8, %ymm3, %ymm3
        xorq 8(%rsp), %r13
        vpmaddwd 448(%rsi), %ymm10, %ymm8
        rorxq $62, %r13, %r13
        vpaddd %ymm0, %ymm5, %ymm0
        andnq %r11, %rbp, %r14
        xorq %rbx, %r14
        vpmaddwd 416(%rsi), %ymm9, %ymm5
        movq %r14, 288(%rsp)
        vpmaddwd 480(%rsi), %ymm10, %ymm9
        andnq %r12, %r11, %r14
        vpmaddwd 544(%rsi), %ymm11, %ymm10
        xorq %rbp, %r14
        movq %r14, 296(%rsp)
        vpxor %ymm15, %ymm7, %ymm7
        andnq %r13, %r12, %r14
        vpmaddwd %ymm14, %ymm7, %ymm7
        xorq %r11, %r14
        vpxor %ymm15, %ymm12, %ymm12
        movq %r14, 304(%rsp)
        andnq %rbx, %r13, %r14
        vpmaddwd %ymm14, %ymm12, %ymm12
        xorq %r12, %r14
        vpaddd %ymm12, %ymm4, %ymm4
        movq %r14, 312(%rsp)
        vmovdqa 192(%rsi), %ymm12
        andnq %rbp, %rbx, %r14
        xorq %r13, %r14
        vpxor %ymm15, %ymm2, %ymm2
        movq %r14, 320(%rsp)
        vpmaddwd %ymm14, %ymm2, %ymm2
        movq 128(%rsp), %rbx
        vpaddd %ymm7, %ymm5, %ymm5
        xorq 168(%rsp), %rbx
        xorq 208(%rsp), %rbx
        vpsubd %ymm3, %ymm6, %ymm7
        xorq 248(%rsp), %rbx
        vpaddd %ymm3, %ymm6, %ymm3
        xorq 288(%rsp), %rbx
        movq 136(%rsp), %rbp
        vmovdqa 256(%rsi), %ymm6
        xorq 176(%rsp), %rbp
        vpxor %ymm15, %ymm7, %ymm7
        xorq 216(%rsp), %rbp
        vpaddd %ymm2, %ymm10, %ymm2
        xorq 256(%rsp), %rbp
        xorq 296(%rsp), %rbp
        vpsubd %ymm0, %ymm1, %ymm10
        movq 144(%rsp), %r11
        vpxor %ymm15, %ymm10, %ymm10
        xorq 184(%rsp), %r11
        vpaddd %ymm0, %ymm1, %ymm0
        xorq 224(%rsp), %r11
        xorq 264(%rsp), %r11
        vpmaddwd %ymm6, %ymm10, %ymm1
        xorq 304(%rsp), %r11
        vpxor %ymm15, %ymm8, %ymm8
        movq 152(%rsp), %r12
        vpmaddwd %ymm14, %ymm8, %ymm8
        xorq 192(%rsp), %r12
        xorq 232(%rsp), %r12
        vpaddd %ymm8, %ymm9, %ymm8
        xorq 272(%rsp), %r12
        vpsubd %ymm5, %ymm4, %ymm9
        xorq 312(%rsp), %r12
        vpaddd %ymm5, %ymm4, %ymm4
        movq 160(%rsp), %r13
        xorq 200(%rsp), %r13
        vpxor %ymm15, %ymm9, %ymm9
        xorq 240(%rsp), %r13
        vpsubd %ymm2, %ymm8, %ymm11
        xorq 280(%rsp), %r13
        vpaddd %ymm2, %ymm8, %ymm2
        xorq 320(%rsp), %r13
        rorxq $63, %rbp, %r14
        vmovdqa 224(%rsi), %ymm8
        xorq %r13, %r14
        vpmaddwd %ymm12, %ymm7, %ymm5
        movq %r14, 0(%rsp)
        vpmaddwd %ymm12, %ymm9, %ymm12
        rorxq $63, %r11, %r14
        xorq %rbx, %r14
        vpxor %ymm15, %ymm11, %ymm11
        movq %r14, 8(%rsp)
        vpmaddwd %ymm6, %ymm11, %ymm6
        rorxq $63, %r12, %r14
        vpxor %ymm15, %ymm12, %ymm12
        xorq %rbp, %r14
        movq %r14, 16(%rsp)
        vpmaddwd %ymm14, %ymm12, %ymm12
        rorxq $63, %r13, %r14
        vpxor %ymm15, %ymm1, %ymm1
        xorq %r11, %r14
        vpmaddwd %ymm14, %ymm1, %ymm1
        movq %r14, 24(%rsp)
        rorxq $63, %rbx, %r14
        vpxor %ymm15, %ymm5, %ymm5
        xorq %r12, %r14
        vpmaddwd %ymm14, %ymm5, %ymm5
        movq %r14, 32(%rsp)
        vpmaddwd %ymm8, %ymm7, %ymm7
        movq 128(%rsp), %rbx
        xorq 0(%rsp), %rbx
        vpmaddwd %ymm8, %ymm9, %ymm8
        movq 176(%rsp), %rbp
        vmovdqa 288(%rsi), %ymm9
        xorq 8(%rsp), %rbp
        rorxq $20, %rbp, %rbp
        vpxor %ymm15, %ymm6, %ymm6
        movq 224(%rsp), %r11
        vpmaddwd %ymm14, %ymm6, %ymm6
        xorq 16(%rsp), %r11
        vpaddd %ymm12, %ymm8, %ymm8
        rorxq $21, %r11, %r11
        movq 272(%rsp), %r12
        vmovdqa 128(%rsi), %ymm12
        xorq 24(%rsp), %r12
        vpmaddwd %ymm9, %ymm10, %ymm10
        rorxq $43, %r12, %r12
        vpmaddwd %ymm9, %ymm11, %ymm9
        movq 320(%rsp), %r13
        xorq 32(%rsp), %r13
        vpaddd %ymm1, %ymm10, %ymm1
        rorxq $50, %r13, %r13
        vpaddd %ymm5, %ymm7, %ymm5
        andnq %r11, %rbp, %r14
        vpsubd %ymm0, %ymm3, %ymm7
        xorq %rbx, %r14
        xorq 56(%rsp), %r14
        vpxor %ymm15, %ymm7, %ymm7
        movq %r14, 384(%rsp)
        vpaddd %ymm0, %ymm3, %ymm0
        andnq %r12, %r11, %r14
        vpsubd %ymm1, %ymm5, %ymm10
        xorq %rbp, %r14
        movq %r14, 392(%rsp)
        vpaddd %ymm1, %ymm5, %ymm1
        andnq %r13, %r12, %r14
        vpxor %ymm15, %ymm10, %ymm10
        xorq %r11, %r14
        vpmaddwd %ymm12, %ymm10, %ymm5
        movq %r14, 400(%rsp)
        andnq %rbx, %r13, %r14
        vpmaddwd %ymm12, %ymm7, %ymm3
        xorq %r12, %r14
        vpxor %ymm15, %ymm3, %ymm3
        movq %r14, 408(%rsp)
        vpmaddwd %ymm14, %ymm3, %ymm3
        andnq %rbp, %rbx, %r14
        xorq %r13, %r14
        vpaddd %ymm6, %ymm9, %ymm6
        movq %r14, 416(%rsp)
        vpsubd %ymm2, %ymm4, %ymm9
        movq 152(%rsp), %rbx
        vpxor %ymm15, %ymm9, %ymm9
        xorq 24(%rsp), %rbx
        rorxq $36, %rbx, %rbx
        vpsubd %ymm6, %ymm8, %ymm11
        movq 200(%rsp), %rbp
        vpxor %ymm15, %ymm11, %ymm11
        xorq 32(%rsp), %rbp
        vpaddd %ymm2, %ymm4, %ymm2
        rorxq $44, %rbp, %rbp
        movq 208(%rsp), %r11
        vpmaddwd %ymm12, %ymm9, %ymm4
        xorq 0(%rsp), %r11
        vpaddd %ymm6, %ymm8, %ymm6
        rorxq $61, %r11, %r11
        vmovdqa 160(%rsi), %ymm8
        movq 256(%rsp), %r12
        xorq 8(%rsp), %r12
        vpmaddwd %ymm12, %ymm11, %ymm12
        rorxq $19, %r12, %r12
        vpmaddwd %ymm8, %ymm7, %ymm7
        movq 304(%rsp), %r13
        xorq 16(%rsp), %r13
        vpxor %ymm15, %ymm5, %ymm5
        rorxq $3, %r13, %r13
        vpmaddwd %ymm14, %ymm5, %ymm5
        andnq %r11, %rbp, %r14
        vpmaddwd %ymm8, %ymm9, %ymm9
        xorq %rbx, %r14
        movq %r14, 424(%rsp)
        vpxor %ymm15, %ymm12, %ymm12
        andnq %r12, %r11, %r14
        vpmaddwd %ymm14, %ymm12, %ymm12
        xorq %rbp, %r14
        vpaddd %ymm3, %ymm7, %ymm3
        movq %r14, 432(%rsp)
        andnq %r13, %r12, %r14
        vpunpckldq %ymm2, %ymm0, %ymm7
        xorq %r11, %r14
        vpunpckhdq %ymm2, %ymm0, %ymm0
        movq %r14, 440(%rsp)
        vpunpckldq %ymm6, %ymm1, %ymm2
        andnq %rbx, %r13, %r14
        xorq %r12, %r14
        vpunpckhdq %ymm6, %ymm1, %ymm1
        movq %r14, 448(%rsp)
        vpmaddwd %ymm8, %ymm10, %ymm10
        andnq %rbp, %rbx, %r14
        vpxor %ymm15, %ymm4, %ymm4
        xorq %r13, %r14
        movq %r14, 456(%rsp)
        vpmaddwd %ymm14, %ymm4, %ymm4
        movq 136(%rsp), %rbx
        vpmaddwd %ymm8, %ymm11, %ymm8
        xorq 8(%rsp), %rbx
        vpaddd %ymm12, %ymm8, %ymm8
        rorxq $63, %rbx, %rbx
        movq 184(%rsp), %rbp
        vpaddd %ymm5, %ymm10, %ymm5
        xorq 16(%rsp), %rbp
        vpaddd %ymm4, %ymm9, %ymm4
        rorxq $58, %rbp, %rbp
        vpunpckldq %ymm4, %ymm3, %ymm6
        movq 232(%rsp), %r11
        xorq 24(%rsp), %r11
        vpunpckhdq %ymm4, %ymm3, %ymm3
        rorxq $39, %r11, %r11
        vpunpckldq %ymm8, %ymm5, %ymm4
        movq 280(%rsp), %r12
        vpunpckhdq %ymm8, %ymm5, %ymm5
        xorq 32(%rsp), %r12
        rorxq $56, %r12, %r12
        vpunpcklqdq %ymm2, %ymm7, %ymm8
        movq 288(%rsp), %r13
        vpunpckhqdq %ymm2, %ymm7, %ymm2
        xorq 0(%rsp), %r13
        vpunpcklqdq %ymm1, %ymm0, %ymm7
        rorxq $46, %r13, %r13
        andnq %r11, %rbp, %r14
        vpunpckhqdq %ymm1, %ymm0, %ymm0
        xorq %rbx, %r14
        vpunpcklqdq %ymm4, %ymm6, %ymm1
        movq %r14, 464(%rsp)
        vpunpckhqdq %ymm4, %ymm6, %ymm4
        andnq %r12, %r11, %r14
        xorq %rbp, %r14
        vpunpcklqdq %ymm5, %ymm3, %ymm6
        movq %r14, 472(%rsp)
        vpunpckhqdq %ymm5, %ymm3, %ymm3
        andnq %r13, %r12, %r14
        xorq %r11, %r14
        vperm2i128 $0x20, %ymm1, %ymm8, %ymm5
        movq %r14, 480(%rsp)
        vperm2i128 $0x31, %ymm1, %ymm8, %ymm1
        andnq %rbx, %r13, %r14
        vperm2i128 $0x20, %ymm4, %ymm2, %ymm8
        xorq %r12, %r14
        movq %r14, 488(%rsp)
        vperm2i128 $0x31, %ymm4, %ymm2, %ymm2
        andnq %rbp, %rbx, %r14
        vperm2i128 $0x20, %ymm6, %ymm7, %ymm4
        xorq %r13, %r14
        vperm2i128 $0x31, %ymm6, %ymm7, %ymm6
        movq %r14, 496(%rsp)
        movq 160(%rsp), %rbx
        vperm2i128 $0x20, %ymm3, %ymm0, %ymm7
        xorq 32(%rsp), %rbx
        vperm2i128 $0x31, %ymm3, %ymm0, %ymm0
        rorxq $37, %rbx, %rbx
        vpsubd %ymm7, %ymm4, %ymm9
        movq 168(%rsp), %rbp
        xorq 0(%rsp), %rbp
        vpxor %ymm15, %ymm9, %ymm9
        rorxq $28, %rbp, %rbp
        vpsubd %ymm0, %ymm6, %ymm11
        movq 216(%rsp), %r11
        vpaddd %ymm0, %ymm6, %ymm0
        xorq 8(%rsp), %r11
        rorxq $54, %r11, %r11
        vpmaddwd -32(%rsi), %ymm9, %ymm6
        movq 264(%rsp), %r12
        vpsubd %ymm2, %ymm1, %ymm10
        xorq 16(%rsp), %r12
        vpxor %ymm15, %ymm10, %ymm10
        rorxq $49, %r12, %r12
        movq 312(%rsp), %r13
        vpsubd %ymm8, %ymm5, %ymm3
        xorq 24(%rsp), %r13
        vpxor %ymm15, %ymm3, %ymm3
        rorxq $8, %r13, %r13
        vpmaddwd -128(%rsi), %ymm3, %ymm12
        andnq %r11, %rbp, %r14
        xorq %rbx, %r14
        vpmaddwd -96(%rsi), %ymm3, %ymm3
        movq %r14, 504(%rsp)
        vpaddd %ymm8, %ymm5, %ymm5
        andnq %r12, %r11, %r14
        vpmaddwd -64(%rsi), %ymm9, %ymm8
        xorq %rbp, %r14
        movq %r14, 512(%rsp)
        vpmaddwd 32(%rsi), %ymm10, %ymm9
        andnq %r13, %r12, %r14
        vpaddd %ymm7, %ymm4, %ymm4
        xorq %r11, %r14
        vpmaddwd 0(%rsi), %ymm10, %ymm7
        movq %r14, 520(%rsp)
        andnq %rbx, %r13, %r14
        vpaddd %ymm2, %ymm1, %ymm1
        xorq %r12, %r14
        vpxor %ymm15, %ymm11, %ymm11
        movq %r14, 528(%rsp)
        vpmaddwd 96(%rsi), %ymm11, %ymm10
        andnq %rbp, %rbx, %r14
        xorq %r13, %r14
        vpmaddwd 64(%rsi), %ymm11, %ymm2
        movq %r14, 536(%rsp)
        vpxor %ymm15, %ymm12, %ymm12
        movq 144(%rsp), %rbx
        xorq 16(%rsp), %rbx
        vpmaddwd %ymm14, %ymm12, %ymm12
        rorxq $2, %rbx, %rbx
        vpaddd %ymm12, %ymm3, %ymm3
        movq 192(%rsp), %rbp
        vpbroadcastd -160(%rsi), %ymm12
        xorq 24(%rsp), %rbp
        rorxq $9, %rbp, %rbp
        vpxor %ymm15, %ymm7, %ymm7
        movq 240(%rsp), %r11
        vpmaddwd %ymm14, %ymm7, %ymm7
        xorq 32(%rsp), %r11
        vpaddd %ymm7, %ymm9, %ymm7
        rorxq $25, %r11, %r11
        movq 248(%rsp), %r12
        vpxor %ymm15, %ymm8, %ymm8
        xorq 0(%rsp), %r12
        vpmaddwd %ymm14, %ymm8, %ymm8
        rorxq $23, %r12, %r12
        vpaddd %ymm8, %ymm6, %ymm6
        movq 296(%rsp), %r13
        xorq 8(%rsp), %r13
        vpsubd %ymm6, %ymm3, %ymm9
        rorxq $62, %r13, %r13
        vpxor %ymm15, %ymm9, %ymm9
        andnq %r11, %rbp, %r14
        vpsubd %ymm4, %ymm5, %ymm8
        xorq %rbx, %r14
        movq %r14, 544(%rsp)
        vpaddd %ymm6, %ymm3, %ymm3
        andnq %r12, %r11, %r14
        vpxor %ymm15, %ymm8, %ymm8
        xorq %rbp, %r14
        vpaddd %ymm4, %ymm5, %ymm4
        movq %r14, 552(%rsp)
        andnq %r13, %r12, %r14
        vpbroadcastd -152(%rsi), %ymm5
        xorq %r11, %r14
        vpmaddwd %ymm12, %ymm8, %ymm6
        movq %r14, 560(%rsp)
        vpmaddwd %ymm12, %ymm9, %ymm12
        andnq %rbx, %r13, %r14
        xorq %r12, %r14
        vpxor %ymm15, %ymm6, %ymm6
        movq %r14, 568(%rsp)
        vpmaddwd %ymm14, %ymm6, %ymm6
        andnq %rbp, %rbx, %r14
        vpxor %ymm15, %ymm12, %ymm12
        xorq %r13, %r14
        movq %r14, 576(%rsp)
        vpmaddwd %ymm14, %ymm12, %ymm12
        movq 384(%rsp), %rbx
        vpxor %ymm15, %ymm2, %ymm2
        movq %rbx, 128(%rsp)
        vpmaddwd %ymm14, %ymm2, %ymm2
        movq 392(%rsp), %rbp
        movq %rbp, 136(%rsp)
        vpaddd %ymm2, %ymm10, %ymm2
        movq 400(%rsp), %r11
        vpsubd %ymm0, %ymm1, %ymm10
        movq %r11, 144(%rsp)
        vpxor %ymm15, %ymm10, %ymm10
        movq 408(%rsp), %r12
        movq %r12, 152(%rsp)
        vpaddd %ymm0, %ymm1, %ymm0
        movq 416(%rsp), %r13
        vpmaddwd %ymm5, %ymm10, %ymm1
        movq %r13, 160(%rsp)
        movq 424(%rsp), %r14
        vpsubd %ymm2, %ymm7, %ymm11
        movq %r14, 168(%rsp)
        vpaddd %ymm2, %ymm7, %ymm2
        movq 432(%rsp), %rbx
        vpbroadcastd -156(%rsi), %ymm7
        movq %rbx, 176(%rsp)
        movq 440(%rsp), %rbp
        vpxor %ymm15, %ymm11, %ymm11
        movq %rbp, 184(%rsp)
        vpmaddwd %ymm5, %ymm11, %ymm5
        movq 448(%rsp), %r11
        vpxor %ymm15, %ymm5, %ymm5
        movq %r11, 192(%rsp)
        movq 456(%rsp), %r12
        vpmaddwd %ymm14, %ymm5, %ymm5
        movq %r12, 200(%rsp)
        vpxor %ymm15, %ymm1, %ymm1
        movq 464(%rsp), %r13
        vpmaddwd %ymm14, %ymm1, %ymm1
        movq %r13, 208(%rsp)
        movq 472(%rsp), %r14
        vpmaddwd %ymm7, %ymm8, %ymm8
        movq %r14, 216(%rsp)
        vpmaddwd %ymm7, %ymm9, %ymm7
        movq 480(%rsp), %rbx
        vpbroadcastd -148(%rsi), %ymm9
        movq %rbx, 224(%rsp)
        movq 488(%rsp), %rbp
        vmovdqa %ymm3, -96(%r8)
        movq %rbp, 232(%rsp)
        vpmaddwd %ymm9, %ymm10, %ymm10
        movq 496(%rsp), %r11
        vmovdqa %ymm4, -128(%r8)
        movq %r11, 240(%rsp)
        movq 504(%rsp), %r12
        vpaddd %ymm6, %ymm8, %ymm6
        movq %r12, 248(%rsp)
        vmovdqa %ymm6, -64(%r8)
        movq 512(%rsp), %r13
        vmovdqa %ymm0, 0(%r8)
        movq %r13, 256(%rsp)
        movq 520(%rsp), %r14
        vpmaddwd %ymm9, %ymm11, %ymm9
        movq %r14, 264(%rsp)
        vpaddd %ymm5, %ymm9, %ymm5
        movq 528(%rsp), %rbx
        vmovdqa %ymm2, 32(%r8)
        movq %rbx, 272(%rsp)
        movq 536(%rsp), %rbp
        vmovdqa %ymm5, 96(%r8)
        movq %rbp, 280(%rsp)
        vpaddd %ymm12, %ymm7, %ymm7
        movq 544(%rsp), %r11
        vmovdqa %ymm7, -32(%r8)
        movq %r11, 288(%rsp)
        movq 552(%rsp), %r12
        vpaddd %ymm1, %ymm10, %ymm1
        movq %r12, 296(%rsp)
        vmovdqa %ymm1, 64(%r8)
        movq 560(%rsp), %r13
        addq $256, %r8
        movq %r13, 304(%rsp)
        movq 568(%rsp), %r14
        addq $256, %r9
        movq %r14, 312(%rsp)
        addq $736, %rsi
        movq 576(%rsp), %rbx
        movq %rbx, 320(%rsp)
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
