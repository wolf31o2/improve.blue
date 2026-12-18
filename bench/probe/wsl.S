

#include "backend.h"

.text
.balign 4
.global MLD_ASM_NAMESPACE(pq_spl)
MLD_ASM_FN_SYMBOL(pq_spl)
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
        movq 456(%rsp), %rbx
        movq 0(%rbx), %rbp
        movq %rbp, 440(%rsp)
        leaq (%rsi,%rax,2), %rax
        movq 8(%rbx), %rbp
        movq %rbp, 448(%rsp)
        addq $16, 456(%rsp)
        vpbroadcastw 0(%rcx,%r9), %ymm8
        movq 0(%rsp), %rbx
        xorq 40(%rsp), %rbx
        xorq 80(%rsp), %rbx
        xorq 120(%rsp), %rbx
        vpxor -128(%rax), %ymm8, %ymm10
        xorq 160(%rsp), %rbx
        movq 8(%rsp), %rbp
        xorq 48(%rsp), %rbp
        vpaddw %ymm0, %ymm10, %ymm0
        xorq 88(%rsp), %rbp
        xorq 128(%rsp), %rbp
        xorq 168(%rsp), %rbp
        vpxor -96(%rax), %ymm8, %ymm11
        movq 16(%rsp), %r12
        xorq 56(%rsp), %r12
        xorq 96(%rsp), %r12
        xorq 136(%rsp), %r12
        vpaddw %ymm1, %ymm11, %ymm1
        xorq 176(%rsp), %r12
        movq 24(%rsp), %r13
        xorq 64(%rsp), %r13
        vpxor -64(%rax), %ymm8, %ymm12
        xorq 104(%rsp), %r13
        xorq 144(%rsp), %r13
        xorq 184(%rsp), %r13
        movq 32(%rsp), %r14
        vpaddw %ymm2, %ymm12, %ymm2
        xorq 72(%rsp), %r14
        xorq 112(%rsp), %r14
        xorq 152(%rsp), %r14
        vpxor -32(%rax), %ymm8, %ymm13
        xorq 192(%rsp), %r14
        rorxq $63, %rbp, %r15
        xorq %r14, %r15
        vpaddw %ymm3, %ymm13, %ymm3
        movq %r15, 400(%rsp)
        rorxq $63, %r12, %r15
        xorq %rbx, %r15
        movq %r15, 408(%rsp)
        movzwl 2(%rdx,%r9), %edi
        rorxq $63, %r13, %r15
        xorq %rbp, %r15
        movq %r15, 416(%rsp)
        leaq (%rsi,%rdi,2), %rdi
        rorxq $63, %r14, %r15
        xorq %r12, %r15
        movq %r15, 424(%rsp)
        rorxq $63, %rbx, %r15
        vpxor 0(%rax), %ymm8, %ymm14
        xorq %r13, %r15
        movq %r15, 432(%rsp)
        movq 0(%rsp), %rbx
        vpbroadcastw 2(%rcx,%r9), %ymm9
        xorq 400(%rsp), %rbx
        movq 48(%rsp), %rbp
        xorq 408(%rsp), %rbp
        vpaddw %ymm4, %ymm14, %ymm4
        rorxq $20, %rbp, %rbp
        movq 96(%rsp), %r12
        xorq 416(%rsp), %r12
        rorxq $21, %r12, %r12
        vpxor 32(%rax), %ymm8, %ymm15
        movq 144(%rsp), %r13
        xorq 424(%rsp), %r13
        rorxq $43, %r13, %r13
        vpaddw %ymm5, %ymm15, %ymm5
        movq 192(%rsp), %r14
        xorq 432(%rsp), %r14
        rorxq $50, %r14, %r14
        vpxor 64(%rax), %ymm8, %ymm10
        andnq %r12, %rbp, %r15
        xorq %rbx, %r15
        xorq 440(%rsp), %r15
        movq %r15, 200(%rsp)
        vpaddw %ymm6, %ymm10, %ymm6
        andnq %r13, %r12, %r15
        xorq %rbp, %r15
        movq %r15, 208(%rsp)
        vpxor 96(%rax), %ymm8, %ymm11
        andnq %r14, %r13, %r15
        xorq %r12, %r15
        movq %r15, 216(%rsp)
        andnq %rbx, %r14, %r15
        vpaddw %ymm7, %ymm11, %ymm7
        xorq %r13, %r15
        movq %r15, 224(%rsp)
        andnq %rbp, %rbx, %r15
        vpxor -64(%rdi), %ymm9, %ymm12
        xorq %r14, %r15
        movq %r15, 232(%rsp)
        movq 24(%rsp), %rbx
        vpaddw %ymm2, %ymm12, %ymm2
        xorq 424(%rsp), %rbx
        rorxq $36, %rbx, %rbx
        movq 72(%rsp), %rbp
        xorq 432(%rsp), %rbp
        vpxor -32(%rdi), %ymm9, %ymm13
        rorxq $44, %rbp, %rbp
        movq 80(%rsp), %r12
        xorq 400(%rsp), %r12
        vpaddw %ymm3, %ymm13, %ymm3
        rorxq $61, %r12, %r12
        movq 128(%rsp), %r13
        xorq 408(%rsp), %r13
        rorxq $19, %r13, %r13
        vpxor 0(%rdi), %ymm9, %ymm14
        movq 176(%rsp), %r14
        xorq 416(%rsp), %r14
        rorxq $3, %r14, %r14
        vpaddw %ymm4, %ymm14, %ymm4
        andnq %r12, %rbp, %r15
        xorq %rbx, %r15
        movq %r15, 240(%rsp)
        vpxor 32(%rdi), %ymm9, %ymm15
        andnq %r13, %r12, %r15
        xorq %rbp, %r15
        movq %r15, 248(%rsp)
        andnq %r14, %r13, %r15
        vpaddw %ymm5, %ymm15, %ymm5
        xorq %r12, %r15
        movq %r15, 256(%rsp)
        andnq %rbx, %r14, %r15
        movzwl 4(%rdx,%r9), %eax
        xorq %r13, %r15
        movq %r15, 264(%rsp)
        andnq %rbp, %rbx, %r15
        leaq (%rsi,%rax,2), %rax
        xorq %r14, %r15
        movq %r15, 272(%rsp)
        movq 8(%rsp), %rbx
        xorq 408(%rsp), %rbx
        vpxor 64(%rdi), %ymm9, %ymm10
        rorxq $63, %rbx, %rbx
        movq 56(%rsp), %rbp
        xorq 416(%rsp), %rbp
        vpbroadcastw 4(%rcx,%r9), %ymm8
        rorxq $58, %rbp, %rbp
        movq 104(%rsp), %r12
        xorq 424(%rsp), %r12
        rorxq $39, %r12, %r12
        vpaddw %ymm6, %ymm10, %ymm6
        movq 152(%rsp), %r13
        xorq 432(%rsp), %r13
        rorxq $56, %r13, %r13
        vpxor 96(%rdi), %ymm9, %ymm11
        movq 160(%rsp), %r14
        xorq 400(%rsp), %r14
        rorxq $46, %r14, %r14
        vpaddw %ymm7, %ymm11, %ymm7
        andnq %r12, %rbp, %r15
        xorq %rbx, %r15
        movq %r15, 280(%rsp)
        andnq %r13, %r12, %r15
        vpxor -128(%rdi), %ymm9, %ymm12
        xorq %rbp, %r15
        movq %r15, 288(%rsp)
        andnq %r14, %r13, %r15
        vpaddw %ymm0, %ymm12, %ymm0
        xorq %r12, %r15
        movq %r15, 296(%rsp)
        andnq %rbx, %r14, %r15
        xorq %r13, %r15
        vpxor -96(%rdi), %ymm9, %ymm13
        movq %r15, 304(%rsp)
        andnq %rbp, %rbx, %r15
        xorq %r14, %r15
        vpaddw %ymm1, %ymm13, %ymm1
        movq %r15, 312(%rsp)
        movq 32(%rsp), %rbx
        xorq 432(%rsp), %rbx
        vpxor 0(%rax), %ymm8, %ymm14
        rorxq $37, %rbx, %rbx
        movq 40(%rsp), %rbp
        xorq 400(%rsp), %rbp
        rorxq $28, %rbp, %rbp
        vpaddw %ymm4, %ymm14, %ymm4
        movq 88(%rsp), %r12
        xorq 408(%rsp), %r12
        rorxq $54, %r12, %r12
        vpxor 32(%rax), %ymm8, %ymm15
        movq 136(%rsp), %r13
        xorq 416(%rsp), %r13
        rorxq $49, %r13, %r13
        vpaddw %ymm5, %ymm15, %ymm5
        movq 184(%rsp), %r14
        xorq 424(%rsp), %r14
        rorxq $8, %r14, %r14
        andnq %r12, %rbp, %r15
        vpxor 64(%rax), %ymm8, %ymm10
        xorq %rbx, %r15
        movq %r15, 320(%rsp)
        andnq %r13, %r12, %r15
        vpaddw %ymm6, %ymm10, %ymm6
        xorq %rbp, %r15
        movq %r15, 328(%rsp)
        andnq %r14, %r13, %r15
        xorq %r12, %r15
        vpxor 96(%rax), %ymm8, %ymm11
        movq %r15, 336(%rsp)
        andnq %rbx, %r14, %r15
        xorq %r13, %r15
        vpaddw %ymm7, %ymm11, %ymm7
        movq %r15, 344(%rsp)
        andnq %rbp, %rbx, %r15
        xorq %r14, %r15
        movzwl 6(%rdx,%r9), %edi
        movq %r15, 352(%rsp)
        movq 16(%rsp), %rbx
        xorq 416(%rsp), %rbx
        rorxq $2, %rbx, %rbx
        leaq (%rsi,%rdi,2), %rdi
        movq 64(%rsp), %rbp
        xorq 424(%rsp), %rbp
        rorxq $9, %rbp, %rbp
        vpxor -128(%rax), %ymm8, %ymm12
        movq 112(%rsp), %r12
        xorq 432(%rsp), %r12
        rorxq $25, %r12, %r12
        movq 120(%rsp), %r13
        vpbroadcastw 6(%rcx,%r9), %ymm9
        xorq 400(%rsp), %r13
        rorxq $23, %r13, %r13
        movq 168(%rsp), %r14
        vpaddw %ymm0, %ymm12, %ymm0
        xorq 408(%rsp), %r14
        rorxq $62, %r14, %r14
        andnq %r12, %rbp, %r15
        vpxor -96(%rax), %ymm8, %ymm13
        xorq %rbx, %r15
        movq %r15, 360(%rsp)
        andnq %r13, %r12, %r15
        xorq %rbp, %r15
        vpaddw %ymm1, %ymm13, %ymm1
        movq %r15, 368(%rsp)
        andnq %r14, %r13, %r15
        xorq %r12, %r15
        vpxor -64(%rax), %ymm8, %ymm14
        movq %r15, 376(%rsp)
        andnq %rbx, %r14, %r15
        xorq %r13, %r15
        movq %r15, 384(%rsp)
        vpaddw %ymm2, %ymm14, %ymm2
        andnq %rbp, %rbx, %r15
        xorq %r14, %r15
        movq %r15, 392(%rsp)
        vpxor -32(%rax), %ymm8, %ymm15
        movq 200(%rsp), %rbx
        xorq 240(%rsp), %rbx
        xorq 280(%rsp), %rbx
        vpaddw %ymm3, %ymm15, %ymm3
        xorq 320(%rsp), %rbx
        xorq 360(%rsp), %rbx
        movq 208(%rsp), %rbp
        xorq 248(%rsp), %rbp
        vpxor 64(%rdi), %ymm9, %ymm10
        xorq 288(%rsp), %rbp
        xorq 328(%rsp), %rbp
        xorq 368(%rsp), %rbp
        vpaddw %ymm6, %ymm10, %ymm6
        movq 216(%rsp), %r12
        xorq 256(%rsp), %r12
        xorq 296(%rsp), %r12
        vpxor 96(%rdi), %ymm9, %ymm11
        xorq 336(%rsp), %r12
        xorq 376(%rsp), %r12
        movq 224(%rsp), %r13
        xorq 264(%rsp), %r13
        vpaddw %ymm7, %ymm11, %ymm7
        xorq 304(%rsp), %r13
        xorq 344(%rsp), %r13
        xorq 384(%rsp), %r13
        vpxor -128(%rdi), %ymm9, %ymm12
        movq 232(%rsp), %r14
        xorq 272(%rsp), %r14
        xorq 312(%rsp), %r14
        xorq 352(%rsp), %r14
        vpaddw %ymm0, %ymm12, %ymm0
        xorq 392(%rsp), %r14
        rorxq $63, %rbp, %r15
        xorq %r14, %r15
        vpxor -96(%rdi), %ymm9, %ymm13
        movq %r15, 400(%rsp)
        rorxq $63, %r12, %r15
        xorq %rbx, %r15
        vpaddw %ymm1, %ymm13, %ymm1
        movq %r15, 408(%rsp)
        rorxq $63, %r13, %r15
        xorq %rbp, %r15
        movq %r15, 416(%rsp)
        movzwl 8(%rdx,%r9), %eax
        rorxq $63, %r14, %r15
        xorq %r12, %r15
        movq %r15, 424(%rsp)
        leaq (%rsi,%rax,2), %rax
        rorxq $63, %rbx, %r15
        xorq %r13, %r15
        movq %r15, 432(%rsp)
        movq 200(%rsp), %rbx
        vpxor -64(%rdi), %ymm9, %ymm14
        xorq 400(%rsp), %rbx
        movq 248(%rsp), %rbp
        xorq 408(%rsp), %rbp
        vpbroadcastw 8(%rcx,%r9), %ymm8
        rorxq $20, %rbp, %rbp
        movq 296(%rsp), %r12
        xorq 416(%rsp), %r12
        vpaddw %ymm2, %ymm14, %ymm2
        rorxq $21, %r12, %r12
        movq 344(%rsp), %r13
        xorq 424(%rsp), %r13
        rorxq $43, %r13, %r13
        vpxor -32(%rdi), %ymm9, %ymm15
        movq 392(%rsp), %r14
        xorq 432(%rsp), %r14
        rorxq $50, %r14, %r14
        vpaddw %ymm3, %ymm15, %ymm3
        andnq %r12, %rbp, %r15
        xorq %rbx, %r15
        xorq 448(%rsp), %r15
        vpxor 0(%rdi), %ymm9, %ymm10
        movq %r15, 0(%rsp)
        andnq %r13, %r12, %r15
        xorq %rbp, %r15
        movq %r15, 8(%rsp)
        vpaddw %ymm4, %ymm10, %ymm4
        andnq %r14, %r13, %r15
        xorq %r12, %r15
        movq %r15, 16(%rsp)
        vpxor 32(%rdi), %ymm9, %ymm11
        andnq %rbx, %r14, %r15
        xorq %r13, %r15
        movq %r15, 24(%rsp)
        andnq %rbp, %rbx, %r15
        vpaddw %ymm5, %ymm11, %ymm5
        xorq %r14, %r15
        movq %r15, 32(%rsp)
        movq 224(%rsp), %rbx
        vpxor -128(%rax), %ymm8, %ymm12
        xorq 424(%rsp), %rbx
        rorxq $36, %rbx, %rbx
        movq 272(%rsp), %rbp
        vpaddw %ymm0, %ymm12, %ymm0
        xorq 432(%rsp), %rbp
        rorxq $44, %rbp, %rbp
        movq 280(%rsp), %r12
        xorq 400(%rsp), %r12
        vpxor -96(%rax), %ymm8, %ymm13
        rorxq $61, %r12, %r12
        movq 328(%rsp), %r13
        xorq 408(%rsp), %r13
        vpaddw %ymm1, %ymm13, %ymm1
        rorxq $19, %r13, %r13
        movq 376(%rsp), %r14
        xorq 416(%rsp), %r14
        rorxq $3, %r14, %r14
        vpxor -64(%rax), %ymm8, %ymm14
        andnq %r12, %rbp, %r15
        xorq %rbx, %r15
        movq %r15, 40(%rsp)
        vpaddw %ymm2, %ymm14, %ymm2
        andnq %r13, %r12, %r15
        xorq %rbp, %r15
        movq %r15, 48(%rsp)
        vpxor -32(%rax), %ymm8, %ymm15
        andnq %r14, %r13, %r15
        xorq %r12, %r15
        movq %r15, 56(%rsp)
        andnq %rbx, %r14, %r15
        vpaddw %ymm3, %ymm15, %ymm3
        xorq %r13, %r15
        movq %r15, 64(%rsp)
        andnq %rbp, %rbx, %r15
        movzwl 10(%rdx,%r9), %edi
        xorq %r14, %r15
        movq %r15, 72(%rsp)
        movq 208(%rsp), %rbx
        leaq (%rsi,%rdi,2), %rdi
        xorq 408(%rsp), %rbx
        rorxq $63, %rbx, %rbx
        movq 256(%rsp), %rbp
        xorq 416(%rsp), %rbp
        vpxor 0(%rax), %ymm8, %ymm10
        rorxq $58, %rbp, %rbp
        movq 304(%rsp), %r12
        xorq 424(%rsp), %r12
        vpbroadcastw 10(%rcx,%r9), %ymm9
        rorxq $39, %r12, %r12
        movq 352(%rsp), %r13
        xorq 432(%rsp), %r13
        rorxq $56, %r13, %r13
        vpaddw %ymm4, %ymm10, %ymm4
        movq 360(%rsp), %r14
        xorq 400(%rsp), %r14
        rorxq $46, %r14, %r14
        vpxor 32(%rax), %ymm8, %ymm11
        andnq %r12, %rbp, %r15
        xorq %rbx, %r15
        movq %r15, 80(%rsp)
        vpaddw %ymm5, %ymm11, %ymm5
        andnq %r13, %r12, %r15
        xorq %rbp, %r15
        movq %r15, 88(%rsp)
        andnq %r14, %r13, %r15
        vpxor 64(%rax), %ymm8, %ymm12
        xorq %r12, %r15
        movq %r15, 96(%rsp)
        andnq %rbx, %r14, %r15
        vpaddw %ymm6, %ymm12, %ymm6
        xorq %r13, %r15
        movq %r15, 104(%rsp)
        andnq %rbp, %rbx, %r15
        xorq %r14, %r15
        vpxor 96(%rax), %ymm8, %ymm13
        movq %r15, 112(%rsp)
        movq 232(%rsp), %rbx
        xorq 432(%rsp), %rbx
        vpaddw %ymm7, %ymm13, %ymm7
        rorxq $37, %rbx, %rbx
        movq 240(%rsp), %rbp
        xorq 400(%rsp), %rbp
        vpxor -64(%rdi), %ymm9, %ymm14
        rorxq $28, %rbp, %rbp
        movq 288(%rsp), %r12
        xorq 408(%rsp), %r12
        rorxq $54, %r12, %r12
        vpaddw %ymm2, %ymm14, %ymm2
        movq 336(%rsp), %r13
        xorq 416(%rsp), %r13
        rorxq $49, %r13, %r13
        vpxor -32(%rdi), %ymm9, %ymm15
        movq 384(%rsp), %r14
        xorq 424(%rsp), %r14
        rorxq $8, %r14, %r14
        vpaddw %ymm3, %ymm15, %ymm3
        andnq %r12, %rbp, %r15
        xorq %rbx, %r15
        movq %r15, 120(%rsp)
        andnq %r13, %r12, %r15
        vpxor 0(%rdi), %ymm9, %ymm10
        xorq %rbp, %r15
        movq %r15, 128(%rsp)
        andnq %r14, %r13, %r15
        vpaddw %ymm4, %ymm10, %ymm4
        xorq %r12, %r15
        movq %r15, 136(%rsp)
        andnq %rbx, %r14, %r15
        xorq %r13, %r15
        vpxor 32(%rdi), %ymm9, %ymm11
        movq %r15, 144(%rsp)
        andnq %rbp, %rbx, %r15
        xorq %r14, %r15
        vpaddw %ymm5, %ymm11, %ymm5
        movq %r15, 152(%rsp)
        movq 216(%rsp), %rbx
        xorq 416(%rsp), %rbx
        vpxor 64(%rdi), %ymm9, %ymm12
        rorxq $2, %rbx, %rbx
        movq 264(%rsp), %rbp
        xorq 424(%rsp), %rbp
        rorxq $9, %rbp, %rbp
        vpaddw %ymm6, %ymm12, %ymm6
        movq 312(%rsp), %r12
        xorq 432(%rsp), %r12
        rorxq $25, %r12, %r12
        vpxor 96(%rdi), %ymm9, %ymm13
        movq 320(%rsp), %r13
        xorq 400(%rsp), %r13
        rorxq $23, %r13, %r13
        movq 368(%rsp), %r14
        vpaddw %ymm7, %ymm13, %ymm7
        xorq 408(%rsp), %r14
        rorxq $62, %r14, %r14
        andnq %r12, %rbp, %r15
        vpxor -128(%rdi), %ymm9, %ymm14
        xorq %rbx, %r15
        movq %r15, 160(%rsp)
        andnq %r13, %r12, %r15
        vpaddw %ymm0, %ymm14, %ymm0
        xorq %rbp, %r15
        movq %r15, 168(%rsp)
        andnq %r14, %r13, %r15
        xorq %r12, %r15
        vpxor -96(%rdi), %ymm9, %ymm15
        movq %r15, 176(%rsp)
        andnq %rbx, %r14, %r15
        xorq %r13, %r15
        vpaddw %ymm1, %ymm15, %ymm1
        movq %r15, 184(%rsp)
        andnq %rbp, %rbx, %r15
        xorq %r14, %r15
        movq %r15, 192(%rsp)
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
MLD_ASM_FN_SIZE(pq_spl)
#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
