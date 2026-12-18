

#include "backend.h"

.text
.balign 4
.global MLD_ASM_NAMESPACE(pq_sp0)
MLD_ASM_FN_SYMBOL(pq_sp0)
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
        movq 0(%rbx), %rbp
        movq %rbp, 0(%rsp)
        movq 8(%rbx), %rbp
        movq %rbp, 8(%rsp)
        movq 16(%rbx), %rbp
        movq %rbp, 16(%rsp)
        movq 24(%rbx), %rbp
        movq %rbp, 24(%rsp)
        movq 32(%rbx), %rbp
        movq %rbp, 32(%rsp)
        movq 40(%rbx), %rbp
        movq %rbp, 40(%rsp)
        movq 48(%rbx), %rbp
        movq %rbp, 48(%rsp)
        movq 56(%rbx), %rbp
        movq %rbp, 56(%rsp)
        movq 64(%rbx), %rbp
        movq %rbp, 64(%rsp)
        movq 72(%rbx), %rbp
        movq %rbp, 72(%rsp)
        movq 80(%rbx), %rbp
        movq %rbp, 80(%rsp)
        movq 88(%rbx), %rbp
        movq %rbp, 88(%rsp)
        movq 96(%rbx), %rbp
        movq %rbp, 96(%rsp)
        movq 104(%rbx), %rbp
        movq %rbp, 104(%rsp)
        movq 112(%rbx), %rbp
        movq %rbp, 112(%rsp)
        movq 120(%rbx), %rbp
        movq %rbp, 120(%rsp)
        movq 128(%rbx), %rbp
        movq %rbp, 128(%rsp)
        movq 136(%rbx), %rbp
        movq %rbp, 136(%rsp)
        movq 144(%rbx), %rbp
        movq %rbp, 144(%rsp)
        movq 152(%rbx), %rbp
        movq %rbp, 152(%rsp)
        movq 160(%rbx), %rbp
        movq %rbp, 160(%rsp)
        movq 168(%rbx), %rbp
        movq %rbp, 168(%rsp)
        movq 176(%rbx), %rbp
        movq %rbp, 176(%rsp)
        movq 184(%rbx), %rbp
        movq %rbp, 184(%rsp)
        movq 192(%rbx), %rbp
        movq %rbp, 192(%rsp)
        movq %rdi, %r10
        movl $2, %r11d
        addq $78, %rdx
        addq $78, %rcx
Lpq_half:
        movzwl -78(%rdx), %eax
        leaq (%rsi,%rax,2), %rax
        vpbroadcastw -78(%rcx), %ymm8
        movzwl -76(%rdx), %edi
        leaq (%rsi,%rdi,2), %rdi
        vpxor -128(%rax), %ymm8, %ymm0
        vpbroadcastw -76(%rcx), %ymm9
        vpxor -96(%rax), %ymm8, %ymm1
        vpxor -64(%rax), %ymm8, %ymm2
        vpxor -32(%rax), %ymm8, %ymm3
        vpxor 0(%rax), %ymm8, %ymm4
        vpxor 32(%rax), %ymm8, %ymm5
        vpxor 64(%rax), %ymm8, %ymm6
        vpxor 96(%rax), %ymm8, %ymm7
        vpxor -64(%rdi), %ymm9, %ymm12
        vpaddw %ymm2, %ymm12, %ymm2
        vpxor -32(%rdi), %ymm9, %ymm13
        vpaddw %ymm3, %ymm13, %ymm3
        vpxor 0(%rdi), %ymm9, %ymm14
        vpaddw %ymm4, %ymm14, %ymm4
        vpxor 32(%rdi), %ymm9, %ymm15
        vpaddw %ymm5, %ymm15, %ymm5
        movzwl -74(%rdx), %eax
        leaq (%rsi,%rax,2), %rax
        vpxor 64(%rdi), %ymm9, %ymm10
        vpbroadcastw -74(%rcx), %ymm8
        vpaddw %ymm6, %ymm10, %ymm6
        vpxor 96(%rdi), %ymm9, %ymm11
        vpaddw %ymm7, %ymm11, %ymm7
        vpxor -128(%rdi), %ymm9, %ymm12
        vpaddw %ymm0, %ymm12, %ymm0
        vpxor -96(%rdi), %ymm9, %ymm13
        vpaddw %ymm1, %ymm13, %ymm1
        vpxor 0(%rax), %ymm8, %ymm14
        vpaddw %ymm4, %ymm14, %ymm4
        vpxor 32(%rax), %ymm8, %ymm15
        vpaddw %ymm5, %ymm15, %ymm5
        vpxor 64(%rax), %ymm8, %ymm10
        vpaddw %ymm6, %ymm10, %ymm6
        vpxor 96(%rax), %ymm8, %ymm11
        vpaddw %ymm7, %ymm11, %ymm7
        vpxor -128(%rax), %ymm8, %ymm12
        vpaddw %ymm0, %ymm12, %ymm0
        vpxor -96(%rax), %ymm8, %ymm13
        vpaddw %ymm1, %ymm13, %ymm1
        vpxor -64(%rax), %ymm8, %ymm14
        vpaddw %ymm2, %ymm14, %ymm2
        vpxor -32(%rax), %ymm8, %ymm15
        vpaddw %ymm3, %ymm15, %ymm3
        movq $-72, %r9
        
