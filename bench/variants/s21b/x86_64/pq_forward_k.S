/* SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT */
/* Forward transform from ramosn (#161). */
/* Based on the lisicky-trident transform and cardanobikes register
 * allocation. Reordered within each loop, preserving all dependencies. */
/* SysV. rdi is the aligned 256-word polynomial. rsi is the
 * table described in roots.inc. ymm15 selects bit 15, ymm14
 * holds the pair (128,8191).
 * Single-use root loads are folded into the multiply-add.
 * Reused roots stay in registers across independent butterflies. */
#include "backend.h"
.text
.balign 4
.global MLD_ASM_NAMESPACE(pq_forward_k)
MLD_ASM_FN_SYMBOL(pq_forward_k)
        .cfi_startproc
        pushq %rbx
        pushq %rbp
        pushq %r12
        pushq %r13
        pushq %r14
        pushq %r15
        subq $448, %rsp
        movq %rcx, 416(%rsp)
        movq %rdx, 424(%rsp)
        movq %r8, 432(%rsp)
        movq %r9, 440(%rsp)
        movq 0(%rdx), %r10
        movq %r10, 0(%rsp)
        movq 8(%rdx), %r10
        movq %r10, 8(%rsp)
        movq 16(%rdx), %r10
        movq %r10, 16(%rsp)
        movq 24(%rdx), %r10
        movq %r10, 24(%rsp)
        movq 32(%rdx), %r10
        movq %r10, 32(%rsp)
        movq 40(%rdx), %r10
        movq %r10, 40(%rsp)
        movq 48(%rdx), %r10
        movq %r10, 48(%rsp)
        movq 56(%rdx), %r10
        movq %r10, 56(%rsp)
        movq 64(%rdx), %r10
        movq %r10, 64(%rsp)
        movq 72(%rdx), %r10
        movq %r10, 72(%rsp)
        movq 80(%rdx), %r10
        movq %r10, 80(%rsp)
        movq 88(%rdx), %r10
        movq %r10, 88(%rsp)
        movq 96(%rdx), %r10
        movq %r10, 96(%rsp)
        movq 104(%rdx), %r10
        movq %r10, 104(%rsp)
        movq 112(%rdx), %r10
        movq %r10, 112(%rsp)
        movq 120(%rdx), %r10
        movq %r10, 120(%rsp)
        movq 128(%rdx), %r10
        movq %r10, 128(%rsp)
        movq 136(%rdx), %r10
        movq %r10, 136(%rsp)
        movq 144(%rdx), %r10
        movq %r10, 144(%rsp)
        movq 152(%rdx), %r10
        movq %r10, 152(%rsp)
        movq 160(%rdx), %r10
        movq %r10, 160(%rsp)
        movq 168(%rdx), %r10
        movq %r10, 168(%rsp)
        movq 176(%rdx), %r10
        movq %r10, 176(%rsp)
        movq 184(%rdx), %r10
        movq %r10, 184(%rsp)
        movq 192(%rdx), %r10
        movq %r10, 192(%rsp)
        leaq 3360(%rsi), %rdx
        vpbroadcastd 24(%rsi), %ymm15
        vpbroadcastd 28(%rsi), %ymm14
        xorl %eax, %eax
