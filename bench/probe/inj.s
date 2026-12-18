.text
.globl inj0
inj0:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 600(%rsp)
movq %r8, %r14
leaq 200(%r14), %r15
1:
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
vpsrlq $63, %ymm3, %ymm12
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
decq 600(%rsp)
jne 1b
movq saved_rsp(%rip), %rsp
pop %r15
pop %r14
pop %r13
pop %r12
pop %rbp
pop %rbx
vzeroupper
ret
.globl inj53
inj53:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 600(%rsp)
movq %r8, %r14
leaq 200(%r14), %r15
1:
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
vpmaddwd 512(%rdx), %ymm3, %ymm12
vpsrlq $63, %ymm3, %ymm12
vpaddd 544(%rdx), %ymm3, %ymm2
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
vpxor -128(%rsp), %ymm8, %ymm4
vpaddd 544(%rdx), %ymm6, %ymm1
vpor %ymm3, %ymm12, %ymm3
vpxor 576(%rdx), %ymm15, %ymm12
vpsrlq $6, %ymm6, %ymm12
vpxor 576(%rdx), %ymm1, %ymm1
vpsllq $58, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
vpxor 576(%rdx), %ymm12, %ymm4
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
vpaddd 544(%rdx), %ymm5, %ymm4
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
vpandn %ymm4, %ymm6, %ymm1
vpxor 576(%rdx), %ymm2, %ymm14
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
vpsubd 608(%rdx), %ymm5, %ymm1
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpxor 576(%rdx), %ymm11, %ymm3
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
vpmaddwd 512(%rdx), %ymm15, %ymm3
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa 672(%rdx), %ymm3
vmovdqa %ymm1, 416(%rdi)
vpxor 576(%rdx), %ymm5, %ymm1
vpandn %ymm15, %ymm6, %ymm1
vpmaddwd 512(%rdx), %ymm0, %ymm15
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpxor 576(%rdx), %ymm12, %ymm3
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
vpxor 576(%rdx), %ymm11, %ymm3
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpxor 576(%rdx), %ymm0, %ymm3
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
vpsubd 608(%rdx), %ymm4, %ymm6
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
vpmaddwd 512(%rdx), %ymm13, %ymm8
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
vpsubd 608(%rdx), %ymm11, %ymm7
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
vpxor 576(%rdx), %ymm13, %ymm7
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
vpaddd 544(%rdx), %ymm13, %ymm8
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
vpaddq %ymm2, %ymm2, %ymm10
vpxor 576(%rdx), %ymm10, %ymm11
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vmovdqa 672(%rdx), %ymm3
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
vpor %ymm1, %ymm2, %ymm1
vpmaddwd 512(%rdx), %ymm5, %ymm2
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
vpsrlq $7, %ymm1, %ymm4
vmovdqa %ymm1, 704(%rdx)
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
vpmaddwd 512(%rdx), %ymm2, %ymm12
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
vpaddd 544(%rdx), %ymm0, %ymm4
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
vpmaddwd 512(%rdx), %ymm8, %ymm2
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
vpaddd 544(%rdx), %ymm11, %ymm14
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
vpmaddwd 512(%rdx), %ymm5, %ymm14
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
vmovdqa 672(%rdx), %ymm14
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
vpxor 576(%rdx), %ymm9, %ymm15
vpsrlq $36, %ymm3, %ymm12
vpxor 576(%rdx), %ymm15, %ymm15
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
vpaddd 544(%rdx), %ymm0, %ymm15
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpxor 576(%rdx), %ymm10, %ymm15
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpmaddwd 512(%rdx), %ymm8, %ymm1
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
vpunpckhdq 640(%rdx), %ymm6, %ymm5
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
vpaddd 544(%rdx), %ymm0, %ymm11
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpmaddwd 512(%rdx), %ymm12, %ymm10
vpor %ymm9, %ymm8, %ymm10
vpxor 576(%rdx), %ymm5, %ymm8
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
vmovdqa 672(%rdx), %ymm9
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsubd 608(%rdx), %ymm7, %ymm0
vpsrlq $53, %ymm15, %ymm0
vmovdqa %ymm12, 704(%rdx)
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
vpmaddwd 512(%rdx), %ymm13, %ymm6
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpmaddwd 512(%rdx), %ymm4, %ymm6
vpxor %ymm7, %ymm8, %ymm8
vpmaddwd 512(%rdx), %ymm9, %ymm6
vpandn %ymm11, %ymm0, %ymm7
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
vpaddd 544(%rdx), %ymm9, %ymm3
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpsubd 608(%rdx), %ymm13, %ymm6
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
vpxor %ymm0, %ymm11, %ymm11
vpmaddwd 512(%rdx), %ymm4, %ymm0
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpsubd 608(%rdx), %ymm6, %ymm0
vpaddq %ymm1, %ymm1, %ymm0
vpxor %ymm2, %ymm9, %ymm9
vmovdqa 672(%rdx), %ymm2
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
vpxor 576(%rdx), %ymm1, %ymm3
decq 600(%rsp)
jne 1b
movq saved_rsp(%rip), %rsp
pop %r15
pop %r14
pop %r13
pop %r12
pop %rbp
pop %rbx
vzeroupper
ret
.globl inj106
inj106:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 600(%rsp)
movq %r8, %r14
leaq 200(%r14), %r15
1:
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
vmovdqa 672(%rdx), %ymm2
vpsrlq $63, %ymm3, %ymm12
vpxor 576(%rdx), %ymm5, %ymm1
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
vpxor -128(%rsp), %ymm8, %ymm4
vpmaddwd 512(%rdx), %ymm0, %ymm1
vpor %ymm3, %ymm12, %ymm3
vpxor 576(%rdx), %ymm12, %ymm1
vpsrlq $6, %ymm6, %ymm12
vpxor 576(%rdx), %ymm11, %ymm1
vpsllq $58, %ymm6, %ymm6
vpxor 576(%rdx), %ymm0, %ymm1
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
vpxor 576(%rdx), %ymm6, %ymm1
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
vpaddd 544(%rdx), %ymm15, %ymm4
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
vpxor 576(%rdx), %ymm13, %ymm14
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
vpaddd 544(%rdx), %ymm13, %ymm3
vpor %ymm4, %ymm6, %ymm6
vpxor 576(%rdx), %ymm10, %ymm14
vpsrlq $39, %ymm1, %ymm4
vmovdqa 672(%rdx), %ymm14
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
vpmaddwd 512(%rdx), %ymm5, %ymm1
vpxor 0(%rsp), %ymm11, %ymm7
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm1, 704(%rdx)
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
vpmaddwd 512(%rdx), %ymm2, %ymm3
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
vpaddd 544(%rdx), %ymm0, %ymm6
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
vpmaddwd 512(%rdx), %ymm8, %ymm5
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
vpaddd 544(%rdx), %ymm11, %ymm1
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpmaddwd 512(%rdx), %ymm5, %ymm3
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
vmovdqa 672(%rdx), %ymm3
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vpxor 576(%rdx), %ymm9, %ymm3
vmovdqa %ymm1, 416(%rdi)
vpxor 576(%rdx), %ymm15, %ymm3
vpandn %ymm15, %ymm6, %ymm1
vpaddd 544(%rdx), %ymm0, %ymm15
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
vpxor 576(%rdx), %ymm10, %ymm15
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpmaddwd 512(%rdx), %ymm8, %ymm3
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
vpunpckhdq 640(%rdx), %ymm6, %ymm3
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
vpaddd 544(%rdx), %ymm0, %ymm3
vpsllq $45, %ymm15, %ymm15
vpmaddwd 512(%rdx), %ymm12, %ymm3
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 576(%rdx), %ymm5, %ymm4
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
vmovdqa 672(%rdx), %ymm15
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpsubd 608(%rdx), %ymm7, %ymm3
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
vmovdqa %ymm12, 704(%rdx)
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
vmovdqa 672(%rdx), %ymm6
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpaddd 544(%rdx), %ymm1, %ymm6
vpsrlq $22, %ymm10, %ymm11
vpmaddwd 512(%rdx), %ymm6, %ymm6
vpsllq $42, %ymm10, %ymm10
vpmaddwd 512(%rdx), %ymm2, %ymm6
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
vpmaddwd 512(%rdx), %ymm9, %ymm8
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
vpmaddwd 512(%rdx), %ymm8, %ymm10
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
vpunpckhdq 640(%rdx), %ymm1, %ymm13
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpmaddwd 512(%rdx), %ymm14, %ymm9
vpxor %ymm7, %ymm13, %ymm9
vpmaddwd 512(%rdx), %ymm12, %ymm7
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
vpmaddwd 512(%rdx), %ymm3, %ymm7
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
vpxor 576(%rdx), %ymm6, %ymm8
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
vpaddq %ymm2, %ymm2, %ymm10
vpaddd 544(%rdx), %ymm12, %ymm11
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
vpaddd 544(%rdx), %ymm0, %ymm3
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
vpmaddwd 512(%rdx), %ymm9, %ymm3
vpsrlq $63, %ymm0, %ymm3
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
vpaddd 544(%rdx), %ymm6, %ymm3
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor 576(%rdx), %ymm10, %ymm3
vpxor %ymm0, %ymm2, %ymm0
vmovdqa %ymm8, 704(%rdx)
vpsrlq $63, %ymm1, %ymm2
vpsubd 608(%rdx), %ymm12, %ymm3
vpaddq %ymm1, %ymm1, %ymm1
vpsubd 608(%rdx), %ymm15, %ymm3
vpor %ymm1, %ymm2, %ymm1
vpmaddwd 512(%rdx), %ymm2, %ymm2
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpmaddwd 512(%rdx), %ymm4, %ymm12
vpxor %ymm4, %ymm10, %ymm6
vpsrlq $7, %ymm1, %ymm4
vpaddd 544(%rdx), %ymm6, %ymm12
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
vpaddd 544(%rdx), %ymm8, %ymm4
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
vpmaddwd 512(%rdx), %ymm10, %ymm12
vpor %ymm4, %ymm3, %ymm3
vpunpckhdq 640(%rdx), %ymm7, %ymm4
vpsrlq $28, %ymm2, %ymm4
vpsubd 608(%rdx), %ymm4, %ymm12
vpsllq $36, %ymm2, %ymm2
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
vpxor %ymm2, %ymm12, %ymm2
vpmaddwd 512(%rdx), %ymm10, %ymm12
vpxor 0(%rsi), %ymm2, %ymm12
vpxor 576(%rdx), %ymm2, %ymm2
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
vpaddd 544(%rdx), %ymm4, %ymm14
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpmaddwd 512(%rdx), %ymm12, %ymm14
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
vpaddd 544(%rdx), %ymm2, %ymm14
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
vpsubd 608(%rdx), %ymm9, %ymm4
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
vpaddd 544(%rdx), %ymm14, %ymm14
vmovdqa %ymm4, -96(%rsp)
vpaddd 544(%rdx), %ymm1, %ymm14
vpxor %ymm4, %ymm2, %ymm4
vpmaddwd 512(%rdx), %ymm0, %ymm14
vpsrlq $31, %ymm6, %ymm2
vpmaddwd 512(%rdx), %ymm3, %ymm14
vpsllq $33, %ymm6, %ymm6
vpunpckhdq 640(%rdx), %ymm7, %ymm14
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
vpmaddwd 512(%rdx), %ymm5, %ymm14
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
vmovdqa %ymm5, 704(%rdx)
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
vpmaddwd 512(%rdx), %ymm5, %ymm15
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
vpsubd 608(%rdx), %ymm12, %ymm15
vpsrlq $36, %ymm3, %ymm12
vpxor 576(%rdx), %ymm8, %ymm15
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
vpmaddwd 512(%rdx), %ymm3, %ymm5
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpmaddwd 512(%rdx), %ymm1, %ymm1
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
vpunpckhdq 640(%rdx), %ymm9, %ymm15
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpxor 576(%rdx), %ymm14, %ymm15
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpmaddwd 512(%rdx), %ymm12, %ymm2
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpunpckhdq 640(%rdx), %ymm10, %ymm1
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
vpaddd 544(%rdx), %ymm3, %ymm3
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
vmovdqa 672(%rdx), %ymm1
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
vpmaddwd 512(%rdx), %ymm8, %ymm14
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpmaddwd 512(%rdx), %ymm9, %ymm14
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
vpmaddwd 512(%rdx), %ymm11, %ymm11
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpxor 576(%rdx), %ymm2, %ymm10
vpor %ymm9, %ymm8, %ymm10
vpaddd 544(%rdx), %ymm10, %ymm8
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
vpmaddwd 512(%rdx), %ymm9, %ymm9
vpor %ymm0, %ymm8, %ymm9
vpaddd 544(%rdx), %ymm5, %ymm8
vpsllq $11, %ymm15, %ymm8
vpaddd 544(%rdx), %ymm7, %ymm0
vpsrlq $53, %ymm15, %ymm0
vpaddd 544(%rdx), %ymm2, %ymm15
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
vpaddd 544(%rdx), %ymm0, %ymm0
vpsllq $13, %ymm11, %ymm0
vpaddd 544(%rdx), %ymm2, %ymm11
vpxor %ymm7, %ymm5, %ymm5
vpmaddwd 512(%rdx), %ymm2, %ymm11
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
vpaddd 544(%rdx), %ymm9, %ymm13
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpmaddwd 512(%rdx), %ymm15, %ymm6
vpxor %ymm7, %ymm8, %ymm8
vpmaddwd 512(%rdx), %ymm10, %ymm6
vpandn %ymm11, %ymm0, %ymm7
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
vpmaddwd 512(%rdx), %ymm5, %ymm3
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpaddd 544(%rdx), %ymm10, %ymm6
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
vpmaddwd 512(%rdx), %ymm9, %ymm11
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
vpxor %ymm0, %ymm11, %ymm11
vpsubd 608(%rdx), %ymm4, %ymm0
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vmovdqa 672(%rdx), %ymm0
vpaddq %ymm1, %ymm1, %ymm0
vpxor %ymm2, %ymm9, %ymm9
vpaddd 544(%rdx), %ymm5, %ymm2
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
vpmaddwd 512(%rdx), %ymm5, %ymm2
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
vpmaddwd 512(%rdx), %ymm8, %ymm8
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
vpxor 576(%rdx), %ymm14, %ymm3
decq 600(%rsp)
jne 1b
movq saved_rsp(%rip), %rsp
pop %r15
pop %r14
pop %r13
pop %r12
pop %rbp
pop %rbx
vzeroupper
ret
.globl mix106
mix106:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 600(%rsp)
movq %r8, %r14
leaq 200(%r14), %r15
1:
vmovdqa 672(%rdx), %ymm2
vpxor 576(%rdx), %ymm5, %ymm1
vpmaddwd 512(%rdx), %ymm0, %ymm1
vpxor 576(%rdx), %ymm12, %ymm1
vpxor 576(%rdx), %ymm11, %ymm1
vpxor 576(%rdx), %ymm0, %ymm1
vpxor 576(%rdx), %ymm6, %ymm1
vpaddd 544(%rdx), %ymm15, %ymm4
vpxor 576(%rdx), %ymm13, %ymm14
vpaddd 544(%rdx), %ymm13, %ymm3
vpxor 576(%rdx), %ymm10, %ymm14
vmovdqa 672(%rdx), %ymm14
vpmaddwd 512(%rdx), %ymm5, %ymm1
vmovdqa %ymm1, 704(%rdx)
vpmaddwd 512(%rdx), %ymm2, %ymm3
vpaddd 544(%rdx), %ymm0, %ymm6
vpmaddwd 512(%rdx), %ymm8, %ymm5
vpaddd 544(%rdx), %ymm11, %ymm1
vpmaddwd 512(%rdx), %ymm5, %ymm3
vmovdqa 672(%rdx), %ymm3
vpxor 576(%rdx), %ymm9, %ymm3
vpxor 576(%rdx), %ymm15, %ymm3
vpaddd 544(%rdx), %ymm0, %ymm15
vpxor 576(%rdx), %ymm10, %ymm15
vpmaddwd 512(%rdx), %ymm8, %ymm3
vpunpckhdq 640(%rdx), %ymm6, %ymm3
vpaddd 544(%rdx), %ymm0, %ymm3
vpmaddwd 512(%rdx), %ymm12, %ymm3
vpxor 576(%rdx), %ymm5, %ymm4
vmovdqa 672(%rdx), %ymm15
vpsubd 608(%rdx), %ymm7, %ymm3
vmovdqa %ymm12, 704(%rdx)
vmovdqa 672(%rdx), %ymm6
vpaddd 544(%rdx), %ymm1, %ymm6
vpmaddwd 512(%rdx), %ymm6, %ymm6
vpmaddwd 512(%rdx), %ymm2, %ymm6
vpmaddwd 512(%rdx), %ymm9, %ymm8
vpmaddwd 512(%rdx), %ymm8, %ymm10
vpunpckhdq 640(%rdx), %ymm1, %ymm13
vpmaddwd 512(%rdx), %ymm14, %ymm9
vpmaddwd 512(%rdx), %ymm12, %ymm7
vpmaddwd 512(%rdx), %ymm3, %ymm7
vpxor 576(%rdx), %ymm6, %ymm8
vpaddd 544(%rdx), %ymm12, %ymm11
vpaddd 544(%rdx), %ymm0, %ymm3
vpmaddwd 512(%rdx), %ymm9, %ymm3
vpaddd 544(%rdx), %ymm6, %ymm3
vpxor 576(%rdx), %ymm10, %ymm3
vmovdqa %ymm8, 704(%rdx)
vpsubd 608(%rdx), %ymm12, %ymm3
vpsubd 608(%rdx), %ymm15, %ymm3
vpmaddwd 512(%rdx), %ymm2, %ymm2
vpmaddwd 512(%rdx), %ymm4, %ymm12
vpaddd 544(%rdx), %ymm6, %ymm12
vpaddd 544(%rdx), %ymm8, %ymm4
vpmaddwd 512(%rdx), %ymm10, %ymm12
vpunpckhdq 640(%rdx), %ymm7, %ymm4
vpsubd 608(%rdx), %ymm4, %ymm12
vpmaddwd 512(%rdx), %ymm10, %ymm12
vpxor 576(%rdx), %ymm2, %ymm2
vpaddd 544(%rdx), %ymm4, %ymm14
vpmaddwd 512(%rdx), %ymm12, %ymm14
vpaddd 544(%rdx), %ymm2, %ymm14
vpsubd 608(%rdx), %ymm9, %ymm4
vpaddd 544(%rdx), %ymm14, %ymm14
vpaddd 544(%rdx), %ymm1, %ymm14
vpmaddwd 512(%rdx), %ymm0, %ymm14
vpmaddwd 512(%rdx), %ymm3, %ymm14
vpunpckhdq 640(%rdx), %ymm7, %ymm14
vpmaddwd 512(%rdx), %ymm5, %ymm14
vmovdqa %ymm5, 704(%rdx)
vpmaddwd 512(%rdx), %ymm5, %ymm15
vpsubd 608(%rdx), %ymm12, %ymm15
vpxor 576(%rdx), %ymm8, %ymm15
vpmaddwd 512(%rdx), %ymm3, %ymm5
vpmaddwd 512(%rdx), %ymm1, %ymm1
vpunpckhdq 640(%rdx), %ymm9, %ymm15
vpxor 576(%rdx), %ymm14, %ymm15
vpmaddwd 512(%rdx), %ymm12, %ymm2
vpunpckhdq 640(%rdx), %ymm10, %ymm1
vpaddd 544(%rdx), %ymm3, %ymm3
vmovdqa 672(%rdx), %ymm1
vpmaddwd 512(%rdx), %ymm8, %ymm14
vpmaddwd 512(%rdx), %ymm9, %ymm14
vpmaddwd 512(%rdx), %ymm11, %ymm11
vpxor 576(%rdx), %ymm2, %ymm10
vpaddd 544(%rdx), %ymm10, %ymm8
vpmaddwd 512(%rdx), %ymm9, %ymm9
vpaddd 544(%rdx), %ymm5, %ymm8
vpaddd 544(%rdx), %ymm7, %ymm0
vpaddd 544(%rdx), %ymm2, %ymm15
vpaddd 544(%rdx), %ymm0, %ymm0
vpaddd 544(%rdx), %ymm2, %ymm11
vpmaddwd 512(%rdx), %ymm2, %ymm11
vpaddd 544(%rdx), %ymm9, %ymm13
vpmaddwd 512(%rdx), %ymm15, %ymm6
vpmaddwd 512(%rdx), %ymm10, %ymm6
vpmaddwd 512(%rdx), %ymm5, %ymm3
vpaddd 544(%rdx), %ymm10, %ymm6
vpmaddwd 512(%rdx), %ymm9, %ymm11
vpsubd 608(%rdx), %ymm4, %ymm0
vmovdqa 672(%rdx), %ymm0
vpaddd 544(%rdx), %ymm5, %ymm2
vpmaddwd 512(%rdx), %ymm5, %ymm2
vpmaddwd 512(%rdx), %ymm8, %ymm8
vpxor 576(%rdx), %ymm14, %ymm3
decq 600(%rsp)
jne 1b
movq saved_rsp(%rip), %rsp
pop %r15
pop %r14
pop %r13
pop %r12
pop %rbp
pop %rbx
vzeroupper
ret
.data
.align 64
mb_pq_shift_masks: .zero 512
.bss
.align 8
saved_rsp: .quad 0
.section .note.GNU-stack,"",@progbits