Lpq_sparse_loop:
        movzwl 0(%rdx,%r9), %eax
        leaq (%rsi,%rax,2), %rax
        vpbroadcastw 0(%rcx,%r9), %ymm8
        vpxor -128(%rax), %ymm8, %ymm10
        vpaddw %ymm0, %ymm10, %ymm0
        vpxor -96(%rax), %ymm8, %ymm11
        vpaddw %ymm1, %ymm11, %ymm1
        vpxor -64(%rax), %ymm8, %ymm12
        vpaddw %ymm2, %ymm12, %ymm2
        vpxor -32(%rax), %ymm8, %ymm13
        vpaddw %ymm3, %ymm13, %ymm3
        movzwl 2(%rdx,%r9), %edi
        leaq (%rsi,%rdi,2), %rdi
        vpxor 0(%rax), %ymm8, %ymm14
        vpbroadcastw 2(%rcx,%r9), %ymm9
        vpaddw %ymm4, %ymm14, %ymm4
        vpxor 32(%rax), %ymm8, %ymm15
        vpaddw %ymm5, %ymm15, %ymm5
        vpxor 64(%rax), %ymm8, %ymm10
        vpaddw %ymm6, %ymm10, %ymm6
        vpxor 96(%rax), %ymm8, %ymm11
        vpaddw %ymm7, %ymm11, %ymm7
        vpxor -64(%rdi), %ymm9, %ymm12
        vpaddw %ymm2, %ymm12, %ymm2
        vpxor -32(%rdi), %ymm9, %ymm13
        vpaddw %ymm3, %ymm13, %ymm3
        vpxor 0(%rdi), %ymm9, %ymm14
        vpaddw %ymm4, %ymm14, %ymm4
        vpxor 32(%rdi), %ymm9, %ymm15
        vpaddw %ymm5, %ymm15, %ymm5
        movzwl 4(%rdx,%r9), %eax
        leaq (%rsi,%rax,2), %rax
        vpxor 64(%rdi), %ymm9, %ymm10
        vpbroadcastw 4(%rcx,%r9), %ymm8
        vpaddw %ymm6, %ymm10, %ymm6
        vpxor 96(%rdi), %ymm9, %ymm11
        vpaddw %ymm7, %ymm11, %ymm7
        vpxor -128(%rdi), %ymm9, %ymm12
        vpaddw %ymm0, %ymm12, %ymm0
        vpxor -96(%rdi), %ymm9, %ymm13
        vpaddw %ymm1, %ymm13, %ymm1
        vpxor 0(%rax), %ymm8, %ymm14
        vpaddw %ymm4, %ymm14, %ymm4
        vpxor 32(%rax), %ymm8, %ymm15
        vpaddw %ymm5, %ymm15, %ymm5
        vpxor 64(%rax), %ymm8, %ymm10
        vpaddw %ymm6, %ymm10, %ymm6
        vpxor 96(%rax), %ymm8, %ymm11
        vpaddw %ymm7, %ymm11, %ymm7
        movzwl 6(%rdx,%r9), %edi
        leaq (%rsi,%rdi,2), %rdi
        vpxor -128(%rax), %ymm8, %ymm12
        vpbroadcastw 6(%rcx,%r9), %ymm9
        vpaddw %ymm0, %ymm12, %ymm0
        vpxor -96(%rax), %ymm8, %ymm13
        vpaddw %ymm1, %ymm13, %ymm1
        vpxor -64(%rax), %ymm8, %ymm14
        vpaddw %ymm2, %ymm14, %ymm2
        vpxor -32(%rax), %ymm8, %ymm15
        vpaddw %ymm3, %ymm15, %ymm3
        vpxor 64(%rdi), %ymm9, %ymm10
        vpaddw %ymm6, %ymm10, %ymm6
        vpxor 96(%rdi), %ymm9, %ymm11
        vpaddw %ymm7, %ymm11, %ymm7
        vpxor -128(%rdi), %ymm9, %ymm12
        vpaddw %ymm0, %ymm12, %ymm0
        vpxor -96(%rdi), %ymm9, %ymm13
        vpaddw %ymm1, %ymm13, %ymm1
        movzwl 8(%rdx,%r9), %eax
        leaq (%rsi,%rax,2), %rax
        vpxor -64(%rdi), %ymm9, %ymm14
        vpbroadcastw 8(%rcx,%r9), %ymm8
        vpaddw %ymm2, %ymm14, %ymm2
        vpxor -32(%rdi), %ymm9, %ymm15
        vpaddw %ymm3, %ymm15, %ymm3
        vpxor 0(%rdi), %ymm9, %ymm10
        vpaddw %ymm4, %ymm10, %ymm4
        vpxor 32(%rdi), %ymm9, %ymm11
        vpaddw %ymm5, %ymm11, %ymm5
        vpxor -128(%rax), %ymm8, %ymm12
        vpaddw %ymm0, %ymm12, %ymm0
        vpxor -96(%rax), %ymm8, %ymm13
        vpaddw %ymm1, %ymm13, %ymm1
        vpxor -64(%rax), %ymm8, %ymm14
        vpaddw %ymm2, %ymm14, %ymm2
        vpxor -32(%rax), %ymm8, %ymm15
        vpaddw %ymm3, %ymm15, %ymm3
        movzwl 10(%rdx,%r9), %edi
        leaq (%rsi,%rdi,2), %rdi
        vpxor 0(%rax), %ymm8, %ymm10
        vpbroadcastw 10(%rcx,%r9), %ymm9
        vpaddw %ymm4, %ymm10, %ymm4
        vpxor 32(%rax), %ymm8, %ymm11
        vpaddw %ymm5, %ymm11, %ymm5
        vpxor 64(%rax), %ymm8, %ymm12
        vpaddw %ymm6, %ymm12, %ymm6
        vpxor 96(%rax), %ymm8, %ymm13
        vpaddw %ymm7, %ymm13, %ymm7
        vpxor -64(%rdi), %ymm9, %ymm14
        vpaddw %ymm2, %ymm14, %ymm2
        vpxor -32(%rdi), %ymm9, %ymm15
        vpaddw %ymm3, %ymm15, %ymm3
        vpxor 0(%rdi), %ymm9, %ymm10
        vpaddw %ymm4, %ymm10, %ymm4
        vpxor 32(%rdi), %ymm9, %ymm11
        vpaddw %ymm5, %ymm11, %ymm5
        vpxor 64(%rdi), %ymm9, %ymm12
        vpaddw %ymm6, %ymm12, %ymm6
        vpxor 96(%rdi), %ymm9, %ymm13
        vpaddw %ymm7, %ymm13, %ymm7
        vpxor -128(%rdi), %ymm9, %ymm14
        vpaddw %ymm0, %ymm14, %ymm0
        vpxor -96(%rdi), %ymm9, %ymm15
        vpaddw %ymm1, %ymm15, %ymm1
        addq $12, %r9
        jne Lpq_sparse_loop
        
        vmovdqa 0(%r8), %ymm8
        vmovdqa 32(%r8), %ymm12
        vpermq $0xd8, %ymm0, %ymm9
        vpermq $0xd8, %ymm1, %ymm13
        vpunpcklwd %ymm9, %ymm8, %ymm10
        vpunpcklwd %ymm13, %ymm12, %ymm14
        vpunpckhwd %ymm9, %ymm8, %ymm11
        vpunpckhwd %ymm13, %ymm12, %ymm15
        vpsrld $3, %ymm10, %ymm10
        vpsrld $3, %ymm14, %ymm14
        vpsrld $3, %ymm11, %ymm11
        vpsrld $3, %ymm15, %ymm15
        vpaddd 0(%r10), %ymm10, %ymm10
        vpaddd 64(%r10), %ymm14, %ymm14
        vpaddd 32(%r10), %ymm11, %ymm11
        vpaddd 96(%r10), %ymm15, %ymm15
        vmovdqa %ymm10, 0(%r10)
        vmovdqa %ymm14, 64(%r10)
        vmovdqa %ymm11, 32(%r10)
        vmovdqa %ymm15, 96(%r10)
        vmovdqa 64(%r8), %ymm8
        vmovdqa 96(%r8), %ymm12
        vpermq $0xd8, %ymm2, %ymm9
        vpermq $0xd8, %ymm3, %ymm13
        vpunpcklwd %ymm9, %ymm8, %ymm10
        vpunpcklwd %ymm13, %ymm12, %ymm14
        vpunpckhwd %ymm9, %ymm8, %ymm11
        vpunpckhwd %ymm13, %ymm12, %ymm15
        vpsrld $3, %ymm10, %ymm10
        vpsrld $3, %ymm14, %ymm14
        vpsrld $3, %ymm11, %ymm11
        vpsrld $3, %ymm15, %ymm15
        vpaddd 128(%r10), %ymm10, %ymm10
        vpaddd 192(%r10), %ymm14, %ymm14
        vpaddd 160(%r10), %ymm11, %ymm11
        vpaddd 224(%r10), %ymm15, %ymm15
        vmovdqa %ymm10, 128(%r10)
        vmovdqa %ymm14, 192(%r10)
        vmovdqa %ymm11, 160(%r10)
        vmovdqa %ymm15, 224(%r10)
        vmovdqa 128(%r8), %ymm8
        vmovdqa 160(%r8), %ymm12
        vpermq $0xd8, %ymm4, %ymm9
        vpermq $0xd8, %ymm5, %ymm13
        vpunpcklwd %ymm9, %ymm8, %ymm10
        vpunpcklwd %ymm13, %ymm12, %ymm14
        vpunpckhwd %ymm9, %ymm8, %ymm11
        vpunpckhwd %ymm13, %ymm12, %ymm15
        vpsrld $3, %ymm10, %ymm10
        vpsrld $3, %ymm14, %ymm14
        vpsrld $3, %ymm11, %ymm11
        vpsrld $3, %ymm15, %ymm15
        vpaddd 256(%r10), %ymm10, %ymm10
        vpaddd 320(%r10), %ymm14, %ymm14
        vpaddd 288(%r10), %ymm11, %ymm11
        vpaddd 352(%r10), %ymm15, %ymm15
        vmovdqa %ymm10, 256(%r10)
        vmovdqa %ymm14, 320(%r10)
        vmovdqa %ymm11, 288(%r10)
        vmovdqa %ymm15, 352(%r10)
        vmovdqa 192(%r8), %ymm8
        vmovdqa 224(%r8), %ymm12
        vpermq $0xd8, %ymm6, %ymm9
        vpermq $0xd8, %ymm7, %ymm13
        vpunpcklwd %ymm9, %ymm8, %ymm10
        vpunpcklwd %ymm13, %ymm12, %ymm14
        vpunpckhwd %ymm9, %ymm8, %ymm11
        vpunpckhwd %ymm13, %ymm12, %ymm15
        vpsrld $3, %ymm10, %ymm10
        vpsrld $3, %ymm14, %ymm14
        vpsrld $3, %ymm11, %ymm11
        vpsrld $3, %ymm15, %ymm15
        vpaddd 384(%r10), %ymm10, %ymm10
        vpaddd 448(%r10), %ymm14, %ymm14
        vpaddd 416(%r10), %ymm11, %ymm11
        vpaddd 480(%r10), %ymm15, %ymm15
        vmovdqa %ymm10, 384(%r10)
        vmovdqa %ymm14, 448(%r10)
        vmovdqa %ymm11, 416(%r10)
        vmovdqa %ymm15, 480(%r10)
        addq $256, %rsi
        addq $512, %r10
        addq $256, %r8
        subl $1, %r11d
        jne Lpq_half
        vzeroupper
        movq pq_kx(%rip), %rbx
        movq 0(%rsp), %rbp
        movq %rbp, 0(%rbx)
        movq 8(%rsp), %rbp
        movq %rbp, 8(%rbx)
        movq 16(%rsp), %rbp
        movq %rbp, 16(%rbx)
        movq 24(%rsp), %rbp
        movq %rbp, 24(%rbx)
        movq 32(%rsp), %rbp
        movq %rbp, 32(%rbx)
        movq 40(%rsp), %rbp
        movq %rbp, 40(%rbx)
        movq 48(%rsp), %rbp
        movq %rbp, 48(%rbx)
        movq 56(%rsp), %rbp
        movq %rbp, 56(%rbx)
        movq 64(%rsp), %rbp
        movq %rbp, 64(%rbx)
        movq 72(%rsp), %rbp
        movq %rbp, 72(%rbx)
        movq 80(%rsp), %rbp
        movq %rbp, 80(%rbx)
        movq 88(%rsp), %rbp
        movq %rbp, 88(%rbx)
        movq 96(%rsp), %rbp
        movq %rbp, 96(%rbx)
        movq 104(%rsp), %rbp
        movq %rbp, 104(%rbx)
        movq 112(%rsp), %rbp
        movq %rbp, 112(%rbx)
        movq 120(%rsp), %rbp
        movq %rbp, 120(%rbx)
        movq 128(%rsp), %rbp
        movq %rbp, 128(%rbx)
        movq 136(%rsp), %rbp
        movq %rbp, 136(%rbx)
        movq 144(%rsp), %rbp
        movq %rbp, 144(%rbx)
        movq 152(%rsp), %rbp
        movq %rbp, 152(%rbx)
        movq 160(%rsp), %rbp
        movq %rbp, 160(%rbx)
        movq 168(%rsp), %rbp
        movq %rbp, 168(%rbx)
        movq 176(%rsp), %rbp
        movq %rbp, 176(%rbx)
        movq 184(%rsp), %rbp
        movq %rbp, 184(%rbx)
        movq 192(%rsp), %rbp
        movq %rbp, 192(%rbx)
        addq $464, %rsp
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        popq %rbp
        popq %rbx
        retq
        .cfi_endproc
MLD_ASM_FN_SIZE(pq_sp0)
#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