Lpq_forward_wide:
        vpbroadcastd 0(%rsi), %ymm1
        movq 416(%rsp), %rbx
        vmovdqa 896(%rdi,%rax), %ymm0
        movq 0(%rbx), %rcx
        movq %rcx, 400(%rsp)
        vpbroadcastd 4(%rsi), %ymm3
        movq 8(%rbx), %rcx
        vmovdqa 768(%rdi,%rax), %ymm5
        movq %rcx, 408(%rsp)
        addq $16, 416(%rsp)
        vmovdqa 640(%rdi,%rax), %ymm4
        movq 0(%rsp), %rbx
        vmovdqa 384(%rdi,%rax), %ymm6
        xorq 40(%rsp), %rbx
        xorq 80(%rsp), %rbx
        vpxor %ymm15, %ymm0, %ymm0
        xorq 120(%rsp), %rbx
        xorq 160(%rsp), %rbx
        vpmaddwd %ymm1, %ymm0, %ymm2
        movq 8(%rsp), %rcx
        vpmaddwd %ymm3, %ymm0, %ymm0
        xorq 48(%rsp), %rcx
        xorq 88(%rsp), %rcx
        vpbroadcastd 16(%rsi), %ymm7
        xorq 128(%rsp), %rcx
        vpxor %ymm15, %ymm2, %ymm2
        xorq 168(%rsp), %rcx
        movq 16(%rsp), %rbp
        vpmaddwd %ymm14, %ymm2, %ymm2
        xorq 56(%rsp), %rbp
        xorq 96(%rsp), %rbp
        vmovdqa 512(%rdi,%rax), %ymm11
        xorq 136(%rsp), %rbp
        vpxor %ymm15, %ymm5, %ymm5
        xorq 176(%rsp), %rbp
        movq 24(%rsp), %r8
        vpxor %ymm15, %ymm4, %ymm4
        xorq 64(%rsp), %r8
        vpbroadcastd 8(%rsi), %ymm8
        xorq 104(%rsp), %r8
        xorq 144(%rsp), %r8
        vpmaddwd %ymm1, %ymm5, %ymm9
        xorq 184(%rsp), %r8
        movq 32(%rsp), %r9
        vpaddd %ymm2, %ymm0, %ymm0
        xorq 72(%rsp), %r9
        vpaddd %ymm0, %ymm6, %ymm2
        xorq 112(%rsp), %r9
        xorq 152(%rsp), %r9
        vpsubd %ymm0, %ymm6, %ymm0
        xorq 192(%rsp), %r9
        vpmaddwd %ymm1, %ymm4, %ymm6
        rorxq $63, %rcx, %r10
        xorq %r9, %r10
        vpxor %ymm15, %ymm0, %ymm0
        rorxq $63, %rbp, %r11
        xorq %rbx, %r11
        vpmaddwd %ymm3, %ymm4, %ymm4
        rorxq $63, %r8, %r12
        vpmaddwd %ymm7, %ymm0, %ymm10
        xorq %rcx, %r12
        rorxq $63, %r9, %r13
        vpxor %ymm15, %ymm2, %ymm2
        xorq %rbp, %r13
        vpmaddwd %ymm3, %ymm5, %ymm5
        rorxq $63, %rbx, %r14
        xorq %r8, %r14
        vpxor %ymm15, %ymm6, %ymm6
        movq 0(%rsp), %rbx
        xorq %r10, %rbx
        vpmaddwd %ymm14, %ymm6, %ymm6
        movq 48(%rsp), %rcx
        vpxor %ymm15, %ymm11, %ymm11
        xorq %r11, %rcx
        rorxq $20, %rcx, %rcx
        vpmaddwd %ymm1, %ymm11, %ymm1
        movq 96(%rsp), %rbp
        vpxor %ymm15, %ymm9, %ymm9
        xorq %r12, %rbp
        rorxq $21, %rbp, %rbp
        vpmaddwd %ymm14, %ymm9, %ymm9
        movq 144(%rsp), %r8
        vpmaddwd %ymm3, %ymm11, %ymm3
        xorq %r13, %r8
        rorxq $43, %r8, %r8
        vpxor %ymm15, %ymm10, %ymm10
        movq 192(%rsp), %r9
        xorq %r14, %r9
        vpmaddwd %ymm14, %ymm10, %ymm10
        rorxq $50, %r9, %r9
        vpaddd %ymm6, %ymm4, %ymm4
        andnq %rbp, %rcx, %r15
        xorq %rbx, %r15
        vpmaddwd %ymm8, %ymm2, %ymm6
        xorq 400(%rsp), %r15
        vmovdqa 128(%rdi,%rax), %ymm11
        movq %r15, 200(%rsp)
        andnq %r8, %rbp, %r15
        vpxor %ymm15, %ymm1, %ymm1
        xorq %rcx, %r15
        movq %r15, 208(%rsp)
        vpmaddwd %ymm14, %ymm1, %ymm1
        andnq %r9, %r8, %r15
        vpaddd %ymm9, %ymm5, %ymm5
        xorq %rbp, %r15
        movq %r15, 216(%rsp)
        vmovdqa 256(%rdi,%rax), %ymm9
        andnq %rbx, %r9, %r15
        vpxor %ymm15, %ymm6, %ymm6
        xorq %r8, %r15
        movq %r15, 224(%rsp)
        vpmaddwd %ymm14, %ymm6, %ymm6
        andnq %rcx, %rbx, %r15
        xorq %r9, %r15
        vpaddd %ymm1, %ymm3, %ymm1
        movq %r15, 232(%rsp)
        vpbroadcastd 20(%rsi), %ymm3
        movq 24(%rsp), %rbx
        xorq %r13, %rbx
        vpmaddwd %ymm3, %ymm0, %ymm0
        rorxq $36, %rbx, %rbx
        vpaddd %ymm10, %ymm0, %ymm0
        movq 72(%rsp), %rcx
        xorq %r14, %rcx
        vpbroadcastd 12(%rsi), %ymm10
        rorxq $44, %rcx, %rcx
        movq 80(%rsp), %rbp
        vpmaddwd %ymm10, %ymm2, %ymm2
        xorq %r10, %rbp
        vpaddd %ymm6, %ymm2, %ymm2
        rorxq $61, %rbp, %rbp
        movq 128(%rsp), %r8
        vpsubd %ymm4, %ymm11, %ymm6
        xorq %r11, %r8
        vpaddd %ymm4, %ymm11, %ymm4
        rorxq $19, %r8, %r8
        movq 176(%rsp), %r9
        vpaddd %ymm5, %ymm9, %ymm11
        xorq %r12, %r9
        rorxq $3, %r9, %r9
        vpsubd %ymm5, %ymm9, %ymm5
        andnq %rbp, %rcx, %r15
        vpxor %ymm15, %ymm11, %ymm11
        xorq %rbx, %r15
        movq %r15, 240(%rsp)
        vpmaddwd %ymm8, %ymm11, %ymm8
        andnq %r8, %rbp, %r15
        vpxor %ymm15, %ymm5, %ymm5
        xorq %rcx, %r15
        movq %r15, 248(%rsp)
        vpmaddwd %ymm7, %ymm5, %ymm7
        andnq %r9, %r8, %r15
        xorq %rbp, %r15
        vpsubd %ymm2, %ymm4, %ymm9
        movq %r15, 256(%rsp)
        vpaddd %ymm2, %ymm4, %ymm2
        andnq %rbx, %r9, %r15
        xorq %r8, %r15
        vpsubd %ymm0, %ymm6, %ymm4
        movq %r15, 264(%rsp)
        vpaddd %ymm0, %ymm6, %ymm0
        andnq %rcx, %rbx, %r15
        xorq %r9, %r15
        vpmaddwd %ymm10, %ymm11, %ymm10
        movq %r15, 272(%rsp)
        vpxor %ymm15, %ymm2, %ymm2
        movq 8(%rsp), %rbx
        xorq %r11, %rbx
        vpmaddwd 32(%rsi), %ymm2, %ymm11
        rorxq $63, %rbx, %rbx
        movq 56(%rsp), %rcx
        vpxor %ymm15, %ymm9, %ymm9
        xorq %r12, %rcx
        vpmaddwd 96(%rsi), %ymm9, %ymm6
        rorxq $58, %rcx, %rcx
        movq 104(%rsp), %rbp
        vpxor %ymm15, %ymm8, %ymm8
        xorq %r13, %rbp
        vpmaddwd %ymm14, %ymm8, %ymm8
        rorxq $39, %rbp, %rbp
        movq 152(%rsp), %r8
        vpmaddwd %ymm3, %ymm5, %ymm3
        xorq %r14, %r8
        rorxq $56, %r8, %r8
        vpxor %ymm15, %ymm7, %ymm7
        movq 160(%rsp), %r9
        vpmaddwd %ymm14, %ymm7, %ymm7
        xorq %r10, %r9
        rorxq $46, %r9, %r9
        vmovdqa 0(%rdi,%rax), %ymm5
        andnq %rbp, %rcx, %r15
        vpxor %ymm15, %ymm0, %ymm0
        xorq %rbx, %r15
        movq %r15, 280(%rsp)
        vpxor %ymm15, %ymm4, %ymm4
        andnq %r8, %rbp, %r15
        xorq %rcx, %r15
        vpaddd %ymm8, %ymm10, %ymm8
        movq %r15, 288(%rsp)
        vpmaddwd 160(%rsi), %ymm0, %ymm10
        andnq %r9, %r8, %r15
        xorq %rbp, %r15
        vpaddd %ymm7, %ymm3, %ymm3
        movq %r15, 296(%rsp)
        vpxor %ymm15, %ymm11, %ymm11
        andnq %rbx, %r9, %r15
        xorq %r8, %r15
        vpmaddwd 224(%rsi), %ymm4, %ymm7
        movq %r15, 304(%rsp)
        andnq %rcx, %rbx, %r15
        vpmaddwd %ymm14, %ymm11, %ymm11
        xorq %r9, %r15
        vpxor %ymm15, %ymm6, %ymm6
        movq %r15, 312(%rsp)
        movq 32(%rsp), %rbx
        vpmaddwd %ymm14, %ymm6, %ymm6
        xorq %r14, %rbx
        vpmaddwd 64(%rsi), %ymm2, %ymm2
        rorxq $37, %rbx, %rbx
        movq 40(%rsp), %rcx
        vpmaddwd 256(%rsi), %ymm4, %ymm4
        xorq %r10, %rcx
        rorxq $28, %rcx, %rcx
        vpmaddwd 192(%rsi), %ymm0, %ymm0
        movq 88(%rsp), %rbp
        vpsubd %ymm1, %ymm5, %ymm12
        xorq %r11, %rbp
        rorxq $54, %rbp, %rbp
        vpaddd %ymm1, %ymm5, %ymm1
        movq 136(%rsp), %r8
        vpsubd %ymm8, %ymm1, %ymm5
        xorq %r12, %r8
        rorxq $49, %r8, %r8
        vpaddd %ymm8, %ymm1, %ymm1
        movq 184(%rsp), %r9
        vpsubd %ymm3, %ymm12, %ymm8
        xorq %r13, %r9
        rorxq $8, %r9, %r9
        vpxor %ymm15, %ymm10, %ymm10
        andnq %rbp, %rcx, %r15
        xorq %rbx, %r15
        vpmaddwd %ymm14, %ymm10, %ymm10
        movq %r15, 320(%rsp)
        vpmaddwd 128(%rsi), %ymm9, %ymm9
        andnq %r8, %rbp, %r15
        xorq %rcx, %r15
        vpaddd %ymm3, %ymm12, %ymm3
        movq %r15, 328(%rsp)
        vpxor %ymm15, %ymm7, %ymm7
        andnq %r9, %r8, %r15
        xorq %rbp, %r15
        vpmaddwd %ymm14, %ymm7, %ymm7
        movq %r15, 336(%rsp)
        andnq %rbx, %r9, %r15
        vpaddd %ymm11, %ymm2, %ymm2
        xorq %r8, %r15
        vpaddd %ymm7, %ymm4, %ymm4
        movq %r15, 344(%rsp)
        andnq %rcx, %rbx, %r15
        vpsubd %ymm2, %ymm1, %ymm7
        xorq %r9, %r15
        vpaddd %ymm2, %ymm1, %ymm1
        movq %r15, 352(%rsp)
        movq 16(%rsp), %rbx
        vmovdqa %ymm7, 128(%rdi,%rax)
        xorq %r12, %rbx
        rorxq $2, %rbx, %rbx
        vmovdqa %ymm1, 0(%rdi,%rax)
        movq 64(%rsp), %rcx
        vpaddd %ymm10, %ymm0, %ymm0
        xorq %r13, %rcx
        rorxq $9, %rcx, %rcx
        vpaddd %ymm0, %ymm3, %ymm10
        movq 112(%rsp), %rbp
        vmovdqa %ymm10, 512(%rdi,%rax)
        xorq %r14, %rbp
        rorxq $25, %rbp, %rbp
        vpsubd %ymm0, %ymm3, %ymm0
        movq 120(%rsp), %r8
        xorq %r10, %r8
        vmovdqa %ymm0, 640(%rdi,%rax)
        rorxq $23, %r8, %r8
        vpaddd %ymm6, %ymm9, %ymm6
        movq 168(%rsp), %r9
        xorq %r11, %r9
        vpsubd %ymm4, %ymm8, %ymm9
        rorxq $62, %r9, %r9
        vpsubd %ymm6, %ymm5, %ymm2
        andnq %rbp, %rcx, %r15
        xorq %rbx, %r15
        vpaddd %ymm4, %ymm8, %ymm4
        movq %r15, 360(%rsp)
        andnq %r8, %rbp, %r15
        vpaddd %ymm6, %ymm5, %ymm5
        xorq %rcx, %r15
        vmovdqa %ymm4, 768(%rdi,%rax)
        movq %r15, 368(%rsp)
        andnq %r9, %r8, %r15
        vmovdqa %ymm9, 896(%rdi,%rax)
        xorq %rbp, %r15
        vmovdqa %ymm2, 384(%rdi,%rax)
        movq %r15, 376(%rsp)
        andnq %rbx, %r9, %r15
        vmovdqa %ymm5, 256(%rdi,%rax)
        xorq %r8, %r15
        movq %r15, 384(%rsp)
        vpbroadcastd 0(%rsi), %ymm1
        andnq %rcx, %rbx, %r15
        vmovdqa 928(%rdi,%rax), %ymm0
        xorq %r9, %r15
        movq %r15, 392(%rsp)
        vpbroadcastd 4(%rsi), %ymm3
        movq 200(%rsp), %rbx
        vmovdqa 800(%rdi,%rax), %ymm5
        xorq 240(%rsp), %rbx
        xorq 280(%rsp), %rbx
        vmovdqa 672(%rdi,%rax), %ymm4
        xorq 320(%rsp), %rbx
        vmovdqa 416(%rdi,%rax), %ymm6
        xorq 360(%rsp), %rbx
        movq 208(%rsp), %rcx
        vpxor %ymm15, %ymm0, %ymm0
        xorq 248(%rsp), %rcx
        xorq 288(%rsp), %rcx
        vpmaddwd %ymm1, %ymm0, %ymm2
        xorq 328(%rsp), %rcx
        vpmaddwd %ymm3, %ymm0, %ymm0
        xorq 368(%rsp), %rcx
        movq 216(%rsp), %rbp
        vpbroadcastd 16(%rsi), %ymm7
        xorq 256(%rsp), %rbp
        vpxor %ymm15, %ymm2, %ymm2
        xorq 296(%rsp), %rbp
        xorq 336(%rsp), %rbp
        vpmaddwd %ymm14, %ymm2, %ymm2
        xorq 376(%rsp), %rbp
        movq 224(%rsp), %r8
        vmovdqa 544(%rdi,%rax), %ymm11
        xorq 264(%rsp), %r8
        vpxor %ymm15, %ymm5, %ymm5
        xorq 304(%rsp), %r8
        xorq 344(%rsp), %r8
        vpxor %ymm15, %ymm4, %ymm4
        xorq 384(%rsp), %r8
        vpbroadcastd 8(%rsi), %ymm8
        movq 232(%rsp), %r9
        xorq 272(%rsp), %r9
        vpmaddwd %ymm1, %ymm5, %ymm9
        xorq 312(%rsp), %r9
        xorq 352(%rsp), %r9
        vpaddd %ymm2, %ymm0, %ymm0
        xorq 392(%rsp), %r9
        vpaddd %ymm0, %ymm6, %ymm2
        rorxq $63, %rcx, %r10
        xorq %r9, %r10
        vpsubd %ymm0, %ymm6, %ymm0
        rorxq $63, %rbp, %r11
        vpmaddwd %ymm1, %ymm4, %ymm6
        xorq %rbx, %r11
        rorxq $63, %r8, %r12
        vpxor %ymm15, %ymm0, %ymm0
        xorq %rcx, %r12
        rorxq $63, %r9, %r13
        vpmaddwd %ymm3, %ymm4, %ymm4
        xorq %rbp, %r13
        vpmaddwd %ymm7, %ymm0, %ymm10
        rorxq $63, %rbx, %r14
        xorq %r8, %r14
        vpxor %ymm15, %ymm2, %ymm2
        movq 200(%rsp), %rbx
        vpmaddwd %ymm3, %ymm5, %ymm5
        xorq %r10, %rbx
        movq 248(%rsp), %rcx
        vpxor %ymm15, %ymm6, %ymm6
        xorq %r11, %rcx
        rorxq $20, %rcx, %rcx
        vpmaddwd %ymm14, %ymm6, %ymm6
        movq 296(%rsp), %rbp
        vpxor %ymm15, %ymm11, %ymm11
        xorq %r12, %rbp
        rorxq $21, %rbp, %rbp
        vpmaddwd %ymm1, %ymm11, %ymm1
        movq 344(%rsp), %r8
        vpxor %ymm15, %ymm9, %ymm9
        xorq %r13, %r8
        rorxq $43, %r8, %r8
        vpmaddwd %ymm14, %ymm9, %ymm9
        movq 392(%rsp), %r9
        vpmaddwd %ymm3, %ymm11, %ymm3
        xorq %r14, %r9
        rorxq $50, %r9, %r9
        vpxor %ymm15, %ymm10, %ymm10
        andnq %rbp, %rcx, %r15
        xorq %rbx, %r15
        vpmaddwd %ymm14, %ymm10, %ymm10
        xorq 408(%rsp), %r15
        vpaddd %ymm6, %ymm4, %ymm4
        movq %r15, 0(%rsp)
        andnq %r8, %rbp, %r15
        vpmaddwd %ymm8, %ymm2, %ymm6
        xorq %rcx, %r15
        vmovdqa 160(%rdi,%rax), %ymm11
        movq %r15, 8(%rsp)
        andnq %r9, %r8, %r15
        vpxor %ymm15, %ymm1, %ymm1
        xorq %rbp, %r15
        movq %r15, 16(%rsp)
        vpmaddwd %ymm14, %ymm1, %ymm1
        andnq %rbx, %r9, %r15
        vpaddd %ymm9, %ymm5, %ymm5
        xorq %r8, %r15
        movq %r15, 24(%rsp)
        vmovdqa 288(%rdi,%rax), %ymm9
        andnq %rcx, %rbx, %r15
        vpxor %ymm15, %ymm6, %ymm6
        xorq %r9, %r15
        movq %r15, 32(%rsp)
        vpmaddwd %ymm14, %ymm6, %ymm6
        movq 224(%rsp), %rbx
        xorq %r13, %rbx
        vpaddd %ymm1, %ymm3, %ymm1
        rorxq $36, %rbx, %rbx
        vpbroadcastd 20(%rsi), %ymm3
        movq 272(%rsp), %rcx
        xorq %r14, %rcx
        vpmaddwd %ymm3, %ymm0, %ymm0
        rorxq $44, %rcx, %rcx
        vpaddd %ymm10, %ymm0, %ymm0
        movq 280(%rsp), %rbp
        xorq %r10, %rbp
        vpbroadcastd 12(%rsi), %ymm10
        rorxq $61, %rbp, %rbp
        movq 328(%rsp), %r8
        vpmaddwd %ymm10, %ymm2, %ymm2
        xorq %r11, %r8
        vpaddd %ymm6, %ymm2, %ymm2
        rorxq $19, %r8, %r8
        movq 376(%rsp), %r9
        vpsubd %ymm4, %ymm11, %ymm6
        xorq %r12, %r9
        vpaddd %ymm4, %ymm11, %ymm4
        rorxq $3, %r9, %r9
        andnq %rbp, %rcx, %r15
        vpaddd %ymm5, %ymm9, %ymm11
        xorq %rbx, %r15
        movq %r15, 40(%rsp)
        vpsubd %ymm5, %ymm9, %ymm5
        andnq %r8, %rbp, %r15
        vpxor %ymm15, %ymm11, %ymm11
        xorq %rcx, %r15
        movq %r15, 48(%rsp)
        vpmaddwd %ymm8, %ymm11, %ymm8
        andnq %r9, %r8, %r15
        vpxor %ymm15, %ymm5, %ymm5
        xorq %rbp, %r15
        movq %r15, 56(%rsp)
        vpmaddwd %ymm7, %ymm5, %ymm7
        andnq %rbx, %r9, %r15
        xorq %r8, %r15
        vpsubd %ymm2, %ymm4, %ymm9
        movq %r15, 64(%rsp)
        vpaddd %ymm2, %ymm4, %ymm2
        andnq %rcx, %rbx, %r15
        xorq %r9, %r15
        vpsubd %ymm0, %ymm6, %ymm4
        movq %r15, 72(%rsp)
        vpaddd %ymm0, %ymm6, %ymm0
        movq 208(%rsp), %rbx
        xorq %r11, %rbx
        vpmaddwd %ymm10, %ymm11, %ymm10
        rorxq $63, %rbx, %rbx
        vpxor %ymm15, %ymm2, %ymm2
        movq 256(%rsp), %rcx
        xorq %r12, %rcx
        vpmaddwd 32(%rsi), %ymm2, %ymm11
        rorxq $58, %rcx, %rcx
        movq 304(%rsp), %rbp
        vpxor %ymm15, %ymm9, %ymm9
        xorq %r13, %rbp
        vpmaddwd 96(%rsi), %ymm9, %ymm6
        rorxq $39, %rbp, %rbp
        movq 352(%rsp), %r8
        vpxor %ymm15, %ymm8, %ymm8
        xorq %r14, %r8
        vpmaddwd %ymm14, %ymm8, %ymm8
        rorxq $56, %r8, %r8
        movq 360(%rsp), %r9
        vpmaddwd %ymm3, %ymm5, %ymm3
        xorq %r10, %r9
        rorxq $46, %r9, %r9
        vpxor %ymm15, %ymm7, %ymm7
        andnq %rbp, %rcx, %r15
        vpmaddwd %ymm14, %ymm7, %ymm7
        xorq %rbx, %r15
        movq %r15, 80(%rsp)
        vmovdqa 32(%rdi,%rax), %ymm5
        andnq %r8, %rbp, %r15
        vpxor %ymm15, %ymm0, %ymm0
        xorq %rcx, %r15
        movq %r15, 88(%rsp)
        vpxor %ymm15, %ymm4, %ymm4
        andnq %r9, %r8, %r15
        xorq %rbp, %r15
        vpaddd %ymm8, %ymm10, %ymm8
        movq %r15, 96(%rsp)
        vpmaddwd 160(%rsi), %ymm0, %ymm10
        andnq %rbx, %r9, %r15
        xorq %r8, %r15
        vpaddd %ymm7, %ymm3, %ymm3
        movq %r15, 104(%rsp)
        vpxor %ymm15, %ymm11, %ymm11
        andnq %rcx, %rbx, %r15
        xorq %r9, %r15
        vpmaddwd 224(%rsi), %ymm4, %ymm7
        movq %r15, 112(%rsp)
        movq 232(%rsp), %rbx
        vpmaddwd %ymm14, %ymm11, %ymm11
        xorq %r14, %rbx
        vpxor %ymm15, %ymm6, %ymm6
        rorxq $37, %rbx, %rbx
        movq 240(%rsp), %rcx
        vpmaddwd %ymm14, %ymm6, %ymm6
        xorq %r10, %rcx
        vpmaddwd 64(%rsi), %ymm2, %ymm2
        rorxq $28, %rcx, %rcx
        movq 288(%rsp), %rbp
        vpmaddwd 256(%rsi), %ymm4, %ymm4
        xorq %r11, %rbp
        rorxq $54, %rbp, %rbp
        vpmaddwd 192(%rsi), %ymm0, %ymm0
        movq 336(%rsp), %r8
        vpsubd %ymm1, %ymm5, %ymm12
        xorq %r12, %r8
        rorxq $49, %r8, %r8
        vpaddd %ymm1, %ymm5, %ymm1
        movq 384(%rsp), %r9
        vpsubd %ymm8, %ymm1, %ymm5
        xorq %r13, %r9
        rorxq $8, %r9, %r9
        vpaddd %ymm8, %ymm1, %ymm1
        andnq %rbp, %rcx, %r15
        vpsubd %ymm3, %ymm12, %ymm8
        xorq %rbx, %r15
        movq %r15, 120(%rsp)
        vpxor %ymm15, %ymm10, %ymm10
        andnq %r8, %rbp, %r15
        xorq %rcx, %r15
        vpmaddwd %ymm14, %ymm10, %ymm10
        movq %r15, 128(%rsp)
        vpmaddwd 128(%rsi), %ymm9, %ymm9
        andnq %r9, %r8, %r15
        xorq %rbp, %r15
        vpaddd %ymm3, %ymm12, %ymm3
        movq %r15, 136(%rsp)
        vpxor %ymm15, %ymm7, %ymm7
        andnq %rbx, %r9, %r15
        xorq %r8, %r15
        vpmaddwd %ymm14, %ymm7, %ymm7
        movq %r15, 144(%rsp)
        andnq %rcx, %rbx, %r15
        vpaddd %ymm11, %ymm2, %ymm2
        xorq %r9, %r15
        vpaddd %ymm7, %ymm4, %ymm4
        movq %r15, 152(%rsp)
        movq 216(%rsp), %rbx
        vpsubd %ymm2, %ymm1, %ymm7
        xorq %r12, %rbx
        vpaddd %ymm2, %ymm1, %ymm1
        rorxq $2, %rbx, %rbx
        movq 264(%rsp), %rcx
        vmovdqa %ymm7, 160(%rdi,%rax)
        xorq %r13, %rcx
        rorxq $9, %rcx, %rcx
        vmovdqa %ymm1, 32(%rdi,%rax)
        movq 312(%rsp), %rbp
        vpaddd %ymm10, %ymm0, %ymm0
        xorq %r14, %rbp
        rorxq $25, %rbp, %rbp
        vpaddd %ymm0, %ymm3, %ymm10
        movq 320(%rsp), %r8
        vmovdqa %ymm10, 544(%rdi,%rax)
        xorq %r10, %r8
        rorxq $23, %r8, %r8
        vpsubd %ymm0, %ymm3, %ymm0
        movq 368(%rsp), %r9
        xorq %r11, %r9
        vmovdqa %ymm0, 672(%rdi,%rax)
        rorxq $62, %r9, %r9
        vpaddd %ymm6, %ymm9, %ymm6
        andnq %rbp, %rcx, %r15
        xorq %rbx, %r15
        vpsubd %ymm4, %ymm8, %ymm9
        movq %r15, 160(%rsp)
        vpsubd %ymm6, %ymm5, %ymm2
        andnq %r8, %rbp, %r15
        xorq %rcx, %r15
        vpaddd %ymm4, %ymm8, %ymm4
        movq %r15, 168(%rsp)
        andnq %r9, %r8, %r15
        vpaddd %ymm6, %ymm5, %ymm5
        xorq %rbp, %r15
        vmovdqa %ymm4, 800(%rdi,%rax)
        movq %r15, 176(%rsp)
        andnq %rbx, %r9, %r15
        vmovdqa %ymm9, 928(%rdi,%rax)
        xorq %r8, %r15
        vmovdqa %ymm2, 416(%rdi,%rax)
        movq %r15, 184(%rsp)
        andnq %rcx, %rbx, %r15
        vmovdqa %ymm5, 288(%rdi,%rax)
        xorq %r9, %r15
        movq %r15, 192(%rsp)
        addq $64, %rax
        cmpq $128, %rax
        jne Lpq_forward_wide
        movq 424(%rsp), %rbx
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
        movq 432(%rsp), %rbx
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
        movq 440(%rsp), %rbx
        movq %rbx, 416(%rsp)
        addq $448, %rsi
        leaq 128(%rdi), %r10
        leaq 1152(%rdi), %r11
