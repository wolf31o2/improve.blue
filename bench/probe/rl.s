.text
.globl r0
r0:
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
.globl r125
r125:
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
movq -88(%r14), %rbx
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
xorq %r10, %rbx
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
rorxq $63, %rbx, %rbx
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
movq -40(%r14), %rbp
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
xorq %rcx, %rbp
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
rorxq $58, %rbp, %rbp
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
movq 8(%r14), %r12
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
xorq %rdx, %r12
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
rorxq $39, %r12, %r12
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
movq 56(%r14), %r13
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
xorq %r9, %r13
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
rorxq $56, %r13, %r13
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
movq 64(%r14), %r8
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
xorq %r11, %r8
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
rorxq $46, %r8, %r8
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
andnq %r12, %rbp, %rax
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
xorq %rbx, %rax
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
movq %rax, -16(%r15)
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
andnq %r13, %r12, %rax
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
xorq %rbp, %rax
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
movq %rax, -8(%r15)
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
andnq %r8, %r13, %rax
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq %r12, %rax
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
movq %rax, 0(%r15)
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
andnq %rbx, %r8, %rax
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
xorq %r13, %rax
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
movq %rax, 8(%r15)
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
andnq %rbp, %rbx, %rax
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
xorq %r8, %rax
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
movq %rax, 16(%r15)
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
movq -64(%r14), %rbx
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
xorq %r9, %rbx
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
rorxq $37, %rbx, %rbx
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
movq -56(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
xorq %r11, %rbp
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
rorxq $28, %rbp, %rbp
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
movq -8(%r14), %r12
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
xorq %r10, %r12
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
vpor %ymm0, %ymm8, %ymm15
rorxq $54, %r12, %r12
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
movq 40(%r14), %r13
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
xorq %rcx, %r13
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
rorxq $49, %r13, %r13
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
movq 88(%r14), %r8
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
xorq %rdx, %r8
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
vpsrlq $63, %ymm3, %ymm12
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
rorxq $8, %r8, %r8
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
andnq %r12, %rbp, %rax
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
xorq %rbx, %rax
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
movq %rax, 24(%r15)
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
andnq %r13, %r12, %rax
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
xorq %rbp, %rax
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
movq %rax, 32(%r15)
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
andnq %r8, %r13, %rax
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
xorq %r12, %rax
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
movq %rax, 40(%r15)
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
andnq %rbx, %r8, %rax
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
xorq %r13, %rax
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
vpsllq $45, %ymm15, %ymm15
movq %rax, 48(%r15)
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
andnq %rbp, %rbx, %rax
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
xorq %r8, %rax
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
movq %rax, 56(%r15)
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
xorq -80(%r14), %rcx
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
rorxq $2, %rcx, %rcx
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
xorq -32(%r14), %rdx
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
rorxq $9, %rdx, %rdx
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
xorq 16(%r14), %r9
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
rorxq $25, %r9, %r9
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
xorq 24(%r14), %r11
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
rorxq $23, %r11, %rax
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
xorq 72(%r14), %r10
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
rorxq $62, %r10, %r10
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
andnq %r9, %rdx, %rbx
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
xorq %rcx, %rbx
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
movq %rbx, 64(%r15)
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
andnq %rax, %r9, %rbp
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
xorq %rdx, %rbp
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
movq %rbp, 72(%r15)
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
andnq %r10, %rax, %r12
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
xorq %r9, %r12
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
movq %r12, 80(%r15)
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
andnq %rcx, %r10, %r13
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
xorq %rax, %r13
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
movq %r13, 88(%r15)
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
andnq %rdx, %rcx, %r8
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
xorq %r10, %r8
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
movq %r8, 96(%r15)
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
movq %r14, %rax
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
movq %r15, %r14
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
movq %rax, %r15
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
xorq -96(%r14), %rbx
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
vpsrlq $63, %ymm3, %ymm12
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
xorq -56(%r14), %rbx
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
xorq -16(%r14), %rbx
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
xorq 24(%r14), %rbx
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
xorq -88(%r14), %rbp
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
xorq -48(%r14), %rbp
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
xorq -8(%r14), %rbp
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
xorq 32(%r14), %rbp
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
xorq -80(%r14), %r12
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
xorq -40(%r14), %r12
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
xorq 0(%r14), %r12
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
xorq 40(%r14), %r12
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
xorq -72(%r14), %r13
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
xorq -32(%r14), %r13
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
xorq 8(%r14), %r13
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
xorq 48(%r14), %r13
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq -64(%r14), %r8
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
xorq -24(%r14), %r8
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
xorq 16(%r14), %r8
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
xorq 56(%r14), %r8
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
rorxq $63, %rbp, %r11
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
xorq %r8, %r11
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
rorxq $63, %r12, %r10
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq %rbx, %r10
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
rorxq $63, %r13, %rcx
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
xorq %rbp, %rcx
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
rorxq $63, %r8, %rdx
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
xorq %r12, %rdx
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
rorxq $63, %rbx, %r9
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
xorq %r13, %r9
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
movq -96(%r14), %rbx
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
xorq %r11, %rbx
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
movq -48(%r14), %rbp
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
xorq %r10, %rbp
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
rorxq $20, %rbp, %rbp
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq 0(%r14), %r12
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
xorq %rcx, %r12
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
rorxq $21, %r12, %r12
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
movq 48(%r14), %r13
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
vpor %ymm0, %ymm8, %ymm15
xorq %rdx, %r13
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
rorxq $43, %r13, %r13
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
movq 96(%r14), %r8
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
xorq %r9, %r8
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
rorxq $50, %r8, %r8
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
andnq %r13, %r12, %rax
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
vpsrlq $63, %ymm3, %ymm12
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
xorq %rbp, %rax
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
movq %rax, -88(%r15)
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
andnq %r8, %r13, %rax
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
xorq %r12, %rax
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
movq %rax, -80(%r15)
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
andnq %rbx, %r8, %rax
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
xorq %r13, %rax
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
movq %rax, -72(%r15)
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
andnq %rbp, %rbx, %rax
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
xorq %r8, %rax
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
movq %rax, -64(%r15)
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
andnq %r12, %rbp, %rax
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
vpsllq $45, %ymm15, %ymm15
xorq %rbx, %rax
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
xorq 64(%rsi), %rax
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
movq %rax, -96(%r15)
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
movq -72(%r14), %rbx
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
xorq %rdx, %rbx
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
rorxq $36, %rbx, %rbx
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
movq -24(%r14), %rbp
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
xorq %r9, %rbp
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
rorxq $44, %rbp, %rbp
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
movq -16(%r14), %r12
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
xorq %r11, %r12
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
rorxq $61, %r12, %r12
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
movq 32(%r14), %r13
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq %r10, %r13
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
rorxq $19, %r13, %r13
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
movq 80(%r14), %r8
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
xorq %rcx, %r8
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
rorxq $3, %r8, %r8
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
andnq %r12, %rbp, %rax
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
xorq %rbx, %rax
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
movq %rax, -56(%r15)
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
andnq %r13, %r12, %rax
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
xorq %rbp, %rax
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
movq %rax, -48(%r15)
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
andnq %r8, %r13, %rax
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
xorq %r12, %rax
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
movq %rax, -40(%r15)
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
andnq %rbx, %r8, %rax
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq %r13, %rax
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
movq %rax, -32(%r15)
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
andnq %rbp, %rbx, %rax
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
xorq %r8, %rax
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
movq %rax, -24(%r15)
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
.globl r25
r25:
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
movq -88(%r14), %rbx
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
xorq %r10, %rbx
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
rorxq $63, %rbx, %rbx
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
movq -40(%r14), %rbp
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
xorq %rcx, %rbp
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
rorxq $58, %rbp, %rbp
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
movq 8(%r14), %r12
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
xorq %rdx, %r12
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
rorxq $39, %r12, %r12
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
movq 56(%r14), %r13
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
xorq %r9, %r13
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
rorxq $56, %r13, %r13
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
movq 64(%r14), %r8
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
xorq %r11, %r8
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
rorxq $46, %r8, %r8
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
andnq %r12, %rbp, %rax
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
xorq %rbx, %rax
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
movq %rax, -16(%r15)
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
andnq %r13, %r12, %rax
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
xorq %rbp, %rax
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
movq %rax, -8(%r15)
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
andnq %r8, %r13, %rax
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
xorq %r12, %rax
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
movq %rax, 0(%r15)
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
vpsllq $45, %ymm15, %ymm15
andnq %rbx, %r8, %rax
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
xorq %r13, %rax
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
movq %rax, 8(%r15)
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
andnq %rbp, %rbx, %rax
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
xorq %r8, %rax
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
movq %rax, 16(%r15)
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
movq -64(%r14), %rbx
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq %r9, %rbx
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
rorxq $37, %rbx, %rbx
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
movq -56(%r14), %rbp
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
xorq %r11, %rbp
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
rorxq $28, %rbp, %rbp
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
movq -8(%r14), %r12
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
xorq %r10, %r12
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
rorxq $54, %r12, %r12
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
movq 40(%r14), %r13
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
xorq %rcx, %r13
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
rorxq $49, %r13, %r13
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
movq 88(%r14), %r8
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
xorq %rdx, %r8
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
rorxq $8, %r8, %r8
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
andnq %r12, %rbp, %rax
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
xorq %rbx, %rax
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
movq %rax, 24(%r15)
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
andnq %r13, %r12, %rax
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
xorq %rbp, %rax
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
movq %rax, 32(%r15)
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
andnq %r8, %r13, %rax
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
xorq %r12, %rax
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
movq %rax, 40(%r15)
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
andnq %rbx, %r8, %rax
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
xorq %r13, %rax
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
movq %rax, 48(%r15)
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
andnq %rbp, %rbx, %rax
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
xorq %r8, %rax
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
movq %rax, 56(%r15)
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
xorq -80(%r14), %rcx
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
rorxq $2, %rcx, %rcx
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
xorq -32(%r14), %rdx
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
rorxq $9, %rdx, %rdx
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
xorq 16(%r14), %r9
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
rorxq $25, %r9, %r9
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
xorq 24(%r14), %r11
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
rorxq $23, %r11, %rax
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
xorq 72(%r14), %r10
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
rorxq $62, %r10, %r10
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
andnq %r9, %rdx, %rbx
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
xorq %rcx, %rbx
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
movq %rbx, 64(%r15)
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
andnq %rax, %r9, %rbp
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
xorq %rdx, %rbp
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
movq %rbp, 72(%r15)
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
andnq %r10, %rax, %r12
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
vpor %ymm0, %ymm8, %ymm15
xorq %r9, %r12
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
movq %r12, 80(%r15)
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
andnq %rcx, %r10, %r13
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq %rax, %r13
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
movq %r13, 88(%r15)
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
andnq %rdx, %rcx, %r8
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
xorq %r10, %r8
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
movq %r8, 96(%r15)
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
movq %r14, %rax
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
movq %r15, %r14
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
movq %rax, %r15
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
xorq -96(%r14), %rbx
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
vpsrlq $63, %ymm3, %ymm12
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
xorq -56(%r14), %rbx
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
xorq -16(%r14), %rbx
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
xorq 24(%r14), %rbx
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
xorq -88(%r14), %rbp
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
xorq -48(%r14), %rbp
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
xorq -8(%r14), %rbp
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
xorq 32(%r14), %rbp
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
xorq -80(%r14), %r12
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
xorq -40(%r14), %r12
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
xorq 0(%r14), %r12
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
xorq 40(%r14), %r12
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
xorq -72(%r14), %r13
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
xorq -32(%r14), %r13
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
xorq 8(%r14), %r13
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
xorq 48(%r14), %r13
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
xorq -64(%r14), %r8
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
xorq -24(%r14), %r8
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
xorq 16(%r14), %r8
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
xorq 56(%r14), %r8
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
rorxq $63, %rbp, %r11
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
xorq %r8, %r11
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
rorxq $63, %r12, %r10
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
xorq %rbx, %r10
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
rorxq $63, %r13, %rcx
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
vpsllq $45, %ymm15, %ymm15
xorq %rbp, %rcx
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
rorxq $63, %r8, %rdx
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
xorq %r12, %rdx
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
rorxq $63, %rbx, %r9
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
xorq %r13, %r9
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
movq -96(%r14), %rbx
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
xorq %r11, %rbx
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
movq -48(%r14), %rbp
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
xorq %r10, %rbp
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
rorxq $20, %rbp, %rbp
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
movq 0(%r14), %r12
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
xorq %rcx, %r12
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
rorxq $21, %r12, %r12
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
movq 48(%r14), %r13
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
xorq %rdx, %r13
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
rorxq $43, %r13, %r13
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
movq 96(%r14), %r8
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
xorq %r9, %r8
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
rorxq $50, %r8, %r8
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
andnq %r13, %r12, %rax
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
xorq %rbp, %rax
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
movq %rax, -88(%r15)
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
andnq %r8, %r13, %rax
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
xorq %r12, %rax
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
movq %rax, -80(%r15)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
andnq %rbx, %r8, %rax
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq %r13, %rax
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
movq %rax, -72(%r15)
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
andnq %rbp, %rbx, %rax
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
xorq %r8, %rax
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
movq %rax, -64(%r15)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
andnq %r12, %rbp, %rax
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
xorq %rbx, %rax
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
xorq 64(%rsi), %rax
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
movq %rax, -96(%r15)
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
movq -72(%r14), %rbx
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
xorq %rdx, %rbx
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
rorxq $36, %rbx, %rbx
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
movq -24(%r14), %rbp
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
xorq %r9, %rbp
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
rorxq $44, %rbp, %rbp
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
movq -16(%r14), %r12
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
xorq %r11, %r12
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
rorxq $61, %r12, %r12
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
movq 32(%r14), %r13
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
xorq %r10, %r13
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
rorxq $19, %r13, %r13
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
movq 80(%r14), %r8
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
xorq %rcx, %r8
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
rorxq $3, %r8, %r8
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
andnq %r12, %rbp, %rax
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
xorq %rbx, %rax
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
movq %rax, -56(%r15)
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
vpor %ymm0, %ymm8, %ymm15
andnq %r13, %r12, %rax
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
xorq %rbp, %rax
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
movq %rax, -48(%r15)
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
andnq %r8, %r13, %rax
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
xorq %r12, %rax
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
movq %rax, -40(%r15)
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
andnq %rbx, %r8, %rax
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
xorq %r13, %rax
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
movq %rax, -32(%r15)
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
andnq %rbp, %rbx, %rax
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
xorq %r8, %rax
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
movq %rax, -24(%r15)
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
.globl r333
r333:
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
movq -88(%r14), %rbx
vpxor %ymm4, %ymm10, %ymm2
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
xorq %r10, %rbx
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
rorxq $63, %rbx, %rbx
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
movq -40(%r14), %rbp
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
xorq %rcx, %rbp
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
rorxq $58, %rbp, %rbp
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
vpsllq $23, %ymm2, %ymm2
movq 8(%r14), %r12
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
xorq %rdx, %r12
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
rorxq $39, %r12, %r12
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
movq 56(%r14), %r13
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
vpsrlq $39, %ymm1, %ymm4
xorq %r9, %r13
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
rorxq $56, %r13, %r13
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
movq 64(%r14), %r8
vmovdqa %ymm1, 64(%rdi)
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
xorq %r11, %r8
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
andnq %r12, %rbp, %rax
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
xorq %rbx, %rax
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
movq %rax, -16(%r15)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
andnq %r13, %r12, %rax
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
xorq %rbp, %rax
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
movq %rax, -8(%r15)
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
andnq %r8, %r13, %rax
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
xorq %r12, %rax
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
movq %rax, 0(%r15)
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
andnq %rbx, %r8, %rax
vpxor %ymm6, %ymm14, %ymm14
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
xorq %r13, %rax
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
movq %rax, 8(%r15)
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
andnq %rbp, %rbx, %rax
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
xorq %r8, %rax
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
movq %rax, 16(%r15)
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
movq -64(%r14), %rbx
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
xorq %r9, %rbx
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
rorxq $37, %rbx, %rbx
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
movq -56(%r14), %rbp
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
xorq %r11, %rbp
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
rorxq $28, %rbp, %rbp
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
movq -8(%r14), %r12
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
xorq %r10, %r12
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
rorxq $54, %r12, %r12
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
movq 40(%r14), %r13
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
xorq %rcx, %r13
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
rorxq $49, %r13, %r13
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
vpsllq $42, %ymm10, %ymm10
movq 88(%r14), %r8
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
xorq %rdx, %r8
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
rorxq $8, %r8, %r8
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
vpsllq $46, %ymm9, %ymm9
xorq %rbx, %rax
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
movq %rax, 24(%r15)
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
andnq %r13, %r12, %rax
vpxor %ymm7, %ymm8, %ymm7
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
xorq %rbp, %rax
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
movq %rax, 32(%r15)
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
andnq %r8, %r13, %rax
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
xorq %r12, %rax
vpxor %ymm6, %ymm3, %ymm8
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
movq %rax, 40(%r15)
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
vpaddq %ymm9, %ymm9, %ymm3
andnq %rbx, %r8, %rax
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
xorq %r13, %rax
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
movq %rax, 48(%r15)
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
andnq %rbp, %rbx, %rax
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
vpor %ymm1, %ymm2, %ymm1
xorq %r8, %rax
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
movq %rax, 56(%r15)
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
xorq -80(%r14), %rcx
vpor %ymm1, %ymm4, %ymm1
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
rorxq $2, %rcx, %rcx
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
vpor %ymm4, %ymm2, %ymm2
xorq -32(%r14), %rdx
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
rorxq $9, %rdx, %rdx
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq 16(%r14), %r9
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
rorxq $25, %r9, %r9
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
vpxor %ymm2, %ymm12, %ymm2
xorq 24(%r14), %r11
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
rorxq $23, %r11, %rax
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
xorq 72(%r14), %r10
vpxor %ymm7, %ymm10, %ymm6
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
rorxq $62, %r10, %r10
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
andnq %r9, %rdx, %rbx
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
xorq %rcx, %rbx
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
movq %rbx, 64(%r15)
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
andnq %rax, %r9, %rbp
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
xorq %rdx, %rbp
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
movq %rbp, 72(%r15)
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
andnq %r10, %rax, %r12
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
xorq %r9, %r12
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
vpsrlq $36, %ymm3, %ymm12
movq %r12, 80(%r15)
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
andnq %rcx, %r10, %r13
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
xorq %rax, %r13
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
movq %r13, 88(%r15)
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
andnq %rdx, %rcx, %r8
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
xorq %r10, %r8
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
movq %r8, 96(%r15)
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
movq %r14, %rax
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
movq %r15, %r14
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
movq %rax, %r15
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
xorq -96(%r14), %rbx
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
xorq -56(%r14), %rbx
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
xorq -16(%r14), %rbx
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
xorq 24(%r14), %rbx
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
xorq -88(%r14), %rbp
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
xorq -48(%r14), %rbp
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
xorq -8(%r14), %rbp
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
xorq 32(%r14), %rbp
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
xorq -80(%r14), %r12
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
xorq -40(%r14), %r12
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
xorq 0(%r14), %r12
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
xorq 40(%r14), %r12
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
xorq -72(%r14), %r13
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq -32(%r14), %r13
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
vpor %ymm0, %ymm8, %ymm9
xorq 8(%r14), %r13
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
vpor %ymm0, %ymm8, %ymm15
xorq 48(%r14), %r13
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
xorq -64(%r14), %r8
vpsrlq $26, %ymm13, %ymm8
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
xorq -24(%r14), %r8
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
vpxor %ymm9, %ymm8, %ymm8
xorq 16(%r14), %r8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq 56(%r14), %r8
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
rorxq $63, %rbp, %r11
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
xorq %r8, %r11
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
vpaddq %ymm0, %ymm0, %ymm10
rorxq $63, %r12, %r10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
xorq %rbx, %r10
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
rorxq $63, %r13, %rcx
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
xorq %rbp, %rcx
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
vpxor %ymm0, %ymm11, %ymm11
rorxq $63, %r8, %rdx
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
xorq %r12, %rdx
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
rorxq $63, %rbx, %r9
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
xorq %r13, %r9
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
movq -96(%r14), %rbx
vpsrlq $63, %ymm3, %ymm12
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
xorq %r11, %rbx
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
movq -48(%r14), %rbp
vpsllq $58, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
xorq %r10, %rbp
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
vpandn %ymm12, %ymm6, %ymm4
rorxq $20, %rbp, %rbp
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
movq 0(%r14), %r12
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
xorq %rcx, %r12
vpsrlq $41, %ymm2, %ymm1
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
rorxq $21, %r12, %r12
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
vpxor %ymm2, %ymm12, %ymm12
movq 48(%r14), %r13
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
xorq %rdx, %r13
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
rorxq $43, %r13, %r13
vpor %ymm4, %ymm6, %ymm6
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
movq 96(%r14), %r8
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
vpandn %ymm4, %ymm6, %ymm1
xorq %r9, %r8
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
rorxq $50, %r8, %r8
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
andnq %r13, %r12, %rax
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
xorq %rbp, %rax
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
vpxor 32(%rsi), %ymm12, %ymm12
movq %rax, -88(%r15)
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
andnq %r8, %r13, %rax
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
xorq %r12, %rax
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
movq %rax, -80(%r15)
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
andnq %rbx, %r8, %rax
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
xorq %r13, %rax
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
movq %rax, -72(%r15)
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
andnq %rbp, %rbx, %rax
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
xorq %r8, %rax
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
movq %rax, -64(%r15)
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
andnq %r12, %rbp, %rax
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
xorq %rbx, %rax
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
xorq 64(%rsi), %rax
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
movq %rax, -96(%r15)
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
movq -72(%r14), %rbx
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
xorq %rdx, %rbx
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
rorxq $36, %rbx, %rbx
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
vpsllq $45, %ymm15, %ymm15
movq -24(%r14), %rbp
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
xorq %r9, %rbp
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
rorxq $44, %rbp, %rbp
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
movq -16(%r14), %r12
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
xorq %r11, %r12
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
rorxq $61, %r12, %r12
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
movq 32(%r14), %r13
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
vpandn %ymm6, %ymm13, %ymm2
xorq %r10, %r13
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
rorxq $19, %r13, %r13
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
movq 80(%r14), %r8
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
xorq %rcx, %r8
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
rorxq $3, %r8, %r8
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
andnq %r12, %rbp, %rax
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
xorq %rbx, %rax
vpsrlq $18, %ymm9, %ymm13
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
movq %rax, -56(%r15)
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
andnq %r13, %r12, %rax
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
xorq %rbp, %rax
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
movq %rax, -48(%r15)
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
andnq %r8, %r13, %rax
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
vpxor 0(%rdi), %ymm3, %ymm3
xorq %r12, %rax
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
movq %rax, -40(%r15)
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
andnq %rbx, %r8, %rax
vpxor %ymm1, %ymm3, %ymm10
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
xorq %r13, %rax
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
vpaddq %ymm0, %ymm0, %ymm2
movq %rax, -32(%r15)
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
andnq %rbp, %rbx, %rax
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
xorq %r8, %rax
vpaddq %ymm1, %ymm1, %ymm1
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
movq %rax, -24(%r15)
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
vpsrlq $7, %ymm1, %ymm4
movq -88(%r14), %rbx
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq %r10, %rbx
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
rorxq $63, %rbx, %rbx
vpsllq $36, %ymm2, %ymm2
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
movq -40(%r14), %rbp
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rsp)
xorq %rcx, %rbp
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
rorxq $58, %rbp, %rbp
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
movq 8(%r14), %r12
vpandn %ymm6, %ymm4, %ymm12
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
xorq %rdx, %r12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
rorxq $39, %r12, %r12
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
movq 56(%r14), %r13
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
xorq %r9, %r13
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
rorxq $56, %r13, %r13
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
vpandn %ymm7, %ymm1, %ymm4
movq 64(%r14), %r8
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
xorq %r11, %r8
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
rorxq $46, %r8, %r8
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
andnq %r12, %rbp, %rax
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
xorq %rbx, %rax
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
movq %rax, -16(%r15)
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
andnq %r13, %r12, %rax
vpxor 0(%rdi), %ymm11, %ymm1
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
xorq %rbp, %rax
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
movq %rax, -8(%r15)
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
andnq %r8, %r13, %rax
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
xorq %r12, %rax
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
movq %rax, 0(%r15)
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
andnq %rbx, %r8, %rax
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
xorq %r13, %rax
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
movq %rax, 8(%r15)
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
andnq %rbp, %rbx, %rax
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
xorq %r8, %rax
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
movq %rax, 16(%r15)
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
movq -64(%r14), %rbx
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
xorq %r9, %rbx
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
rorxq $37, %rbx, %rbx
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq -56(%r14), %rbp
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
xorq %r11, %rbp
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
rorxq $28, %rbp, %rbp
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
movq -8(%r14), %r12
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
xorq %r10, %r12
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
rorxq $54, %r12, %r12
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
movq 40(%r14), %r13
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
xorq %rcx, %r13
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
rorxq $49, %r13, %r13
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
movq 88(%r14), %r8
vpsllq $27, %ymm0, %ymm0
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
xorq %rdx, %r8
vpsrlq $53, %ymm15, %ymm0
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
rorxq $8, %r8, %r8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
andnq %r12, %rbp, %rax
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
xorq %rbx, %rax
vpandn %ymm0, %ymm15, %ymm8
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
movq %rax, 24(%r15)
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
vpxor -32(%rsp), %ymm3, %ymm6
andnq %r13, %r12, %rax
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
xorq %rbp, %rax
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
movq %rax, 32(%r15)
vpandn %ymm9, %ymm10, %ymm6
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
andnq %r8, %r13, %rax
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
vpxor %ymm6, %ymm11, %ymm6
xorq %r12, %rax
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
movq %rax, 40(%r15)
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
andnq %rbx, %r8, %rax
vpsrlq $63, %ymm3, %ymm9
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
xorq %r13, %rax
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
vpxor %ymm2, %ymm9, %ymm9
movq %rax, 48(%r15)
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
andnq %rbp, %rbx, %rax
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
xorq %r8, %rax
vpxor %ymm1, %ymm2, %ymm8
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
vpsrlq $63, %ymm3, %ymm12
movq %rax, 56(%r15)
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
vpxor -128(%rsp), %ymm8, %ymm4
xorq -80(%r14), %rcx
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
rorxq $2, %rcx, %rcx
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
xorq -32(%r14), %rdx
vpxor -96(%rsp), %ymm9, %ymm1
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
rorxq $9, %rdx, %rdx
vmovdqa %ymm4, -32(%rdi)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
xorq 16(%r14), %r9
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
rorxq $25, %r9, %r9
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
xorq 24(%r14), %r11
vpxor %ymm1, %ymm6, %ymm6
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
rorxq $23, %r11, %rax
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq 72(%r14), %r10
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
rorxq $62, %r10, %r10
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
andnq %r9, %rdx, %rbx
vpxor 0(%rsp), %ymm11, %ymm7
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
xorq %rcx, %rbx
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
vpxor %ymm1, %ymm2, %ymm2
movq %rbx, 64(%r15)
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
andnq %rax, %r9, %rbp
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
xorq %rdx, %rbp
vpandn %ymm6, %ymm7, %ymm6
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
movq %rbp, 72(%r15)
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
andnq %r10, %rax, %r12
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
xorq %r9, %r12
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
movq %r12, 80(%r15)
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
andnq %rcx, %r10, %r13
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
xorq %rax, %r13
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
movq %r13, 88(%r15)
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
andnq %rdx, %rcx, %r8
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
xorq %r10, %r8
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
movq %r8, 96(%r15)
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
movq %r14, %rax
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
movq %r15, %r14
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
movq %rax, %r15
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
xorq -96(%r14), %rbx
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
xorq -56(%r14), %rbx
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
xorq -16(%r14), %rbx
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
xorq 24(%r14), %rbx
vpsrlq $19, %ymm15, %ymm1
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
xorq -88(%r14), %rbp
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
xorq -48(%r14), %rbp
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
xorq -8(%r14), %rbp
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
xorq 32(%r14), %rbp
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
xorq -80(%r14), %r12
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
xorq -40(%r14), %r12
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
xorq 0(%r14), %r12
vpxor %ymm5, %ymm2, %ymm1
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
xorq 40(%r14), %r12
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
xorq -72(%r14), %r13
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq -32(%r14), %r13
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
xorq 8(%r14), %r13
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
xorq 48(%r14), %r13
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
vpsrlq $43, %ymm6, %ymm10
xorq -64(%r14), %r8
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
xorq -24(%r14), %r8
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
xorq 16(%r14), %r8
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
xorq 56(%r14), %r8
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
vpxor 416(%rdi), %ymm15, %ymm15
rorxq $63, %rbp, %r11
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
xorq %r8, %r11
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
rorxq $63, %r12, %r10
vpxor %ymm6, %ymm15, %ymm15
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
xorq %rbx, %r10
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
vpaddq %ymm2, %ymm2, %ymm10
rorxq $63, %r13, %rcx
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
xorq %rbp, %rcx
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
rorxq $63, %r8, %rdx
vpsrlq $63, %ymm0, %ymm3
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
xorq %r12, %rdx
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
rorxq $63, %rbx, %r9
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
xorq %r13, %r9
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
movq -96(%r14), %rbx
vpxor %ymm4, %ymm10, %ymm6
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
xorq %r11, %rbx
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
vpsrlq $14, %ymm3, %ymm4
movq -48(%r14), %rbp
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
xorq %r10, %rbp
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
rorxq $20, %rbp, %rbp
vpxor %ymm1, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
movq 0(%r14), %r12
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
xorq %rcx, %r12
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
rorxq $21, %r12, %r12
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
movq 48(%r14), %r13
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
xorq %rdx, %r13
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
vpxor 384(%rdi), %ymm9, %ymm7
rorxq $43, %r13, %r13
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
movq 96(%r14), %r8
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
xorq %r9, %r8
vpor %ymm4, %ymm7, %ymm7
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
rorxq $50, %r8, %r8
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
andnq %r13, %r12, %rax
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
xorq %rbp, %rax
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
movq %rax, -88(%r15)
vpandn %ymm6, %ymm2, %ymm14
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
andnq %r8, %r13, %rax
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
xorq %r12, %rax
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
movq %rax, -80(%r15)
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
andnq %rbx, %r8, %rax
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
xorq %r13, %rax
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
movq %rax, -72(%r15)
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
andnq %rbp, %rbx, %rax
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
xorq %r8, %rax
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
movq %rax, -64(%r15)
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
andnq %r12, %rbp, %rax
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
xorq %rbx, %rax
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
xorq 64(%rsi), %rax
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
movq %rax, -96(%r15)
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
movq -72(%r14), %rbx
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
xorq %rdx, %rbx
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
rorxq $36, %rbx, %rbx
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
movq -24(%r14), %rbp
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
vpor %ymm5, %ymm14, %ymm5
xorq %r9, %rbp
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
rorxq $44, %rbp, %rbp
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
movq -16(%r14), %r12
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
xorq %r11, %r12
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
rorxq $61, %r12, %r12
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
movq 32(%r14), %r13
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
xorq %r10, %r13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
rorxq $19, %r13, %r13
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
movq 80(%r14), %r8
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
xorq %rcx, %r8
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
rorxq $3, %r8, %r8
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
andnq %r12, %rbp, %rax
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
vpsllq $38, %ymm13, %ymm13
xorq %rbx, %rax
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
movq %rax, -56(%r15)
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
andnq %r13, %r12, %rax
vpandn %ymm11, %ymm0, %ymm7
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
xorq %rbp, %rax
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
movq %rax, -48(%r15)
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
andnq %r8, %r13, %rax
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
xorq %r12, %rax
vpxor %ymm2, %ymm13, %ymm2
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
movq %rax, -40(%r15)
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
vpsrlq $63, %ymm2, %ymm11
andnq %rbx, %r8, %rax
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
xorq %r13, %rax
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
movq %rax, -32(%r15)
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
andnq %rbp, %rbx, %rax
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm0, %ymm3, %ymm0
xorq %r8, %rax
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
movq %rax, -24(%r15)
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
.globl r5
r5:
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
movq -88(%r14), %rbx
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
xorq %r10, %rbx
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
rorxq $63, %rbx, %rbx
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
movq -40(%r14), %rbp
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
xorq %rcx, %rbp
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
rorxq $58, %rbp, %rbp
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
movq 8(%r14), %r12
vmovdqa %ymm4, -32(%rdi)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
xorq %rdx, %r12
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
rorxq $39, %r12, %r12
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
movq 56(%r14), %r13
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
xorq %r9, %r13
vpandn %ymm1, %ymm4, %ymm2
vpxor %ymm1, %ymm6, %ymm6
rorxq $56, %r13, %r13
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
movq 64(%r14), %r8
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
xorq %r11, %r8
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
rorxq $46, %r8, %r8
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
xorq %rbx, %rax
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
movq %rax, -16(%r15)
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
andnq %r13, %r12, %rax
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
xorq %rbp, %rax
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
movq %rax, -8(%r15)
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
andnq %r8, %r13, %rax
vpandn %ymm1, %ymm4, %ymm3
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
xorq %r12, %rax
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 0(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
andnq %rbx, %r8, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
xorq %r13, %rax
vpandn %ymm7, %ymm14, %ymm3
vmovdqa %ymm6, 32(%rdi)
movq %rax, 8(%r15)
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
andnq %rbp, %rbx, %rax
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
xorq %r8, %rax
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
movq %rax, 16(%r15)
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
movq -64(%r14), %rbx
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
xorq %r9, %rbx
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
rorxq $37, %rbx, %rbx
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
movq -56(%r14), %rbp
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
xorq %r11, %rbp
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
rorxq $28, %rbp, %rbp
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
movq -8(%r14), %r12
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
xorq %r10, %r12
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
rorxq $54, %r12, %r12
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
movq 40(%r14), %r13
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
xorq %rcx, %r13
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
rorxq $49, %r13, %r13
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
movq 88(%r14), %r8
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
xorq %rdx, %r8
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
rorxq $8, %r8, %r8
vpsllq $52, %ymm6, %ymm6
vpxor 160(%rsp), %ymm9, %ymm15
andnq %r12, %rbp, %rax
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
xorq %rbx, %rax
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
movq %rax, 24(%r15)
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
andnq %r13, %r12, %rax
vpsrlq $19, %ymm15, %ymm1
vpsllq $45, %ymm15, %ymm15
xorq %rbp, %rax
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
movq %rax, 32(%r15)
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
andnq %r8, %r13, %rax
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
xorq %r12, %rax
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
movq %rax, 40(%r15)
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
andnq %rbx, %r8, %rax
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
xorq %r13, %rax
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
movq %rax, 48(%r15)
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
andnq %rbp, %rbx, %rax
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
xorq %r8, %rax
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
movq %rax, 56(%r15)
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
xorq -80(%r14), %rcx
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
rorxq $2, %rcx, %rcx
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
xorq -32(%r14), %rdx
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
rorxq $9, %rdx, %rdx
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
xorq 16(%r14), %r9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
rorxq $25, %r9, %r9
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
xorq 24(%r14), %r11
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
rorxq $23, %r11, %rax
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
xorq 72(%r14), %r10
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
rorxq $62, %r10, %r10
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
andnq %r9, %rdx, %rbx
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
xorq %rcx, %rbx
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
movq %rbx, 64(%r15)
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
andnq %rax, %r9, %rbp
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
xorq %rdx, %rbp
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
movq %rbp, 72(%r15)
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
andnq %r10, %rax, %r12
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
xorq %r9, %r12
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
movq %r12, 80(%r15)
vpxor %ymm2, %ymm15, %ymm2
vpxor %ymm6, %ymm3, %ymm8
andnq %rcx, %r10, %r13
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
xorq %rax, %r13
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
movq %r13, 88(%r15)
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
andnq %rdx, %rcx, %r8
vpxor %ymm2, %ymm3, %ymm11
vpsrlq $63, %ymm0, %ymm3
xorq %r10, %r8
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
movq %r8, 96(%r15)
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
movq %r14, %rax
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
movq %r15, %r14
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
movq %rax, %r15
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
xorq -96(%r14), %rbx
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
xorq -56(%r14), %rbx
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
xorq -16(%r14), %rbx
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq 24(%r14), %rbx
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
xorq -88(%r14), %rbp
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
xorq -48(%r14), %rbp
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
xorq -8(%r14), %rbp
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
xorq 32(%r14), %rbp
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
xorq -80(%r14), %r12
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
xorq -40(%r14), %r12
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
xorq 0(%r14), %r12
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
xorq 40(%r14), %r12
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
xorq -72(%r14), %r13
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq -32(%r14), %r13
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
xorq 8(%r14), %r13
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
xorq 48(%r14), %r13
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
xorq -64(%r14), %r8
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
xorq -24(%r14), %r8
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
xorq 16(%r14), %r8
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
xorq 56(%r14), %r8
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
rorxq $63, %rbp, %r11
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
xorq %r8, %r11
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
rorxq $63, %r12, %r10
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
xorq %rbx, %r10
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
rorxq $63, %r13, %rcx
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rcx
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
rorxq $63, %r8, %rdx
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
xorq %r12, %rdx
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
rorxq $63, %rbx, %r9
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
xorq %r13, %r9
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
movq -96(%r14), %rbx
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
xorq %r11, %rbx
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
movq -48(%r14), %rbp
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
xorq %r10, %rbp
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
rorxq $20, %rbp, %rbp
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
movq 0(%r14), %r12
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
xorq %rcx, %r12
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
rorxq $21, %r12, %r12
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
movq 48(%r14), %r13
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
xorq %rdx, %r13
vpxor %ymm2, %ymm3, %ymm2
vmovdqa %ymm2, 416(%rsp)
rorxq $43, %r13, %r13
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
movq 96(%r14), %r8
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
xorq %r9, %r8
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
rorxq $50, %r8, %r8
vpxor %ymm1, %ymm5, %ymm12
vpxor %ymm12, %ymm14, %ymm3
andnq %r13, %r12, %rax
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
xorq %rbp, %rax
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
movq %rax, -88(%r15)
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
andnq %r8, %r13, %rax
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
xorq %r12, %rax
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
movq %rax, -80(%r15)
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
andnq %rbx, %r8, %rax
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
xorq %r13, %rax
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
movq %rax, -72(%r15)
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
andnq %rbp, %rbx, %rax
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
xorq %r8, %rax
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
movq %rax, -64(%r15)
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
andnq %r12, %rbp, %rax
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
xorq %rbx, %rax
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
xorq 64(%rsi), %rax
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
movq %rax, -96(%r15)
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
movq -72(%r14), %rbx
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
xorq %rdx, %rbx
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
rorxq $36, %rbx, %rbx
vpsllq $34, %ymm10, %ymm8
vpxor %ymm4, %ymm13, %ymm4
movq -24(%r14), %rbp
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %r9, %rbp
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
rorxq $44, %rbp, %rbp
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
movq -16(%r14), %r12
vpsrlq $53, %ymm15, %ymm0
vpor %ymm0, %ymm8, %ymm15
xorq %r11, %r12
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
rorxq $61, %r12, %r12
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
movq 32(%r14), %r13
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
xorq %r10, %r13
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
rorxq $19, %r13, %r13
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
movq 80(%r14), %r8
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq %rcx, %r8
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
rorxq $3, %r8, %r8
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
andnq %r12, %rbp, %rax
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
xorq %rbx, %rax
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
movq %rax, -56(%r15)
vpaddq %ymm0, %ymm0, %ymm10
vpsrlq $63, %ymm0, %ymm9
andnq %r13, %r12, %rax
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
xorq %rbp, %rax
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
movq %rax, -48(%r15)
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
andnq %r8, %r13, %rax
vpsrlq $63, %ymm2, %ymm11
vpxor %ymm7, %ymm3, %ymm3
xorq %r12, %rax
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
movq %rax, -40(%r15)
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
andnq %rbx, %r8, %rax
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
xorq %r13, %rax
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
movq %rax, -32(%r15)
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
andnq %rbp, %rbx, %rax
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
xorq %r8, %rax
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
movq %rax, -24(%r15)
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
.globl r625
r625:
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
movq -88(%r14), %rbx
vpsrlq $63, %ymm3, %ymm12
vpaddq %ymm3, %ymm3, %ymm3
xorq %r10, %rbx
vpxor %ymm4, %ymm10, %ymm2
vpxor -128(%rsp), %ymm8, %ymm4
rorxq $63, %rbx, %rbx
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
movq -40(%r14), %rbp
vpsllq $58, %ymm6, %ymm6
xorq %rcx, %rbp
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
rorxq $58, %rbp, %rbp
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
movq 8(%r14), %r12
vpxor -96(%rsp), %ymm9, %ymm1
vpandn %ymm12, %ymm6, %ymm4
xorq %rdx, %r12
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
rorxq $39, %r12, %r12
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
movq 56(%r14), %r13
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
xorq %r9, %r13
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
rorxq $56, %r13, %r13
vpsrlq $41, %ymm2, %ymm1
vpsllq $23, %ymm2, %ymm2
movq 64(%r14), %r8
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
xorq %r11, %r8
vpxor %ymm1, %ymm6, %ymm6
rorxq $46, %r8, %r8
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
andnq %r12, %rbp, %rax
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
xorq %rbx, %rax
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
movq %rax, -16(%r15)
vpsrlq $17, %ymm6, %ymm4
andnq %r13, %r12, %rax
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
xorq %rbp, %rax
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
movq %rax, -8(%r15)
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
andnq %r8, %r13, %rax
vpxor 0(%rsp), %ymm11, %ymm7
vpandn %ymm4, %ymm6, %ymm1
xorq %r12, %rax
vmovdqa %ymm2, -96(%rdi)
movq %rax, 0(%r15)
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
andnq %rbx, %r8, %rax
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
xorq %r13, %rax
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
movq %rax, 8(%r15)
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
andnq %rbp, %rbx, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
xorq %r8, %rax
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 16(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
movq -64(%r14), %rbx
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
xorq %r9, %rbx
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
rorxq $37, %rbx, %rbx
vmovdqa %ymm6, 32(%rdi)
movq -56(%r14), %rbp
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
xorq %r11, %rbp
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
rorxq $28, %rbp, %rbp
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
movq -8(%r14), %r12
vpxor %ymm1, %ymm3, %ymm3
xorq %r10, %r12
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
rorxq $54, %r12, %r12
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
movq 40(%r14), %r13
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
xorq %rcx, %r13
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
rorxq $49, %r13, %r13
vpsrlq $10, %ymm14, %ymm1
movq 88(%r14), %r8
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
xorq %rdx, %r8
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
rorxq $8, %r8, %r8
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
andnq %r12, %rbp, %rax
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
xorq %rbx, %rax
vmovdqa %ymm14, 480(%rdi)
movq %rax, 24(%r15)
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
andnq %r13, %r12, %rax
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
xorq %rbp, %rax
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
movq %rax, 32(%r15)
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
andnq %r8, %r13, %rax
vpxor %ymm1, %ymm3, %ymm1
xorq %r12, %rax
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
movq %rax, 40(%r15)
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
andnq %rbx, %r8, %rax
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
xorq %r13, %rax
vpsllq $52, %ymm6, %ymm6
movq %rax, 48(%r15)
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
andnq %rbp, %rbx, %rax
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
xorq %r8, %rax
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
movq %rax, 56(%r15)
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
xorq -80(%r14), %rcx
vpsrlq $19, %ymm15, %ymm1
rorxq $2, %rcx, %rcx
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
xorq -32(%r14), %rdx
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
rorxq $9, %rdx, %rdx
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
xorq 16(%r14), %r9
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
rorxq $25, %r9, %r9
vpsrlq $59, %ymm4, %ymm15
xorq 24(%r14), %r11
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
rorxq $23, %r11, %rax
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
xorq 72(%r14), %r10
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
rorxq $62, %r10, %r10
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
andnq %r9, %rdx, %rbx
vmovdqa %ymm3, 320(%rdi)
xorq %rcx, %rbx
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
movq %rbx, 64(%r15)
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
andnq %rax, %r9, %rbp
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
xorq %rdx, %rbp
vpandn %ymm6, %ymm13, %ymm2
movq %rbp, 72(%r15)
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
andnq %r10, %rax, %r12
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
xorq %r9, %r12
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
movq %r12, 80(%r15)
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
andnq %rcx, %r10, %r13
vpsllq $42, %ymm10, %ymm10
xorq %rax, %r13
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
movq %r13, 88(%r15)
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
andnq %rdx, %rcx, %r8
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
xorq %r10, %r8
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
movq %r8, 96(%r15)
vpsrlq $43, %ymm6, %ymm10
movq %r14, %rax
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
movq %r15, %r14
vpsrlq $18, %ymm9, %ymm13
vpsllq $46, %ymm9, %ymm9
movq %rax, %r15
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
xorq -96(%r14), %rbx
vpandn %ymm0, %ymm8, %ymm13
xorq -56(%r14), %rbx
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
xorq -16(%r14), %rbx
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
xorq 24(%r14), %rbx
vpxor %ymm7, %ymm8, %ymm7
vpxor 416(%rdi), %ymm15, %ymm15
xorq -88(%r14), %rbp
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
xorq -48(%r14), %rbp
vpandn %ymm10, %ymm6, %ymm7
xorq -8(%r14), %rbp
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
xorq 32(%r14), %rbp
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
xorq -80(%r14), %r12
vpxor %ymm6, %ymm15, %ymm15
vpxor 0(%rdi), %ymm3, %ymm3
xorq -40(%r14), %r12
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
xorq 0(%r14), %r12
vpxor %ymm6, %ymm3, %ymm8
xorq 40(%r14), %r12
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
xorq -72(%r14), %r13
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
xorq -32(%r14), %r13
vpxor %ymm1, %ymm3, %ymm10
vpaddq %ymm9, %ymm9, %ymm3
xorq 8(%r14), %r13
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
xorq 48(%r14), %r13
vpsrlq $63, %ymm0, %ymm3
xorq -64(%r14), %r8
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
xorq -24(%r14), %r8
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
xorq 16(%r14), %r8
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
xorq 56(%r14), %r8
vpxor %ymm0, %ymm2, %ymm0
rorxq $63, %rbp, %r11
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
xorq %r8, %r11
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
rorxq $63, %r12, %r10
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
xorq %rbx, %r10
vpxor %ymm4, %ymm10, %ymm6
vpsrlq $7, %ymm1, %ymm4
rorxq $63, %r13, %rcx
vpsllq $57, %ymm1, %ymm1
xorq %rbp, %rcx
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
rorxq $63, %r8, %rdx
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
xorq %r12, %rdx
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
rorxq $63, %rbx, %r9
vpsllq $36, %ymm2, %ymm2
vpor %ymm4, %ymm2, %ymm2
xorq %r13, %r9
vpxor 64(%rdi), %ymm9, %ymm12
movq -96(%r14), %rbx
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
xorq %r11, %rbx
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
movq -48(%r14), %rbp
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq %r10, %rbp
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
rorxq $20, %rbp, %rbp
vpsllq $15, %ymm6, %ymm6
movq 0(%r14), %r12
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
xorq %rcx, %r12
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
rorxq $21, %r12, %r12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
movq 48(%r14), %r13
vpxor %ymm4, %ymm2, %ymm2
xorq %rdx, %r13
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
rorxq $43, %r13, %r13
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
movq 96(%r14), %r8
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
xorq %r9, %r8
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
rorxq $50, %r8, %r8
vpsllq $39, %ymm1, %ymm1
andnq %r13, %r12, %rax
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
xorq %rbp, %rax
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
movq %rax, -88(%r15)
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
andnq %r8, %r13, %rax
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
xorq %r12, %rax
vpxor %ymm4, %ymm2, %ymm4
movq %rax, -80(%r15)
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
andnq %rbx, %r8, %rax
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
xorq %r13, %rax
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
movq %rax, -72(%r15)
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
andnq %rbp, %rbx, %rax
vpxor %ymm7, %ymm14, %ymm14
xorq %r8, %rax
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
movq %rax, -64(%r15)
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
andnq %r12, %rbp, %rax
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
xorq %rbx, %rax
vpxor %ymm1, %ymm12, %ymm6
xorq 64(%rsi), %rax
vpxor 0(%rdi), %ymm11, %ymm1
vpsrlq $36, %ymm3, %ymm12
movq %rax, -96(%r15)
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
movq -72(%r14), %rbx
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
xorq %rdx, %rbx
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
rorxq $36, %rbx, %rbx
vpxor 32(%rdi), %ymm8, %ymm7
movq -24(%r14), %rbp
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
xorq %r9, %rbp
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
rorxq $44, %rbp, %rbp
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
movq -16(%r14), %r12
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
xorq %r11, %r12
vpor %ymm5, %ymm15, %ymm5
rorxq $61, %r12, %r12
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
movq 32(%r14), %r13
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
xorq %r10, %r13
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
rorxq $19, %r13, %r13
vpxor %ymm2, %ymm3, %ymm2
movq 80(%r14), %r8
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
xorq %rcx, %r8
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
rorxq $3, %r8, %r8
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
andnq %r12, %rbp, %rax
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
xorq %rbx, %rax
vpxor %ymm1, %ymm5, %ymm12
movq %rax, -56(%r15)
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
andnq %r13, %r12, %rax
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
xorq %rbp, %rax
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
movq %rax, -48(%r15)
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
andnq %r8, %r13, %rax
vpsrlq $10, %ymm14, %ymm1
xorq %r12, %rax
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
movq %rax, -40(%r15)
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
andnq %rbx, %r8, %rax
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
xorq %r13, %rax
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq %rax, -32(%r15)
vpor %ymm5, %ymm14, %ymm5
andnq %rbp, %rbx, %rax
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
xorq %r8, %rax
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
movq %rax, -24(%r15)
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
movq -88(%r14), %rbx
vpandn %ymm5, %ymm1, %ymm14
xorq %r10, %rbx
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
rorxq $63, %rbx, %rbx
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
movq -40(%r14), %rbp
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
xorq %rcx, %rbp
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
rorxq $58, %rbp, %rbp
vpandn %ymm4, %ymm7, %ymm14
movq 8(%r14), %r12
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
xorq %rdx, %r12
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
rorxq $39, %r12, %r12
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
movq 56(%r14), %r13
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
xorq %r9, %r13
vpxor %ymm4, %ymm13, %ymm4
rorxq $56, %r13, %r13
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
movq 64(%r14), %r8
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
xorq %r11, %r8
vpsllq $27, %ymm0, %ymm0
vpor %ymm0, %ymm8, %ymm9
rorxq $46, %r8, %r8
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
andnq %r12, %rbp, %rax
vpor %ymm0, %ymm8, %ymm15
xorq %rbx, %rax
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
movq %rax, -16(%r15)
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
andnq %r13, %r12, %rax
vpsrlq $26, %ymm13, %ymm8
vpsllq $38, %ymm13, %ymm13
xorq %rbp, %rax
vpxor %ymm5, %ymm6, %ymm7
movq %rax, -8(%r15)
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
andnq %r8, %r13, %rax
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
xorq %r12, %rax
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
movq %rax, 0(%r15)
vpandn %ymm11, %ymm0, %ymm7
vpxor -32(%rsp), %ymm3, %ymm6
andnq %rbx, %r8, %rax
vpxor %ymm7, %ymm15, %ymm7
xorq %r13, %rax
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
movq %rax, 8(%r15)
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
andnq %rbp, %rbx, %rax
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
xorq %r8, %rax
vpandn %ymm9, %ymm10, %ymm6
vpaddq %ymm0, %ymm0, %ymm10
movq %rax, 16(%r15)
vpsrlq $63, %ymm0, %ymm9
movq -64(%r14), %rbx
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
xorq %r9, %rbx
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
rorxq $37, %rbx, %rbx
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
movq -56(%r14), %rbp
vpxor %ymm8, %ymm11, %ymm10
vpsrlq $63, %ymm2, %ymm11
xorq %r11, %rbp
vpxor %ymm7, %ymm3, %ymm3
rorxq $28, %rbp, %rbp
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
movq -8(%r14), %r12
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
xorq %r10, %r12
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
rorxq $54, %r12, %r12
vpaddq %ymm1, %ymm1, %ymm0
movq 40(%r14), %r13
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
xorq %rcx, %r13
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
rorxq $49, %r13, %r13
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
movq 88(%r14), %r8
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
xorq %rdx, %r8
vpxor %ymm0, %ymm12, %ymm3
rorxq $8, %r8, %r8
vpxor %ymm6, %ymm11, %ymm6
vpsrlq $63, %ymm3, %ymm12
andnq %r12, %rbp, %rax
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
xorq %rbx, %rax
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
movq %rax, 24(%r15)
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
andnq %r13, %r12, %rax
vpor %ymm6, %ymm12, %ymm6
xorq %rbp, %rax
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
movq %rax, 32(%r15)
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
andnq %r8, %r13, %rax
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
xorq %r12, %rax
vmovdqa %ymm4, -32(%rdi)
movq %rax, 40(%r15)
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
vpandn %ymm4, %ymm12, %ymm1
andnq %rbx, %r8, %rax
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
xorq %r13, %rax
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
movq %rax, 48(%r15)
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
andnq %rbp, %rbx, %rax
vpandn %ymm1, %ymm4, %ymm2
xorq %r8, %rax
vpxor %ymm1, %ymm6, %ymm6
vpxor %ymm2, %ymm12, %ymm12
movq %rax, 56(%r15)
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
xorq -80(%r14), %rcx
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
rorxq $2, %rcx, %rcx
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
xorq -32(%r14), %rdx
vpsllq $47, %ymm6, %ymm6
rorxq $9, %rdx, %rdx
vpor %ymm4, %ymm6, %ymm6
vpsrlq $39, %ymm1, %ymm4
xorq 16(%r14), %r9
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
rorxq $25, %r9, %r9
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
xorq 24(%r14), %r11
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
rorxq $23, %r11, %rax
vpxor %ymm1, %ymm7, %ymm1
xorq 72(%r14), %r10
vmovdqa %ymm1, 64(%rdi)
vpxor %ymm1, %ymm2, %ymm2
rorxq $62, %r10, %r10
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
andnq %r9, %rdx, %rbx
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
xorq %rcx, %rbx
vpandn %ymm1, %ymm4, %ymm3
movq %rbx, 64(%r15)
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
andnq %rax, %r9, %rbp
vpandn %ymm6, %ymm7, %ymm6
vpxor 32(%rsi), %ymm12, %ymm12
xorq %rdx, %rbp
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
movq %rbp, 72(%r15)
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
andnq %r10, %rax, %r12
vpandn %ymm7, %ymm14, %ymm3
xorq %r9, %r12
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
movq %r12, 80(%r15)
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
andnq %rcx, %r10, %r13
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
xorq %rax, %r13
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
movq %r13, 88(%r15)
vpxor 96(%rsp), %ymm8, %ymm1
andnq %rdx, %rcx, %r8
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
xorq %r10, %r8
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
movq %r8, 96(%r15)
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
movq %r14, %rax
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
movq %r15, %r14
vpsllq $54, %ymm14, %ymm14
movq %rax, %r15
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
xorq -96(%r14), %rbx
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
xorq -56(%r14), %rbx
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
xorq -16(%r14), %rbx
vpxor %ymm6, %ymm14, %ymm14
xorq 24(%r14), %rbx
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
xorq -88(%r14), %rbp
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
xorq -48(%r14), %rbp
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
xorq -8(%r14), %rbp
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
xorq 32(%r14), %rbp
vpandn %ymm6, %ymm12, %ymm3
xorq -80(%r14), %r12
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
xorq -40(%r14), %r12
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
xorq 0(%r14), %r12
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
xorq 40(%r14), %r12
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
xorq -72(%r14), %r13
vpxor 160(%rsp), %ymm9, %ymm15
xorq -32(%r14), %r13
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
xorq 8(%r14), %r13
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
xorq 48(%r14), %r13
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
xorq -64(%r14), %r8
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
xorq -24(%r14), %r8
vpsllq $45, %ymm15, %ymm15
xorq 16(%r14), %r8
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
xorq 56(%r14), %r8
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
rorxq $63, %rbp, %r11
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
xorq %r8, %r11
vpor %ymm5, %ymm15, %ymm5
rorxq $63, %r12, %r10
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
xorq %rbx, %r10
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
rorxq $63, %r13, %rcx
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
xorq %rbp, %rcx
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
rorxq $63, %r8, %rdx
vpxor %ymm6, %ymm3, %ymm3
xorq %r12, %rdx
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
rorxq $63, %rbx, %r9
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
xorq %r13, %r9
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
movq -96(%r14), %rbx
vpxor %ymm5, %ymm2, %ymm1
vpandn %ymm6, %ymm13, %ymm2
xorq %r11, %rbx
vpxor 320(%rsp), %ymm10, %ymm10
movq -48(%r14), %rbp
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
xorq %r10, %rbp
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
rorxq $20, %rbp, %rbp
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
movq 0(%r14), %r12
vpsrlq $22, %ymm10, %ymm11
xorq %rcx, %r12
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
rorxq $21, %r12, %r12
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
movq 48(%r14), %r13
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
xorq %rdx, %r13
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
rorxq $43, %r13, %r13
vpor %ymm10, %ymm8, %ymm8
movq 96(%r14), %r8
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
xorq %r9, %r8
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
rorxq $50, %r8, %r8
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
andnq %r13, %r12, %rax
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
xorq %rbp, %rax
vpxor %ymm7, %ymm14, %ymm7
movq %rax, -88(%r15)
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
andnq %r8, %r13, %rax
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
xorq %r12, %rax
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
movq %rax, -80(%r15)
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm7, %ymm7
xorq %r13, %rax
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
movq %rax, -72(%r15)
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
andnq %rbp, %rbx, %rax
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
xorq %r8, %rax
vpxor %ymm2, %ymm15, %ymm2
movq %rax, -64(%r15)
vpxor %ymm6, %ymm3, %ymm8
vpaddq %ymm2, %ymm2, %ymm10
andnq %r12, %rbp, %rax
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
xorq %rbx, %rax
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
xorq 64(%rsi), %rax
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
movq %rax, -96(%r15)
vpxor %ymm2, %ymm3, %ymm11
movq -72(%r14), %rbx
vpsrlq $63, %ymm0, %ymm3
vpaddq %ymm0, %ymm0, %ymm2
xorq %rdx, %rbx
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
rorxq $36, %rbx, %rbx
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
movq -24(%r14), %rbp
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
xorq %r9, %rbp
vpsrlq $63, %ymm1, %ymm2
rorxq $44, %rbp, %rbp
vpaddq %ymm1, %ymm1, %ymm1
vpor %ymm1, %ymm2, %ymm1
movq -16(%r14), %r12
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
xorq %r11, %r12
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
rorxq $61, %r12, %r12
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
movq 32(%r14), %r13
vpxor -128(%rdi), %ymm8, %ymm2
xorq %r10, %r13
vpor %ymm1, %ymm4, %ymm1
vpsrlq $14, %ymm3, %ymm4
rorxq $19, %r13, %r13
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
movq 80(%r14), %r8
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
xorq %rcx, %r8
vpor %ymm4, %ymm2, %ymm2
rorxq $3, %r8, %r8
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
andnq %r12, %rbp, %rax
vpxor %ymm1, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rsp)
xorq %rbx, %rax
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
movq %rax, -56(%r15)
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
andnq %r13, %r12, %rax
vpsrlq $49, %ymm6, %ymm12
xorq %rbp, %rax
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
movq %rax, -48(%r15)
vpandn %ymm6, %ymm4, %ymm12
vpxor %ymm2, %ymm12, %ymm2
andnq %r8, %r13, %rax
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
xorq %r12, %rax
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
movq %rax, -40(%r15)
vpxor 160(%rdi), %ymm11, %ymm4
andnq %rbx, %r8, %rax
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
xorq %r13, %rax
vpxor %ymm7, %ymm10, %ymm6
vpxor 384(%rdi), %ymm9, %ymm7
movq %rax, -32(%r15)
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
andnq %rbp, %rbx, %rax
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
xorq %r8, %rax
vpor %ymm1, %ymm4, %ymm1
movq %rax, -24(%r15)
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
movq -88(%r14), %rbx
vpor %ymm4, %ymm7, %ymm7
vpandn %ymm7, %ymm1, %ymm4
xorq %r10, %rbx
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
rorxq $63, %rbx, %rbx
vmovdqa %ymm4, -96(%rsp)
movq -40(%r14), %rbp
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
xorq %rcx, %rbp
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
rorxq $58, %rbp, %rbp
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
movq 8(%r14), %r12
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
xorq %rdx, %r12
vpandn %ymm6, %ymm2, %ymm14
rorxq $39, %r12, %r12
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
movq 56(%r14), %r13
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
xorq %r9, %r13
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
rorxq $56, %r13, %r13
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
movq 64(%r14), %r8
vpxor 0(%rdi), %ymm11, %ymm1
xorq %r11, %r8
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
rorxq $46, %r8, %r8
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
andnq %r12, %rbp, %rax
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
xorq %rbx, %rax
vpxor %ymm2, %ymm7, %ymm2
movq %rax, -16(%r15)
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
andnq %r13, %r12, %rax
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
xorq %rbp, %rax
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
movq %rax, -8(%r15)
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
andnq %r8, %r13, %rax
vpsllq $51, %ymm5, %ymm5
xorq %r12, %rax
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
movq %rax, 0(%r15)
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
andnq %rbx, %r8, %rax
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
xorq %r13, %rax
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
movq %rax, 8(%r15)
vmovdqa %ymm2, 416(%rsp)
andnq %rbp, %rbx, %rax
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
xorq %r8, %rax
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
movq %rax, 16(%r15)
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
movq -64(%r14), %rbx
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
xorq %r9, %rbx
vpxor %ymm12, %ymm14, %ymm3
rorxq $37, %rbx, %rbx
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
movq -56(%r14), %rbp
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
xorq %r11, %rbp
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
rorxq $28, %rbp, %rbp
vpor %ymm1, %ymm13, %ymm13
movq -8(%r14), %r12
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
xorq %r10, %r12
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
rorxq $54, %r12, %r12
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
movq 40(%r14), %r13
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
xorq %rcx, %r13
vpxor 288(%rdi), %ymm0, %ymm4
rorxq $49, %r13, %r13
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
movq 88(%r14), %r8
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
xorq %rdx, %r8
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
rorxq $8, %r8, %r8
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
andnq %r12, %rbp, %rax
vpxor %ymm13, %ymm14, %ymm14
xorq %rbx, %rax
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
movq %rax, 24(%r15)
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
andnq %r13, %r12, %rax
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
xorq %rbp, %rax
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
movq %rax, 32(%r15)
vpxor 128(%rdi), %ymm0, %ymm0
andnq %r8, %r13, %rax
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
xorq %r12, %rax
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
movq %rax, 40(%r15)
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
andnq %rbx, %r8, %rax
vpsllq $34, %ymm10, %ymm8
xorq %r13, %rax
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
movq %rax, 48(%r15)
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
andnq %rbp, %rbx, %rax
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
xorq %r8, %rax
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
movq %rax, 56(%r15)
vpsrlq $53, %ymm15, %ymm0
xorq -80(%r14), %rcx
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
rorxq $2, %rcx, %rcx
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
xorq -32(%r14), %rdx
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
rorxq $9, %rdx, %rdx
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
xorq 16(%r14), %r9
vpor %ymm8, %ymm13, %ymm11
rorxq $25, %r9, %r9
vpandn %ymm0, %ymm15, %ymm8
vpxor %ymm9, %ymm8, %ymm8
xorq 24(%r14), %r11
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
rorxq $23, %r11, %rax
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq 72(%r14), %r10
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
rorxq $62, %r10, %r10
vpandn %ymm10, %ymm11, %ymm15
andnq %r9, %rdx, %rbx
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
xorq %rcx, %rbx
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
movq %rbx, 64(%r15)
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
andnq %rax, %r9, %rbp
vpaddq %ymm0, %ymm0, %ymm10
xorq %rdx, %rbp
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
movq %rbp, 72(%r15)
vpxor %ymm2, %ymm13, %ymm2
vpxor %ymm6, %ymm11, %ymm6
andnq %r10, %rax, %r12
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
xorq %r9, %r12
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
movq %r12, 80(%r15)
vpsrlq $63, %ymm2, %ymm11
andnq %rcx, %r10, %r13
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
xorq %rax, %r13
vpsrlq $63, %ymm3, %ymm9
vpxor %ymm0, %ymm11, %ymm11
movq %r13, 88(%r15)
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
andnq %rdx, %rcx, %r8
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
xorq %r10, %r8
vpxor %ymm2, %ymm9, %ymm9
movq %r8, 96(%r15)
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
movq %r14, %rax
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm0, %ymm3, %ymm0
movq %r15, %r14
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
movq %rax, %r15
vpxor %ymm1, %ymm2, %ymm8
xorq -96(%r14), %rbx
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
xorq -56(%r14), %rbx
vpsrlq $63, %ymm3, %ymm12
vpaddq %ymm3, %ymm3, %ymm3
xorq -16(%r14), %rbx
vpxor %ymm4, %ymm10, %ymm2
vpxor -128(%rsp), %ymm8, %ymm4
xorq 24(%r14), %rbx
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
xorq -88(%r14), %rbp
vpsllq $58, %ymm6, %ymm6
xorq -48(%r14), %rbp
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
xorq -8(%r14), %rbp
vpsllq $44, %ymm4, %ymm4
vpor %ymm4, %ymm12, %ymm12
xorq 32(%r14), %rbp
vpxor -96(%rsp), %ymm9, %ymm1
vpandn %ymm12, %ymm6, %ymm4
xorq -80(%r14), %r12
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
xorq -40(%r14), %r12
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
xorq 0(%r14), %r12
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
xorq 40(%r14), %r12
vpandn %ymm6, %ymm3, %ymm6
vmovdqa %ymm1, 0(%rdi)
xorq -72(%r14), %r13
vpsrlq $41, %ymm2, %ymm1
vpsllq $23, %ymm2, %ymm2
xorq -32(%r14), %r13
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
xorq 8(%r14), %r13
vpxor %ymm1, %ymm6, %ymm6
xorq 48(%r14), %r13
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
xorq -64(%r14), %r8
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
xorq -24(%r14), %r8
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq 16(%r14), %r8
vpsrlq $17, %ymm6, %ymm4
xorq 56(%r14), %r8
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
rorxq $63, %rbp, %r11
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
xorq %r8, %r11
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
rorxq $63, %r12, %r10
vpxor 0(%rsp), %ymm11, %ymm7
vpandn %ymm4, %ymm6, %ymm1
xorq %rbx, %r10
vmovdqa %ymm2, -96(%rdi)
rorxq $63, %r13, %rcx
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm1, 64(%rdi)
xorq %rbp, %rcx
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
rorxq $63, %r8, %rdx
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
xorq %r12, %rdx
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
rorxq $63, %rbx, %r9
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
xorq %r13, %r9
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
movq -96(%r14), %rbx
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
xorq %r11, %rbx
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
movq -48(%r14), %rbp
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
xorq %r10, %rbp
vmovdqa %ymm6, 32(%rdi)
rorxq $20, %rbp, %rbp
vpxor %ymm6, %ymm12, %ymm7
vpxor %ymm0, %ymm15, %ymm6
movq 0(%r14), %r12
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
xorq %rcx, %r12
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
rorxq $21, %r12, %r12
vpxor %ymm1, %ymm3, %ymm3
movq 48(%r14), %r13
vpxor 96(%rsp), %ymm8, %ymm1
vpor %ymm5, %ymm6, %ymm6
xorq %rdx, %r13
vpsrlq $57, %ymm15, %ymm5
vpsllq $7, %ymm15, %ymm15
rorxq $43, %r13, %r13
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
movq 96(%r14), %r8
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
xorq %r9, %r8
vpsrlq $10, %ymm14, %ymm1
rorxq $50, %r8, %r8
vpsllq $54, %ymm14, %ymm14
vpor %ymm1, %ymm14, %ymm1
andnq %r13, %r12, %rax
vpsrlq $5, %ymm12, %ymm14
vpsllq $59, %ymm12, %ymm12
xorq %rbp, %rax
vpor %ymm12, %ymm14, %ymm12
vpandn %ymm5, %ymm15, %ymm14
movq %rax, -88(%r15)
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
andnq %r8, %r13, %rax
vmovdqa %ymm14, 480(%rdi)
xorq %r12, %rax
vpxor %ymm3, %ymm14, %ymm14
vpandn %ymm1, %ymm5, %ymm3
movq %rax, -80(%r15)
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
andnq %rbx, %r8, %rax
vmovdqa %ymm3, 352(%rdi)
vpandn %ymm12, %ymm1, %ymm3
xorq %r13, %rax
vpxor %ymm5, %ymm3, %ymm5
vpandn %ymm6, %ymm12, %ymm3
movq %rax, -72(%r15)
vpxor %ymm1, %ymm3, %ymm1
andnq %rbp, %rbx, %rax
vmovdqa %ymm1, 416(%rdi)
vpandn %ymm15, %ymm6, %ymm1
xorq %r8, %rax
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
movq %rax, -64(%r15)
vpxor %ymm13, %ymm8, %ymm1
vpsrlq $12, %ymm6, %ymm13
andnq %r12, %rbp, %rax
vpsllq $52, %ymm6, %ymm6
xorq %rbx, %rax
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
xorq 64(%rsi), %rax
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
movq %rax, -96(%r15)
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
movq -72(%r14), %rbx
vpxor 192(%rsp), %ymm10, %ymm5
vpor %ymm1, %ymm6, %ymm6
xorq %rdx, %rbx
vpsrlq $19, %ymm15, %ymm1
rorxq $36, %rbx, %rbx
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
movq -24(%r14), %rbp
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
xorq %r9, %rbp
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
rorxq $44, %rbp, %rbp
vpsllq $50, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
movq -16(%r14), %r12
vpsrlq $59, %ymm4, %ymm15
xorq %r11, %r12
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
rorxq $61, %r12, %r12
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
movq 32(%r14), %r13
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
xorq %r10, %r13
vpandn %ymm5, %ymm1, %ymm3
vpxor %ymm6, %ymm3, %ymm3
rorxq $19, %r13, %r13
vmovdqa %ymm3, 320(%rdi)
movq 80(%r14), %r8
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
xorq %rcx, %r8
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
rorxq $3, %r8, %r8
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
andnq %r12, %rbp, %rax
vpandn %ymm6, %ymm13, %ymm2
xorq %rbx, %rax
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
movq %rax, -56(%r15)
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
andnq %r13, %r12, %rax
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
xorq %rbp, %rax
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
movq %rax, -48(%r15)
vpsllq $42, %ymm10, %ymm10
andnq %r8, %r13, %rax
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
xorq %r12, %rax
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
movq %rax, -40(%r15)
vpsrlq $29, %ymm0, %ymm10
vpsrlq $45, %ymm13, %ymm0
andnq %rbx, %r8, %rax
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
xorq %r13, %rax
vpsrlq $43, %ymm6, %ymm10
movq %rax, -32(%r15)
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
andnq %rbp, %rbx, %rax
vpsrlq $18, %ymm9, %ymm13
vpsllq $46, %ymm9, %ymm9
xorq %r8, %rax
vpor %ymm6, %ymm10, %ymm6
vpor %ymm13, %ymm9, %ymm10
movq %rax, -24(%r15)
vpandn %ymm0, %ymm8, %ymm13
movq -88(%r14), %rbx
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
xorq %r10, %rbx
vpxor %ymm7, %ymm13, %ymm9
vpandn %ymm6, %ymm0, %ymm7
rorxq $63, %rbx, %rbx
vpxor %ymm7, %ymm8, %ymm7
vpxor 416(%rdi), %ymm15, %ymm15
movq -40(%r14), %rbp
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
xorq %rcx, %rbp
vpandn %ymm10, %ymm6, %ymm7
rorxq $58, %rbp, %rbp
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
movq 8(%r14), %r12
vpandn %ymm11, %ymm10, %ymm15
vpandn %ymm8, %ymm11, %ymm11
xorq %rdx, %r12
vpxor %ymm6, %ymm15, %ymm15
vpxor 0(%rdi), %ymm3, %ymm3
rorxq $39, %r12, %r12
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
movq 56(%r14), %r13
vpxor %ymm6, %ymm3, %ymm8
xorq %r9, %r13
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
rorxq $56, %r13, %r13
vpsrlq $63, %ymm9, %ymm11
vpor %ymm3, %ymm10, %ymm3
movq 64(%r14), %r8
vpxor %ymm1, %ymm3, %ymm10
vpaddq %ymm9, %ymm9, %ymm3
xorq %r11, %r8
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
rorxq $46, %r8, %r8
vpsrlq $63, %ymm0, %ymm3
andnq %r12, %rbp, %rax
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
xorq %rbx, %rax
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm3, %ymm9, %ymm9
movq %rax, -16(%r15)
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
andnq %r13, %r12, %rax
vpxor %ymm0, %ymm2, %ymm0
xorq %rbp, %rax
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
movq %rax, -8(%r15)
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
andnq %r8, %r13, %rax
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
xorq %r12, %rax
vpxor %ymm4, %ymm10, %ymm6
vpsrlq $7, %ymm1, %ymm4
movq %rax, 0(%r15)
vpsllq $57, %ymm1, %ymm1
andnq %rbx, %r8, %rax
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq %r13, %rax
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
movq %rax, 8(%r15)
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
andnq %rbp, %rbx, %rax
vpsllq $36, %ymm2, %ymm2
vpor %ymm4, %ymm2, %ymm2
xorq %r8, %rax
vpxor 64(%rdi), %ymm9, %ymm12
movq %rax, 16(%r15)
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
movq -64(%r14), %rbx
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
xorq %r9, %rbx
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
rorxq $37, %rbx, %rbx
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
movq -56(%r14), %rbp
vpsllq $15, %ymm6, %ymm6
xorq %r11, %rbp
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
rorxq $28, %rbp, %rbp
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
movq -8(%r14), %r12
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
xorq %r10, %r12
vpxor %ymm4, %ymm2, %ymm2
rorxq $54, %r12, %r12
vpxor 160(%rdi), %ymm11, %ymm4
vpxor %ymm1, %ymm6, %ymm3
movq 40(%r14), %r13
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
xorq %rcx, %r13
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
rorxq $49, %r13, %r13
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
movq 88(%r14), %r8
vpsllq $39, %ymm1, %ymm1
xorq %rdx, %r8
vpor %ymm1, %ymm4, %ymm1
vpsrlq $47, %ymm7, %ymm4
rorxq $8, %r8, %r8
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
andnq %r12, %rbp, %rax
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
xorq %rbx, %rax
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
movq %rax, 24(%r15)
vpxor %ymm4, %ymm2, %ymm4
andnq %r13, %r12, %rax
vpsrlq $31, %ymm6, %ymm2
vpsllq $33, %ymm6, %ymm6
xorq %rbp, %rax
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
movq %rax, 32(%r15)
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
andnq %r8, %r13, %rax
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
xorq %r12, %rax
vpxor %ymm7, %ymm14, %ymm14
movq %rax, 40(%r15)
vpandn %ymm3, %ymm6, %ymm7
vpandn %ymm1, %ymm3, %ymm3
andnq %rbx, %r8, %rax
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
xorq %r13, %rax
vpxor %ymm0, %ymm15, %ymm3
vmovdqa %ymm1, 96(%rsp)
movq %rax, 48(%r15)
vpxor %ymm1, %ymm12, %ymm6
andnq %rbp, %rbx, %rax
vpxor 0(%rdi), %ymm11, %ymm1
vpsrlq $36, %ymm3, %ymm12
xorq %r8, %rax
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
movq %rax, 56(%r15)
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
xorq -80(%r14), %rcx
vpsllq $63, %ymm1, %ymm1
vpxor %ymm2, %ymm7, %ymm2
rorxq $2, %rcx, %rcx
vpxor 32(%rdi), %ymm8, %ymm7
xorq -32(%r14), %rdx
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
rorxq $9, %rdx, %rdx
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
xorq 16(%r14), %r9
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
rorxq $25, %r9, %r9
vpsrlq $13, %ymm5, %ymm15
vpsllq $51, %ymm5, %ymm5
xorq 24(%r14), %r11
vpor %ymm5, %ymm15, %ymm5
rorxq $23, %r11, %rax
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
xorq 72(%r14), %r10
vpxor %ymm12, %ymm15, %ymm15
vmovdqa %ymm15, 256(%rsp)
rorxq $62, %r10, %r10
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
andnq %r9, %rdx, %rbx
vpxor %ymm2, %ymm3, %ymm2
xorq %rcx, %rbx
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
movq %rbx, 64(%r15)
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
andnq %rax, %r9, %rbp
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
xorq %rdx, %rbp
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
movq %rbp, 72(%r15)
vpxor %ymm1, %ymm5, %ymm12
andnq %r10, %rax, %r12
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
xorq %r9, %r12
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
movq %r12, 80(%r15)
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
andnq %rcx, %r10, %r13
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
xorq %rax, %r13
vpsrlq $10, %ymm14, %ymm1
movq %r13, 88(%r15)
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
andnq %rdx, %rcx, %r8
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
xorq %r10, %r8
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
movq %r8, 96(%r15)
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq %r14, %rax
vpor %ymm5, %ymm14, %ymm5
movq %r15, %r14
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
movq %rax, %r15
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
xorq -96(%r14), %rbx
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
xorq -56(%r14), %rbx
vpandn %ymm5, %ymm1, %ymm14
xorq -16(%r14), %rbx
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
xorq 24(%r14), %rbx
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
xorq -88(%r14), %rbp
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
xorq -48(%r14), %rbp
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
xorq -8(%r14), %rbp
vpandn %ymm4, %ymm7, %ymm14
xorq 32(%r14), %rbp
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
xorq -80(%r14), %r12
vpandn %ymm13, %ymm4, %ymm5
vpandn %ymm1, %ymm13, %ymm13
xorq -40(%r14), %r12
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
xorq 0(%r14), %r12
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
xorq 40(%r14), %r12
vpxor %ymm4, %ymm13, %ymm4
xorq -72(%r14), %r13
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
xorq -32(%r14), %r13
vpor %ymm9, %ymm8, %ymm10
vpsrlq $37, %ymm0, %ymm8
xorq 8(%r14), %r13
vpsllq $27, %ymm0, %ymm0
vpor %ymm0, %ymm8, %ymm9
xorq 48(%r14), %r13
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
xorq -64(%r14), %r8
vpor %ymm0, %ymm8, %ymm15
xorq -24(%r14), %r8
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
xorq 16(%r14), %r8
vpxor %ymm7, %ymm5, %ymm5
vpor %ymm0, %ymm8, %ymm0
xorq 56(%r14), %r8
vpsrlq $26, %ymm13, %ymm8
vpsllq $38, %ymm13, %ymm13
rorxq $63, %rbp, %r11
vpxor %ymm5, %ymm6, %ymm7
xorq %r8, %r11
vpor %ymm8, %ymm13, %ymm11
vpandn %ymm0, %ymm15, %ymm8
rorxq $63, %r12, %r10
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
xorq %rbx, %r10
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
rorxq $63, %r13, %rcx
vpandn %ymm11, %ymm0, %ymm7
vpxor -32(%rsp), %ymm3, %ymm6
xorq %rbp, %rcx
vpxor %ymm7, %ymm15, %ymm7
rorxq $63, %r8, %rdx
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
xorq %r12, %rdx
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
rorxq $63, %rbx, %r9
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
xorq %r13, %r9
vpandn %ymm9, %ymm10, %ymm6
vpaddq %ymm0, %ymm0, %ymm10
movq -96(%r14), %rbx
vpsrlq $63, %ymm0, %ymm9
xorq %r11, %rbx
vpxor 192(%rsp), %ymm3, %ymm3
vpxor %ymm2, %ymm13, %ymm2
movq -48(%r14), %rbp
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
xorq %r10, %rbp
vpxor 128(%rsp), %ymm3, %ymm3
vpaddq %ymm2, %ymm2, %ymm9
rorxq $20, %rbp, %rbp
vpxor %ymm8, %ymm11, %ymm10
vpsrlq $63, %ymm2, %ymm11
movq 0(%r14), %r12
vpxor %ymm7, %ymm3, %ymm3
xorq %rcx, %r12
vpor %ymm11, %ymm9, %ymm11
vpsrlq $63, %ymm3, %ymm9
rorxq $21, %r12, %r12
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
movq 48(%r14), %r13
vpxor %ymm1, %ymm6, %ymm1
vpor %ymm0, %ymm9, %ymm9
xorq %rdx, %r13
vpaddq %ymm1, %ymm1, %ymm0
rorxq $43, %r13, %r13
vpxor %ymm2, %ymm9, %ymm9
vpsrlq $63, %ymm1, %ymm2
movq 96(%r14), %r8
vpor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm8, %ymm2
xorq %r9, %r8
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
rorxq $50, %r8, %r8
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm1, %ymm2, %ymm8
andnq %r13, %r12, %rax
vpxor %ymm0, %ymm12, %ymm3
xorq %rbp, %rax
vpxor %ymm6, %ymm11, %ymm6
vpsrlq $63, %ymm3, %ymm12
movq %rax, -88(%r15)
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
andnq %r8, %r13, %rax
vpxor -128(%rsp), %ymm8, %ymm4
vpor %ymm3, %ymm12, %ymm3
xorq %r12, %rax
vpsrlq $6, %ymm6, %ymm12
vpsllq $58, %ymm6, %ymm6
movq %rax, -80(%r15)
vpor %ymm6, %ymm12, %ymm6
andnq %rbx, %r8, %rax
vpsrlq $20, %ymm4, %ymm12
vpsllq $44, %ymm4, %ymm4
xorq %r13, %rax
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
movq %rax, -72(%r15)
vpandn %ymm12, %ymm6, %ymm4
vpxor %ymm3, %ymm4, %ymm4
andnq %rbp, %rbx, %rax
vmovdqa %ymm4, -32(%rdi)
xorq %r8, %rax
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
vpandn %ymm4, %ymm12, %ymm1
movq %rax, -64(%r15)
vpxor %ymm1, %ymm6, %ymm1
vpandn %ymm6, %ymm3, %ymm6
andnq %r12, %rbp, %rax
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
xorq %rbx, %rax
vpsllq $23, %ymm2, %ymm2
vpor %ymm1, %ymm2, %ymm1
xorq 64(%rsi), %rax
vpandn %ymm1, %ymm4, %ymm2
movq %rax, -96(%r15)
vpxor %ymm1, %ymm6, %ymm6
vpxor %ymm2, %ymm12, %ymm12
movq -72(%r14), %rbx
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
xorq %rdx, %rbx
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
rorxq $36, %rbx, %rbx
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
movq -24(%r14), %rbp
vpsllq $47, %ymm6, %ymm6
xorq %r9, %rbp
vpor %ymm4, %ymm6, %ymm6
vpsrlq $39, %ymm1, %ymm4
rorxq $44, %rbp, %rbp
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
movq -16(%r14), %r12
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
xorq %r11, %r12
vpandn %ymm4, %ymm6, %ymm1
vmovdqa %ymm2, -96(%rdi)
rorxq $61, %r12, %r12
vpxor %ymm1, %ymm7, %ymm1
movq 32(%r14), %r13
vmovdqa %ymm1, 64(%rdi)
vpxor %ymm1, %ymm2, %ymm2
xorq %r10, %r13
vpsrlq $23, %ymm3, %ymm1
vpsllq $41, %ymm3, %ymm3
rorxq $19, %r13, %r13
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
movq 80(%r14), %r8
vpandn %ymm1, %ymm4, %ymm3
xorq %rcx, %r8
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
rorxq $3, %r8, %r8
vpandn %ymm6, %ymm7, %ymm6
vpxor 32(%rsi), %ymm12, %ymm12
andnq %r12, %rbp, %rax
vmovdqa %ymm3, 96(%rdi)
vpandn %ymm14, %ymm1, %ymm3
xorq %rbx, %rax
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
movq %rax, -56(%r15)
vpandn %ymm7, %ymm14, %ymm3
andnq %r13, %r12, %rax
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
xorq %rbp, %rax
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
movq %rax, -48(%r15)
vpxor %ymm5, %ymm9, %ymm14
vpsrlq $28, %ymm6, %ymm5
andnq %r8, %r13, %rax
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
xorq %r12, %rax
vpxor 96(%rsp), %ymm8, %ymm1
movq %rax, -40(%r15)
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
andnq %rbx, %r8, %rax
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
xorq %r13, %rax
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
movq %rax, -32(%r15)
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
andnq %rbp, %rbx, %rax
vpsllq $54, %ymm14, %ymm14
xorq %r8, %rax
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
movq %rax, -24(%r15)
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
movq -88(%r14), %rbx
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
xorq %r10, %rbx
vpxor %ymm6, %ymm14, %ymm14
rorxq $63, %rbx, %rbx
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
movq -40(%r14), %rbp
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
xorq %rcx, %rbp
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
rorxq $58, %rbp, %rbp
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
movq 8(%r14), %r12
vpandn %ymm6, %ymm12, %ymm3
xorq %rdx, %r12
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
rorxq $39, %r12, %r12
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
movq 56(%r14), %r13
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
xorq %r9, %r13
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
rorxq $56, %r13, %r13
vpxor 160(%rsp), %ymm9, %ymm15
movq 64(%r14), %r8
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
xorq %r11, %r8
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
rorxq $46, %r8, %r8
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
andnq %r12, %rbp, %rax
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
xorq %rbx, %rax
vpsllq $45, %ymm15, %ymm15
movq %rax, -16(%r15)
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
andnq %r13, %r12, %rax
vpxor 224(%rsp), %ymm0, %ymm4
vpor %ymm1, %ymm15, %ymm1
xorq %rbp, %rax
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
movq %rax, -8(%r15)
vpor %ymm5, %ymm15, %ymm5
andnq %r8, %r13, %rax
vpsrlq $59, %ymm4, %ymm15
vpsllq $5, %ymm4, %ymm4
xorq %r12, %rax
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
movq %rax, 0(%r15)
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
andnq %rbx, %r8, %rax
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
xorq %r13, %rax
vpxor %ymm6, %ymm3, %ymm3
movq %rax, 8(%r15)
vmovdqa %ymm3, 320(%rdi)
vpxor %ymm3, %ymm14, %ymm3
andnq %rbp, %rbx, %rax
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
xorq %r8, %rax
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
movq %rax, 16(%r15)
vpxor %ymm5, %ymm2, %ymm1
vpandn %ymm6, %ymm13, %ymm2
movq -64(%r14), %rbx
vpxor 320(%rsp), %ymm10, %ymm10
xorq %r9, %rbx
vpxor %ymm4, %ymm2, %ymm4
vpxor 352(%rsp), %ymm0, %ymm0
rorxq $37, %rbx, %rbx
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
movq -56(%r14), %rbp
vpxor 96(%rdi), %ymm13, %ymm15
vpxor 384(%rsp), %ymm11, %ymm13
xorq %r11, %rbp
vpsrlq $22, %ymm10, %ymm11
rorxq $28, %rbp, %rbp
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
movq -8(%r14), %r12
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
xorq %r10, %r12
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
rorxq $54, %r12, %r12
vpsrlq $45, %ymm13, %ymm0
vpsllq $19, %ymm13, %ymm13
movq 40(%r14), %r13
vpor %ymm10, %ymm8, %ymm8
xorq %rcx, %r13
vpsrlq $43, %ymm6, %ymm10
vpsllq $21, %ymm6, %ymm6
rorxq $49, %r13, %r13
vpor %ymm0, %ymm13, %ymm0
vpsrlq $18, %ymm9, %ymm13
movq 88(%r14), %r8
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
xorq %rdx, %r8
vpor %ymm13, %ymm9, %ymm10
vpandn %ymm0, %ymm8, %ymm13
rorxq $8, %r8, %r8
vpxor %ymm7, %ymm14, %ymm7
andnq %r12, %rbp, %rax
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
xorq %rbx, %rax
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
movq %rax, 24(%r15)
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
andnq %r13, %r12, %rax
vmovdqa %ymm7, 544(%rdi)
vpandn %ymm10, %ymm6, %ymm7
xorq %rbp, %rax
vpxor %ymm0, %ymm7, %ymm7
movq %rax, 32(%r15)
vpxor %ymm7, %ymm15, %ymm0
vpandn %ymm11, %ymm10, %ymm15
andnq %r8, %r13, %rax
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
xorq %r12, %rax
vpxor 0(%rdi), %ymm3, %ymm3
vpxor %ymm10, %ymm11, %ymm6
movq %rax, 40(%r15)
vpxor %ymm2, %ymm15, %ymm2
andnq %rbx, %r8, %rax
vpxor %ymm6, %ymm3, %ymm8
vpaddq %ymm2, %ymm2, %ymm10
xorq %r13, %rax
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
movq %rax, 48(%r15)
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
andnq %rbp, %rbx, %rax
vpaddq %ymm9, %ymm9, %ymm3
vpor %ymm3, %ymm11, %ymm3
xorq %r8, %rax
vpxor %ymm2, %ymm3, %ymm11
movq %rax, 56(%r15)
vpsrlq $63, %ymm0, %ymm3
vpaddq %ymm0, %ymm0, %ymm2
xorq -80(%r14), %rcx
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
rorxq $2, %rcx, %rcx
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
xorq -32(%r14), %rdx
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
rorxq $9, %rdx, %rdx
vpsrlq $63, %ymm1, %ymm2
xorq 16(%r14), %r9
vpaddq %ymm1, %ymm1, %ymm1
vpor %ymm1, %ymm2, %ymm1
rorxq $25, %r9, %r9
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
xorq 24(%r14), %r11
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
rorxq $23, %r11, %rax
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
xorq 72(%r14), %r10
vpxor -128(%rdi), %ymm8, %ymm2
rorxq $62, %r10, %r10
vpor %ymm1, %ymm4, %ymm1
vpsrlq $14, %ymm3, %ymm4
andnq %r9, %rdx, %rbx
vpsllq $50, %ymm3, %ymm3
vpor %ymm4, %ymm3, %ymm3
xorq %rcx, %rbx
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
movq %rbx, 64(%r15)
vpor %ymm4, %ymm2, %ymm2
andnq %rax, %r9, %rbp
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
xorq %rdx, %rbp
vpxor %ymm1, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rsp)
movq %rbp, 72(%r15)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
vpandn %ymm4, %ymm2, %ymm12
andnq %r10, %rax, %r12
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
xorq %r9, %r12
vpsrlq $49, %ymm6, %ymm12
movq %r12, 80(%r15)
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
andnq %rcx, %r10, %r13
vpandn %ymm6, %ymm4, %ymm12
vpxor %ymm2, %ymm12, %ymm2
xorq %rax, %r13
vpxor 0(%rsi), %ymm2, %ymm12
vpandn %ymm1, %ymm6, %ymm2
movq %r13, 88(%r15)
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
andnq %rdx, %rcx, %r8
vpxor 160(%rdi), %ymm11, %ymm4
xorq %r10, %r8
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
movq %r8, 96(%r15)
vpxor %ymm7, %ymm10, %ymm6
vpxor 384(%rdi), %ymm9, %ymm7
movq %r14, %rax
vmovdqa %ymm3, 320(%rsp)
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
movq %r15, %r14
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
movq %rax, %r15
vpor %ymm1, %ymm4, %ymm1
xorq -96(%r14), %rbx
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
xorq -56(%r14), %rbx
vpor %ymm4, %ymm7, %ymm7
vpandn %ymm7, %ymm1, %ymm4
xorq -16(%r14), %rbx
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
xorq 24(%r14), %rbx
vmovdqa %ymm4, -96(%rsp)
xorq -88(%r14), %rbp
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
xorq -48(%r14), %rbp
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
xorq -8(%r14), %rbp
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
xorq 32(%r14), %rbp
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
xorq -80(%r14), %r12
vpandn %ymm6, %ymm2, %ymm14
xorq -40(%r14), %r12
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
xorq 0(%r14), %r12
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
xorq 40(%r14), %r12
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
xorq -72(%r14), %r13
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
xorq -32(%r14), %r13
vpxor 0(%rdi), %ymm11, %ymm1
xorq 8(%r14), %r13
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
xorq 48(%r14), %r13
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
xorq -64(%r14), %r8
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
xorq -24(%r14), %r8
vpxor %ymm2, %ymm7, %ymm2
xorq 16(%r14), %r8
vpxor 32(%rdi), %ymm8, %ymm7
vpxor 416(%rdi), %ymm10, %ymm5
xorq 56(%r14), %r8
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
rorxq $63, %rbp, %r11
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
xorq %r8, %r11
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
rorxq $63, %r12, %r10
vpsllq $51, %ymm5, %ymm5
xorq %rbx, %r10
vpor %ymm5, %ymm15, %ymm5
vpandn %ymm7, %ymm3, %ymm15
rorxq $63, %r13, %rcx
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
xorq %rbp, %rcx
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
rorxq $63, %r8, %rdx
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
xorq %r12, %rdx
vmovdqa %ymm2, 416(%rsp)
rorxq $63, %rbx, %r9
vpxor %ymm2, %ymm6, %ymm2
vpandn %ymm5, %ymm1, %ymm6
xorq %r13, %r9
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
movq -96(%r14), %rbx
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
xorq %r11, %rbx
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
movq -48(%r14), %rbp
vpxor %ymm12, %ymm14, %ymm3
xorq %r10, %rbp
vpxor %ymm13, %ymm8, %ymm14
vpxor 480(%rdi), %ymm11, %ymm13
rorxq $20, %rbp, %rbp
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
movq 0(%r14), %r12
vpsllq $44, %ymm13, %ymm13
vmovdqa %ymm7, 128(%rsp)
xorq %rcx, %r12
vpor %ymm1, %ymm13, %ymm13
rorxq $21, %r12, %r12
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
movq 48(%r14), %r13
vpxor 96(%rdi), %ymm10, %ymm7
vpor %ymm1, %ymm14, %ymm1
xorq %rdx, %r13
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
rorxq $43, %r13, %r13
vmovdqa %ymm6, 32(%rsp)
vpxor %ymm6, %ymm4, %ymm6
movq 96(%r14), %r8
vpxor 288(%rdi), %ymm0, %ymm4
xorq %r9, %r8
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
rorxq $50, %r8, %r8
vpsllq $42, %ymm7, %ymm7
vpor %ymm7, %ymm14, %ymm7
andnq %r13, %r12, %rax
vpsrlq $3, %ymm4, %ymm14
vpsllq $61, %ymm4, %ymm4
xorq %rbp, %rax
vpor %ymm4, %ymm14, %ymm4
vpandn %ymm5, %ymm1, %ymm14
movq %rax, -88(%r15)
vpxor %ymm13, %ymm14, %ymm14
andnq %r8, %r13, %rax
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
xorq %r12, %rax
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
movq %rax, -80(%r15)
vpxor -64(%rdi), %ymm10, %ymm10
vmovdqa %ymm14, 384(%rsp)
andnq %rbx, %r8, %rax
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
xorq %r13, %rax
vpxor 128(%rdi), %ymm0, %ymm0
movq %rax, -72(%r15)
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
andnq %rbp, %rbx, %rax
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
xorq %r8, %rax
vpxor 320(%rdi), %ymm11, %ymm15
vpxor 352(%rdi), %ymm8, %ymm11
movq %rax, -64(%r15)
vpsllq $34, %ymm10, %ymm8
andnq %r12, %rbp, %rax
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
xorq %rbx, %rax
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq 64(%rsi), %rax
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
movq %rax, -96(%r15)
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
movq -72(%r14), %rbx
vpsrlq $53, %ymm15, %ymm0
xorq %rdx, %rbx
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
rorxq $36, %rbx, %rbx
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
movq -24(%r14), %rbp
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
xorq %r9, %rbp
vpsllq $38, %ymm13, %ymm13
vpxor %ymm5, %ymm6, %ymm7
rorxq $44, %rbp, %rbp
vpor %ymm8, %ymm13, %ymm11
movq -16(%r14), %r12
vpandn %ymm0, %ymm15, %ymm8
vpxor %ymm9, %ymm8, %ymm8
xorq %r11, %r12
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
rorxq $61, %r12, %r12
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
movq 32(%r14), %r13
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
xorq %r10, %r13
vpandn %ymm10, %ymm11, %ymm15
rorxq $19, %r13, %r13
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
movq 80(%r14), %r8
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
xorq %rcx, %r8
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
rorxq $3, %r8, %r8
vpaddq %ymm0, %ymm0, %ymm10
andnq %r12, %rbp, %rax
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
xorq %rbx, %rax
vpxor %ymm2, %ymm13, %ymm2
vpxor %ymm6, %ymm11, %ymm6
movq %rax, -56(%r15)
vpor %ymm9, %ymm10, %ymm11
vpxor 128(%rsp), %ymm3, %ymm3
andnq %r13, %r12, %rax
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
xorq %rbp, %rax
vpsrlq $63, %ymm2, %ymm11
movq %rax, -48(%r15)
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
andnq %r8, %r13, %rax
vpsrlq $63, %ymm3, %ymm9
vpxor %ymm0, %ymm11, %ymm11
xorq %r12, %rax
vpaddq %ymm3, %ymm3, %ymm0
vpxor %ymm1, %ymm6, %ymm1
movq %rax, -40(%r15)
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
andnq %rbx, %r8, %rax
vpxor %ymm2, %ymm9, %ymm9
xorq %r13, %rax
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
movq %rax, -32(%r15)
vpsrlq $63, %ymm8, %ymm2
vpxor %ymm0, %ymm3, %ymm0
andnq %rbp, %rbx, %rax
vpaddq %ymm8, %ymm8, %ymm3
vpor %ymm2, %ymm3, %ymm2
xorq %r8, %rax
vpxor %ymm1, %ymm2, %ymm8
movq %rax, -24(%r15)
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
.globl r75
r75:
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
movq -88(%r14), %rbx
vpsrlq $63, %ymm3, %ymm12
xorq %r10, %rbx
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
rorxq $63, %rbx, %rbx
vpxor -128(%rsp), %ymm8, %ymm4
movq -40(%r14), %rbp
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
xorq %rcx, %rbp
vpsllq $58, %ymm6, %ymm6
rorxq $58, %rbp, %rbp
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
movq 8(%r14), %r12
vpsllq $44, %ymm4, %ymm4
xorq %rdx, %r12
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
rorxq $39, %r12, %r12
vpandn %ymm12, %ymm6, %ymm4
movq 56(%r14), %r13
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
xorq %r9, %r13
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
rorxq $56, %r13, %r13
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
movq 64(%r14), %r8
vpandn %ymm6, %ymm3, %ymm6
xorq %r11, %r8
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
rorxq $46, %r8, %r8
vpsllq $23, %ymm2, %ymm2
andnq %r12, %rbp, %rax
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
xorq %rbx, %rax
vpxor %ymm1, %ymm6, %ymm6
movq %rax, -16(%r15)
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
andnq %r13, %r12, %rax
vmovdqa %ymm6, -64(%rdi)
xorq %rbp, %rax
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
movq %rax, -8(%r15)
vpxor %ymm4, %ymm2, %ymm2
andnq %r8, %r13, %rax
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
xorq %r12, %rax
vpor %ymm4, %ymm6, %ymm6
movq %rax, 0(%r15)
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
andnq %rbx, %r8, %rax
vpxor %ymm7, %ymm10, %ymm3
xorq %r13, %rax
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
movq %rax, 8(%r15)
vpandn %ymm4, %ymm6, %ymm1
andnq %rbp, %rbx, %rax
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
xorq %r8, %rax
vmovdqa %ymm1, 64(%rdi)
movq %rax, 16(%r15)
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
movq -64(%r14), %rbx
vpsllq $41, %ymm3, %ymm3
xorq %r9, %rbx
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
rorxq $37, %rbx, %rbx
vpandn %ymm1, %ymm4, %ymm3
movq -56(%r14), %rbp
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
xorq %r11, %rbp
vpandn %ymm6, %ymm7, %ymm6
rorxq $28, %rbp, %rbp
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
movq -8(%r14), %r12
vpandn %ymm14, %ymm1, %ymm3
xorq %r10, %r12
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
rorxq $54, %r12, %r12
vpandn %ymm7, %ymm14, %ymm3
movq 40(%r14), %r13
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
xorq %rcx, %r13
vpxor %ymm0, %ymm15, %ymm6
rorxq $49, %r13, %r13
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
movq 88(%r14), %r8
vpsrlq $28, %ymm6, %ymm5
xorq %rdx, %r8
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
rorxq $8, %r8, %r8
vpxor 96(%rsp), %ymm8, %ymm1
andnq %r12, %rbp, %rax
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
xorq %rbx, %rax
vpsllq $7, %ymm15, %ymm15
movq %rax, 24(%r15)
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
andnq %r13, %r12, %rax
vpor %ymm5, %ymm15, %ymm15
xorq %rbp, %rax
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
movq %rax, 32(%r15)
vpsllq $54, %ymm14, %ymm14
andnq %r8, %r13, %rax
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
xorq %r12, %rax
vpsllq $59, %ymm12, %ymm12
movq %rax, 40(%r15)
vpor %ymm12, %ymm14, %ymm12
andnq %rbx, %r8, %rax
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
xorq %r13, %rax
vpxor %ymm6, %ymm14, %ymm14
movq %rax, 48(%r15)
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
andnq %rbp, %rbx, %rax
vpandn %ymm1, %ymm5, %ymm3
xorq %r8, %rax
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
movq %rax, 56(%r15)
vmovdqa %ymm3, 352(%rdi)
xorq -80(%r14), %rcx
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
rorxq $2, %rcx, %rcx
vpandn %ymm6, %ymm12, %ymm3
xorq -32(%r14), %rdx
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
rorxq $9, %rdx, %rdx
vpandn %ymm15, %ymm6, %ymm1
xorq 16(%r14), %r9
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
rorxq $25, %r9, %r9
vpxor %ymm13, %ymm8, %ymm1
xorq 24(%r14), %r11
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
rorxq $23, %r11, %rax
vpxor 160(%rsp), %ymm9, %ymm15
xorq 72(%r14), %r10
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
rorxq $62, %r10, %r10
vpsllq $62, %ymm1, %ymm1
andnq %r9, %rdx, %rbx
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
xorq %rcx, %rbx
vpxor 192(%rsp), %ymm10, %ymm5
movq %rbx, 64(%r15)
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
andnq %rax, %r9, %rbp
vpsllq $45, %ymm15, %ymm15
xorq %rdx, %rbp
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
movq %rbp, 72(%r15)
vpxor 224(%rsp), %ymm0, %ymm4
andnq %r10, %rax, %r12
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
xorq %r9, %r12
vpsllq $50, %ymm5, %ymm5
movq %r12, 80(%r15)
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
andnq %rcx, %r10, %r13
vpsllq $5, %ymm4, %ymm4
xorq %rax, %r13
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
movq %r13, 88(%r15)
vpxor %ymm13, %ymm15, %ymm15
andnq %rdx, %rcx, %r8
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
xorq %r10, %r8
vpandn %ymm5, %ymm1, %ymm3
movq %r8, 96(%r15)
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
movq %r14, %rax
vpxor %ymm3, %ymm14, %ymm3
movq %r15, %r14
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
movq %rax, %r15
vpandn %ymm13, %ymm4, %ymm1
xorq -96(%r14), %rbx
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
xorq -56(%r14), %rbx
vpandn %ymm6, %ymm13, %ymm2
xorq -16(%r14), %rbx
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
xorq 24(%r14), %rbx
vpxor 352(%rsp), %ymm0, %ymm0
xorq -88(%r14), %rbp
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
xorq -48(%r14), %rbp
vpxor 96(%rdi), %ymm13, %ymm15
xorq -8(%r14), %rbp
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq 32(%r14), %rbp
vpsllq $42, %ymm10, %ymm10
xorq -80(%r14), %r12
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
xorq -40(%r14), %r12
vpsllq $35, %ymm0, %ymm8
xorq 0(%r14), %r12
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
xorq 40(%r14), %r12
vpsrlq $45, %ymm13, %ymm0
xorq -72(%r14), %r13
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
xorq -32(%r14), %r13
vpsrlq $43, %ymm6, %ymm10
xorq 8(%r14), %r13
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
xorq 48(%r14), %r13
vpsrlq $18, %ymm9, %ymm13
xorq -64(%r14), %r8
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
xorq -24(%r14), %r8
vpor %ymm13, %ymm9, %ymm10
xorq 16(%r14), %r8
vpandn %ymm0, %ymm8, %ymm13
xorq 56(%r14), %r8
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
rorxq $63, %rbp, %r11
vpxor %ymm7, %ymm13, %ymm9
xorq %r8, %r11
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
rorxq $63, %r12, %r10
vpxor 416(%rdi), %ymm15, %ymm15
xorq %rbx, %r10
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
rorxq $63, %r13, %rcx
vpandn %ymm10, %ymm6, %ymm7
xorq %rbp, %rcx
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
rorxq $63, %r8, %rdx
vpandn %ymm11, %ymm10, %ymm15
xorq %r12, %rdx
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
rorxq $63, %rbx, %r9
vpxor 0(%rdi), %ymm3, %ymm3
xorq %r13, %r9
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
movq -96(%r14), %rbx
vpxor %ymm6, %ymm3, %ymm8
xorq %r11, %rbx
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
movq -48(%r14), %rbp
vpsrlq $63, %ymm9, %ymm11
xorq %r10, %rbp
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
rorxq $20, %rbp, %rbp
vpaddq %ymm9, %ymm9, %ymm3
movq 0(%r14), %r12
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
xorq %rcx, %r12
vpsrlq $63, %ymm0, %ymm3
rorxq $21, %r12, %r12
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
movq 48(%r14), %r13
vpsrlq $63, %ymm8, %ymm2
xorq %rdx, %r13
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
rorxq $43, %r13, %r13
vpor %ymm2, %ymm3, %ymm2
movq 96(%r14), %r8
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
xorq %r9, %r8
vpaddq %ymm1, %ymm1, %ymm1
rorxq $50, %r8, %r8
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
andnq %r13, %r12, %rax
vpxor %ymm0, %ymm12, %ymm1
xorq %rbp, %rax
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
movq %rax, -88(%r15)
vpsrlq $7, %ymm1, %ymm4
andnq %r8, %r13, %rax
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
xorq %r12, %rax
vpor %ymm1, %ymm4, %ymm1
movq %rax, -80(%r15)
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
andnq %rbx, %r8, %rax
vpor %ymm4, %ymm3, %ymm3
xorq %r13, %rax
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
movq %rax, -72(%r15)
vpor %ymm4, %ymm2, %ymm2
andnq %rbp, %rbx, %rax
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
xorq %r8, %rax
vpxor %ymm1, %ymm4, %ymm4
movq %rax, -64(%r15)
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm2, %ymm12
xorq %rbx, %rax
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
xorq 64(%rsi), %rax
vpsrlq $49, %ymm6, %ymm12
movq %rax, -96(%r15)
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
movq -72(%r14), %rbx
vpandn %ymm6, %ymm4, %ymm12
xorq %rdx, %rbx
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
rorxq $36, %rbx, %rbx
vpandn %ymm1, %ymm6, %ymm2
movq -24(%r14), %rbp
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq %r9, %rbp
vpxor 160(%rdi), %ymm11, %ymm4
rorxq $44, %rbp, %rbp
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
movq -16(%r14), %r12
vpxor %ymm7, %ymm10, %ymm6
xorq %r11, %r12
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
rorxq $61, %r12, %r12
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
movq 32(%r14), %r13
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
xorq %r10, %r13
vpor %ymm1, %ymm4, %ymm1
rorxq $19, %r13, %r13
vpsrlq $47, %ymm7, %ymm4
movq 80(%r14), %r8
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
xorq %rcx, %r8
vpandn %ymm7, %ymm1, %ymm4
rorxq $3, %r8, %r8
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
andnq %r12, %rbp, %rax
vmovdqa %ymm4, -96(%rsp)
xorq %rbx, %rax
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
movq %rax, -56(%r15)
vpsllq $33, %ymm6, %ymm6
andnq %r13, %r12, %rax
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
xorq %rbp, %rax
vpandn %ymm2, %ymm7, %ymm14
movq %rax, -48(%r15)
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
andnq %r8, %r13, %rax
vpandn %ymm6, %ymm2, %ymm14
xorq %r12, %rax
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
movq %rax, -40(%r15)
vpandn %ymm1, %ymm3, %ymm3
andnq %rbx, %r8, %rax
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
xorq %r13, %rax
vpxor %ymm0, %ymm15, %ymm3
movq %rax, -32(%r15)
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
andnq %rbp, %rbx, %rax
vpxor 0(%rdi), %ymm11, %ymm1
xorq %r8, %rax
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
movq %rax, -24(%r15)
vpxor %ymm5, %ymm9, %ymm15
movq -88(%r14), %rbx
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
xorq %r10, %rbx
vpsllq $63, %ymm1, %ymm1
rorxq $63, %rbx, %rbx
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
movq -40(%r14), %rbp
vpxor 416(%rdi), %ymm10, %ymm5
xorq %rcx, %rbp
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
rorxq $58, %rbp, %rbp
vpsllq $46, %ymm15, %ymm15
movq 8(%r14), %r12
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
xorq %rdx, %r12
vpsrlq $13, %ymm5, %ymm15
rorxq $39, %r12, %r12
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
movq 56(%r14), %r13
vpandn %ymm7, %ymm3, %ymm15
xorq %r9, %r13
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
rorxq $56, %r13, %r13
vmovdqa %ymm15, 256(%rsp)
movq 64(%r14), %r8
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
xorq %r11, %r8
vpxor %ymm2, %ymm3, %ymm2
rorxq $46, %r8, %r8
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
andnq %r12, %rbp, %rax
vpandn %ymm5, %ymm1, %ymm6
xorq %rbx, %rax
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
movq %rax, -16(%r15)
vpxor %ymm1, %ymm7, %ymm7
andnq %r13, %r12, %rax
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
xorq %rbp, %rax
vpxor %ymm1, %ymm5, %ymm12
movq %rax, -8(%r15)
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
andnq %r8, %r13, %rax
vpxor 480(%rdi), %ymm11, %ymm13
xorq %r12, %rax
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
movq %rax, 0(%r15)
vpsllq $44, %ymm13, %ymm13
andnq %rbx, %r8, %rax
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
xorq %r13, %rax
vpsrlq $10, %ymm14, %ymm1
movq %rax, 8(%r15)
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
andnq %rbp, %rbx, %rax
vpor %ymm1, %ymm14, %ymm1
xorq %r8, %rax
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
movq %rax, 16(%r15)
vmovdqa %ymm6, 32(%rsp)
movq -64(%r14), %rbx
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
xorq %r9, %rbx
vpor %ymm5, %ymm14, %ymm5
rorxq $37, %rbx, %rbx
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
movq -56(%r14), %rbp
vpor %ymm7, %ymm14, %ymm7
xorq %r11, %rbp
vpsrlq $3, %ymm4, %ymm14
rorxq $28, %rbp, %rbp
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
movq -8(%r14), %r12
vpandn %ymm5, %ymm1, %ymm14
xorq %r10, %r12
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
rorxq $54, %r12, %r12
vpxor %ymm3, %ymm14, %ymm3
movq 40(%r14), %r13
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
xorq %rcx, %r13
vpxor -64(%rdi), %ymm10, %ymm10
rorxq $49, %r13, %r13
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
movq 88(%r14), %r8
vpandn %ymm4, %ymm7, %ymm14
xorq %rdx, %r8
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
rorxq $8, %r8, %r8
vpandn %ymm13, %ymm4, %ymm5
andnq %r12, %rbp, %rax
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
xorq %rbx, %rax
vpxor 320(%rdi), %ymm11, %ymm15
movq %rax, 24(%r15)
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
andnq %r13, %r12, %rax
vpxor %ymm4, %ymm13, %ymm4
xorq %rbp, %rax
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
movq %rax, 32(%r15)
vpor %ymm9, %ymm8, %ymm10
andnq %r8, %r13, %rax
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
xorq %r12, %rax
vpor %ymm0, %ymm8, %ymm9
movq %rax, 40(%r15)
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
andnq %rbx, %r8, %rax
vpor %ymm0, %ymm8, %ymm15
xorq %r13, %rax
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
movq %rax, 48(%r15)
vpxor %ymm7, %ymm5, %ymm5
andnq %rbp, %rbx, %rax
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
xorq %r8, %rax
vpsllq $38, %ymm13, %ymm13
movq %rax, 56(%r15)
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
xorq -80(%r14), %rcx
vpandn %ymm0, %ymm15, %ymm8
rorxq $2, %rcx, %rcx
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
xorq -32(%r14), %rdx
vmovdqa %ymm8, 448(%rsp)
rorxq $9, %rdx, %rdx
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq 16(%r14), %r9
vpxor -32(%rsp), %ymm3, %ymm6
rorxq $25, %r9, %r9
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
xorq 24(%r14), %r11
vpxor %ymm0, %ymm15, %ymm15
rorxq $23, %r11, %rax
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
xorq 72(%r14), %r10
vpxor %ymm2, %ymm14, %ymm2
rorxq $62, %r10, %r10
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
andnq %r9, %rdx, %rbx
vpaddq %ymm0, %ymm0, %ymm10
xorq %rcx, %rbx
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
movq %rbx, 64(%r15)
vpxor %ymm2, %ymm13, %ymm2
andnq %rax, %r9, %rbp
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
xorq %rdx, %rbp
vpxor 128(%rsp), %ymm3, %ymm3
movq %rbp, 72(%r15)
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
andnq %r10, %rax, %r12
vpsrlq $63, %ymm2, %ymm11
xorq %r9, %r12
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
movq %r12, 80(%r15)
vpsrlq $63, %ymm3, %ymm9
andnq %rcx, %r10, %r13
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
xorq %rax, %r13
vpxor %ymm1, %ymm6, %ymm1
movq %r13, 88(%r15)
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
andnq %rdx, %rcx, %r8
vpxor %ymm2, %ymm9, %ymm9
xorq %r10, %r8
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
movq %r8, 96(%r15)
vpsrlq $63, %ymm8, %ymm2
movq %r14, %rax
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
movq %r15, %r14
vpor %ymm2, %ymm3, %ymm2
movq %rax, %r15
vpxor %ymm1, %ymm2, %ymm8
xorq -96(%r14), %rbx
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
xorq -56(%r14), %rbx
vpsrlq $63, %ymm3, %ymm12
xorq -16(%r14), %rbx
vpaddq %ymm3, %ymm3, %ymm3
vpxor %ymm4, %ymm10, %ymm2
xorq 24(%r14), %rbx
vpxor -128(%rsp), %ymm8, %ymm4
xorq -88(%r14), %rbp
vpor %ymm3, %ymm12, %ymm3
vpsrlq $6, %ymm6, %ymm12
xorq -48(%r14), %rbp
vpsllq $58, %ymm6, %ymm6
xorq -8(%r14), %rbp
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
xorq 32(%r14), %rbp
vpsllq $44, %ymm4, %ymm4
xorq -80(%r14), %r12
vpor %ymm4, %ymm12, %ymm12
vpxor -96(%rsp), %ymm9, %ymm1
xorq -40(%r14), %r12
vpandn %ymm12, %ymm6, %ymm4
xorq 0(%r14), %r12
vpxor %ymm3, %ymm4, %ymm4
vmovdqa %ymm4, -32(%rdi)
xorq 40(%r14), %r12
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
xorq -72(%r14), %r13
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
xorq -32(%r14), %r13
vpandn %ymm6, %ymm3, %ymm6
xorq 8(%r14), %r13
vmovdqa %ymm1, 0(%rdi)
vpsrlq $41, %ymm2, %ymm1
xorq 48(%r14), %r13
vpsllq $23, %ymm2, %ymm2
xorq -64(%r14), %r8
vpor %ymm1, %ymm2, %ymm1
vpandn %ymm1, %ymm4, %ymm2
xorq -24(%r14), %r8
vpxor %ymm1, %ymm6, %ymm6
xorq 16(%r14), %r8
vpxor %ymm2, %ymm12, %ymm12
vpandn %ymm3, %ymm1, %ymm2
xorq 56(%r14), %r8
vmovdqa %ymm6, -64(%rdi)
rorxq $63, %rbp, %r11
vpxor %ymm8, %ymm14, %ymm6
vpxor 32(%rsp), %ymm9, %ymm1
xorq %r8, %r11
vpxor %ymm4, %ymm2, %ymm2
rorxq $63, %r12, %r10
vpsrlq $17, %ymm6, %ymm4
vpsllq $47, %ymm6, %ymm6
xorq %rbx, %r10
vpor %ymm4, %ymm6, %ymm6
rorxq $63, %r13, %rcx
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
xorq %rbp, %rcx
vpxor %ymm7, %ymm10, %ymm3
rorxq $63, %r8, %rdx
vpor %ymm1, %ymm4, %ymm4
vpxor 0(%rsp), %ymm11, %ymm7
xorq %r12, %rdx
vpandn %ymm4, %ymm6, %ymm1
rorxq $63, %rbx, %r9
vmovdqa %ymm2, -96(%rdi)
vpxor %ymm1, %ymm7, %ymm1
xorq %r13, %r9
vmovdqa %ymm1, 64(%rdi)
movq -96(%r14), %rbx
vpxor %ymm1, %ymm2, %ymm2
vpsrlq $23, %ymm3, %ymm1
xorq %r11, %rbx
vpsllq $41, %ymm3, %ymm3
movq -48(%r14), %rbp
vpxor -32(%rsp), %ymm0, %ymm14
vpor %ymm1, %ymm3, %ymm1
xorq %r10, %rbp
vpandn %ymm1, %ymm4, %ymm3
rorxq $20, %rbp, %rbp
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
movq 0(%r14), %r12
vpandn %ymm6, %ymm7, %ymm6
xorq %rcx, %r12
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
rorxq $21, %r12, %r12
vpandn %ymm14, %ymm1, %ymm3
movq 48(%r14), %r13
vpxor %ymm6, %ymm14, %ymm6
vpxor %ymm4, %ymm3, %ymm4
xorq %rdx, %r13
vpandn %ymm7, %ymm14, %ymm3
rorxq $43, %r13, %r13
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
movq 96(%r14), %r8
vpxor %ymm0, %ymm15, %ymm6
xorq %r9, %r8
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
rorxq $50, %r8, %r8
vpsrlq $28, %ymm6, %ymm5
andnq %r13, %r12, %rax
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
xorq %rbp, %rax
vpxor 96(%rsp), %ymm8, %ymm1
movq %rax, -88(%r15)
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
andnq %r8, %r13, %rax
vpsllq $7, %ymm15, %ymm15
xorq %r12, %rax
vmovdqa %ymm12, -128(%rdi)
vpxor 128(%rsp), %ymm10, %ymm12
movq %rax, -80(%r15)
vpor %ymm5, %ymm15, %ymm15
andnq %rbx, %r8, %rax
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
xorq %r13, %rax
vpsllq $54, %ymm14, %ymm14
movq %rax, -72(%r15)
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
andnq %rbp, %rbx, %rax
vpsllq $59, %ymm12, %ymm12
xorq %r8, %rax
vpor %ymm12, %ymm14, %ymm12
movq %rax, -64(%r15)
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm14, %ymm14
xorq %rbx, %rax
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
xorq 64(%rsi), %rax
vpandn %ymm1, %ymm5, %ymm3
movq %rax, -96(%r15)
vpxor %ymm3, %ymm15, %ymm3
vpxor %ymm3, %ymm7, %ymm7
movq -72(%r14), %rbx
vmovdqa %ymm3, 352(%rdi)
xorq %rdx, %rbx
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
rorxq $36, %rbx, %rbx
vpandn %ymm6, %ymm12, %ymm3
movq -24(%r14), %rbp
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
xorq %r9, %rbp
vpandn %ymm15, %ymm6, %ymm1
rorxq $44, %rbp, %rbp
vpxor 256(%rsp), %ymm11, %ymm6
vpxor %ymm1, %ymm12, %ymm12
movq -16(%r14), %r12
vpxor %ymm13, %ymm8, %ymm1
xorq %r11, %r12
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
rorxq $61, %r12, %r12
vpxor 160(%rsp), %ymm9, %ymm15
movq 32(%r14), %r13
vpor %ymm6, %ymm13, %ymm13
vpsrlq $2, %ymm1, %ymm6
xorq %r10, %r13
vpsllq $62, %ymm1, %ymm1
rorxq $19, %r13, %r13
vpxor %ymm5, %ymm2, %ymm2
vmovdqa %ymm5, 384(%rdi)
movq 80(%r14), %r8
vpxor 192(%rsp), %ymm10, %ymm5
xorq %rcx, %r8
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
rorxq $3, %r8, %r8
vpsllq $45, %ymm15, %ymm15
andnq %r12, %rbp, %rax
vmovdqa %ymm4, 128(%rdi)
vpxor %ymm4, %ymm12, %ymm3
xorq %rbx, %rax
vpxor 224(%rsp), %ymm0, %ymm4
movq %rax, -56(%r15)
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
andnq %r13, %r12, %rax
vpsllq $50, %ymm5, %ymm5
xorq %rbp, %rax
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
movq %rax, -48(%r15)
vpsllq $5, %ymm4, %ymm4
andnq %r8, %r13, %rax
vpor %ymm4, %ymm15, %ymm4
vpandn %ymm1, %ymm6, %ymm15
xorq %r12, %rax
vpxor %ymm13, %ymm15, %ymm15
movq %rax, -40(%r15)
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
andnq %rbx, %r8, %rax
vpandn %ymm5, %ymm1, %ymm3
xorq %r13, %rax
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
movq %rax, -32(%r15)
vpxor %ymm3, %ymm14, %ymm3
andnq %rbp, %rbx, %rax
vpandn %ymm4, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
xorq %r8, %rax
vpandn %ymm13, %ymm4, %ymm1
movq %rax, -24(%r15)
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
movq -88(%r14), %rbx
vpandn %ymm6, %ymm13, %ymm2
xorq %r10, %rbx
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
rorxq $63, %rbx, %rbx
vpxor 352(%rsp), %ymm0, %ymm0
movq -40(%r14), %rbp
vpxor -64(%rdi), %ymm4, %ymm13
vpxor -32(%rdi), %ymm15, %ymm2
xorq %rcx, %rbp
vpxor 96(%rdi), %ymm13, %ymm15
rorxq $58, %rbp, %rbp
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
movq 8(%r14), %r12
vpsllq $42, %ymm10, %ymm10
xorq %rdx, %r12
vpxor 448(%rsp), %ymm9, %ymm9
vpxor 416(%rsp), %ymm8, %ymm6
rorxq $39, %r12, %r12
vpsllq $35, %ymm0, %ymm8
movq 56(%r14), %r13
vpor %ymm11, %ymm10, %ymm11
vpsrlq $29, %ymm0, %ymm10
xorq %r9, %r13
vpsrlq $45, %ymm13, %ymm0
rorxq $56, %r13, %r13
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
movq 64(%r14), %r8
vpsrlq $43, %ymm6, %ymm10
xorq %r11, %r8
vpsllq $21, %ymm6, %ymm6
vpor %ymm0, %ymm13, %ymm0
rorxq $46, %r8, %r8
vpsrlq $18, %ymm9, %ymm13
andnq %r12, %rbp, %rax
vpsllq $46, %ymm9, %ymm9
vpor %ymm6, %ymm10, %ymm6
xorq %rbx, %rax
vpor %ymm13, %ymm9, %ymm10
movq %rax, -16(%r15)
vpandn %ymm0, %ymm8, %ymm13
andnq %r13, %r12, %rax
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
xorq %rbp, %rax
vpxor %ymm7, %ymm13, %ymm9
movq %rax, -8(%r15)
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
andnq %r8, %r13, %rax
vpxor 416(%rdi), %ymm15, %ymm15
xorq %r12, %rax
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
movq %rax, 0(%r15)
vpandn %ymm10, %ymm6, %ymm7
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
xorq %r13, %rax
vpandn %ymm11, %ymm10, %ymm15
movq %rax, 8(%r15)
vpandn %ymm8, %ymm11, %ymm11
vpxor %ymm6, %ymm15, %ymm15
andnq %rbp, %rbx, %rax
vpxor 0(%rdi), %ymm3, %ymm3
xorq %r8, %rax
vpxor %ymm10, %ymm11, %ymm6
vpxor %ymm2, %ymm15, %ymm2
movq %rax, 16(%r15)
vpxor %ymm6, %ymm3, %ymm8
movq -64(%r14), %rbx
vpaddq %ymm2, %ymm2, %ymm10
vpsrlq $63, %ymm2, %ymm3
xorq %r9, %rbx
vpsrlq $63, %ymm9, %ymm11
rorxq $37, %rbx, %rbx
vpor %ymm3, %ymm10, %ymm3
vpxor %ymm1, %ymm3, %ymm10
movq -56(%r14), %rbp
vpaddq %ymm9, %ymm9, %ymm3
xorq %r11, %rbp
vpor %ymm3, %ymm11, %ymm3
vpxor %ymm2, %ymm3, %ymm11
rorxq $28, %rbp, %rbp
vpsrlq $63, %ymm0, %ymm3
movq -8(%r14), %r12
vpaddq %ymm0, %ymm0, %ymm2
vpor %ymm3, %ymm2, %ymm3
xorq %r10, %r12
vpsrlq $63, %ymm8, %ymm2
rorxq $54, %r12, %r12
vpxor %ymm3, %ymm9, %ymm9
vpaddq %ymm8, %ymm8, %ymm3
movq 40(%r14), %r13
vpor %ymm2, %ymm3, %ymm2
xorq %rcx, %r13
vpxor %ymm0, %ymm2, %ymm0
vpsrlq $63, %ymm1, %ymm2
rorxq $49, %r13, %r13
vpaddq %ymm1, %ymm1, %ymm1
movq 88(%r14), %r8
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
xorq %rdx, %r8
vpxor %ymm0, %ymm12, %ymm1
rorxq $8, %r8, %r8
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
andnq %r12, %rbp, %rax
vpsrlq $7, %ymm1, %ymm4
xorq %rbx, %rax
vpsllq $57, %ymm1, %ymm1
vpxor -128(%rdi), %ymm8, %ymm2
movq %rax, 24(%r15)
vpor %ymm1, %ymm4, %ymm1
andnq %r13, %r12, %rax
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
xorq %rbp, %rax
vpor %ymm4, %ymm3, %ymm3
movq %rax, 32(%r15)
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
andnq %r8, %r13, %rax
vpor %ymm4, %ymm2, %ymm2
xorq %r12, %rax
vpxor 64(%rdi), %ymm9, %ymm12
vpandn %ymm2, %ymm3, %ymm4
movq %rax, 40(%r15)
vpxor %ymm1, %ymm4, %ymm4
andnq %rbx, %r8, %rax
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
xorq %r13, %rax
vpandn %ymm4, %ymm2, %ymm12
movq %rax, 48(%r15)
vpxor %ymm3, %ymm12, %ymm12
vmovdqa %ymm12, 64(%rsp)
andnq %rbp, %rbx, %rax
vpsrlq $49, %ymm6, %ymm12
xorq %r8, %rax
vpsllq $15, %ymm6, %ymm6
vpor %ymm6, %ymm12, %ymm6
movq %rax, 56(%r15)
vpandn %ymm6, %ymm4, %ymm12
xorq -80(%r14), %rcx
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
rorxq $2, %rcx, %rcx
vpandn %ymm1, %ymm6, %ymm2
xorq -32(%r14), %rdx
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
rorxq $9, %rdx, %rdx
vpxor 160(%rdi), %ymm11, %ymm4
xorq 16(%r14), %r9
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
rorxq $25, %r9, %r9
vpxor %ymm7, %ymm10, %ymm6
xorq 24(%r14), %r11
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
rorxq $23, %r11, %rax
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
xorq 72(%r14), %r10
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
rorxq $62, %r10, %r10
vpor %ymm1, %ymm4, %ymm1
andnq %r9, %rdx, %rbx
vpsrlq $47, %ymm7, %ymm4
xorq %rcx, %rbx
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
movq %rbx, 64(%r15)
vpandn %ymm7, %ymm1, %ymm4
andnq %rax, %r9, %rbp
vmovdqa %ymm2, 160(%rsp)
vpxor %ymm4, %ymm3, %ymm4
xorq %rdx, %rbp
vmovdqa %ymm4, -96(%rsp)
movq %rbp, 72(%r15)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
andnq %r10, %rax, %r12
vpsllq $33, %ymm6, %ymm6
xorq %r9, %r12
vpor %ymm2, %ymm6, %ymm2
vpxor -32(%rdi), %ymm0, %ymm6
movq %r12, 80(%r15)
vpandn %ymm2, %ymm7, %ymm14
andnq %rcx, %r10, %r13
vpxor %ymm1, %ymm14, %ymm14
vmovdqa %ymm14, 192(%rsp)
xorq %rax, %r13
vpandn %ymm6, %ymm2, %ymm14
movq %r13, 88(%r15)
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
andnq %rdx, %rcx, %r8
vpandn %ymm1, %ymm3, %ymm3
xorq %r10, %r8
vmovdqa %ymm12, -128(%rsp)
vpxor %ymm6, %ymm3, %ymm1
movq %r8, 96(%r15)
vpxor %ymm0, %ymm15, %ymm3
movq %r14, %rax
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
movq %r15, %r14
vpxor 0(%rdi), %ymm11, %ymm1
movq %rax, %r15
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
xorq -96(%r14), %rbx
vpxor %ymm5, %ymm9, %ymm15
xorq -56(%r14), %rbx
vpor %ymm3, %ymm12, %ymm12
vpsrlq $1, %ymm1, %ymm3
xorq -16(%r14), %rbx
vpsllq $63, %ymm1, %ymm1
xorq 24(%r14), %rbx
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
xorq -88(%r14), %rbp
vpxor 416(%rdi), %ymm10, %ymm5
xorq -48(%r14), %rbp
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
xorq -8(%r14), %rbp
vpsllq $46, %ymm15, %ymm15
xorq 32(%r14), %rbp
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
vpor %ymm1, %ymm15, %ymm1
xorq -80(%r14), %r12
vpsrlq $13, %ymm5, %ymm15
xorq -40(%r14), %r12
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
xorq 0(%r14), %r12
vpandn %ymm7, %ymm3, %ymm15
xorq 40(%r14), %r12
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
xorq -72(%r14), %r13
vmovdqa %ymm15, 256(%rsp)
xorq -32(%r14), %r13
vpxor %ymm2, %ymm15, %ymm15
vpandn %ymm1, %ymm7, %ymm2
xorq 8(%r14), %r13
vpxor %ymm2, %ymm3, %ymm2
xorq 48(%r14), %r13
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
xorq -64(%r14), %r8
vpandn %ymm5, %ymm1, %ymm6
xorq -24(%r14), %r8
vpxor %ymm7, %ymm6, %ymm6
vpandn %ymm12, %ymm5, %ymm7
xorq 16(%r14), %r8
vpxor %ymm1, %ymm7, %ymm7
xorq 56(%r14), %r8
vpandn %ymm3, %ymm12, %ymm1
vmovdqa %ymm14, 352(%rsp)
rorxq $63, %rbp, %r11
vpxor %ymm1, %ymm5, %ymm12
xorq %r8, %r11
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
rorxq $63, %r12, %r10
vpxor 480(%rdi), %ymm11, %ymm13
xorq %rbx, %r10
vpxor -96(%rdi), %ymm9, %ymm5
vpsrlq $20, %ymm13, %ymm1
rorxq $63, %r13, %rcx
vpsllq $44, %ymm13, %ymm13
xorq %rbp, %rcx
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
rorxq $63, %r8, %rdx
vpsrlq $10, %ymm14, %ymm1
xorq %r12, %rdx
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
rorxq $63, %rbx, %r9
vpor %ymm1, %ymm14, %ymm1
xorq %r13, %r9
vpsrlq $27, %ymm5, %ymm14
vpsllq $37, %ymm5, %ymm5
movq -96(%r14), %rbx
vmovdqa %ymm6, 32(%rsp)
xorq %r11, %rbx
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq -48(%r14), %rbp
vpor %ymm5, %ymm14, %ymm5
xorq %r10, %rbp
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
rorxq $20, %rbp, %rbp
vpor %ymm7, %ymm14, %ymm7
movq 0(%r14), %r12
vpsrlq $3, %ymm4, %ymm14
xorq %rcx, %r12
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
rorxq $21, %r12, %r12
vpandn %ymm5, %ymm1, %ymm14
movq 48(%r14), %r13
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
xorq %rdx, %r13
vpxor %ymm3, %ymm14, %ymm3
rorxq $43, %r13, %r13
vpandn %ymm7, %ymm5, %ymm14
vpxor %ymm1, %ymm14, %ymm14
movq 96(%r14), %r8
vpxor -64(%rdi), %ymm10, %ymm10
xorq %r9, %r8
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
rorxq $50, %r8, %r8
vpandn %ymm4, %ymm7, %ymm14
andnq %r13, %r12, %rax
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
xorq %rbp, %rax
vpandn %ymm13, %ymm4, %ymm5
movq %rax, -88(%r15)
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
andnq %r8, %r13, %rax
vpxor 320(%rdi), %ymm11, %ymm15
xorq %r12, %rax
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
movq %rax, -80(%r15)
vpxor %ymm4, %ymm13, %ymm4
andnq %rbx, %r8, %rax
vpxor 544(%rdi), %ymm9, %ymm13
vpsrlq $30, %ymm10, %ymm9
xorq %r13, %rax
vpor %ymm9, %ymm8, %ymm10
movq %rax, -72(%r15)
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
andnq %rbp, %rbx, %rax
vpor %ymm0, %ymm8, %ymm9
xorq %r8, %rax
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
movq %rax, -64(%r15)
vpor %ymm0, %ymm8, %ymm15
andnq %r12, %rbp, %rax
vpsrlq $51, %ymm11, %ymm8
vpsllq $13, %ymm11, %ymm0
xorq %rbx, %rax
vpxor %ymm7, %ymm5, %ymm5
xorq 64(%rsi), %rax
vpor %ymm0, %ymm8, %ymm0
vpsrlq $26, %ymm13, %ymm8
movq %rax, -96(%r15)
vpsllq $38, %ymm13, %ymm13
movq -72(%r14), %rbx
vpxor %ymm5, %ymm6, %ymm7
vpor %ymm8, %ymm13, %ymm11
xorq %rdx, %rbx
vpandn %ymm0, %ymm15, %ymm8
rorxq $36, %rbx, %rbx
vpxor %ymm9, %ymm8, %ymm8
vpandn %ymm15, %ymm9, %ymm13
movq -24(%r14), %rbp
vmovdqa %ymm8, 448(%rsp)
xorq %r9, %rbp
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
rorxq $44, %rbp, %rbp
vpxor -32(%rsp), %ymm3, %ymm6
movq -16(%r14), %r12
vpxor %ymm7, %ymm15, %ymm7
vpandn %ymm10, %ymm11, %ymm15
xorq %r11, %r12
vpxor %ymm0, %ymm15, %ymm15
rorxq $61, %r12, %r12
vpxor 320(%rsp), %ymm4, %ymm3
vpxor %ymm6, %ymm15, %ymm0
movq 32(%r14), %r13
vpxor %ymm2, %ymm14, %ymm2
xorq %r10, %r13
vpxor %ymm10, %ymm13, %ymm13
vpandn %ymm9, %ymm10, %ymm6
rorxq $19, %r13, %r13
vpaddq %ymm0, %ymm0, %ymm10
movq 80(%r14), %r8
vpsrlq $63, %ymm0, %ymm9
vpxor 192(%rsp), %ymm3, %ymm3
xorq %rcx, %r8
vpxor %ymm2, %ymm13, %ymm2
rorxq $3, %r8, %r8
vpxor %ymm6, %ymm11, %ymm6
vpor %ymm9, %ymm10, %ymm11
andnq %r12, %rbp, %rax
vpxor 128(%rsp), %ymm3, %ymm3
xorq %rbx, %rax
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
movq %rax, -56(%r15)
vpsrlq $63, %ymm2, %ymm11
andnq %r13, %r12, %rax
vpxor %ymm7, %ymm3, %ymm3
vpor %ymm11, %ymm9, %ymm11
xorq %rbp, %rax
vpsrlq $63, %ymm3, %ymm9
movq %rax, -48(%r15)
vpxor %ymm0, %ymm11, %ymm11
vpaddq %ymm3, %ymm3, %ymm0
andnq %r8, %r13, %rax
vpxor %ymm1, %ymm6, %ymm1
xorq %r12, %rax
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
movq %rax, -40(%r15)
vpxor %ymm2, %ymm9, %ymm9
andnq %rbx, %r8, %rax
vpsrlq $63, %ymm1, %ymm2
vpor %ymm0, %ymm2, %ymm0
xorq %r13, %rax
vpsrlq $63, %ymm8, %ymm2
movq %rax, -32(%r15)
vpxor %ymm0, %ymm3, %ymm0
vpaddq %ymm8, %ymm8, %ymm3
andnq %rbp, %rbx, %rax
vpor %ymm2, %ymm3, %ymm2
xorq %r8, %rax
vpxor %ymm1, %ymm2, %ymm8
movq %rax, -24(%r15)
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