Lpq_forward_tiles:
        vmovdqa 96(%r10), %ymm1
        movq 416(%rsp), %rax
        vpbroadcastd -152(%rsi), %ymm3
        movq 0(%rax), %rbx
        movq %rbx, 400(%rsp)
        vmovdqa -32(%r10), %ymm0
        movq 8(%rax), %rbx
        vpbroadcastd -160(%rsi), %ymm2
        movq %rbx, 408(%rsp)
        addq $16, 416(%rsp)
        vpbroadcastd -156(%rsi), %ymm6
        movq 0(%rsp), %rax
        vpbroadcastd -148(%rsi), %ymm7
        xorq 40(%rsp), %rax
        xorq 80(%rsp), %rax
        vmovdqa -64(%r10), %ymm9
        xorq 120(%rsp), %rax
        vpxor %ymm15, %ymm0, %ymm0
        xorq 160(%rsp), %rax
        movq 8(%rsp), %rbx
        vpxor %ymm15, %ymm1, %ymm1
        xorq 48(%rsp), %rbx
        vpmaddwd %ymm3, %ymm1, %ymm5
        xorq 88(%rsp), %rbx
        xorq 128(%rsp), %rbx
        vpmaddwd %ymm2, %ymm0, %ymm4
        xorq 168(%rsp), %rbx
        movq 16(%rsp), %rcx
        vmovdqa -96(%r10), %ymm8
        xorq 56(%rsp), %rcx
        vpxor %ymm15, %ymm4, %ymm4
        xorq 96(%rsp), %rcx
        xorq 136(%rsp), %rcx
        vmovdqa 32(%r10), %ymm10
        xorq 176(%rsp), %rcx
        vpmaddwd %ymm6, %ymm0, %ymm0
        movq 24(%rsp), %rdi
        xorq 64(%rsp), %rdi
        vpxor %ymm15, %ymm5, %ymm5
        xorq 104(%rsp), %rdi
        vpmaddwd %ymm14, %ymm4, %ymm4
        xorq 144(%rsp), %rdi
        xorq 184(%rsp), %rdi
        vpxor %ymm15, %ymm9, %ymm9
        movq 32(%rsp), %rbp
        vmovdqa 64(%r10), %ymm11
        xorq 72(%rsp), %rbp
        xorq 112(%rsp), %rbp
        vpmaddwd %ymm14, %ymm5, %ymm5
        xorq 152(%rsp), %rbp
        xorq 192(%rsp), %rbp
        vpmaddwd %ymm7, %ymm1, %ymm1
        rorxq $63, %rbx, %r8
        vpmaddwd %ymm2, %ymm9, %ymm2
        xorq %rbp, %r8
        rorxq $63, %rcx, %r9
        vpaddd %ymm4, %ymm0, %ymm0
        xorq %rax, %r9
        vpaddd %ymm5, %ymm1, %ymm1
        rorxq $63, %rdi, %r12
        xorq %rbx, %r12
        vpsubd %ymm0, %ymm8, %ymm4
        rorxq $63, %rbp, %r13
        vpaddd %ymm0, %ymm8, %ymm0
        xorq %rcx, %r13
        rorxq $63, %rax, %r14
        vpxor %ymm15, %ymm2, %ymm2
        xorq %rdi, %r14
        vpxor %ymm15, %ymm0, %ymm0
        movq 0(%rsp), %rax
        xorq %r8, %rax
        vpmaddwd -128(%rsi), %ymm0, %ymm8
        movq 48(%rsp), %rbx
        xorq %r9, %rbx
        vpsubd %ymm1, %ymm10, %ymm5
        rorxq $20, %rbx, %rbx
        vpxor %ymm15, %ymm11, %ymm11
        movq 96(%rsp), %rcx
        xorq %r12, %rcx
        vpaddd %ymm1, %ymm10, %ymm1
        rorxq $21, %rcx, %rcx
        vpmaddwd %ymm6, %ymm9, %ymm6
        movq 144(%rsp), %rdi
        xorq %r13, %rdi
        vpxor %ymm15, %ymm4, %ymm4
        rorxq $43, %rdi, %rdi
        vpmaddwd -64(%rsi), %ymm4, %ymm10
        movq 192(%rsp), %rbp
        xorq %r14, %rbp
        vpmaddwd %ymm14, %ymm2, %ymm2
        rorxq $50, %rbp, %rbp
        vpmaddwd %ymm3, %ymm11, %ymm3
        andnq %rcx, %rbx, %r15
        xorq %rax, %r15
        vpxor %ymm15, %ymm1, %ymm1
        xorq 400(%rsp), %r15
        movq %r15, 200(%rsp)
        vpmaddwd 0(%rsi), %ymm1, %ymm12
        andnq %rdi, %rcx, %r15
        vmovdqa -128(%r10), %ymm9
        xorq %rbx, %r15
        movq %r15, 208(%rsp)
        vpxor %ymm15, %ymm5, %ymm5
        andnq %rbp, %rdi, %r15
        vpaddd %ymm2, %ymm6, %ymm2
        xorq %rcx, %r15
        movq %r15, 216(%rsp)
        vpmaddwd 64(%rsi), %ymm5, %ymm6
        andnq %rax, %rbp, %r15
        vpxor %ymm15, %ymm3, %ymm3
        xorq %rdi, %r15
        movq %r15, 224(%rsp)
        vpmaddwd -96(%rsi), %ymm0, %ymm0
        andnq %rbx, %rax, %r15
        vpmaddwd %ymm7, %ymm11, %ymm7
        xorq %rbp, %r15
        movq %r15, 232(%rsp)
        vmovdqa 0(%r10), %ymm11
        movq 24(%rsp), %rax
        xorq %r13, %rax
        vpmaddwd %ymm14, %ymm3, %ymm3
        rorxq $36, %rax, %rax
        vpmaddwd 32(%rsi), %ymm1, %ymm1
        movq 72(%rsp), %rbx
        xorq %r14, %rbx
        vpxor %ymm15, %ymm8, %ymm8
        rorxq $44, %rbx, %rbx
        vpmaddwd -32(%rsi), %ymm4, %ymm4
        movq 80(%rsp), %rcx
        xorq %r8, %rcx
        vpmaddwd 96(%rsi), %ymm5, %ymm5
        rorxq $61, %rcx, %rcx
        vpxor %ymm15, %ymm10, %ymm10
        movq 128(%rsp), %rdi
        xorq %r9, %rdi
        vpxor %ymm15, %ymm6, %ymm6
        rorxq $19, %rdi, %rdi
        vpxor %ymm15, %ymm12, %ymm12
        movq 176(%rsp), %rbp
        xorq %r12, %rbp
        vpmaddwd %ymm14, %ymm10, %ymm10
        rorxq $3, %rbp, %rbp
        andnq %rcx, %rbx, %r15
        vpaddd %ymm3, %ymm7, %ymm3
        xorq %rax, %r15
        vpmaddwd %ymm14, %ymm6, %ymm6
        movq %r15, 240(%rsp)
        andnq %rdi, %rcx, %r15
        vpmaddwd %ymm14, %ymm12, %ymm12
        xorq %rbx, %r15
        vpmaddwd %ymm14, %ymm8, %ymm8
        movq %r15, 248(%rsp)
        andnq %rbp, %rdi, %r15
        vpsubd %ymm2, %ymm9, %ymm7
        xorq %rcx, %r15
        vpaddd %ymm2, %ymm9, %ymm2
        movq %r15, 256(%rsp)
        andnq %rax, %rbp, %r15
        vpsubd %ymm3, %ymm11, %ymm9
        xorq %rdi, %r15
        vpaddd %ymm3, %ymm11, %ymm3
        movq %r15, 264(%rsp)
        andnq %rbx, %rax, %r15
        vpaddd %ymm12, %ymm1, %ymm1
        xorq %rbp, %r15
        vpaddd %ymm8, %ymm0, %ymm0
        movq %r15, 272(%rsp)
        movq 8(%rsp), %rax
        vpaddd %ymm6, %ymm5, %ymm5
        xorq %r9, %rax
        rorxq $63, %rax, %rax
        vpaddd %ymm10, %ymm4, %ymm4
        movq 56(%rsp), %rbx
        vpsubd %ymm0, %ymm2, %ymm6
        xorq %r12, %rbx
        rorxq $58, %rbx, %rbx
        vpaddd %ymm0, %ymm2, %ymm0
        movq 104(%rsp), %rcx
        vpsubd %ymm4, %ymm7, %ymm2
        xorq %r13, %rcx
        rorxq $39, %rcx, %rcx
        vpaddd %ymm4, %ymm7, %ymm4
        movq 152(%rsp), %rdi
        vpsubd %ymm1, %ymm3, %ymm7
        xorq %r14, %rdi
        rorxq $56, %rdi, %rdi
        vpunpckhdq %ymm6, %ymm0, %ymm8
        movq 160(%rsp), %rbp
        vpaddd %ymm1, %ymm3, %ymm1
        xorq %r8, %rbp
        rorxq $46, %rbp, %rbp
        vpunpckhdq %ymm7, %ymm1, %ymm10
        andnq %rcx, %rbx, %r15
        xorq %rax, %r15
        vpsubd %ymm5, %ymm9, %ymm3
        movq %r15, 280(%rsp)
        vpaddd %ymm5, %ymm9, %ymm5
        andnq %rdi, %rcx, %r15
        xorq %rbx, %r15
        vpunpckhdq %ymm2, %ymm4, %ymm9
        movq %r15, 288(%rsp)
        vpunpckhqdq %ymm9, %ymm8, %ymm12
        andnq %rbp, %rdi, %r15
        xorq %rcx, %r15
        vpunpckhdq %ymm3, %ymm5, %ymm11
        movq %r15, 296(%rsp)
        vpunpckldq %ymm6, %ymm0, %ymm0
        andnq %rax, %rbp, %r15
        xorq %rdi, %r15
        vpunpckhqdq %ymm11, %ymm10, %ymm6
        movq %r15, 304(%rsp)
        vpunpckldq %ymm2, %ymm4, %ymm2
        andnq %rbx, %rax, %r15
        xorq %rbp, %r15
        vperm2i128 $0x31, %ymm6, %ymm12, %ymm4
        movq %r15, 312(%rsp)
        movq 32(%rsp), %rax
        vpunpckldq %ymm7, %ymm1, %ymm1
        xorq %r14, %rax
        vmovdqa 128(%rsi), %ymm7
        rorxq $37, %rax, %rax
        movq 40(%rsp), %rbx
        vpxor %ymm15, %ymm4, %ymm4
        xorq %r8, %rbx
        vpunpckldq %ymm3, %ymm5, %ymm3
        rorxq $28, %rbx, %rbx
        movq 88(%rsp), %rcx
        vpmaddwd %ymm7, %ymm4, %ymm5
        xorq %r9, %rcx
        vpunpcklqdq %ymm9, %ymm8, %ymm8
        rorxq $54, %rcx, %rcx
        movq 136(%rsp), %rdi
        vmovdqa 160(%rsi), %ymm9
        xorq %r12, %rdi
        vpxor %ymm15, %ymm5, %ymm5
        rorxq $49, %rdi, %rdi
        movq 184(%rsp), %rbp
        vpunpcklqdq %ymm11, %ymm10, %ymm10
        xorq %r13, %rbp
        rorxq $8, %rbp, %rbp
        vpunpckhqdq %ymm2, %ymm0, %ymm11
        andnq %rcx, %rbx, %r15
        vpmaddwd %ymm9, %ymm4, %ymm4
        xorq %rax, %r15
        movq %r15, 320(%rsp)
        vpmaddwd %ymm14, %ymm5, %ymm5
        andnq %rdi, %rcx, %r15
        vperm2i128 $0x20, %ymm6, %ymm12, %ymm6
        xorq %rbx, %r15
        movq %r15, 328(%rsp)
        vpunpckhqdq %ymm3, %ymm1, %ymm12
        andnq %rbp, %rdi, %r15
        vpaddd %ymm5, %ymm4, %ymm4
        xorq %rcx, %r15
        movq %r15, 336(%rsp)
        vperm2i128 $0x31, %ymm12, %ymm11, %ymm5
        andnq %rax, %rbp, %r15
        vpunpcklqdq %ymm3, %ymm1, %ymm1
        xorq %rdi, %r15
        movq %r15, 344(%rsp)
        vpxor %ymm15, %ymm5, %ymm5
        andnq %rbx, %rax, %r15
        xorq %rbp, %r15
        vpsubd %ymm4, %ymm6, %ymm3
        movq %r15, 352(%rsp)
        vpaddd %ymm4, %ymm6, %ymm4
        movq 16(%rsp), %rax
        xorq %r12, %rax
        vpmaddwd %ymm7, %ymm5, %ymm6
        rorxq $2, %rax, %rax
        vpunpcklqdq %ymm2, %ymm0, %ymm0
        movq 64(%rsp), %rbx
        xorq %r13, %rbx
        vperm2i128 $0x31, %ymm10, %ymm8, %ymm2
        rorxq $9, %rbx, %rbx
        vpmaddwd %ymm9, %ymm5, %ymm5
        movq 112(%rsp), %rcx
        xorq %r14, %rcx
        vpxor %ymm15, %ymm6, %ymm6
        rorxq $25, %rcx, %rcx
        vpmaddwd %ymm14, %ymm6, %ymm6
        movq 120(%rsp), %rdi
        xorq %r8, %rdi
        vpxor %ymm15, %ymm2, %ymm2
        rorxq $23, %rdi, %rdi
        movq 168(%rsp), %rbp
        vperm2i128 $0x20, %ymm12, %ymm11, %ymm11
        xorq %r9, %rbp
        vpmaddwd %ymm7, %ymm2, %ymm12
        rorxq $62, %rbp, %rbp
        andnq %rcx, %rbx, %r15
        vpaddd %ymm6, %ymm5, %ymm5
        xorq %rax, %r15
        vmovdqa 256(%rsi), %ymm6
        movq %r15, 360(%rsp)
        andnq %rdi, %rcx, %r15
        vperm2i128 $0x20, %ymm1, %ymm0, %ymm13
        xorq %rbx, %r15
        vpxor %ymm15, %ymm4, %ymm4
        movq %r15, 368(%rsp)
        andnq %rbp, %rdi, %r15
        vpxor %ymm15, %ymm12, %ymm12
        xorq %rcx, %r15
        vpmaddwd %ymm9, %ymm2, %ymm2
        movq %r15, 376(%rsp)
        andnq %rax, %rbp, %r15
        vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
        xorq %rdi, %r15
        movq %r15, 384(%rsp)
        vperm2i128 $0x20, %ymm10, %ymm8, %ymm8
        andnq %rbx, %rax, %r15
        vmovdqa 192(%rsi), %ymm10
        xorq %rbp, %r15
        movq %r15, 392(%rsp)
        vpmaddwd %ymm14, %ymm12, %ymm12
        movq 200(%rsp), %rax
        vpxor %ymm15, %ymm0, %ymm0
        xorq 240(%rsp), %rax
        xorq 280(%rsp), %rax
        vpxor %ymm15, %ymm3, %ymm3
        xorq 320(%rsp), %rax
        vpmaddwd %ymm7, %ymm0, %ymm7
        xorq 360(%rsp), %rax
        movq 208(%rsp), %rbx
        vpmaddwd %ymm9, %ymm0, %ymm0
        xorq 248(%rsp), %rbx
        vmovdqa 288(%rsi), %ymm9
        xorq 288(%rsp), %rbx
        xorq 328(%rsp), %rbx
        vpmaddwd %ymm6, %ymm3, %ymm1
        xorq 368(%rsp), %rbx
        vpaddd %ymm12, %ymm2, %ymm2
        movq 216(%rsp), %rcx
        xorq 256(%rsp), %rcx
        vpxor %ymm15, %ymm7, %ymm7
        xorq 296(%rsp), %rcx
        xorq 336(%rsp), %rcx
        vpmaddwd %ymm10, %ymm4, %ymm12
        xorq 376(%rsp), %rcx
        vpxor %ymm15, %ymm1, %ymm1
        movq 224(%rsp), %rdi
        xorq 264(%rsp), %rdi
        vpmaddwd %ymm14, %ymm1, %ymm1
        xorq 304(%rsp), %rdi
        vpmaddwd %ymm14, %ymm7, %ymm7
        xorq 344(%rsp), %rdi
        xorq 384(%rsp), %rdi
        vpxor %ymm15, %ymm12, %ymm12
        movq 232(%rsp), %rbp
        vpmaddwd %ymm14, %ymm12, %ymm12
        xorq 272(%rsp), %rbp
        xorq 312(%rsp), %rbp
        vpmaddwd %ymm9, %ymm3, %ymm3
        xorq 352(%rsp), %rbp
        vpaddd %ymm7, %ymm0, %ymm0
        xorq 392(%rsp), %rbp
        rorxq $63, %rbx, %r8
        vmovdqa 224(%rsi), %ymm7
        xorq %rbp, %r8
        rorxq $63, %rcx, %r9
        vpmaddwd %ymm7, %ymm4, %ymm4
        xorq %rax, %r9
        vpaddd %ymm1, %ymm3, %ymm1
        rorxq $63, %rdi, %r12
        xorq %rbx, %r12
        vpsubd %ymm5, %ymm11, %ymm3
        rorxq $63, %rbp, %r13
        vpaddd %ymm5, %ymm11, %ymm5
        xorq %rcx, %r13
        rorxq $63, %rax, %r14
        vpsubd %ymm2, %ymm8, %ymm11
        xorq %rdi, %r14
        vpaddd %ymm2, %ymm8, %ymm2
        movq 200(%rsp), %rax
        xorq %r8, %rax
        vpxor %ymm15, %ymm2, %ymm2
        movq 248(%rsp), %rbx
        vpaddd %ymm12, %ymm4, %ymm4
        xorq %r9, %rbx
        rorxq $20, %rbx, %rbx
        vpxor %ymm15, %ymm11, %ymm11
        movq 296(%rsp), %rcx
        xorq %r12, %rcx
        vpsubd %ymm4, %ymm5, %ymm8
        rorxq $21, %rcx, %rcx
        vpmaddwd %ymm6, %ymm11, %ymm6
        movq 344(%rsp), %rdi
        xorq %r13, %rdi
        vpmaddwd %ymm10, %ymm2, %ymm10
        rorxq $43, %rdi, %rdi
        vpaddd %ymm4, %ymm5, %ymm4
        movq 392(%rsp), %rbp
        xorq %r14, %rbp
        vpxor %ymm15, %ymm10, %ymm10
        rorxq $50, %rbp, %rbp
        vpsubd %ymm1, %ymm3, %ymm5
        andnq %rcx, %rbx, %r15
        xorq %rax, %r15
        vpxor %ymm15, %ymm6, %ymm6
        xorq 408(%rsp), %r15
        vpmaddwd %ymm7, %ymm2, %ymm2
        movq %r15, 0(%rsp)
        andnq %rdi, %rcx, %r15
        vpmaddwd %ymm9, %ymm11, %ymm9
        xorq %rbx, %r15
        movq %r15, 8(%rsp)
        vpaddd %ymm1, %ymm3, %ymm1
        andnq %rbp, %rdi, %r15
        vpxor %ymm15, %ymm4, %ymm4
        xorq %rcx, %r15
        movq %r15, 16(%rsp)
        vpmaddwd 320(%rsi), %ymm4, %ymm3
        andnq %rax, %rbp, %r15
        vpmaddwd %ymm14, %ymm10, %ymm10
        xorq %rdi, %r15
        movq %r15, 24(%rsp)
        vpmaddwd %ymm14, %ymm6, %ymm6
        andnq %rbx, %rax, %r15
        vpxor %ymm15, %ymm1, %ymm1
        xorq %rbp, %r15
        movq %r15, 32(%rsp)
        vpxor %ymm15, %ymm5, %ymm5
        movq 224(%rsp), %rax
        vpxor %ymm15, %ymm8, %ymm8
        xorq %r13, %rax
        rorxq $36, %rax, %rax
        vpmaddwd 384(%rsi), %ymm8, %ymm12
        movq 272(%rsp), %rbx
        xorq %r14, %rbx
        vpaddd %ymm10, %ymm2, %ymm2
        rorxq $44, %rbx, %rbx
        vpmaddwd 448(%rsi), %ymm1, %ymm10
        movq 280(%rsp), %rcx
        xorq %r8, %rcx
        vpaddd %ymm6, %ymm9, %ymm6
        rorxq $61, %rcx, %rcx
        vpmaddwd 512(%rsi), %ymm5, %ymm9
        movq 328(%rsp), %rdi
        xorq %r9, %rdi
        vpmaddwd 352(%rsi), %ymm4, %ymm4
        rorxq $19, %rdi, %rdi
        vpxor %ymm15, %ymm12, %ymm12
        movq 376(%rsp), %rbp
        xorq %r12, %rbp
        vpxor %ymm15, %ymm3, %ymm3
        rorxq $3, %rbp, %rbp
        vpsubd %ymm0, %ymm13, %ymm11
        andnq %rcx, %rbx, %r15
        xorq %rax, %r15
        vpaddd %ymm0, %ymm13, %ymm0
        movq %r15, 40(%rsp)
        andnq %rdi, %rcx, %r15
        vpmaddwd 416(%rsi), %ymm8, %ymm7
        xorq %rbx, %r15
        vpmaddwd 480(%rsi), %ymm1, %ymm1
        movq %r15, 48(%rsp)
        andnq %rbp, %rdi, %r15
        vpxor %ymm15, %ymm10, %ymm10
        xorq %rcx, %r15
        vpmaddwd 544(%rsi), %ymm5, %ymm5
        movq %r15, 56(%rsp)
        andnq %rax, %rbp, %r15
        vpxor %ymm15, %ymm9, %ymm9
        xorq %rdi, %r15
        vpmaddwd %ymm14, %ymm12, %ymm12
        movq %r15, 64(%rsp)
        andnq %rbx, %rax, %r15
        vpmaddwd %ymm14, %ymm3, %ymm3
        xorq %rbp, %r15
        vpmaddwd %ymm14, %ymm9, %ymm9
        movq %r15, 72(%rsp)
        movq 208(%rsp), %rax
        vpmaddwd %ymm14, %ymm10, %ymm10
        xorq %r9, %rax
        vpsubd %ymm2, %ymm0, %ymm8
        rorxq $63, %rax, %rax
        movq 256(%rsp), %rbx
        vpaddd %ymm2, %ymm0, %ymm0
        xorq %r12, %rbx
        rorxq $58, %rbx, %rbx
        vpsubd %ymm6, %ymm11, %ymm2
        movq 304(%rsp), %rcx
        vpaddd %ymm3, %ymm4, %ymm3
        xorq %r13, %rcx
        rorxq $39, %rcx, %rcx
        vpaddd %ymm6, %ymm11, %ymm6
        movq 352(%rsp), %rdi
        vpaddd %ymm10, %ymm1, %ymm1
        xorq %r14, %rdi
        rorxq $56, %rdi, %rdi
        vpaddd %ymm12, %ymm7, %ymm7
        movq 360(%rsp), %rbp
        vpsubd %ymm3, %ymm0, %ymm4
        xorq %r8, %rbp
        rorxq $46, %rbp, %rbp
        vpaddd %ymm3, %ymm0, %ymm0
        andnq %rcx, %rbx, %r15
        vpsubd %ymm7, %ymm8, %ymm3
        xorq %rax, %r15
        movq %r15, 80(%rsp)
        vpaddd %ymm7, %ymm8, %ymm7
        andnq %rdi, %rcx, %r15
        xorq %rbx, %r15
        vpaddd %ymm9, %ymm5, %ymm5
        movq %r15, 88(%rsp)
        vpsubd %ymm1, %ymm6, %ymm8
        andnq %rbp, %rdi, %r15
        xorq %rcx, %r15
        vpaddd %ymm1, %ymm6, %ymm1
        movq %r15, 96(%rsp)
        vpsubd %ymm5, %ymm2, %ymm6
        andnq %rax, %rbp, %r15
        xorq %rdi, %r15
        vpaddd %ymm5, %ymm2, %ymm2
        movq %r15, 104(%rsp)
        vpunpckldq %ymm4, %ymm0, %ymm5
        andnq %rbx, %rax, %r15
        xorq %rbp, %r15
        vpunpckhdq %ymm4, %ymm0, %ymm0
        movq %r15, 112(%rsp)
        vpunpckldq %ymm3, %ymm7, %ymm4
        movq 232(%rsp), %rax
        xorq %r14, %rax
        vpunpckhdq %ymm3, %ymm7, %ymm3
        rorxq $37, %rax, %rax
        movq 240(%rsp), %rbx
        vpunpckldq %ymm8, %ymm1, %ymm7
        xorq %r8, %rbx
        vpunpckhdq %ymm8, %ymm1, %ymm1
        rorxq $28, %rbx, %rbx
        movq 288(%rsp), %rcx
        vpunpckldq %ymm6, %ymm2, %ymm8
        xorq %r9, %rcx
        vpunpckhdq %ymm6, %ymm2, %ymm2
        rorxq $54, %rcx, %rcx
        movq 336(%rsp), %rdi
        vpunpcklqdq %ymm4, %ymm5, %ymm6
        xorq %r12, %rdi
        vpunpckhqdq %ymm4, %ymm5, %ymm4
        rorxq $49, %rdi, %rdi
        movq 384(%rsp), %rbp
        vpunpcklqdq %ymm3, %ymm0, %ymm5
        xorq %r13, %rbp
        vpunpckhqdq %ymm3, %ymm0, %ymm0
        rorxq $8, %rbp, %rbp
        andnq %rcx, %rbx, %r15
        vpunpcklqdq %ymm8, %ymm7, %ymm3
        xorq %rax, %r15
        movq %r15, 120(%rsp)
        vpunpckhqdq %ymm8, %ymm7, %ymm7
        andnq %rdi, %rcx, %r15
        vpunpcklqdq %ymm2, %ymm1, %ymm8
        xorq %rbx, %r15
        movq %r15, 128(%rsp)
        vpunpckhqdq %ymm2, %ymm1, %ymm1
        andnq %rbp, %rdi, %r15
        vperm2i128 $0x20, %ymm3, %ymm6, %ymm2
        xorq %rcx, %r15
        movq %r15, 136(%rsp)
        vperm2i128 $0x31, %ymm3, %ymm6, %ymm3
        andnq %rax, %rbp, %r15
        vperm2i128 $0x20, %ymm7, %ymm4, %ymm6
        xorq %rdi, %r15
        movq %r15, 144(%rsp)
        vperm2i128 $0x31, %ymm7, %ymm4, %ymm4
        andnq %rbx, %rax, %r15
        vperm2i128 $0x20, %ymm8, %ymm5, %ymm7
        xorq %rbp, %r15
        movq %r15, 152(%rsp)
        vpaddd -128(%rdx), %ymm2, %ymm2
        movq 216(%rsp), %rax
        xorq %r12, %rax
        vpaddd -96(%rdx), %ymm6, %ymm6
        rorxq $2, %rax, %rax
        vpaddd 32(%rdx), %ymm4, %ymm4
        movq 264(%rsp), %rbx
        xorq %r13, %rbx
        vperm2i128 $0x31, %ymm8, %ymm5, %ymm5
        rorxq $9, %rbx, %rbx
        vperm2i128 $0x20, %ymm1, %ymm0, %ymm8
        movq 312(%rsp), %rcx
        xorq %r14, %rcx
        vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
        rorxq $25, %rcx, %rcx
        vpaddd 64(%rdx), %ymm5, %ymm5
        movq 320(%rsp), %rdi
        xorq %r8, %rdi
        vpaddd -64(%rdx), %ymm7, %ymm7
        rorxq $23, %rdi, %rdi
        vpaddd 0(%rdx), %ymm3, %ymm3
        movq 368(%rsp), %rbp
        xorq %r9, %rbp
        vpaddd -32(%rdx), %ymm8, %ymm8
        rorxq $62, %rbp, %rbp
        andnq %rcx, %rbx, %r15
        vpaddd 96(%rdx), %ymm0, %ymm0
        xorq %rax, %r15
        vmovdqa %ymm6, -96(%r10)
        movq %r15, 160(%rsp)
        andnq %rdi, %rcx, %r15
        vmovdqa %ymm2, -128(%r10)
        xorq %rbx, %r15
        vmovdqa %ymm3, 0(%r10)
        movq %r15, 168(%rsp)
        andnq %rbp, %rdi, %r15
        vmovdqa %ymm7, -64(%r10)
        xorq %rcx, %r15
        vmovdqa %ymm8, -32(%r10)
        movq %r15, 176(%rsp)
        andnq %rax, %rbp, %r15
        vmovdqa %ymm4, 32(%r10)
        xorq %rdi, %r15
        vmovdqa %ymm5, 64(%r10)
        movq %r15, 184(%rsp)
        andnq %rbx, %rax, %r15
        vmovdqa %ymm0, 96(%r10)
        xorq %rbp, %r15
        movq %r15, 192(%rsp)
        addq $736, %rsi
        addq $256, %rdx
        addq $256, %r10
        cmpq %r11, %r10
        jne Lpq_forward_tiles
        vzeroupper
        movq 432(%rsp), %rbx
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
        addq $448, %rsp
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        popq %rbp
        popq %rbx
        retq
        .cfi_endproc
MLD_ASM_FN_SIZE(pq_forward_k)
#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
