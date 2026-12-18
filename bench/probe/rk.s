.text
.globl rk_plain
rk_plain:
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
.globl rk_orig
rk_orig:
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
rorxq $39, %r12, %r12
vpandn %ymm6, %ymm3, %ymm6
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
movq 64(%r14), %r8
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
xorq %r11, %r8
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
rorxq $46, %r8, %r8
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
xorq %rbx, %rax
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
movq %rax, -16(%r15)
vpxor 0(%rsp), %ymm11, %ymm7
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
andnq %r8, %r13, %rax
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
xorq %r12, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 0(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
andnq %rbx, %r8, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
xorq %r13, %rax
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
movq %rax, 8(%r15)
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbp, %rbx, %rax
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
xorq %r8, %rax
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
movq %rax, 16(%r15)
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
movq -64(%r14), %rbx
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
xorq %r9, %rbx
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
rorxq $37, %rbx, %rbx
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
movq -56(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
xorq %r11, %rbp
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
rorxq $28, %rbp, %rbp
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
movq -8(%r14), %r12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
xorq %r10, %r12
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
rorxq $54, %r12, %r12
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
movq 40(%r14), %r13
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
xorq %rcx, %r13
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
rorxq $49, %r13, %r13
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq 88(%r14), %r8
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
xorq %rdx, %r8
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
rorxq $8, %r8, %r8
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
xorq %rbx, %rax
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
movq %rax, 24(%r15)
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
andnq %r13, %r12, %rax
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
xorq %rbp, %rax
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
movq %rax, 32(%r15)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
andnq %r8, %r13, %rax
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
xorq %r12, %rax
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
movq %rax, 40(%r15)
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
andnq %rbx, %r8, %rax
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
xorq %r13, %rax
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
movq %rax, 48(%r15)
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
andnq %rbp, %rbx, %rax
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
xorq %r8, %rax
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
movq %rax, 56(%r15)
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
xorq -80(%r14), %rcx
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
rorxq $2, %rcx, %rcx
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
xorq -32(%r14), %rdx
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
rorxq $9, %rdx, %rdx
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq 16(%r14), %r9
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
rorxq $25, %r9, %r9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
xorq 24(%r14), %r11
vpsrlq $29, %ymm0, %ymm10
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
vpor %ymm13, %ymm9, %ymm10
andnq %r9, %rdx, %rbx
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
xorq %rcx, %rbx
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
movq %rbx, 64(%r15)
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
andnq %rax, %r9, %rbp
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
xorq %rdx, %rbp
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
movq %rbp, 72(%r15)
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
vpaddq %ymm2, %ymm2, %ymm10
andnq %rcx, %r10, %r13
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
movq %r15, %r14
movq %rax, %r15
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
xorq -96(%r14), %rbx
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
xorq -56(%r14), %rbx
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
xorq -16(%r14), %rbx
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
xorq 24(%r14), %rbx
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq -88(%r14), %rbp
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
xorq -48(%r14), %rbp
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
xorq -8(%r14), %rbp
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
xorq 32(%r14), %rbp
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
xorq -80(%r14), %r12
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
xorq -40(%r14), %r12
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq 0(%r14), %r12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
xorq 40(%r14), %r12
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
xorq -72(%r14), %r13
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
xorq -32(%r14), %r13
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
xorq 8(%r14), %r13
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
xorq 48(%r14), %r13
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
xorq -64(%r14), %r8
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
xorq -24(%r14), %r8
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
xorq 16(%r14), %r8
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
xorq 56(%r14), %r8
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
rorxq $63, %rbp, %r11
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
xorq %r8, %r11
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
rorxq $63, %r12, %r10
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
xorq %rbx, %r10
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
rorxq $63, %r13, %rcx
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rcx
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
rorxq $63, %r8, %rdx
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rdx
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
rorxq $63, %rbx, %r9
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
xorq %r13, %r9
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
movq -96(%r14), %rbx
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
xorq %r11, %rbx
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
movq -48(%r14), %rbp
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
xorq %r10, %rbp
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
rorxq $20, %rbp, %rbp
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
movq 0(%r14), %r12
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
xorq %rcx, %r12
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
rorxq $21, %r12, %r12
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
movq 48(%r14), %r13
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
xorq %rdx, %r13
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
rorxq $43, %r13, %r13
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
movq 96(%r14), %r8
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
xorq %r9, %r8
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
rorxq $50, %r8, %r8
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
andnq %r13, %r12, %rax
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
xorq %rbp, %rax
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
movq %rax, -88(%r15)
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
andnq %r8, %r13, %rax
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
xorq %r12, %rax
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
movq %rax, -80(%r15)
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
andnq %rbx, %r8, %rax
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
xorq %r13, %rax
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq %rax, -72(%r15)
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
andnq %rbp, %rbx, %rax
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
xorq %r8, %rax
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
movq %rax, -64(%r15)
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
andnq %r12, %rbp, %rax
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
xorq 64(%rsi), %rax
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
movq %rax, -96(%r15)
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
movq -72(%r14), %rbx
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
xorq %rdx, %rbx
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
rorxq $36, %rbx, %rbx
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
movq -24(%r14), %rbp
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %r9, %rbp
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
rorxq $44, %rbp, %rbp
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
movq -16(%r14), %r12
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
xorq %r11, %r12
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
vpxor %ymm9, %ymm8, %ymm8
rorxq $19, %r13, %r13
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
movq 80(%r14), %r8
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq %rcx, %r8
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
rorxq $3, %r8, %r8
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
xorq %rbx, %rax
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
vpxor 128(%rsp), %ymm3, %ymm3
movq %rax, -48(%r15)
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
.globl rk_full
rk_full:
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
rorxq $63, %rbx, %rbx
vpxor %ymm4, %ymm10, %ymm2
movq -40(%r14), %rbp
vpxor -128(%rsp), %ymm8, %ymm4
xorq %rcx, %rbp
vpor %ymm3, %ymm12, %ymm3
rorxq $58, %rbp, %rbp
vpsrlq $6, %ymm6, %ymm12
movq 8(%r14), %r12
vpsllq $58, %ymm6, %ymm6
xorq %rdx, %r12
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
rorxq $39, %r12, %r12
vpsllq $44, %ymm4, %ymm4
movq 56(%r14), %r13
vpor %ymm4, %ymm12, %ymm12
xorq %r9, %r13
vpxor -96(%rsp), %ymm9, %ymm1
rorxq $56, %r13, %r13
vpandn %ymm12, %ymm6, %ymm4
movq 64(%r14), %r8
vpxor %ymm3, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rdi)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
xorq %rbx, %rax
vpandn %ymm6, %ymm3, %ymm6
movq %rax, -16(%r15)
vmovdqa %ymm1, 0(%rdi)
andnq %r13, %r12, %rax
vpsrlq $41, %ymm2, %ymm1
xorq %rbp, %rax
vpsllq $23, %ymm2, %ymm2
movq %rax, -8(%r15)
vpor %ymm1, %ymm2, %ymm1
andnq %r8, %r13, %rax
vpandn %ymm1, %ymm4, %ymm2
xorq %r12, %rax
vpxor %ymm1, %ymm6, %ymm6
movq %rax, 0(%r15)
vpxor %ymm2, %ymm12, %ymm12
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
xorq %r13, %rax
vpxor %ymm8, %ymm14, %ymm6
movq %rax, 8(%r15)
vpxor 32(%rsp), %ymm9, %ymm1
andnq %rbp, %rbx, %rax
vpxor %ymm4, %ymm2, %ymm2
xorq %r8, %rax
vpsrlq $17, %ymm6, %ymm4
movq %rax, 16(%r15)
vpsllq $47, %ymm6, %ymm6
movq -64(%r14), %rbx
vpor %ymm4, %ymm6, %ymm6
xorq %r9, %rbx
vpsrlq $39, %ymm1, %ymm4
rorxq $37, %rbx, %rbx
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm4
xorq %r11, %rbp
vpxor 0(%rsp), %ymm11, %ymm7
rorxq $28, %rbp, %rbp
vpandn %ymm4, %ymm6, %ymm1
movq -8(%r14), %r12
vmovdqa %ymm2, -96(%rdi)
xorq %r10, %r12
vpxor %ymm1, %ymm7, %ymm1
rorxq $54, %r12, %r12
vmovdqa %ymm1, 64(%rdi)
movq 40(%r14), %r13
vpxor %ymm1, %ymm2, %ymm2
xorq %rcx, %r13
vpsrlq $23, %ymm3, %ymm1
rorxq $49, %r13, %r13
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
movq 88(%r14), %r8
vpor %ymm1, %ymm3, %ymm1
xorq %rdx, %r8
vpandn %ymm1, %ymm4, %ymm3
rorxq $8, %r8, %r8
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm3, %ymm3
xorq %rbx, %rax
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 24(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
andnq %r13, %r12, %rax
vmovdqa %ymm3, 96(%rdi)
xorq %rbp, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
movq %rax, 32(%r15)
vpxor %ymm4, %ymm3, %ymm4
andnq %r8, %r13, %rax
vpandn %ymm7, %ymm14, %ymm3
xorq %r12, %rax
vmovdqa %ymm6, 32(%rdi)
movq %rax, 40(%r15)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm15, %ymm6
xorq %r13, %rax
vpxor 64(%rsp), %ymm11, %ymm15
movq %rax, 48(%r15)
vpxor %ymm5, %ymm9, %ymm14
andnq %rbp, %rbx, %rax
vpsrlq $28, %ymm6, %ymm5
xorq %r8, %rax
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
movq %rax, 56(%r15)
vpxor 96(%rsp), %ymm8, %ymm1
xorq -80(%r14), %rcx
vpor %ymm5, %ymm6, %ymm6
rorxq $2, %rcx, %rcx
vpsrlq $57, %ymm15, %ymm5
xorq -32(%r14), %rdx
vpsllq $7, %ymm15, %ymm15
rorxq $9, %rdx, %rdx
vmovdqa %ymm12, -128(%rdi)
xorq 16(%r14), %r9
vpxor 128(%rsp), %ymm10, %ymm12
rorxq $25, %r9, %r9
vpor %ymm5, %ymm15, %ymm15
xorq 24(%r14), %r11
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
rorxq $23, %r11, %rax
vpsllq $54, %ymm14, %ymm14
xorq 72(%r14), %r10
vpor %ymm1, %ymm14, %ymm1
rorxq $62, %r10, %r10
vpsrlq $5, %ymm12, %ymm14
andnq %r9, %rdx, %rbx
vpsllq $59, %ymm12, %ymm12
xorq %rcx, %rbx
vpor %ymm12, %ymm14, %ymm12
movq %rbx, 64(%r15)
vpandn %ymm5, %ymm15, %ymm14
andnq %rax, %r9, %rbp
vmovdqa %ymm3, 160(%rdi)
xorq %rdx, %rbp
vpxor %ymm6, %ymm14, %ymm14
movq %rbp, 72(%r15)
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm5, %ymm3
xorq %r9, %r12
vpxor %ymm3, %ymm15, %ymm3
movq %r12, 80(%r15)
vpxor %ymm3, %ymm7, %ymm7
andnq %rcx, %r10, %r13
vmovdqa %ymm3, 352(%rdi)
xorq %rax, %r13
vpandn %ymm12, %ymm1, %ymm3
movq %r13, 88(%r15)
vpxor %ymm5, %ymm3, %ymm5
andnq %rdx, %rcx, %r8
vpandn %ymm6, %ymm12, %ymm3
xorq %r10, %r8
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq %r8, 96(%r15)
vpandn %ymm15, %ymm6, %ymm1
movq %r14, %rax
vpxor 256(%rsp), %ymm11, %ymm6
movq %r15, %r14
vpxor %ymm1, %ymm12, %ymm12
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm1
xorq -96(%r14), %rbx
vpsrlq $12, %ymm6, %ymm13
xorq -56(%r14), %rbx
vpsllq $52, %ymm6, %ymm6
xorq -16(%r14), %rbx
vpxor 160(%rsp), %ymm9, %ymm15
xorq 24(%r14), %rbx
vpor %ymm6, %ymm13, %ymm13
xorq -88(%r14), %rbp
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
xorq -48(%r14), %rbp
vpxor %ymm5, %ymm2, %ymm2
xorq -8(%r14), %rbp
vmovdqa %ymm5, 384(%rdi)
xorq 32(%r14), %rbp
vpxor 192(%rsp), %ymm10, %ymm5
xorq -80(%r14), %r12
vpor %ymm1, %ymm6, %ymm6
xorq -40(%r14), %r12
vpsrlq $19, %ymm15, %ymm1
xorq 0(%r14), %r12
vpsllq $45, %ymm15, %ymm15
xorq 40(%r14), %r12
vmovdqa %ymm4, 128(%rdi)
xorq -72(%r14), %r13
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm1, %ymm15, %ymm1
xorq 8(%r14), %r13
vpsrlq $14, %ymm5, %ymm15
xorq 48(%r14), %r13
vpsllq $50, %ymm5, %ymm5
xorq -64(%r14), %r8
vpor %ymm5, %ymm15, %ymm5
xorq -24(%r14), %r8
vpsrlq $59, %ymm4, %ymm15
xorq 16(%r14), %r8
vpsllq $5, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm15, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm1, %ymm6, %ymm15
xorq %r8, %r11
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm15, %ymm15
xorq %rbx, %r10
vpandn %ymm5, %ymm1, %ymm3
rorxq $63, %r13, %rcx
vpxor %ymm6, %ymm3, %ymm3
xorq %rbp, %rcx
vmovdqa %ymm3, 320(%rdi)
rorxq $63, %r8, %rdx
vpxor %ymm3, %ymm14, %ymm3
xorq %r12, %rdx
vpandn %ymm4, %ymm5, %ymm14
rorxq $63, %rbx, %r9
vpxor %ymm1, %ymm14, %ymm14
xorq %r13, %r9
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
movq -96(%r14), %rbx
vpxor %ymm5, %ymm2, %ymm1
xorq %r11, %rbx
vpandn %ymm6, %ymm13, %ymm2
movq -48(%r14), %rbp
vpxor 320(%rsp), %ymm10, %ymm10
xorq %r10, %rbp
vpxor %ymm4, %ymm2, %ymm4
rorxq $20, %rbp, %rbp
vpxor 352(%rsp), %ymm0, %ymm0
movq 0(%r14), %r12
vpxor -64(%rdi), %ymm4, %ymm13
xorq %rcx, %r12
vpxor -32(%rdi), %ymm15, %ymm2
rorxq $21, %r12, %r12
vpxor 96(%rdi), %ymm13, %ymm15
movq 48(%r14), %r13
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq %rdx, %r13
vpsllq $42, %ymm10, %ymm10
rorxq $43, %r13, %r13
vpxor 448(%rsp), %ymm9, %ymm9
movq 96(%r14), %r8
vpxor 416(%rsp), %ymm8, %ymm6
xorq %r9, %r8
vpsllq $35, %ymm0, %ymm8
rorxq $50, %r8, %r8
vpor %ymm11, %ymm10, %ymm11
andnq %r13, %r12, %rax
vpsrlq $29, %ymm0, %ymm10
xorq %rbp, %rax
vpsrlq $45, %ymm13, %ymm0
movq %rax, -88(%r15)
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
andnq %r8, %r13, %rax
vpsrlq $43, %ymm6, %ymm10
xorq %r12, %rax
vpsllq $21, %ymm6, %ymm6
movq %rax, -80(%r15)
vpor %ymm0, %ymm13, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $18, %ymm9, %ymm13
xorq %r13, %rax
vpsllq $46, %ymm9, %ymm9
movq %rax, -72(%r15)
vpor %ymm6, %ymm10, %ymm6
andnq %rbp, %rbx, %rax
vpor %ymm13, %ymm9, %ymm10
xorq %r8, %rax
vpandn %ymm0, %ymm8, %ymm13
movq %rax, -64(%r15)
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
andnq %r12, %rbp, %rax
vpxor %ymm7, %ymm13, %ymm9
xorq %rbx, %rax
vpandn %ymm6, %ymm0, %ymm7
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm8, %ymm7
movq %rax, -96(%r15)
vpxor 416(%rdi), %ymm15, %ymm15
movq -72(%r14), %rbx
vpxor %ymm1, %ymm7, %ymm1
xorq %rdx, %rbx
vmovdqa %ymm7, 544(%rdi)
rorxq $36, %rbx, %rbx
vpandn %ymm10, %ymm6, %ymm7
movq -24(%r14), %rbp
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
xorq %r9, %rbp
vpandn %ymm11, %ymm10, %ymm15
rorxq $44, %rbp, %rbp
vpandn %ymm8, %ymm11, %ymm11
movq -16(%r14), %r12
vpxor %ymm6, %ymm15, %ymm15
xorq %r11, %r12
vpxor 0(%rdi), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm10, %ymm11, %ymm6
movq 32(%r14), %r13
vpxor %ymm2, %ymm15, %ymm2
xorq %r10, %r13
vpxor %ymm6, %ymm3, %ymm8
rorxq $19, %r13, %r13
vpaddq %ymm2, %ymm2, %ymm10
movq 80(%r14), %r8
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
xorq %rcx, %r8
vpor %ymm3, %ymm10, %ymm3
rorxq $3, %r8, %r8
vpxor %ymm1, %ymm3, %ymm10
andnq %r12, %rbp, %rax
vpaddq %ymm9, %ymm9, %ymm3
xorq %rbx, %rax
vpor %ymm3, %ymm11, %ymm3
movq %rax, -56(%r15)
vpxor %ymm2, %ymm3, %ymm11
andnq %r13, %r12, %rax
vpsrlq $63, %ymm0, %ymm3
xorq %rbp, %rax
vpaddq %ymm0, %ymm0, %ymm2
movq %rax, -48(%r15)
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
andnq %r8, %r13, %rax
vpxor %ymm3, %ymm9, %ymm9
xorq %r12, %rax
vpaddq %ymm8, %ymm8, %ymm3
movq %rax, -40(%r15)
vpor %ymm2, %ymm3, %ymm2
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm2, %ymm0
xorq %r13, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -32(%r15)
vpaddq %ymm1, %ymm1, %ymm1
andnq %rbp, %rbx, %rax
vpor %ymm1, %ymm2, %ymm1
xorq %r8, %rax
vpxor %ymm1, %ymm8, %ymm8
movq %rax, -24(%r15)
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
movq -88(%r14), %rbx
vpxor %ymm4, %ymm10, %ymm6
xorq %r10, %rbx
vpsrlq $7, %ymm1, %ymm4
rorxq $63, %rbx, %rbx
vpsllq $57, %ymm1, %ymm1
movq -40(%r14), %rbp
vpxor -128(%rdi), %ymm8, %ymm2
xorq %rcx, %rbp
vpor %ymm1, %ymm4, %ymm1
rorxq $58, %rbp, %rbp
vpsrlq $14, %ymm3, %ymm4
movq 8(%r14), %r12
vpsllq $50, %ymm3, %ymm3
xorq %rdx, %r12
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
rorxq $39, %r12, %r12
vpsllq $36, %ymm2, %ymm2
movq 56(%r14), %r13
vpor %ymm4, %ymm2, %ymm2
xorq %r9, %r13
vpxor 64(%rdi), %ymm9, %ymm12
rorxq $56, %r13, %r13
vpandn %ymm2, %ymm3, %ymm4
movq 64(%r14), %r8
vpxor %ymm1, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rsp)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq %rbx, %rax
vmovdqa %ymm12, 64(%rsp)
movq %rax, -16(%r15)
vpsrlq $49, %ymm6, %ymm12
andnq %r13, %r12, %rax
vpsllq $15, %ymm6, %ymm6
xorq %rbp, %rax
vpor %ymm6, %ymm12, %ymm6
movq %rax, -8(%r15)
vpandn %ymm6, %ymm4, %ymm12
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm12, %ymm2
xorq %r12, %rax
vpxor 0(%rsi), %ymm2, %ymm12
movq %rax, 0(%r15)
vpandn %ymm1, %ymm6, %ymm2
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq %r13, %rax
vpxor 160(%rdi), %ymm11, %ymm4
movq %rax, 8(%r15)
vpxor %ymm1, %ymm6, %ymm3
andnq %rbp, %rbx, %rax
vpxor %ymm8, %ymm14, %ymm1
xorq %r8, %rax
vpxor %ymm7, %ymm10, %ymm6
movq %rax, 16(%r15)
vpxor 384(%rdi), %ymm9, %ymm7
movq -64(%r14), %rbx
vmovdqa %ymm3, 320(%rsp)
xorq %r9, %rbx
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
rorxq $37, %rbx, %rbx
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm1
xorq %r11, %rbp
vpsrlq $47, %ymm7, %ymm4
rorxq $28, %rbp, %rbp
vpsllq $17, %ymm7, %ymm7
movq -8(%r14), %r12
vpor %ymm4, %ymm7, %ymm7
xorq %r10, %r12
vpandn %ymm7, %ymm1, %ymm4
rorxq $54, %r12, %r12
vmovdqa %ymm2, 160(%rsp)
movq 40(%r14), %r13
vpxor %ymm4, %ymm3, %ymm4
xorq %rcx, %r13
vmovdqa %ymm4, -96(%rsp)
rorxq $49, %r13, %r13
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
movq 88(%r14), %r8
vpsllq $33, %ymm6, %ymm6
xorq %rdx, %r8
vpor %ymm2, %ymm6, %ymm2
rorxq $8, %r8, %r8
vpxor -32(%rdi), %ymm0, %ymm6
andnq %r12, %rbp, %rax
vpandn %ymm2, %ymm7, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
movq %rax, 24(%r15)
vmovdqa %ymm14, 192(%rsp)
andnq %r13, %r12, %rax
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rax
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
movq %rax, 32(%r15)
vpandn %ymm1, %ymm3, %ymm3
andnq %r8, %r13, %rax
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rax
vpxor %ymm6, %ymm3, %ymm1
movq %rax, 40(%r15)
vpxor %ymm0, %ymm15, %ymm3
andnq %rbx, %r8, %rax
vmovdqa %ymm1, 96(%rsp)
xorq %r13, %rax
vpxor %ymm1, %ymm12, %ymm6
movq %rax, 48(%r15)
vpxor 0(%rdi), %ymm11, %ymm1
andnq %rbp, %rbx, %rax
vpsrlq $36, %ymm3, %ymm12
xorq %r8, %rax
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
movq %rax, 56(%r15)
vpor %ymm3, %ymm12, %ymm12
xorq -80(%r14), %rcx
vpsrlq $1, %ymm1, %ymm3
rorxq $2, %rcx, %rcx
vpsllq $63, %ymm1, %ymm1
xorq -32(%r14), %rdx
vpxor %ymm2, %ymm7, %ymm2
rorxq $9, %rdx, %rdx
vpxor 32(%rdi), %ymm8, %ymm7
xorq 16(%r14), %r9
vpxor 416(%rdi), %ymm10, %ymm5
rorxq $25, %r9, %r9
vpor %ymm1, %ymm3, %ymm3
xorq 24(%r14), %r11
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
rorxq $23, %r11, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
xorq 72(%r14), %r10
vpor %ymm1, %ymm15, %ymm1
rorxq $62, %r10, %r10
vpsrlq $13, %ymm5, %ymm15
andnq %r9, %rdx, %rbx
vpsllq $51, %ymm5, %ymm5
xorq %rcx, %rbx
vpor %ymm5, %ymm15, %ymm5
movq %rbx, 64(%r15)
vpandn %ymm7, %ymm3, %ymm15
andnq %rax, %r9, %rbp
vmovdqa %ymm2, 0(%rsp)
xorq %rdx, %rbp
vpxor %ymm12, %ymm15, %ymm15
movq %rbp, 72(%r15)
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm7, %ymm2
xorq %r9, %r12
vpxor %ymm2, %ymm3, %ymm2
movq %r12, 80(%r15)
vmovdqa %ymm2, 416(%rsp)
andnq %rcx, %r10, %r13
vpxor %ymm2, %ymm6, %ymm2
xorq %rax, %r13
vpandn %ymm5, %ymm1, %ymm6
movq %r13, 88(%r15)
vpxor %ymm7, %ymm6, %ymm6
andnq %rdx, %rcx, %r8
vpandn %ymm12, %ymm5, %ymm7
xorq %r10, %r8
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
movq %r8, 96(%r15)
vmovdqa %ymm14, 352(%rsp)
movq %r14, %rax
vpxor %ymm1, %ymm5, %ymm12
movq %r15, %r14
vpxor %ymm12, %ymm14, %ymm3
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm14
xorq -96(%r14), %rbx
vpxor 480(%rdi), %ymm11, %ymm13
xorq -56(%r14), %rbx
vpxor -96(%rdi), %ymm9, %ymm5
xorq -16(%r14), %rbx
vpsrlq $20, %ymm13, %ymm1
xorq 24(%r14), %rbx
vpsllq $44, %ymm13, %ymm13
xorq -88(%r14), %rbp
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
xorq -48(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
xorq -8(%r14), %rbp
vpsllq $54, %ymm14, %ymm14
xorq 32(%r14), %rbp
vpxor 96(%rdi), %ymm10, %ymm7
xorq -80(%r14), %r12
vpor %ymm1, %ymm14, %ymm1
xorq -40(%r14), %r12
vpsrlq $27, %ymm5, %ymm14
xorq 0(%r14), %r12
vpsllq $37, %ymm5, %ymm5
xorq 40(%r14), %r12
vmovdqa %ymm6, 32(%rsp)
xorq -72(%r14), %r13
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm5, %ymm14, %ymm5
xorq 8(%r14), %r13
vpsrlq $22, %ymm7, %ymm14
xorq 48(%r14), %r13
vpsllq $42, %ymm7, %ymm7
xorq -64(%r14), %r8
vpor %ymm7, %ymm14, %ymm7
xorq -24(%r14), %r8
vpsrlq $3, %ymm4, %ymm14
xorq 16(%r14), %r8
vpsllq $61, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm14, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm5, %ymm1, %ymm14
xorq %r8, %r11
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm14, %ymm3
xorq %rbx, %r10
vpandn %ymm7, %ymm5, %ymm14
rorxq $63, %r13, %rcx
vpxor %ymm1, %ymm14, %ymm14
xorq %rbp, %rcx
vpxor -64(%rdi), %ymm10, %ymm10
rorxq $63, %r8, %rdx
vmovdqa %ymm14, 384(%rsp)
xorq %r12, %rdx
vpxor %ymm14, %ymm15, %ymm15
rorxq $63, %rbx, %r9
vpandn %ymm4, %ymm7, %ymm14
xorq %r13, %r9
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
movq -96(%r14), %rbx
vpandn %ymm13, %ymm4, %ymm5
xorq %r11, %rbx
vpandn %ymm1, %ymm13, %ymm13
movq -48(%r14), %rbp
vpxor 64(%rsp), %ymm15, %ymm1
xorq %r10, %rbp
vpxor 320(%rdi), %ymm11, %ymm15
rorxq $20, %rbp, %rbp
vpxor 352(%rdi), %ymm8, %ymm11
movq 0(%r14), %r12
vpsllq $34, %ymm10, %ymm8
xorq %rcx, %r12
vpxor %ymm4, %ymm13, %ymm4
rorxq $21, %r12, %r12
vpxor 544(%rdi), %ymm9, %ymm13
movq 48(%r14), %r13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %rdx, %r13
vpsrlq $37, %ymm0, %ymm8
rorxq $43, %r13, %r13
vpsllq $27, %ymm0, %ymm0
movq 96(%r14), %r8
vpor %ymm0, %ymm8, %ymm9
xorq %r9, %r8
vpsllq $11, %ymm15, %ymm8
rorxq $50, %r8, %r8
vpsrlq $53, %ymm15, %ymm0
andnq %r13, %r12, %rax
vpor %ymm0, %ymm8, %ymm15
xorq %rbp, %rax
vpsrlq $51, %ymm11, %ymm8
movq %rax, -88(%r15)
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
andnq %r8, %r13, %rax
vpor %ymm0, %ymm8, %ymm0
xorq %r12, %rax
vpsrlq $26, %ymm13, %ymm8
movq %rax, -80(%r15)
vpsllq $38, %ymm13, %ymm13
andnq %rbx, %r8, %rax
vpxor %ymm5, %ymm6, %ymm7
xorq %r13, %rax
vpor %ymm8, %ymm13, %ymm11
movq %rax, -72(%r15)
vpandn %ymm0, %ymm15, %ymm8
andnq %rbp, %rbx, %rax
vpxor %ymm9, %ymm8, %ymm8
xorq %r8, %rax
vpandn %ymm15, %ymm9, %ymm13
movq %rax, -64(%r15)
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
andnq %r12, %rbp, %rax
vpandn %ymm11, %ymm0, %ymm7
xorq %rbx, %rax
vpxor -32(%rsp), %ymm3, %ymm6
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm15, %ymm7
movq %rax, -96(%r15)
vpandn %ymm10, %ymm11, %ymm15
movq -72(%r14), %rbx
vpxor %ymm0, %ymm15, %ymm15
xorq %rdx, %rbx
vpxor 320(%rsp), %ymm4, %ymm3
rorxq $36, %rbx, %rbx
vpxor %ymm6, %ymm15, %ymm0
movq -24(%r14), %rbp
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
xorq %r9, %rbp
vpandn %ymm9, %ymm10, %ymm6
rorxq $44, %rbp, %rbp
vpaddq %ymm0, %ymm0, %ymm10
movq -16(%r14), %r12
vpsrlq $63, %ymm0, %ymm9
xorq %r11, %r12
vpxor 192(%rsp), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm2, %ymm13, %ymm2
movq 32(%r14), %r13
vpxor %ymm6, %ymm11, %ymm6
xorq %r10, %r13
vpor %ymm9, %ymm10, %ymm11
rorxq $19, %r13, %r13
vpxor 128(%rsp), %ymm3, %ymm3
movq 80(%r14), %r8
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
xorq %rcx, %r8
vpsrlq $63, %ymm2, %ymm11
rorxq $3, %r8, %r8
vpxor %ymm7, %ymm3, %ymm3
andnq %r12, %rbp, %rax
vpor %ymm11, %ymm9, %ymm11
xorq %rbx, %rax
vpsrlq $63, %ymm3, %ymm9
movq %rax, -56(%r15)
vpxor %ymm0, %ymm11, %ymm11
andnq %r13, %r12, %rax
vpaddq %ymm3, %ymm3, %ymm0
xorq %rbp, %rax
vpxor %ymm1, %ymm6, %ymm1
movq %rax, -48(%r15)
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm9, %ymm9
xorq %r12, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -40(%r15)
vpor %ymm0, %ymm2, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $63, %ymm8, %ymm2
xorq %r13, %rax
vpxor %ymm0, %ymm3, %ymm0
movq %rax, -32(%r15)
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
.globl rk_k2
rk_k2:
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
movq $1, 608(%rsp)
2:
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
rorxq $39, %r12, %r12
vpandn %ymm6, %ymm3, %ymm6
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
movq 64(%r14), %r8
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
xorq %r11, %r8
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
rorxq $46, %r8, %r8
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
xorq %rbx, %rax
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
movq %rax, -16(%r15)
vpxor 0(%rsp), %ymm11, %ymm7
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
andnq %r8, %r13, %rax
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
xorq %r12, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 0(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
andnq %rbx, %r8, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
xorq %r13, %rax
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
movq %rax, 8(%r15)
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbp, %rbx, %rax
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
xorq %r8, %rax
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
movq %rax, 16(%r15)
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
movq -64(%r14), %rbx
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
xorq %r9, %rbx
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
rorxq $37, %rbx, %rbx
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
movq -56(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
xorq %r11, %rbp
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
rorxq $28, %rbp, %rbp
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
movq -8(%r14), %r12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
xorq %r10, %r12
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
rorxq $54, %r12, %r12
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
movq 40(%r14), %r13
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
xorq %rcx, %r13
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
rorxq $49, %r13, %r13
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq 88(%r14), %r8
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
xorq %rdx, %r8
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
rorxq $8, %r8, %r8
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
xorq %rbx, %rax
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
movq %rax, 24(%r15)
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
andnq %r13, %r12, %rax
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
xorq %rbp, %rax
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
movq %rax, 32(%r15)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
andnq %r8, %r13, %rax
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
xorq %r12, %rax
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
movq %rax, 40(%r15)
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
andnq %rbx, %r8, %rax
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
xorq %r13, %rax
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
movq %rax, 48(%r15)
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
andnq %rbp, %rbx, %rax
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
xorq %r8, %rax
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
movq %rax, 56(%r15)
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
xorq -80(%r14), %rcx
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
rorxq $2, %rcx, %rcx
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
xorq -32(%r14), %rdx
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
rorxq $9, %rdx, %rdx
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq 16(%r14), %r9
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
rorxq $25, %r9, %r9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
xorq 24(%r14), %r11
vpsrlq $29, %ymm0, %ymm10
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
vpor %ymm13, %ymm9, %ymm10
andnq %r9, %rdx, %rbx
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
xorq %rcx, %rbx
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
movq %rbx, 64(%r15)
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
andnq %rax, %r9, %rbp
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
xorq %rdx, %rbp
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
movq %rbp, 72(%r15)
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
vpaddq %ymm2, %ymm2, %ymm10
andnq %rcx, %r10, %r13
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
movq %r15, %r14
movq %rax, %r15
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
xorq -96(%r14), %rbx
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
xorq -56(%r14), %rbx
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
xorq -16(%r14), %rbx
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
xorq 24(%r14), %rbx
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq -88(%r14), %rbp
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
xorq -48(%r14), %rbp
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
xorq -8(%r14), %rbp
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
xorq 32(%r14), %rbp
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
xorq -80(%r14), %r12
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
xorq -40(%r14), %r12
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq 0(%r14), %r12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
xorq 40(%r14), %r12
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
xorq -72(%r14), %r13
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
xorq -32(%r14), %r13
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
xorq 8(%r14), %r13
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
xorq 48(%r14), %r13
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
xorq -64(%r14), %r8
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
xorq -24(%r14), %r8
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
xorq 16(%r14), %r8
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
xorq 56(%r14), %r8
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
rorxq $63, %rbp, %r11
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
xorq %r8, %r11
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
rorxq $63, %r12, %r10
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
xorq %rbx, %r10
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
rorxq $63, %r13, %rcx
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rcx
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
rorxq $63, %r8, %rdx
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rdx
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
rorxq $63, %rbx, %r9
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
xorq %r13, %r9
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
movq -96(%r14), %rbx
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
xorq %r11, %rbx
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
movq -48(%r14), %rbp
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
xorq %r10, %rbp
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
rorxq $20, %rbp, %rbp
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
movq 0(%r14), %r12
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
xorq %rcx, %r12
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
rorxq $21, %r12, %r12
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
movq 48(%r14), %r13
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
xorq %rdx, %r13
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
rorxq $43, %r13, %r13
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
movq 96(%r14), %r8
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
xorq %r9, %r8
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
rorxq $50, %r8, %r8
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
andnq %r13, %r12, %rax
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
xorq %rbp, %rax
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
movq %rax, -88(%r15)
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
andnq %r8, %r13, %rax
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
xorq %r12, %rax
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
movq %rax, -80(%r15)
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
andnq %rbx, %r8, %rax
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
xorq %r13, %rax
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq %rax, -72(%r15)
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
andnq %rbp, %rbx, %rax
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
xorq %r8, %rax
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
movq %rax, -64(%r15)
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
andnq %r12, %rbp, %rax
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
xorq 64(%rsi), %rax
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
movq %rax, -96(%r15)
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
movq -72(%r14), %rbx
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
xorq %rdx, %rbx
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
rorxq $36, %rbx, %rbx
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
movq -24(%r14), %rbp
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %r9, %rbp
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
rorxq $44, %rbp, %rbp
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
movq -16(%r14), %r12
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
xorq %r11, %r12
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
vpxor %ymm9, %ymm8, %ymm8
rorxq $19, %r13, %r13
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
movq 80(%r14), %r8
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq %rcx, %r8
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
rorxq $3, %r8, %r8
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
xorq %rbx, %rax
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
vpxor 128(%rsp), %ymm3, %ymm3
movq %rax, -48(%r15)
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
decq 608(%rsp)
jne 2b
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
movq -88(%r14), %rbx
vpsrlq $63, %ymm3, %ymm12
xorq %r10, %rbx
vpaddq %ymm3, %ymm3, %ymm3
rorxq $63, %rbx, %rbx
vpxor %ymm4, %ymm10, %ymm2
movq -40(%r14), %rbp
vpxor -128(%rsp), %ymm8, %ymm4
xorq %rcx, %rbp
vpor %ymm3, %ymm12, %ymm3
rorxq $58, %rbp, %rbp
vpsrlq $6, %ymm6, %ymm12
movq 8(%r14), %r12
vpsllq $58, %ymm6, %ymm6
xorq %rdx, %r12
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
rorxq $39, %r12, %r12
vpsllq $44, %ymm4, %ymm4
movq 56(%r14), %r13
vpor %ymm4, %ymm12, %ymm12
xorq %r9, %r13
vpxor -96(%rsp), %ymm9, %ymm1
rorxq $56, %r13, %r13
vpandn %ymm12, %ymm6, %ymm4
movq 64(%r14), %r8
vpxor %ymm3, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rdi)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
xorq %rbx, %rax
vpandn %ymm6, %ymm3, %ymm6
movq %rax, -16(%r15)
vmovdqa %ymm1, 0(%rdi)
andnq %r13, %r12, %rax
vpsrlq $41, %ymm2, %ymm1
xorq %rbp, %rax
vpsllq $23, %ymm2, %ymm2
movq %rax, -8(%r15)
vpor %ymm1, %ymm2, %ymm1
andnq %r8, %r13, %rax
vpandn %ymm1, %ymm4, %ymm2
xorq %r12, %rax
vpxor %ymm1, %ymm6, %ymm6
movq %rax, 0(%r15)
vpxor %ymm2, %ymm12, %ymm12
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
xorq %r13, %rax
vpxor %ymm8, %ymm14, %ymm6
movq %rax, 8(%r15)
vpxor 32(%rsp), %ymm9, %ymm1
andnq %rbp, %rbx, %rax
vpxor %ymm4, %ymm2, %ymm2
xorq %r8, %rax
vpsrlq $17, %ymm6, %ymm4
movq %rax, 16(%r15)
vpsllq $47, %ymm6, %ymm6
movq -64(%r14), %rbx
vpor %ymm4, %ymm6, %ymm6
xorq %r9, %rbx
vpsrlq $39, %ymm1, %ymm4
rorxq $37, %rbx, %rbx
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm4
xorq %r11, %rbp
vpxor 0(%rsp), %ymm11, %ymm7
rorxq $28, %rbp, %rbp
vpandn %ymm4, %ymm6, %ymm1
movq -8(%r14), %r12
vmovdqa %ymm2, -96(%rdi)
xorq %r10, %r12
vpxor %ymm1, %ymm7, %ymm1
rorxq $54, %r12, %r12
vmovdqa %ymm1, 64(%rdi)
movq 40(%r14), %r13
vpxor %ymm1, %ymm2, %ymm2
xorq %rcx, %r13
vpsrlq $23, %ymm3, %ymm1
rorxq $49, %r13, %r13
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
movq 88(%r14), %r8
vpor %ymm1, %ymm3, %ymm1
xorq %rdx, %r8
vpandn %ymm1, %ymm4, %ymm3
rorxq $8, %r8, %r8
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm3, %ymm3
xorq %rbx, %rax
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 24(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
andnq %r13, %r12, %rax
vmovdqa %ymm3, 96(%rdi)
xorq %rbp, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
movq %rax, 32(%r15)
vpxor %ymm4, %ymm3, %ymm4
andnq %r8, %r13, %rax
vpandn %ymm7, %ymm14, %ymm3
xorq %r12, %rax
vmovdqa %ymm6, 32(%rdi)
movq %rax, 40(%r15)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm15, %ymm6
xorq %r13, %rax
vpxor 64(%rsp), %ymm11, %ymm15
movq %rax, 48(%r15)
vpxor %ymm5, %ymm9, %ymm14
andnq %rbp, %rbx, %rax
vpsrlq $28, %ymm6, %ymm5
xorq %r8, %rax
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
movq %rax, 56(%r15)
vpxor 96(%rsp), %ymm8, %ymm1
xorq -80(%r14), %rcx
vpor %ymm5, %ymm6, %ymm6
rorxq $2, %rcx, %rcx
vpsrlq $57, %ymm15, %ymm5
xorq -32(%r14), %rdx
vpsllq $7, %ymm15, %ymm15
rorxq $9, %rdx, %rdx
vmovdqa %ymm12, -128(%rdi)
xorq 16(%r14), %r9
vpxor 128(%rsp), %ymm10, %ymm12
rorxq $25, %r9, %r9
vpor %ymm5, %ymm15, %ymm15
xorq 24(%r14), %r11
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
rorxq $23, %r11, %rax
vpsllq $54, %ymm14, %ymm14
xorq 72(%r14), %r10
vpor %ymm1, %ymm14, %ymm1
rorxq $62, %r10, %r10
vpsrlq $5, %ymm12, %ymm14
andnq %r9, %rdx, %rbx
vpsllq $59, %ymm12, %ymm12
xorq %rcx, %rbx
vpor %ymm12, %ymm14, %ymm12
movq %rbx, 64(%r15)
vpandn %ymm5, %ymm15, %ymm14
andnq %rax, %r9, %rbp
vmovdqa %ymm3, 160(%rdi)
xorq %rdx, %rbp
vpxor %ymm6, %ymm14, %ymm14
movq %rbp, 72(%r15)
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm5, %ymm3
xorq %r9, %r12
vpxor %ymm3, %ymm15, %ymm3
movq %r12, 80(%r15)
vpxor %ymm3, %ymm7, %ymm7
andnq %rcx, %r10, %r13
vmovdqa %ymm3, 352(%rdi)
xorq %rax, %r13
vpandn %ymm12, %ymm1, %ymm3
movq %r13, 88(%r15)
vpxor %ymm5, %ymm3, %ymm5
andnq %rdx, %rcx, %r8
vpandn %ymm6, %ymm12, %ymm3
xorq %r10, %r8
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq %r8, 96(%r15)
vpandn %ymm15, %ymm6, %ymm1
movq %r14, %rax
vpxor 256(%rsp), %ymm11, %ymm6
movq %r15, %r14
vpxor %ymm1, %ymm12, %ymm12
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm1
xorq -96(%r14), %rbx
vpsrlq $12, %ymm6, %ymm13
xorq -56(%r14), %rbx
vpsllq $52, %ymm6, %ymm6
xorq -16(%r14), %rbx
vpxor 160(%rsp), %ymm9, %ymm15
xorq 24(%r14), %rbx
vpor %ymm6, %ymm13, %ymm13
xorq -88(%r14), %rbp
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
xorq -48(%r14), %rbp
vpxor %ymm5, %ymm2, %ymm2
xorq -8(%r14), %rbp
vmovdqa %ymm5, 384(%rdi)
xorq 32(%r14), %rbp
vpxor 192(%rsp), %ymm10, %ymm5
xorq -80(%r14), %r12
vpor %ymm1, %ymm6, %ymm6
xorq -40(%r14), %r12
vpsrlq $19, %ymm15, %ymm1
xorq 0(%r14), %r12
vpsllq $45, %ymm15, %ymm15
xorq 40(%r14), %r12
vmovdqa %ymm4, 128(%rdi)
xorq -72(%r14), %r13
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm1, %ymm15, %ymm1
xorq 8(%r14), %r13
vpsrlq $14, %ymm5, %ymm15
xorq 48(%r14), %r13
vpsllq $50, %ymm5, %ymm5
xorq -64(%r14), %r8
vpor %ymm5, %ymm15, %ymm5
xorq -24(%r14), %r8
vpsrlq $59, %ymm4, %ymm15
xorq 16(%r14), %r8
vpsllq $5, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm15, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm1, %ymm6, %ymm15
xorq %r8, %r11
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm15, %ymm15
xorq %rbx, %r10
vpandn %ymm5, %ymm1, %ymm3
rorxq $63, %r13, %rcx
vpxor %ymm6, %ymm3, %ymm3
xorq %rbp, %rcx
vmovdqa %ymm3, 320(%rdi)
rorxq $63, %r8, %rdx
vpxor %ymm3, %ymm14, %ymm3
xorq %r12, %rdx
vpandn %ymm4, %ymm5, %ymm14
rorxq $63, %rbx, %r9
vpxor %ymm1, %ymm14, %ymm14
xorq %r13, %r9
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
movq -96(%r14), %rbx
vpxor %ymm5, %ymm2, %ymm1
xorq %r11, %rbx
vpandn %ymm6, %ymm13, %ymm2
movq -48(%r14), %rbp
vpxor 320(%rsp), %ymm10, %ymm10
xorq %r10, %rbp
vpxor %ymm4, %ymm2, %ymm4
rorxq $20, %rbp, %rbp
vpxor 352(%rsp), %ymm0, %ymm0
movq 0(%r14), %r12
vpxor -64(%rdi), %ymm4, %ymm13
xorq %rcx, %r12
vpxor -32(%rdi), %ymm15, %ymm2
rorxq $21, %r12, %r12
vpxor 96(%rdi), %ymm13, %ymm15
movq 48(%r14), %r13
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq %rdx, %r13
vpsllq $42, %ymm10, %ymm10
rorxq $43, %r13, %r13
vpxor 448(%rsp), %ymm9, %ymm9
movq 96(%r14), %r8
vpxor 416(%rsp), %ymm8, %ymm6
xorq %r9, %r8
vpsllq $35, %ymm0, %ymm8
rorxq $50, %r8, %r8
vpor %ymm11, %ymm10, %ymm11
andnq %r13, %r12, %rax
vpsrlq $29, %ymm0, %ymm10
xorq %rbp, %rax
vpsrlq $45, %ymm13, %ymm0
movq %rax, -88(%r15)
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
andnq %r8, %r13, %rax
vpsrlq $43, %ymm6, %ymm10
xorq %r12, %rax
vpsllq $21, %ymm6, %ymm6
movq %rax, -80(%r15)
vpor %ymm0, %ymm13, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $18, %ymm9, %ymm13
xorq %r13, %rax
vpsllq $46, %ymm9, %ymm9
movq %rax, -72(%r15)
vpor %ymm6, %ymm10, %ymm6
andnq %rbp, %rbx, %rax
vpor %ymm13, %ymm9, %ymm10
xorq %r8, %rax
vpandn %ymm0, %ymm8, %ymm13
movq %rax, -64(%r15)
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
andnq %r12, %rbp, %rax
vpxor %ymm7, %ymm13, %ymm9
xorq %rbx, %rax
vpandn %ymm6, %ymm0, %ymm7
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm8, %ymm7
movq %rax, -96(%r15)
vpxor 416(%rdi), %ymm15, %ymm15
movq -72(%r14), %rbx
vpxor %ymm1, %ymm7, %ymm1
xorq %rdx, %rbx
vmovdqa %ymm7, 544(%rdi)
rorxq $36, %rbx, %rbx
vpandn %ymm10, %ymm6, %ymm7
movq -24(%r14), %rbp
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
xorq %r9, %rbp
vpandn %ymm11, %ymm10, %ymm15
rorxq $44, %rbp, %rbp
vpandn %ymm8, %ymm11, %ymm11
movq -16(%r14), %r12
vpxor %ymm6, %ymm15, %ymm15
xorq %r11, %r12
vpxor 0(%rdi), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm10, %ymm11, %ymm6
movq 32(%r14), %r13
vpxor %ymm2, %ymm15, %ymm2
xorq %r10, %r13
vpxor %ymm6, %ymm3, %ymm8
rorxq $19, %r13, %r13
vpaddq %ymm2, %ymm2, %ymm10
movq 80(%r14), %r8
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
xorq %rcx, %r8
vpor %ymm3, %ymm10, %ymm3
rorxq $3, %r8, %r8
vpxor %ymm1, %ymm3, %ymm10
andnq %r12, %rbp, %rax
vpaddq %ymm9, %ymm9, %ymm3
xorq %rbx, %rax
vpor %ymm3, %ymm11, %ymm3
movq %rax, -56(%r15)
vpxor %ymm2, %ymm3, %ymm11
andnq %r13, %r12, %rax
vpsrlq $63, %ymm0, %ymm3
xorq %rbp, %rax
vpaddq %ymm0, %ymm0, %ymm2
movq %rax, -48(%r15)
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
andnq %r8, %r13, %rax
vpxor %ymm3, %ymm9, %ymm9
xorq %r12, %rax
vpaddq %ymm8, %ymm8, %ymm3
movq %rax, -40(%r15)
vpor %ymm2, %ymm3, %ymm2
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm2, %ymm0
xorq %r13, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -32(%r15)
vpaddq %ymm1, %ymm1, %ymm1
andnq %rbp, %rbx, %rax
vpor %ymm1, %ymm2, %ymm1
xorq %r8, %rax
vpxor %ymm1, %ymm8, %ymm8
movq %rax, -24(%r15)
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
movq -88(%r14), %rbx
vpxor %ymm4, %ymm10, %ymm6
xorq %r10, %rbx
vpsrlq $7, %ymm1, %ymm4
rorxq $63, %rbx, %rbx
vpsllq $57, %ymm1, %ymm1
movq -40(%r14), %rbp
vpxor -128(%rdi), %ymm8, %ymm2
xorq %rcx, %rbp
vpor %ymm1, %ymm4, %ymm1
rorxq $58, %rbp, %rbp
vpsrlq $14, %ymm3, %ymm4
movq 8(%r14), %r12
vpsllq $50, %ymm3, %ymm3
xorq %rdx, %r12
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
rorxq $39, %r12, %r12
vpsllq $36, %ymm2, %ymm2
movq 56(%r14), %r13
vpor %ymm4, %ymm2, %ymm2
xorq %r9, %r13
vpxor 64(%rdi), %ymm9, %ymm12
rorxq $56, %r13, %r13
vpandn %ymm2, %ymm3, %ymm4
movq 64(%r14), %r8
vpxor %ymm1, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rsp)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq %rbx, %rax
vmovdqa %ymm12, 64(%rsp)
movq %rax, -16(%r15)
vpsrlq $49, %ymm6, %ymm12
andnq %r13, %r12, %rax
vpsllq $15, %ymm6, %ymm6
xorq %rbp, %rax
vpor %ymm6, %ymm12, %ymm6
movq %rax, -8(%r15)
vpandn %ymm6, %ymm4, %ymm12
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm12, %ymm2
xorq %r12, %rax
vpxor 0(%rsi), %ymm2, %ymm12
movq %rax, 0(%r15)
vpandn %ymm1, %ymm6, %ymm2
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq %r13, %rax
vpxor 160(%rdi), %ymm11, %ymm4
movq %rax, 8(%r15)
vpxor %ymm1, %ymm6, %ymm3
andnq %rbp, %rbx, %rax
vpxor %ymm8, %ymm14, %ymm1
xorq %r8, %rax
vpxor %ymm7, %ymm10, %ymm6
movq %rax, 16(%r15)
vpxor 384(%rdi), %ymm9, %ymm7
movq -64(%r14), %rbx
vmovdqa %ymm3, 320(%rsp)
xorq %r9, %rbx
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
rorxq $37, %rbx, %rbx
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm1
xorq %r11, %rbp
vpsrlq $47, %ymm7, %ymm4
rorxq $28, %rbp, %rbp
vpsllq $17, %ymm7, %ymm7
movq -8(%r14), %r12
vpor %ymm4, %ymm7, %ymm7
xorq %r10, %r12
vpandn %ymm7, %ymm1, %ymm4
rorxq $54, %r12, %r12
vmovdqa %ymm2, 160(%rsp)
movq 40(%r14), %r13
vpxor %ymm4, %ymm3, %ymm4
xorq %rcx, %r13
vmovdqa %ymm4, -96(%rsp)
rorxq $49, %r13, %r13
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
movq 88(%r14), %r8
vpsllq $33, %ymm6, %ymm6
xorq %rdx, %r8
vpor %ymm2, %ymm6, %ymm2
rorxq $8, %r8, %r8
vpxor -32(%rdi), %ymm0, %ymm6
andnq %r12, %rbp, %rax
vpandn %ymm2, %ymm7, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
movq %rax, 24(%r15)
vmovdqa %ymm14, 192(%rsp)
andnq %r13, %r12, %rax
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rax
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
movq %rax, 32(%r15)
vpandn %ymm1, %ymm3, %ymm3
andnq %r8, %r13, %rax
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rax
vpxor %ymm6, %ymm3, %ymm1
movq %rax, 40(%r15)
vpxor %ymm0, %ymm15, %ymm3
andnq %rbx, %r8, %rax
vmovdqa %ymm1, 96(%rsp)
xorq %r13, %rax
vpxor %ymm1, %ymm12, %ymm6
movq %rax, 48(%r15)
vpxor 0(%rdi), %ymm11, %ymm1
andnq %rbp, %rbx, %rax
vpsrlq $36, %ymm3, %ymm12
xorq %r8, %rax
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
movq %rax, 56(%r15)
vpor %ymm3, %ymm12, %ymm12
xorq -80(%r14), %rcx
vpsrlq $1, %ymm1, %ymm3
rorxq $2, %rcx, %rcx
vpsllq $63, %ymm1, %ymm1
xorq -32(%r14), %rdx
vpxor %ymm2, %ymm7, %ymm2
rorxq $9, %rdx, %rdx
vpxor 32(%rdi), %ymm8, %ymm7
xorq 16(%r14), %r9
vpxor 416(%rdi), %ymm10, %ymm5
rorxq $25, %r9, %r9
vpor %ymm1, %ymm3, %ymm3
xorq 24(%r14), %r11
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
rorxq $23, %r11, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
xorq 72(%r14), %r10
vpor %ymm1, %ymm15, %ymm1
rorxq $62, %r10, %r10
vpsrlq $13, %ymm5, %ymm15
andnq %r9, %rdx, %rbx
vpsllq $51, %ymm5, %ymm5
xorq %rcx, %rbx
vpor %ymm5, %ymm15, %ymm5
movq %rbx, 64(%r15)
vpandn %ymm7, %ymm3, %ymm15
andnq %rax, %r9, %rbp
vmovdqa %ymm2, 0(%rsp)
xorq %rdx, %rbp
vpxor %ymm12, %ymm15, %ymm15
movq %rbp, 72(%r15)
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm7, %ymm2
xorq %r9, %r12
vpxor %ymm2, %ymm3, %ymm2
movq %r12, 80(%r15)
vmovdqa %ymm2, 416(%rsp)
andnq %rcx, %r10, %r13
vpxor %ymm2, %ymm6, %ymm2
xorq %rax, %r13
vpandn %ymm5, %ymm1, %ymm6
movq %r13, 88(%r15)
vpxor %ymm7, %ymm6, %ymm6
andnq %rdx, %rcx, %r8
vpandn %ymm12, %ymm5, %ymm7
xorq %r10, %r8
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
movq %r8, 96(%r15)
vmovdqa %ymm14, 352(%rsp)
movq %r14, %rax
vpxor %ymm1, %ymm5, %ymm12
movq %r15, %r14
vpxor %ymm12, %ymm14, %ymm3
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm14
xorq -96(%r14), %rbx
vpxor 480(%rdi), %ymm11, %ymm13
xorq -56(%r14), %rbx
vpxor -96(%rdi), %ymm9, %ymm5
xorq -16(%r14), %rbx
vpsrlq $20, %ymm13, %ymm1
xorq 24(%r14), %rbx
vpsllq $44, %ymm13, %ymm13
xorq -88(%r14), %rbp
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
xorq -48(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
xorq -8(%r14), %rbp
vpsllq $54, %ymm14, %ymm14
xorq 32(%r14), %rbp
vpxor 96(%rdi), %ymm10, %ymm7
xorq -80(%r14), %r12
vpor %ymm1, %ymm14, %ymm1
xorq -40(%r14), %r12
vpsrlq $27, %ymm5, %ymm14
xorq 0(%r14), %r12
vpsllq $37, %ymm5, %ymm5
xorq 40(%r14), %r12
vmovdqa %ymm6, 32(%rsp)
xorq -72(%r14), %r13
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm5, %ymm14, %ymm5
xorq 8(%r14), %r13
vpsrlq $22, %ymm7, %ymm14
xorq 48(%r14), %r13
vpsllq $42, %ymm7, %ymm7
xorq -64(%r14), %r8
vpor %ymm7, %ymm14, %ymm7
xorq -24(%r14), %r8
vpsrlq $3, %ymm4, %ymm14
xorq 16(%r14), %r8
vpsllq $61, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm14, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm5, %ymm1, %ymm14
xorq %r8, %r11
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm14, %ymm3
xorq %rbx, %r10
vpandn %ymm7, %ymm5, %ymm14
rorxq $63, %r13, %rcx
vpxor %ymm1, %ymm14, %ymm14
xorq %rbp, %rcx
vpxor -64(%rdi), %ymm10, %ymm10
rorxq $63, %r8, %rdx
vmovdqa %ymm14, 384(%rsp)
xorq %r12, %rdx
vpxor %ymm14, %ymm15, %ymm15
rorxq $63, %rbx, %r9
vpandn %ymm4, %ymm7, %ymm14
xorq %r13, %r9
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
movq -96(%r14), %rbx
vpandn %ymm13, %ymm4, %ymm5
xorq %r11, %rbx
vpandn %ymm1, %ymm13, %ymm13
movq -48(%r14), %rbp
vpxor 64(%rsp), %ymm15, %ymm1
xorq %r10, %rbp
vpxor 320(%rdi), %ymm11, %ymm15
rorxq $20, %rbp, %rbp
vpxor 352(%rdi), %ymm8, %ymm11
movq 0(%r14), %r12
vpsllq $34, %ymm10, %ymm8
xorq %rcx, %r12
vpxor %ymm4, %ymm13, %ymm4
rorxq $21, %r12, %r12
vpxor 544(%rdi), %ymm9, %ymm13
movq 48(%r14), %r13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %rdx, %r13
vpsrlq $37, %ymm0, %ymm8
rorxq $43, %r13, %r13
vpsllq $27, %ymm0, %ymm0
movq 96(%r14), %r8
vpor %ymm0, %ymm8, %ymm9
xorq %r9, %r8
vpsllq $11, %ymm15, %ymm8
rorxq $50, %r8, %r8
vpsrlq $53, %ymm15, %ymm0
andnq %r13, %r12, %rax
vpor %ymm0, %ymm8, %ymm15
xorq %rbp, %rax
vpsrlq $51, %ymm11, %ymm8
movq %rax, -88(%r15)
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
andnq %r8, %r13, %rax
vpor %ymm0, %ymm8, %ymm0
xorq %r12, %rax
vpsrlq $26, %ymm13, %ymm8
movq %rax, -80(%r15)
vpsllq $38, %ymm13, %ymm13
andnq %rbx, %r8, %rax
vpxor %ymm5, %ymm6, %ymm7
xorq %r13, %rax
vpor %ymm8, %ymm13, %ymm11
movq %rax, -72(%r15)
vpandn %ymm0, %ymm15, %ymm8
andnq %rbp, %rbx, %rax
vpxor %ymm9, %ymm8, %ymm8
xorq %r8, %rax
vpandn %ymm15, %ymm9, %ymm13
movq %rax, -64(%r15)
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
andnq %r12, %rbp, %rax
vpandn %ymm11, %ymm0, %ymm7
xorq %rbx, %rax
vpxor -32(%rsp), %ymm3, %ymm6
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm15, %ymm7
movq %rax, -96(%r15)
vpandn %ymm10, %ymm11, %ymm15
movq -72(%r14), %rbx
vpxor %ymm0, %ymm15, %ymm15
xorq %rdx, %rbx
vpxor 320(%rsp), %ymm4, %ymm3
rorxq $36, %rbx, %rbx
vpxor %ymm6, %ymm15, %ymm0
movq -24(%r14), %rbp
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
xorq %r9, %rbp
vpandn %ymm9, %ymm10, %ymm6
rorxq $44, %rbp, %rbp
vpaddq %ymm0, %ymm0, %ymm10
movq -16(%r14), %r12
vpsrlq $63, %ymm0, %ymm9
xorq %r11, %r12
vpxor 192(%rsp), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm2, %ymm13, %ymm2
movq 32(%r14), %r13
vpxor %ymm6, %ymm11, %ymm6
xorq %r10, %r13
vpor %ymm9, %ymm10, %ymm11
rorxq $19, %r13, %r13
vpxor 128(%rsp), %ymm3, %ymm3
movq 80(%r14), %r8
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
xorq %rcx, %r8
vpsrlq $63, %ymm2, %ymm11
rorxq $3, %r8, %r8
vpxor %ymm7, %ymm3, %ymm3
andnq %r12, %rbp, %rax
vpor %ymm11, %ymm9, %ymm11
xorq %rbx, %rax
vpsrlq $63, %ymm3, %ymm9
movq %rax, -56(%r15)
vpxor %ymm0, %ymm11, %ymm11
andnq %r13, %r12, %rax
vpaddq %ymm3, %ymm3, %ymm0
xorq %rbp, %rax
vpxor %ymm1, %ymm6, %ymm1
movq %rax, -48(%r15)
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm9, %ymm9
xorq %r12, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -40(%r15)
vpor %ymm0, %ymm2, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $63, %ymm8, %ymm2
xorq %r13, %rax
vpxor %ymm0, %ymm3, %ymm0
movq %rax, -32(%r15)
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
.globl rk_k3
rk_k3:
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
movq $2, 608(%rsp)
2:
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
rorxq $39, %r12, %r12
vpandn %ymm6, %ymm3, %ymm6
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
movq 64(%r14), %r8
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
xorq %r11, %r8
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
rorxq $46, %r8, %r8
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
xorq %rbx, %rax
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
movq %rax, -16(%r15)
vpxor 0(%rsp), %ymm11, %ymm7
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
andnq %r8, %r13, %rax
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
xorq %r12, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 0(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
andnq %rbx, %r8, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
xorq %r13, %rax
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
movq %rax, 8(%r15)
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbp, %rbx, %rax
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
xorq %r8, %rax
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
movq %rax, 16(%r15)
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
movq -64(%r14), %rbx
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
xorq %r9, %rbx
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
rorxq $37, %rbx, %rbx
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
movq -56(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
xorq %r11, %rbp
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
rorxq $28, %rbp, %rbp
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
movq -8(%r14), %r12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
xorq %r10, %r12
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
rorxq $54, %r12, %r12
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
movq 40(%r14), %r13
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
xorq %rcx, %r13
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
rorxq $49, %r13, %r13
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq 88(%r14), %r8
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
xorq %rdx, %r8
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
rorxq $8, %r8, %r8
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
xorq %rbx, %rax
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
movq %rax, 24(%r15)
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
andnq %r13, %r12, %rax
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
xorq %rbp, %rax
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
movq %rax, 32(%r15)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
andnq %r8, %r13, %rax
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
xorq %r12, %rax
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
movq %rax, 40(%r15)
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
andnq %rbx, %r8, %rax
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
xorq %r13, %rax
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
movq %rax, 48(%r15)
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
andnq %rbp, %rbx, %rax
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
xorq %r8, %rax
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
movq %rax, 56(%r15)
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
xorq -80(%r14), %rcx
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
rorxq $2, %rcx, %rcx
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
xorq -32(%r14), %rdx
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
rorxq $9, %rdx, %rdx
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq 16(%r14), %r9
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
rorxq $25, %r9, %r9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
xorq 24(%r14), %r11
vpsrlq $29, %ymm0, %ymm10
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
vpor %ymm13, %ymm9, %ymm10
andnq %r9, %rdx, %rbx
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
xorq %rcx, %rbx
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
movq %rbx, 64(%r15)
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
andnq %rax, %r9, %rbp
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
xorq %rdx, %rbp
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
movq %rbp, 72(%r15)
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
vpaddq %ymm2, %ymm2, %ymm10
andnq %rcx, %r10, %r13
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
movq %r15, %r14
movq %rax, %r15
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
xorq -96(%r14), %rbx
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
xorq -56(%r14), %rbx
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
xorq -16(%r14), %rbx
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
xorq 24(%r14), %rbx
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq -88(%r14), %rbp
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
xorq -48(%r14), %rbp
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
xorq -8(%r14), %rbp
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
xorq 32(%r14), %rbp
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
xorq -80(%r14), %r12
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
xorq -40(%r14), %r12
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq 0(%r14), %r12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
xorq 40(%r14), %r12
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
xorq -72(%r14), %r13
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
xorq -32(%r14), %r13
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
xorq 8(%r14), %r13
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
xorq 48(%r14), %r13
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
xorq -64(%r14), %r8
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
xorq -24(%r14), %r8
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
xorq 16(%r14), %r8
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
xorq 56(%r14), %r8
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
rorxq $63, %rbp, %r11
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
xorq %r8, %r11
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
rorxq $63, %r12, %r10
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
xorq %rbx, %r10
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
rorxq $63, %r13, %rcx
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rcx
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
rorxq $63, %r8, %rdx
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rdx
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
rorxq $63, %rbx, %r9
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
xorq %r13, %r9
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
movq -96(%r14), %rbx
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
xorq %r11, %rbx
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
movq -48(%r14), %rbp
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
xorq %r10, %rbp
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
rorxq $20, %rbp, %rbp
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
movq 0(%r14), %r12
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
xorq %rcx, %r12
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
rorxq $21, %r12, %r12
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
movq 48(%r14), %r13
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
xorq %rdx, %r13
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
rorxq $43, %r13, %r13
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
movq 96(%r14), %r8
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
xorq %r9, %r8
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
rorxq $50, %r8, %r8
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
andnq %r13, %r12, %rax
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
xorq %rbp, %rax
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
movq %rax, -88(%r15)
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
andnq %r8, %r13, %rax
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
xorq %r12, %rax
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
movq %rax, -80(%r15)
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
andnq %rbx, %r8, %rax
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
xorq %r13, %rax
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq %rax, -72(%r15)
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
andnq %rbp, %rbx, %rax
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
xorq %r8, %rax
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
movq %rax, -64(%r15)
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
andnq %r12, %rbp, %rax
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
xorq 64(%rsi), %rax
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
movq %rax, -96(%r15)
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
movq -72(%r14), %rbx
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
xorq %rdx, %rbx
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
rorxq $36, %rbx, %rbx
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
movq -24(%r14), %rbp
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %r9, %rbp
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
rorxq $44, %rbp, %rbp
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
movq -16(%r14), %r12
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
xorq %r11, %r12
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
vpxor %ymm9, %ymm8, %ymm8
rorxq $19, %r13, %r13
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
movq 80(%r14), %r8
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq %rcx, %r8
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
rorxq $3, %r8, %r8
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
xorq %rbx, %rax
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
vpxor 128(%rsp), %ymm3, %ymm3
movq %rax, -48(%r15)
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
decq 608(%rsp)
jne 2b
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
movq -88(%r14), %rbx
vpsrlq $63, %ymm3, %ymm12
xorq %r10, %rbx
vpaddq %ymm3, %ymm3, %ymm3
rorxq $63, %rbx, %rbx
vpxor %ymm4, %ymm10, %ymm2
movq -40(%r14), %rbp
vpxor -128(%rsp), %ymm8, %ymm4
xorq %rcx, %rbp
vpor %ymm3, %ymm12, %ymm3
rorxq $58, %rbp, %rbp
vpsrlq $6, %ymm6, %ymm12
movq 8(%r14), %r12
vpsllq $58, %ymm6, %ymm6
xorq %rdx, %r12
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
rorxq $39, %r12, %r12
vpsllq $44, %ymm4, %ymm4
movq 56(%r14), %r13
vpor %ymm4, %ymm12, %ymm12
xorq %r9, %r13
vpxor -96(%rsp), %ymm9, %ymm1
rorxq $56, %r13, %r13
vpandn %ymm12, %ymm6, %ymm4
movq 64(%r14), %r8
vpxor %ymm3, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rdi)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
xorq %rbx, %rax
vpandn %ymm6, %ymm3, %ymm6
movq %rax, -16(%r15)
vmovdqa %ymm1, 0(%rdi)
andnq %r13, %r12, %rax
vpsrlq $41, %ymm2, %ymm1
xorq %rbp, %rax
vpsllq $23, %ymm2, %ymm2
movq %rax, -8(%r15)
vpor %ymm1, %ymm2, %ymm1
andnq %r8, %r13, %rax
vpandn %ymm1, %ymm4, %ymm2
xorq %r12, %rax
vpxor %ymm1, %ymm6, %ymm6
movq %rax, 0(%r15)
vpxor %ymm2, %ymm12, %ymm12
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
xorq %r13, %rax
vpxor %ymm8, %ymm14, %ymm6
movq %rax, 8(%r15)
vpxor 32(%rsp), %ymm9, %ymm1
andnq %rbp, %rbx, %rax
vpxor %ymm4, %ymm2, %ymm2
xorq %r8, %rax
vpsrlq $17, %ymm6, %ymm4
movq %rax, 16(%r15)
vpsllq $47, %ymm6, %ymm6
movq -64(%r14), %rbx
vpor %ymm4, %ymm6, %ymm6
xorq %r9, %rbx
vpsrlq $39, %ymm1, %ymm4
rorxq $37, %rbx, %rbx
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm4
xorq %r11, %rbp
vpxor 0(%rsp), %ymm11, %ymm7
rorxq $28, %rbp, %rbp
vpandn %ymm4, %ymm6, %ymm1
movq -8(%r14), %r12
vmovdqa %ymm2, -96(%rdi)
xorq %r10, %r12
vpxor %ymm1, %ymm7, %ymm1
rorxq $54, %r12, %r12
vmovdqa %ymm1, 64(%rdi)
movq 40(%r14), %r13
vpxor %ymm1, %ymm2, %ymm2
xorq %rcx, %r13
vpsrlq $23, %ymm3, %ymm1
rorxq $49, %r13, %r13
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
movq 88(%r14), %r8
vpor %ymm1, %ymm3, %ymm1
xorq %rdx, %r8
vpandn %ymm1, %ymm4, %ymm3
rorxq $8, %r8, %r8
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm3, %ymm3
xorq %rbx, %rax
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 24(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
andnq %r13, %r12, %rax
vmovdqa %ymm3, 96(%rdi)
xorq %rbp, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
movq %rax, 32(%r15)
vpxor %ymm4, %ymm3, %ymm4
andnq %r8, %r13, %rax
vpandn %ymm7, %ymm14, %ymm3
xorq %r12, %rax
vmovdqa %ymm6, 32(%rdi)
movq %rax, 40(%r15)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm15, %ymm6
xorq %r13, %rax
vpxor 64(%rsp), %ymm11, %ymm15
movq %rax, 48(%r15)
vpxor %ymm5, %ymm9, %ymm14
andnq %rbp, %rbx, %rax
vpsrlq $28, %ymm6, %ymm5
xorq %r8, %rax
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
movq %rax, 56(%r15)
vpxor 96(%rsp), %ymm8, %ymm1
xorq -80(%r14), %rcx
vpor %ymm5, %ymm6, %ymm6
rorxq $2, %rcx, %rcx
vpsrlq $57, %ymm15, %ymm5
xorq -32(%r14), %rdx
vpsllq $7, %ymm15, %ymm15
rorxq $9, %rdx, %rdx
vmovdqa %ymm12, -128(%rdi)
xorq 16(%r14), %r9
vpxor 128(%rsp), %ymm10, %ymm12
rorxq $25, %r9, %r9
vpor %ymm5, %ymm15, %ymm15
xorq 24(%r14), %r11
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
rorxq $23, %r11, %rax
vpsllq $54, %ymm14, %ymm14
xorq 72(%r14), %r10
vpor %ymm1, %ymm14, %ymm1
rorxq $62, %r10, %r10
vpsrlq $5, %ymm12, %ymm14
andnq %r9, %rdx, %rbx
vpsllq $59, %ymm12, %ymm12
xorq %rcx, %rbx
vpor %ymm12, %ymm14, %ymm12
movq %rbx, 64(%r15)
vpandn %ymm5, %ymm15, %ymm14
andnq %rax, %r9, %rbp
vmovdqa %ymm3, 160(%rdi)
xorq %rdx, %rbp
vpxor %ymm6, %ymm14, %ymm14
movq %rbp, 72(%r15)
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm5, %ymm3
xorq %r9, %r12
vpxor %ymm3, %ymm15, %ymm3
movq %r12, 80(%r15)
vpxor %ymm3, %ymm7, %ymm7
andnq %rcx, %r10, %r13
vmovdqa %ymm3, 352(%rdi)
xorq %rax, %r13
vpandn %ymm12, %ymm1, %ymm3
movq %r13, 88(%r15)
vpxor %ymm5, %ymm3, %ymm5
andnq %rdx, %rcx, %r8
vpandn %ymm6, %ymm12, %ymm3
xorq %r10, %r8
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq %r8, 96(%r15)
vpandn %ymm15, %ymm6, %ymm1
movq %r14, %rax
vpxor 256(%rsp), %ymm11, %ymm6
movq %r15, %r14
vpxor %ymm1, %ymm12, %ymm12
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm1
xorq -96(%r14), %rbx
vpsrlq $12, %ymm6, %ymm13
xorq -56(%r14), %rbx
vpsllq $52, %ymm6, %ymm6
xorq -16(%r14), %rbx
vpxor 160(%rsp), %ymm9, %ymm15
xorq 24(%r14), %rbx
vpor %ymm6, %ymm13, %ymm13
xorq -88(%r14), %rbp
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
xorq -48(%r14), %rbp
vpxor %ymm5, %ymm2, %ymm2
xorq -8(%r14), %rbp
vmovdqa %ymm5, 384(%rdi)
xorq 32(%r14), %rbp
vpxor 192(%rsp), %ymm10, %ymm5
xorq -80(%r14), %r12
vpor %ymm1, %ymm6, %ymm6
xorq -40(%r14), %r12
vpsrlq $19, %ymm15, %ymm1
xorq 0(%r14), %r12
vpsllq $45, %ymm15, %ymm15
xorq 40(%r14), %r12
vmovdqa %ymm4, 128(%rdi)
xorq -72(%r14), %r13
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm1, %ymm15, %ymm1
xorq 8(%r14), %r13
vpsrlq $14, %ymm5, %ymm15
xorq 48(%r14), %r13
vpsllq $50, %ymm5, %ymm5
xorq -64(%r14), %r8
vpor %ymm5, %ymm15, %ymm5
xorq -24(%r14), %r8
vpsrlq $59, %ymm4, %ymm15
xorq 16(%r14), %r8
vpsllq $5, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm15, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm1, %ymm6, %ymm15
xorq %r8, %r11
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm15, %ymm15
xorq %rbx, %r10
vpandn %ymm5, %ymm1, %ymm3
rorxq $63, %r13, %rcx
vpxor %ymm6, %ymm3, %ymm3
xorq %rbp, %rcx
vmovdqa %ymm3, 320(%rdi)
rorxq $63, %r8, %rdx
vpxor %ymm3, %ymm14, %ymm3
xorq %r12, %rdx
vpandn %ymm4, %ymm5, %ymm14
rorxq $63, %rbx, %r9
vpxor %ymm1, %ymm14, %ymm14
xorq %r13, %r9
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
movq -96(%r14), %rbx
vpxor %ymm5, %ymm2, %ymm1
xorq %r11, %rbx
vpandn %ymm6, %ymm13, %ymm2
movq -48(%r14), %rbp
vpxor 320(%rsp), %ymm10, %ymm10
xorq %r10, %rbp
vpxor %ymm4, %ymm2, %ymm4
rorxq $20, %rbp, %rbp
vpxor 352(%rsp), %ymm0, %ymm0
movq 0(%r14), %r12
vpxor -64(%rdi), %ymm4, %ymm13
xorq %rcx, %r12
vpxor -32(%rdi), %ymm15, %ymm2
rorxq $21, %r12, %r12
vpxor 96(%rdi), %ymm13, %ymm15
movq 48(%r14), %r13
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq %rdx, %r13
vpsllq $42, %ymm10, %ymm10
rorxq $43, %r13, %r13
vpxor 448(%rsp), %ymm9, %ymm9
movq 96(%r14), %r8
vpxor 416(%rsp), %ymm8, %ymm6
xorq %r9, %r8
vpsllq $35, %ymm0, %ymm8
rorxq $50, %r8, %r8
vpor %ymm11, %ymm10, %ymm11
andnq %r13, %r12, %rax
vpsrlq $29, %ymm0, %ymm10
xorq %rbp, %rax
vpsrlq $45, %ymm13, %ymm0
movq %rax, -88(%r15)
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
andnq %r8, %r13, %rax
vpsrlq $43, %ymm6, %ymm10
xorq %r12, %rax
vpsllq $21, %ymm6, %ymm6
movq %rax, -80(%r15)
vpor %ymm0, %ymm13, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $18, %ymm9, %ymm13
xorq %r13, %rax
vpsllq $46, %ymm9, %ymm9
movq %rax, -72(%r15)
vpor %ymm6, %ymm10, %ymm6
andnq %rbp, %rbx, %rax
vpor %ymm13, %ymm9, %ymm10
xorq %r8, %rax
vpandn %ymm0, %ymm8, %ymm13
movq %rax, -64(%r15)
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
andnq %r12, %rbp, %rax
vpxor %ymm7, %ymm13, %ymm9
xorq %rbx, %rax
vpandn %ymm6, %ymm0, %ymm7
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm8, %ymm7
movq %rax, -96(%r15)
vpxor 416(%rdi), %ymm15, %ymm15
movq -72(%r14), %rbx
vpxor %ymm1, %ymm7, %ymm1
xorq %rdx, %rbx
vmovdqa %ymm7, 544(%rdi)
rorxq $36, %rbx, %rbx
vpandn %ymm10, %ymm6, %ymm7
movq -24(%r14), %rbp
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
xorq %r9, %rbp
vpandn %ymm11, %ymm10, %ymm15
rorxq $44, %rbp, %rbp
vpandn %ymm8, %ymm11, %ymm11
movq -16(%r14), %r12
vpxor %ymm6, %ymm15, %ymm15
xorq %r11, %r12
vpxor 0(%rdi), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm10, %ymm11, %ymm6
movq 32(%r14), %r13
vpxor %ymm2, %ymm15, %ymm2
xorq %r10, %r13
vpxor %ymm6, %ymm3, %ymm8
rorxq $19, %r13, %r13
vpaddq %ymm2, %ymm2, %ymm10
movq 80(%r14), %r8
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
xorq %rcx, %r8
vpor %ymm3, %ymm10, %ymm3
rorxq $3, %r8, %r8
vpxor %ymm1, %ymm3, %ymm10
andnq %r12, %rbp, %rax
vpaddq %ymm9, %ymm9, %ymm3
xorq %rbx, %rax
vpor %ymm3, %ymm11, %ymm3
movq %rax, -56(%r15)
vpxor %ymm2, %ymm3, %ymm11
andnq %r13, %r12, %rax
vpsrlq $63, %ymm0, %ymm3
xorq %rbp, %rax
vpaddq %ymm0, %ymm0, %ymm2
movq %rax, -48(%r15)
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
andnq %r8, %r13, %rax
vpxor %ymm3, %ymm9, %ymm9
xorq %r12, %rax
vpaddq %ymm8, %ymm8, %ymm3
movq %rax, -40(%r15)
vpor %ymm2, %ymm3, %ymm2
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm2, %ymm0
xorq %r13, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -32(%r15)
vpaddq %ymm1, %ymm1, %ymm1
andnq %rbp, %rbx, %rax
vpor %ymm1, %ymm2, %ymm1
xorq %r8, %rax
vpxor %ymm1, %ymm8, %ymm8
movq %rax, -24(%r15)
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
movq -88(%r14), %rbx
vpxor %ymm4, %ymm10, %ymm6
xorq %r10, %rbx
vpsrlq $7, %ymm1, %ymm4
rorxq $63, %rbx, %rbx
vpsllq $57, %ymm1, %ymm1
movq -40(%r14), %rbp
vpxor -128(%rdi), %ymm8, %ymm2
xorq %rcx, %rbp
vpor %ymm1, %ymm4, %ymm1
rorxq $58, %rbp, %rbp
vpsrlq $14, %ymm3, %ymm4
movq 8(%r14), %r12
vpsllq $50, %ymm3, %ymm3
xorq %rdx, %r12
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
rorxq $39, %r12, %r12
vpsllq $36, %ymm2, %ymm2
movq 56(%r14), %r13
vpor %ymm4, %ymm2, %ymm2
xorq %r9, %r13
vpxor 64(%rdi), %ymm9, %ymm12
rorxq $56, %r13, %r13
vpandn %ymm2, %ymm3, %ymm4
movq 64(%r14), %r8
vpxor %ymm1, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rsp)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq %rbx, %rax
vmovdqa %ymm12, 64(%rsp)
movq %rax, -16(%r15)
vpsrlq $49, %ymm6, %ymm12
andnq %r13, %r12, %rax
vpsllq $15, %ymm6, %ymm6
xorq %rbp, %rax
vpor %ymm6, %ymm12, %ymm6
movq %rax, -8(%r15)
vpandn %ymm6, %ymm4, %ymm12
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm12, %ymm2
xorq %r12, %rax
vpxor 0(%rsi), %ymm2, %ymm12
movq %rax, 0(%r15)
vpandn %ymm1, %ymm6, %ymm2
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq %r13, %rax
vpxor 160(%rdi), %ymm11, %ymm4
movq %rax, 8(%r15)
vpxor %ymm1, %ymm6, %ymm3
andnq %rbp, %rbx, %rax
vpxor %ymm8, %ymm14, %ymm1
xorq %r8, %rax
vpxor %ymm7, %ymm10, %ymm6
movq %rax, 16(%r15)
vpxor 384(%rdi), %ymm9, %ymm7
movq -64(%r14), %rbx
vmovdqa %ymm3, 320(%rsp)
xorq %r9, %rbx
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
rorxq $37, %rbx, %rbx
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm1
xorq %r11, %rbp
vpsrlq $47, %ymm7, %ymm4
rorxq $28, %rbp, %rbp
vpsllq $17, %ymm7, %ymm7
movq -8(%r14), %r12
vpor %ymm4, %ymm7, %ymm7
xorq %r10, %r12
vpandn %ymm7, %ymm1, %ymm4
rorxq $54, %r12, %r12
vmovdqa %ymm2, 160(%rsp)
movq 40(%r14), %r13
vpxor %ymm4, %ymm3, %ymm4
xorq %rcx, %r13
vmovdqa %ymm4, -96(%rsp)
rorxq $49, %r13, %r13
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
movq 88(%r14), %r8
vpsllq $33, %ymm6, %ymm6
xorq %rdx, %r8
vpor %ymm2, %ymm6, %ymm2
rorxq $8, %r8, %r8
vpxor -32(%rdi), %ymm0, %ymm6
andnq %r12, %rbp, %rax
vpandn %ymm2, %ymm7, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
movq %rax, 24(%r15)
vmovdqa %ymm14, 192(%rsp)
andnq %r13, %r12, %rax
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rax
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
movq %rax, 32(%r15)
vpandn %ymm1, %ymm3, %ymm3
andnq %r8, %r13, %rax
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rax
vpxor %ymm6, %ymm3, %ymm1
movq %rax, 40(%r15)
vpxor %ymm0, %ymm15, %ymm3
andnq %rbx, %r8, %rax
vmovdqa %ymm1, 96(%rsp)
xorq %r13, %rax
vpxor %ymm1, %ymm12, %ymm6
movq %rax, 48(%r15)
vpxor 0(%rdi), %ymm11, %ymm1
andnq %rbp, %rbx, %rax
vpsrlq $36, %ymm3, %ymm12
xorq %r8, %rax
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
movq %rax, 56(%r15)
vpor %ymm3, %ymm12, %ymm12
xorq -80(%r14), %rcx
vpsrlq $1, %ymm1, %ymm3
rorxq $2, %rcx, %rcx
vpsllq $63, %ymm1, %ymm1
xorq -32(%r14), %rdx
vpxor %ymm2, %ymm7, %ymm2
rorxq $9, %rdx, %rdx
vpxor 32(%rdi), %ymm8, %ymm7
xorq 16(%r14), %r9
vpxor 416(%rdi), %ymm10, %ymm5
rorxq $25, %r9, %r9
vpor %ymm1, %ymm3, %ymm3
xorq 24(%r14), %r11
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
rorxq $23, %r11, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
xorq 72(%r14), %r10
vpor %ymm1, %ymm15, %ymm1
rorxq $62, %r10, %r10
vpsrlq $13, %ymm5, %ymm15
andnq %r9, %rdx, %rbx
vpsllq $51, %ymm5, %ymm5
xorq %rcx, %rbx
vpor %ymm5, %ymm15, %ymm5
movq %rbx, 64(%r15)
vpandn %ymm7, %ymm3, %ymm15
andnq %rax, %r9, %rbp
vmovdqa %ymm2, 0(%rsp)
xorq %rdx, %rbp
vpxor %ymm12, %ymm15, %ymm15
movq %rbp, 72(%r15)
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm7, %ymm2
xorq %r9, %r12
vpxor %ymm2, %ymm3, %ymm2
movq %r12, 80(%r15)
vmovdqa %ymm2, 416(%rsp)
andnq %rcx, %r10, %r13
vpxor %ymm2, %ymm6, %ymm2
xorq %rax, %r13
vpandn %ymm5, %ymm1, %ymm6
movq %r13, 88(%r15)
vpxor %ymm7, %ymm6, %ymm6
andnq %rdx, %rcx, %r8
vpandn %ymm12, %ymm5, %ymm7
xorq %r10, %r8
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
movq %r8, 96(%r15)
vmovdqa %ymm14, 352(%rsp)
movq %r14, %rax
vpxor %ymm1, %ymm5, %ymm12
movq %r15, %r14
vpxor %ymm12, %ymm14, %ymm3
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm14
xorq -96(%r14), %rbx
vpxor 480(%rdi), %ymm11, %ymm13
xorq -56(%r14), %rbx
vpxor -96(%rdi), %ymm9, %ymm5
xorq -16(%r14), %rbx
vpsrlq $20, %ymm13, %ymm1
xorq 24(%r14), %rbx
vpsllq $44, %ymm13, %ymm13
xorq -88(%r14), %rbp
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
xorq -48(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
xorq -8(%r14), %rbp
vpsllq $54, %ymm14, %ymm14
xorq 32(%r14), %rbp
vpxor 96(%rdi), %ymm10, %ymm7
xorq -80(%r14), %r12
vpor %ymm1, %ymm14, %ymm1
xorq -40(%r14), %r12
vpsrlq $27, %ymm5, %ymm14
xorq 0(%r14), %r12
vpsllq $37, %ymm5, %ymm5
xorq 40(%r14), %r12
vmovdqa %ymm6, 32(%rsp)
xorq -72(%r14), %r13
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm5, %ymm14, %ymm5
xorq 8(%r14), %r13
vpsrlq $22, %ymm7, %ymm14
xorq 48(%r14), %r13
vpsllq $42, %ymm7, %ymm7
xorq -64(%r14), %r8
vpor %ymm7, %ymm14, %ymm7
xorq -24(%r14), %r8
vpsrlq $3, %ymm4, %ymm14
xorq 16(%r14), %r8
vpsllq $61, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm14, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm5, %ymm1, %ymm14
xorq %r8, %r11
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm14, %ymm3
xorq %rbx, %r10
vpandn %ymm7, %ymm5, %ymm14
rorxq $63, %r13, %rcx
vpxor %ymm1, %ymm14, %ymm14
xorq %rbp, %rcx
vpxor -64(%rdi), %ymm10, %ymm10
rorxq $63, %r8, %rdx
vmovdqa %ymm14, 384(%rsp)
xorq %r12, %rdx
vpxor %ymm14, %ymm15, %ymm15
rorxq $63, %rbx, %r9
vpandn %ymm4, %ymm7, %ymm14
xorq %r13, %r9
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
movq -96(%r14), %rbx
vpandn %ymm13, %ymm4, %ymm5
xorq %r11, %rbx
vpandn %ymm1, %ymm13, %ymm13
movq -48(%r14), %rbp
vpxor 64(%rsp), %ymm15, %ymm1
xorq %r10, %rbp
vpxor 320(%rdi), %ymm11, %ymm15
rorxq $20, %rbp, %rbp
vpxor 352(%rdi), %ymm8, %ymm11
movq 0(%r14), %r12
vpsllq $34, %ymm10, %ymm8
xorq %rcx, %r12
vpxor %ymm4, %ymm13, %ymm4
rorxq $21, %r12, %r12
vpxor 544(%rdi), %ymm9, %ymm13
movq 48(%r14), %r13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %rdx, %r13
vpsrlq $37, %ymm0, %ymm8
rorxq $43, %r13, %r13
vpsllq $27, %ymm0, %ymm0
movq 96(%r14), %r8
vpor %ymm0, %ymm8, %ymm9
xorq %r9, %r8
vpsllq $11, %ymm15, %ymm8
rorxq $50, %r8, %r8
vpsrlq $53, %ymm15, %ymm0
andnq %r13, %r12, %rax
vpor %ymm0, %ymm8, %ymm15
xorq %rbp, %rax
vpsrlq $51, %ymm11, %ymm8
movq %rax, -88(%r15)
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
andnq %r8, %r13, %rax
vpor %ymm0, %ymm8, %ymm0
xorq %r12, %rax
vpsrlq $26, %ymm13, %ymm8
movq %rax, -80(%r15)
vpsllq $38, %ymm13, %ymm13
andnq %rbx, %r8, %rax
vpxor %ymm5, %ymm6, %ymm7
xorq %r13, %rax
vpor %ymm8, %ymm13, %ymm11
movq %rax, -72(%r15)
vpandn %ymm0, %ymm15, %ymm8
andnq %rbp, %rbx, %rax
vpxor %ymm9, %ymm8, %ymm8
xorq %r8, %rax
vpandn %ymm15, %ymm9, %ymm13
movq %rax, -64(%r15)
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
andnq %r12, %rbp, %rax
vpandn %ymm11, %ymm0, %ymm7
xorq %rbx, %rax
vpxor -32(%rsp), %ymm3, %ymm6
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm15, %ymm7
movq %rax, -96(%r15)
vpandn %ymm10, %ymm11, %ymm15
movq -72(%r14), %rbx
vpxor %ymm0, %ymm15, %ymm15
xorq %rdx, %rbx
vpxor 320(%rsp), %ymm4, %ymm3
rorxq $36, %rbx, %rbx
vpxor %ymm6, %ymm15, %ymm0
movq -24(%r14), %rbp
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
xorq %r9, %rbp
vpandn %ymm9, %ymm10, %ymm6
rorxq $44, %rbp, %rbp
vpaddq %ymm0, %ymm0, %ymm10
movq -16(%r14), %r12
vpsrlq $63, %ymm0, %ymm9
xorq %r11, %r12
vpxor 192(%rsp), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm2, %ymm13, %ymm2
movq 32(%r14), %r13
vpxor %ymm6, %ymm11, %ymm6
xorq %r10, %r13
vpor %ymm9, %ymm10, %ymm11
rorxq $19, %r13, %r13
vpxor 128(%rsp), %ymm3, %ymm3
movq 80(%r14), %r8
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
xorq %rcx, %r8
vpsrlq $63, %ymm2, %ymm11
rorxq $3, %r8, %r8
vpxor %ymm7, %ymm3, %ymm3
andnq %r12, %rbp, %rax
vpor %ymm11, %ymm9, %ymm11
xorq %rbx, %rax
vpsrlq $63, %ymm3, %ymm9
movq %rax, -56(%r15)
vpxor %ymm0, %ymm11, %ymm11
andnq %r13, %r12, %rax
vpaddq %ymm3, %ymm3, %ymm0
xorq %rbp, %rax
vpxor %ymm1, %ymm6, %ymm1
movq %rax, -48(%r15)
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm9, %ymm9
xorq %r12, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -40(%r15)
vpor %ymm0, %ymm2, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $63, %ymm8, %ymm2
xorq %r13, %rax
vpxor %ymm0, %ymm3, %ymm0
movq %rax, -32(%r15)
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
.globl rk_k4
rk_k4:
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
movq $3, 608(%rsp)
2:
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
rorxq $39, %r12, %r12
vpandn %ymm6, %ymm3, %ymm6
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
movq 64(%r14), %r8
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
xorq %r11, %r8
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
rorxq $46, %r8, %r8
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
xorq %rbx, %rax
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
movq %rax, -16(%r15)
vpxor 0(%rsp), %ymm11, %ymm7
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
andnq %r8, %r13, %rax
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
xorq %r12, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 0(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
andnq %rbx, %r8, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
xorq %r13, %rax
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
movq %rax, 8(%r15)
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbp, %rbx, %rax
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
xorq %r8, %rax
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
movq %rax, 16(%r15)
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
movq -64(%r14), %rbx
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
xorq %r9, %rbx
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
rorxq $37, %rbx, %rbx
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
movq -56(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
xorq %r11, %rbp
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
rorxq $28, %rbp, %rbp
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
movq -8(%r14), %r12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
xorq %r10, %r12
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
rorxq $54, %r12, %r12
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
movq 40(%r14), %r13
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
xorq %rcx, %r13
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
rorxq $49, %r13, %r13
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq 88(%r14), %r8
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
xorq %rdx, %r8
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
rorxq $8, %r8, %r8
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
xorq %rbx, %rax
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
movq %rax, 24(%r15)
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
andnq %r13, %r12, %rax
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
xorq %rbp, %rax
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
movq %rax, 32(%r15)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
andnq %r8, %r13, %rax
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
xorq %r12, %rax
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
movq %rax, 40(%r15)
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
andnq %rbx, %r8, %rax
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
xorq %r13, %rax
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
movq %rax, 48(%r15)
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
andnq %rbp, %rbx, %rax
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
xorq %r8, %rax
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
movq %rax, 56(%r15)
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
xorq -80(%r14), %rcx
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
rorxq $2, %rcx, %rcx
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
xorq -32(%r14), %rdx
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
rorxq $9, %rdx, %rdx
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq 16(%r14), %r9
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
rorxq $25, %r9, %r9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
xorq 24(%r14), %r11
vpsrlq $29, %ymm0, %ymm10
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
vpor %ymm13, %ymm9, %ymm10
andnq %r9, %rdx, %rbx
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
xorq %rcx, %rbx
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
movq %rbx, 64(%r15)
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
andnq %rax, %r9, %rbp
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
xorq %rdx, %rbp
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
movq %rbp, 72(%r15)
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
vpaddq %ymm2, %ymm2, %ymm10
andnq %rcx, %r10, %r13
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
movq %r15, %r14
movq %rax, %r15
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
xorq -96(%r14), %rbx
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
xorq -56(%r14), %rbx
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
xorq -16(%r14), %rbx
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
xorq 24(%r14), %rbx
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq -88(%r14), %rbp
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
xorq -48(%r14), %rbp
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
xorq -8(%r14), %rbp
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
xorq 32(%r14), %rbp
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
xorq -80(%r14), %r12
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
xorq -40(%r14), %r12
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq 0(%r14), %r12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
xorq 40(%r14), %r12
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
xorq -72(%r14), %r13
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
xorq -32(%r14), %r13
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
xorq 8(%r14), %r13
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
xorq 48(%r14), %r13
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
xorq -64(%r14), %r8
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
xorq -24(%r14), %r8
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
xorq 16(%r14), %r8
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
xorq 56(%r14), %r8
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
rorxq $63, %rbp, %r11
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
xorq %r8, %r11
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
rorxq $63, %r12, %r10
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
xorq %rbx, %r10
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
rorxq $63, %r13, %rcx
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rcx
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
rorxq $63, %r8, %rdx
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rdx
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
rorxq $63, %rbx, %r9
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
xorq %r13, %r9
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
movq -96(%r14), %rbx
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
xorq %r11, %rbx
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
movq -48(%r14), %rbp
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
xorq %r10, %rbp
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
rorxq $20, %rbp, %rbp
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
movq 0(%r14), %r12
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
xorq %rcx, %r12
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
rorxq $21, %r12, %r12
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
movq 48(%r14), %r13
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
xorq %rdx, %r13
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
rorxq $43, %r13, %r13
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
movq 96(%r14), %r8
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
xorq %r9, %r8
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
rorxq $50, %r8, %r8
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
andnq %r13, %r12, %rax
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
xorq %rbp, %rax
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
movq %rax, -88(%r15)
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
andnq %r8, %r13, %rax
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
xorq %r12, %rax
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
movq %rax, -80(%r15)
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
andnq %rbx, %r8, %rax
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
xorq %r13, %rax
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq %rax, -72(%r15)
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
andnq %rbp, %rbx, %rax
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
xorq %r8, %rax
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
movq %rax, -64(%r15)
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
andnq %r12, %rbp, %rax
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
xorq 64(%rsi), %rax
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
movq %rax, -96(%r15)
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
movq -72(%r14), %rbx
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
xorq %rdx, %rbx
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
rorxq $36, %rbx, %rbx
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
movq -24(%r14), %rbp
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %r9, %rbp
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
rorxq $44, %rbp, %rbp
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
movq -16(%r14), %r12
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
xorq %r11, %r12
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
vpxor %ymm9, %ymm8, %ymm8
rorxq $19, %r13, %r13
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
movq 80(%r14), %r8
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq %rcx, %r8
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
rorxq $3, %r8, %r8
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
xorq %rbx, %rax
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
vpxor 128(%rsp), %ymm3, %ymm3
movq %rax, -48(%r15)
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
decq 608(%rsp)
jne 2b
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
movq -88(%r14), %rbx
vpsrlq $63, %ymm3, %ymm12
xorq %r10, %rbx
vpaddq %ymm3, %ymm3, %ymm3
rorxq $63, %rbx, %rbx
vpxor %ymm4, %ymm10, %ymm2
movq -40(%r14), %rbp
vpxor -128(%rsp), %ymm8, %ymm4
xorq %rcx, %rbp
vpor %ymm3, %ymm12, %ymm3
rorxq $58, %rbp, %rbp
vpsrlq $6, %ymm6, %ymm12
movq 8(%r14), %r12
vpsllq $58, %ymm6, %ymm6
xorq %rdx, %r12
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
rorxq $39, %r12, %r12
vpsllq $44, %ymm4, %ymm4
movq 56(%r14), %r13
vpor %ymm4, %ymm12, %ymm12
xorq %r9, %r13
vpxor -96(%rsp), %ymm9, %ymm1
rorxq $56, %r13, %r13
vpandn %ymm12, %ymm6, %ymm4
movq 64(%r14), %r8
vpxor %ymm3, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rdi)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
xorq %rbx, %rax
vpandn %ymm6, %ymm3, %ymm6
movq %rax, -16(%r15)
vmovdqa %ymm1, 0(%rdi)
andnq %r13, %r12, %rax
vpsrlq $41, %ymm2, %ymm1
xorq %rbp, %rax
vpsllq $23, %ymm2, %ymm2
movq %rax, -8(%r15)
vpor %ymm1, %ymm2, %ymm1
andnq %r8, %r13, %rax
vpandn %ymm1, %ymm4, %ymm2
xorq %r12, %rax
vpxor %ymm1, %ymm6, %ymm6
movq %rax, 0(%r15)
vpxor %ymm2, %ymm12, %ymm12
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
xorq %r13, %rax
vpxor %ymm8, %ymm14, %ymm6
movq %rax, 8(%r15)
vpxor 32(%rsp), %ymm9, %ymm1
andnq %rbp, %rbx, %rax
vpxor %ymm4, %ymm2, %ymm2
xorq %r8, %rax
vpsrlq $17, %ymm6, %ymm4
movq %rax, 16(%r15)
vpsllq $47, %ymm6, %ymm6
movq -64(%r14), %rbx
vpor %ymm4, %ymm6, %ymm6
xorq %r9, %rbx
vpsrlq $39, %ymm1, %ymm4
rorxq $37, %rbx, %rbx
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm4
xorq %r11, %rbp
vpxor 0(%rsp), %ymm11, %ymm7
rorxq $28, %rbp, %rbp
vpandn %ymm4, %ymm6, %ymm1
movq -8(%r14), %r12
vmovdqa %ymm2, -96(%rdi)
xorq %r10, %r12
vpxor %ymm1, %ymm7, %ymm1
rorxq $54, %r12, %r12
vmovdqa %ymm1, 64(%rdi)
movq 40(%r14), %r13
vpxor %ymm1, %ymm2, %ymm2
xorq %rcx, %r13
vpsrlq $23, %ymm3, %ymm1
rorxq $49, %r13, %r13
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
movq 88(%r14), %r8
vpor %ymm1, %ymm3, %ymm1
xorq %rdx, %r8
vpandn %ymm1, %ymm4, %ymm3
rorxq $8, %r8, %r8
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm3, %ymm3
xorq %rbx, %rax
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 24(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
andnq %r13, %r12, %rax
vmovdqa %ymm3, 96(%rdi)
xorq %rbp, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
movq %rax, 32(%r15)
vpxor %ymm4, %ymm3, %ymm4
andnq %r8, %r13, %rax
vpandn %ymm7, %ymm14, %ymm3
xorq %r12, %rax
vmovdqa %ymm6, 32(%rdi)
movq %rax, 40(%r15)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm15, %ymm6
xorq %r13, %rax
vpxor 64(%rsp), %ymm11, %ymm15
movq %rax, 48(%r15)
vpxor %ymm5, %ymm9, %ymm14
andnq %rbp, %rbx, %rax
vpsrlq $28, %ymm6, %ymm5
xorq %r8, %rax
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
movq %rax, 56(%r15)
vpxor 96(%rsp), %ymm8, %ymm1
xorq -80(%r14), %rcx
vpor %ymm5, %ymm6, %ymm6
rorxq $2, %rcx, %rcx
vpsrlq $57, %ymm15, %ymm5
xorq -32(%r14), %rdx
vpsllq $7, %ymm15, %ymm15
rorxq $9, %rdx, %rdx
vmovdqa %ymm12, -128(%rdi)
xorq 16(%r14), %r9
vpxor 128(%rsp), %ymm10, %ymm12
rorxq $25, %r9, %r9
vpor %ymm5, %ymm15, %ymm15
xorq 24(%r14), %r11
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
rorxq $23, %r11, %rax
vpsllq $54, %ymm14, %ymm14
xorq 72(%r14), %r10
vpor %ymm1, %ymm14, %ymm1
rorxq $62, %r10, %r10
vpsrlq $5, %ymm12, %ymm14
andnq %r9, %rdx, %rbx
vpsllq $59, %ymm12, %ymm12
xorq %rcx, %rbx
vpor %ymm12, %ymm14, %ymm12
movq %rbx, 64(%r15)
vpandn %ymm5, %ymm15, %ymm14
andnq %rax, %r9, %rbp
vmovdqa %ymm3, 160(%rdi)
xorq %rdx, %rbp
vpxor %ymm6, %ymm14, %ymm14
movq %rbp, 72(%r15)
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm5, %ymm3
xorq %r9, %r12
vpxor %ymm3, %ymm15, %ymm3
movq %r12, 80(%r15)
vpxor %ymm3, %ymm7, %ymm7
andnq %rcx, %r10, %r13
vmovdqa %ymm3, 352(%rdi)
xorq %rax, %r13
vpandn %ymm12, %ymm1, %ymm3
movq %r13, 88(%r15)
vpxor %ymm5, %ymm3, %ymm5
andnq %rdx, %rcx, %r8
vpandn %ymm6, %ymm12, %ymm3
xorq %r10, %r8
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq %r8, 96(%r15)
vpandn %ymm15, %ymm6, %ymm1
movq %r14, %rax
vpxor 256(%rsp), %ymm11, %ymm6
movq %r15, %r14
vpxor %ymm1, %ymm12, %ymm12
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm1
xorq -96(%r14), %rbx
vpsrlq $12, %ymm6, %ymm13
xorq -56(%r14), %rbx
vpsllq $52, %ymm6, %ymm6
xorq -16(%r14), %rbx
vpxor 160(%rsp), %ymm9, %ymm15
xorq 24(%r14), %rbx
vpor %ymm6, %ymm13, %ymm13
xorq -88(%r14), %rbp
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
xorq -48(%r14), %rbp
vpxor %ymm5, %ymm2, %ymm2
xorq -8(%r14), %rbp
vmovdqa %ymm5, 384(%rdi)
xorq 32(%r14), %rbp
vpxor 192(%rsp), %ymm10, %ymm5
xorq -80(%r14), %r12
vpor %ymm1, %ymm6, %ymm6
xorq -40(%r14), %r12
vpsrlq $19, %ymm15, %ymm1
xorq 0(%r14), %r12
vpsllq $45, %ymm15, %ymm15
xorq 40(%r14), %r12
vmovdqa %ymm4, 128(%rdi)
xorq -72(%r14), %r13
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm1, %ymm15, %ymm1
xorq 8(%r14), %r13
vpsrlq $14, %ymm5, %ymm15
xorq 48(%r14), %r13
vpsllq $50, %ymm5, %ymm5
xorq -64(%r14), %r8
vpor %ymm5, %ymm15, %ymm5
xorq -24(%r14), %r8
vpsrlq $59, %ymm4, %ymm15
xorq 16(%r14), %r8
vpsllq $5, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm15, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm1, %ymm6, %ymm15
xorq %r8, %r11
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm15, %ymm15
xorq %rbx, %r10
vpandn %ymm5, %ymm1, %ymm3
rorxq $63, %r13, %rcx
vpxor %ymm6, %ymm3, %ymm3
xorq %rbp, %rcx
vmovdqa %ymm3, 320(%rdi)
rorxq $63, %r8, %rdx
vpxor %ymm3, %ymm14, %ymm3
xorq %r12, %rdx
vpandn %ymm4, %ymm5, %ymm14
rorxq $63, %rbx, %r9
vpxor %ymm1, %ymm14, %ymm14
xorq %r13, %r9
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
movq -96(%r14), %rbx
vpxor %ymm5, %ymm2, %ymm1
xorq %r11, %rbx
vpandn %ymm6, %ymm13, %ymm2
movq -48(%r14), %rbp
vpxor 320(%rsp), %ymm10, %ymm10
xorq %r10, %rbp
vpxor %ymm4, %ymm2, %ymm4
rorxq $20, %rbp, %rbp
vpxor 352(%rsp), %ymm0, %ymm0
movq 0(%r14), %r12
vpxor -64(%rdi), %ymm4, %ymm13
xorq %rcx, %r12
vpxor -32(%rdi), %ymm15, %ymm2
rorxq $21, %r12, %r12
vpxor 96(%rdi), %ymm13, %ymm15
movq 48(%r14), %r13
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq %rdx, %r13
vpsllq $42, %ymm10, %ymm10
rorxq $43, %r13, %r13
vpxor 448(%rsp), %ymm9, %ymm9
movq 96(%r14), %r8
vpxor 416(%rsp), %ymm8, %ymm6
xorq %r9, %r8
vpsllq $35, %ymm0, %ymm8
rorxq $50, %r8, %r8
vpor %ymm11, %ymm10, %ymm11
andnq %r13, %r12, %rax
vpsrlq $29, %ymm0, %ymm10
xorq %rbp, %rax
vpsrlq $45, %ymm13, %ymm0
movq %rax, -88(%r15)
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
andnq %r8, %r13, %rax
vpsrlq $43, %ymm6, %ymm10
xorq %r12, %rax
vpsllq $21, %ymm6, %ymm6
movq %rax, -80(%r15)
vpor %ymm0, %ymm13, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $18, %ymm9, %ymm13
xorq %r13, %rax
vpsllq $46, %ymm9, %ymm9
movq %rax, -72(%r15)
vpor %ymm6, %ymm10, %ymm6
andnq %rbp, %rbx, %rax
vpor %ymm13, %ymm9, %ymm10
xorq %r8, %rax
vpandn %ymm0, %ymm8, %ymm13
movq %rax, -64(%r15)
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
andnq %r12, %rbp, %rax
vpxor %ymm7, %ymm13, %ymm9
xorq %rbx, %rax
vpandn %ymm6, %ymm0, %ymm7
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm8, %ymm7
movq %rax, -96(%r15)
vpxor 416(%rdi), %ymm15, %ymm15
movq -72(%r14), %rbx
vpxor %ymm1, %ymm7, %ymm1
xorq %rdx, %rbx
vmovdqa %ymm7, 544(%rdi)
rorxq $36, %rbx, %rbx
vpandn %ymm10, %ymm6, %ymm7
movq -24(%r14), %rbp
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
xorq %r9, %rbp
vpandn %ymm11, %ymm10, %ymm15
rorxq $44, %rbp, %rbp
vpandn %ymm8, %ymm11, %ymm11
movq -16(%r14), %r12
vpxor %ymm6, %ymm15, %ymm15
xorq %r11, %r12
vpxor 0(%rdi), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm10, %ymm11, %ymm6
movq 32(%r14), %r13
vpxor %ymm2, %ymm15, %ymm2
xorq %r10, %r13
vpxor %ymm6, %ymm3, %ymm8
rorxq $19, %r13, %r13
vpaddq %ymm2, %ymm2, %ymm10
movq 80(%r14), %r8
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
xorq %rcx, %r8
vpor %ymm3, %ymm10, %ymm3
rorxq $3, %r8, %r8
vpxor %ymm1, %ymm3, %ymm10
andnq %r12, %rbp, %rax
vpaddq %ymm9, %ymm9, %ymm3
xorq %rbx, %rax
vpor %ymm3, %ymm11, %ymm3
movq %rax, -56(%r15)
vpxor %ymm2, %ymm3, %ymm11
andnq %r13, %r12, %rax
vpsrlq $63, %ymm0, %ymm3
xorq %rbp, %rax
vpaddq %ymm0, %ymm0, %ymm2
movq %rax, -48(%r15)
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
andnq %r8, %r13, %rax
vpxor %ymm3, %ymm9, %ymm9
xorq %r12, %rax
vpaddq %ymm8, %ymm8, %ymm3
movq %rax, -40(%r15)
vpor %ymm2, %ymm3, %ymm2
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm2, %ymm0
xorq %r13, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -32(%r15)
vpaddq %ymm1, %ymm1, %ymm1
andnq %rbp, %rbx, %rax
vpor %ymm1, %ymm2, %ymm1
xorq %r8, %rax
vpxor %ymm1, %ymm8, %ymm8
movq %rax, -24(%r15)
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
movq -88(%r14), %rbx
vpxor %ymm4, %ymm10, %ymm6
xorq %r10, %rbx
vpsrlq $7, %ymm1, %ymm4
rorxq $63, %rbx, %rbx
vpsllq $57, %ymm1, %ymm1
movq -40(%r14), %rbp
vpxor -128(%rdi), %ymm8, %ymm2
xorq %rcx, %rbp
vpor %ymm1, %ymm4, %ymm1
rorxq $58, %rbp, %rbp
vpsrlq $14, %ymm3, %ymm4
movq 8(%r14), %r12
vpsllq $50, %ymm3, %ymm3
xorq %rdx, %r12
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
rorxq $39, %r12, %r12
vpsllq $36, %ymm2, %ymm2
movq 56(%r14), %r13
vpor %ymm4, %ymm2, %ymm2
xorq %r9, %r13
vpxor 64(%rdi), %ymm9, %ymm12
rorxq $56, %r13, %r13
vpandn %ymm2, %ymm3, %ymm4
movq 64(%r14), %r8
vpxor %ymm1, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rsp)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq %rbx, %rax
vmovdqa %ymm12, 64(%rsp)
movq %rax, -16(%r15)
vpsrlq $49, %ymm6, %ymm12
andnq %r13, %r12, %rax
vpsllq $15, %ymm6, %ymm6
xorq %rbp, %rax
vpor %ymm6, %ymm12, %ymm6
movq %rax, -8(%r15)
vpandn %ymm6, %ymm4, %ymm12
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm12, %ymm2
xorq %r12, %rax
vpxor 0(%rsi), %ymm2, %ymm12
movq %rax, 0(%r15)
vpandn %ymm1, %ymm6, %ymm2
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq %r13, %rax
vpxor 160(%rdi), %ymm11, %ymm4
movq %rax, 8(%r15)
vpxor %ymm1, %ymm6, %ymm3
andnq %rbp, %rbx, %rax
vpxor %ymm8, %ymm14, %ymm1
xorq %r8, %rax
vpxor %ymm7, %ymm10, %ymm6
movq %rax, 16(%r15)
vpxor 384(%rdi), %ymm9, %ymm7
movq -64(%r14), %rbx
vmovdqa %ymm3, 320(%rsp)
xorq %r9, %rbx
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
rorxq $37, %rbx, %rbx
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm1
xorq %r11, %rbp
vpsrlq $47, %ymm7, %ymm4
rorxq $28, %rbp, %rbp
vpsllq $17, %ymm7, %ymm7
movq -8(%r14), %r12
vpor %ymm4, %ymm7, %ymm7
xorq %r10, %r12
vpandn %ymm7, %ymm1, %ymm4
rorxq $54, %r12, %r12
vmovdqa %ymm2, 160(%rsp)
movq 40(%r14), %r13
vpxor %ymm4, %ymm3, %ymm4
xorq %rcx, %r13
vmovdqa %ymm4, -96(%rsp)
rorxq $49, %r13, %r13
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
movq 88(%r14), %r8
vpsllq $33, %ymm6, %ymm6
xorq %rdx, %r8
vpor %ymm2, %ymm6, %ymm2
rorxq $8, %r8, %r8
vpxor -32(%rdi), %ymm0, %ymm6
andnq %r12, %rbp, %rax
vpandn %ymm2, %ymm7, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
movq %rax, 24(%r15)
vmovdqa %ymm14, 192(%rsp)
andnq %r13, %r12, %rax
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rax
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
movq %rax, 32(%r15)
vpandn %ymm1, %ymm3, %ymm3
andnq %r8, %r13, %rax
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rax
vpxor %ymm6, %ymm3, %ymm1
movq %rax, 40(%r15)
vpxor %ymm0, %ymm15, %ymm3
andnq %rbx, %r8, %rax
vmovdqa %ymm1, 96(%rsp)
xorq %r13, %rax
vpxor %ymm1, %ymm12, %ymm6
movq %rax, 48(%r15)
vpxor 0(%rdi), %ymm11, %ymm1
andnq %rbp, %rbx, %rax
vpsrlq $36, %ymm3, %ymm12
xorq %r8, %rax
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
movq %rax, 56(%r15)
vpor %ymm3, %ymm12, %ymm12
xorq -80(%r14), %rcx
vpsrlq $1, %ymm1, %ymm3
rorxq $2, %rcx, %rcx
vpsllq $63, %ymm1, %ymm1
xorq -32(%r14), %rdx
vpxor %ymm2, %ymm7, %ymm2
rorxq $9, %rdx, %rdx
vpxor 32(%rdi), %ymm8, %ymm7
xorq 16(%r14), %r9
vpxor 416(%rdi), %ymm10, %ymm5
rorxq $25, %r9, %r9
vpor %ymm1, %ymm3, %ymm3
xorq 24(%r14), %r11
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
rorxq $23, %r11, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
xorq 72(%r14), %r10
vpor %ymm1, %ymm15, %ymm1
rorxq $62, %r10, %r10
vpsrlq $13, %ymm5, %ymm15
andnq %r9, %rdx, %rbx
vpsllq $51, %ymm5, %ymm5
xorq %rcx, %rbx
vpor %ymm5, %ymm15, %ymm5
movq %rbx, 64(%r15)
vpandn %ymm7, %ymm3, %ymm15
andnq %rax, %r9, %rbp
vmovdqa %ymm2, 0(%rsp)
xorq %rdx, %rbp
vpxor %ymm12, %ymm15, %ymm15
movq %rbp, 72(%r15)
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm7, %ymm2
xorq %r9, %r12
vpxor %ymm2, %ymm3, %ymm2
movq %r12, 80(%r15)
vmovdqa %ymm2, 416(%rsp)
andnq %rcx, %r10, %r13
vpxor %ymm2, %ymm6, %ymm2
xorq %rax, %r13
vpandn %ymm5, %ymm1, %ymm6
movq %r13, 88(%r15)
vpxor %ymm7, %ymm6, %ymm6
andnq %rdx, %rcx, %r8
vpandn %ymm12, %ymm5, %ymm7
xorq %r10, %r8
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
movq %r8, 96(%r15)
vmovdqa %ymm14, 352(%rsp)
movq %r14, %rax
vpxor %ymm1, %ymm5, %ymm12
movq %r15, %r14
vpxor %ymm12, %ymm14, %ymm3
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm14
xorq -96(%r14), %rbx
vpxor 480(%rdi), %ymm11, %ymm13
xorq -56(%r14), %rbx
vpxor -96(%rdi), %ymm9, %ymm5
xorq -16(%r14), %rbx
vpsrlq $20, %ymm13, %ymm1
xorq 24(%r14), %rbx
vpsllq $44, %ymm13, %ymm13
xorq -88(%r14), %rbp
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
xorq -48(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
xorq -8(%r14), %rbp
vpsllq $54, %ymm14, %ymm14
xorq 32(%r14), %rbp
vpxor 96(%rdi), %ymm10, %ymm7
xorq -80(%r14), %r12
vpor %ymm1, %ymm14, %ymm1
xorq -40(%r14), %r12
vpsrlq $27, %ymm5, %ymm14
xorq 0(%r14), %r12
vpsllq $37, %ymm5, %ymm5
xorq 40(%r14), %r12
vmovdqa %ymm6, 32(%rsp)
xorq -72(%r14), %r13
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm5, %ymm14, %ymm5
xorq 8(%r14), %r13
vpsrlq $22, %ymm7, %ymm14
xorq 48(%r14), %r13
vpsllq $42, %ymm7, %ymm7
xorq -64(%r14), %r8
vpor %ymm7, %ymm14, %ymm7
xorq -24(%r14), %r8
vpsrlq $3, %ymm4, %ymm14
xorq 16(%r14), %r8
vpsllq $61, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm14, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm5, %ymm1, %ymm14
xorq %r8, %r11
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm14, %ymm3
xorq %rbx, %r10
vpandn %ymm7, %ymm5, %ymm14
rorxq $63, %r13, %rcx
vpxor %ymm1, %ymm14, %ymm14
xorq %rbp, %rcx
vpxor -64(%rdi), %ymm10, %ymm10
rorxq $63, %r8, %rdx
vmovdqa %ymm14, 384(%rsp)
xorq %r12, %rdx
vpxor %ymm14, %ymm15, %ymm15
rorxq $63, %rbx, %r9
vpandn %ymm4, %ymm7, %ymm14
xorq %r13, %r9
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
movq -96(%r14), %rbx
vpandn %ymm13, %ymm4, %ymm5
xorq %r11, %rbx
vpandn %ymm1, %ymm13, %ymm13
movq -48(%r14), %rbp
vpxor 64(%rsp), %ymm15, %ymm1
xorq %r10, %rbp
vpxor 320(%rdi), %ymm11, %ymm15
rorxq $20, %rbp, %rbp
vpxor 352(%rdi), %ymm8, %ymm11
movq 0(%r14), %r12
vpsllq $34, %ymm10, %ymm8
xorq %rcx, %r12
vpxor %ymm4, %ymm13, %ymm4
rorxq $21, %r12, %r12
vpxor 544(%rdi), %ymm9, %ymm13
movq 48(%r14), %r13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %rdx, %r13
vpsrlq $37, %ymm0, %ymm8
rorxq $43, %r13, %r13
vpsllq $27, %ymm0, %ymm0
movq 96(%r14), %r8
vpor %ymm0, %ymm8, %ymm9
xorq %r9, %r8
vpsllq $11, %ymm15, %ymm8
rorxq $50, %r8, %r8
vpsrlq $53, %ymm15, %ymm0
andnq %r13, %r12, %rax
vpor %ymm0, %ymm8, %ymm15
xorq %rbp, %rax
vpsrlq $51, %ymm11, %ymm8
movq %rax, -88(%r15)
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
andnq %r8, %r13, %rax
vpor %ymm0, %ymm8, %ymm0
xorq %r12, %rax
vpsrlq $26, %ymm13, %ymm8
movq %rax, -80(%r15)
vpsllq $38, %ymm13, %ymm13
andnq %rbx, %r8, %rax
vpxor %ymm5, %ymm6, %ymm7
xorq %r13, %rax
vpor %ymm8, %ymm13, %ymm11
movq %rax, -72(%r15)
vpandn %ymm0, %ymm15, %ymm8
andnq %rbp, %rbx, %rax
vpxor %ymm9, %ymm8, %ymm8
xorq %r8, %rax
vpandn %ymm15, %ymm9, %ymm13
movq %rax, -64(%r15)
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
andnq %r12, %rbp, %rax
vpandn %ymm11, %ymm0, %ymm7
xorq %rbx, %rax
vpxor -32(%rsp), %ymm3, %ymm6
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm15, %ymm7
movq %rax, -96(%r15)
vpandn %ymm10, %ymm11, %ymm15
movq -72(%r14), %rbx
vpxor %ymm0, %ymm15, %ymm15
xorq %rdx, %rbx
vpxor 320(%rsp), %ymm4, %ymm3
rorxq $36, %rbx, %rbx
vpxor %ymm6, %ymm15, %ymm0
movq -24(%r14), %rbp
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
xorq %r9, %rbp
vpandn %ymm9, %ymm10, %ymm6
rorxq $44, %rbp, %rbp
vpaddq %ymm0, %ymm0, %ymm10
movq -16(%r14), %r12
vpsrlq $63, %ymm0, %ymm9
xorq %r11, %r12
vpxor 192(%rsp), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm2, %ymm13, %ymm2
movq 32(%r14), %r13
vpxor %ymm6, %ymm11, %ymm6
xorq %r10, %r13
vpor %ymm9, %ymm10, %ymm11
rorxq $19, %r13, %r13
vpxor 128(%rsp), %ymm3, %ymm3
movq 80(%r14), %r8
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
xorq %rcx, %r8
vpsrlq $63, %ymm2, %ymm11
rorxq $3, %r8, %r8
vpxor %ymm7, %ymm3, %ymm3
andnq %r12, %rbp, %rax
vpor %ymm11, %ymm9, %ymm11
xorq %rbx, %rax
vpsrlq $63, %ymm3, %ymm9
movq %rax, -56(%r15)
vpxor %ymm0, %ymm11, %ymm11
andnq %r13, %r12, %rax
vpaddq %ymm3, %ymm3, %ymm0
xorq %rbp, %rax
vpxor %ymm1, %ymm6, %ymm1
movq %rax, -48(%r15)
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm9, %ymm9
xorq %r12, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -40(%r15)
vpor %ymm0, %ymm2, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $63, %ymm8, %ymm2
xorq %r13, %rax
vpxor %ymm0, %ymm3, %ymm0
movq %rax, -32(%r15)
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
.globl rk_k6
rk_k6:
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
movq $5, 608(%rsp)
2:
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
rorxq $39, %r12, %r12
vpandn %ymm6, %ymm3, %ymm6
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
movq 64(%r14), %r8
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
xorq %r11, %r8
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
rorxq $46, %r8, %r8
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
xorq %rbx, %rax
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
movq %rax, -16(%r15)
vpxor 0(%rsp), %ymm11, %ymm7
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
andnq %r8, %r13, %rax
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
xorq %r12, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 0(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
andnq %rbx, %r8, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
xorq %r13, %rax
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
movq %rax, 8(%r15)
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbp, %rbx, %rax
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
xorq %r8, %rax
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
movq %rax, 16(%r15)
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
movq -64(%r14), %rbx
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
xorq %r9, %rbx
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
rorxq $37, %rbx, %rbx
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
movq -56(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
xorq %r11, %rbp
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
rorxq $28, %rbp, %rbp
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
movq -8(%r14), %r12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
xorq %r10, %r12
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
rorxq $54, %r12, %r12
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
movq 40(%r14), %r13
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
xorq %rcx, %r13
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
rorxq $49, %r13, %r13
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq 88(%r14), %r8
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
xorq %rdx, %r8
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
rorxq $8, %r8, %r8
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
xorq %rbx, %rax
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
movq %rax, 24(%r15)
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
andnq %r13, %r12, %rax
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
xorq %rbp, %rax
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
movq %rax, 32(%r15)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
andnq %r8, %r13, %rax
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
xorq %r12, %rax
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
movq %rax, 40(%r15)
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
andnq %rbx, %r8, %rax
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
xorq %r13, %rax
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
movq %rax, 48(%r15)
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
andnq %rbp, %rbx, %rax
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
xorq %r8, %rax
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
movq %rax, 56(%r15)
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
xorq -80(%r14), %rcx
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
rorxq $2, %rcx, %rcx
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
xorq -32(%r14), %rdx
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
rorxq $9, %rdx, %rdx
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq 16(%r14), %r9
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
rorxq $25, %r9, %r9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
xorq 24(%r14), %r11
vpsrlq $29, %ymm0, %ymm10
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
vpor %ymm13, %ymm9, %ymm10
andnq %r9, %rdx, %rbx
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
xorq %rcx, %rbx
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
movq %rbx, 64(%r15)
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
andnq %rax, %r9, %rbp
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
xorq %rdx, %rbp
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
movq %rbp, 72(%r15)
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
vpaddq %ymm2, %ymm2, %ymm10
andnq %rcx, %r10, %r13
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
movq %r15, %r14
movq %rax, %r15
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
xorq -96(%r14), %rbx
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
xorq -56(%r14), %rbx
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
xorq -16(%r14), %rbx
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
xorq 24(%r14), %rbx
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq -88(%r14), %rbp
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
xorq -48(%r14), %rbp
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
xorq -8(%r14), %rbp
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
xorq 32(%r14), %rbp
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
xorq -80(%r14), %r12
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
xorq -40(%r14), %r12
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq 0(%r14), %r12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
xorq 40(%r14), %r12
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
xorq -72(%r14), %r13
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
xorq -32(%r14), %r13
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
xorq 8(%r14), %r13
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
xorq 48(%r14), %r13
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
xorq -64(%r14), %r8
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
xorq -24(%r14), %r8
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
xorq 16(%r14), %r8
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
xorq 56(%r14), %r8
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
rorxq $63, %rbp, %r11
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
xorq %r8, %r11
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
rorxq $63, %r12, %r10
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
xorq %rbx, %r10
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
rorxq $63, %r13, %rcx
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rcx
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
rorxq $63, %r8, %rdx
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rdx
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
rorxq $63, %rbx, %r9
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
xorq %r13, %r9
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
movq -96(%r14), %rbx
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
xorq %r11, %rbx
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
movq -48(%r14), %rbp
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
xorq %r10, %rbp
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
rorxq $20, %rbp, %rbp
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
movq 0(%r14), %r12
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
xorq %rcx, %r12
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
rorxq $21, %r12, %r12
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
movq 48(%r14), %r13
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
xorq %rdx, %r13
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
rorxq $43, %r13, %r13
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
movq 96(%r14), %r8
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
xorq %r9, %r8
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
rorxq $50, %r8, %r8
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
andnq %r13, %r12, %rax
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
xorq %rbp, %rax
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
movq %rax, -88(%r15)
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
andnq %r8, %r13, %rax
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
xorq %r12, %rax
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
movq %rax, -80(%r15)
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
andnq %rbx, %r8, %rax
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
xorq %r13, %rax
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq %rax, -72(%r15)
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
andnq %rbp, %rbx, %rax
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
xorq %r8, %rax
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
movq %rax, -64(%r15)
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
andnq %r12, %rbp, %rax
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
xorq 64(%rsi), %rax
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
movq %rax, -96(%r15)
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
movq -72(%r14), %rbx
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
xorq %rdx, %rbx
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
rorxq $36, %rbx, %rbx
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
movq -24(%r14), %rbp
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %r9, %rbp
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
rorxq $44, %rbp, %rbp
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
movq -16(%r14), %r12
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
xorq %r11, %r12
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
vpxor %ymm9, %ymm8, %ymm8
rorxq $19, %r13, %r13
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
movq 80(%r14), %r8
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq %rcx, %r8
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
rorxq $3, %r8, %r8
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
xorq %rbx, %rax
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
vpxor 128(%rsp), %ymm3, %ymm3
movq %rax, -48(%r15)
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
decq 608(%rsp)
jne 2b
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
movq -88(%r14), %rbx
vpsrlq $63, %ymm3, %ymm12
xorq %r10, %rbx
vpaddq %ymm3, %ymm3, %ymm3
rorxq $63, %rbx, %rbx
vpxor %ymm4, %ymm10, %ymm2
movq -40(%r14), %rbp
vpxor -128(%rsp), %ymm8, %ymm4
xorq %rcx, %rbp
vpor %ymm3, %ymm12, %ymm3
rorxq $58, %rbp, %rbp
vpsrlq $6, %ymm6, %ymm12
movq 8(%r14), %r12
vpsllq $58, %ymm6, %ymm6
xorq %rdx, %r12
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
rorxq $39, %r12, %r12
vpsllq $44, %ymm4, %ymm4
movq 56(%r14), %r13
vpor %ymm4, %ymm12, %ymm12
xorq %r9, %r13
vpxor -96(%rsp), %ymm9, %ymm1
rorxq $56, %r13, %r13
vpandn %ymm12, %ymm6, %ymm4
movq 64(%r14), %r8
vpxor %ymm3, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rdi)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
xorq %rbx, %rax
vpandn %ymm6, %ymm3, %ymm6
movq %rax, -16(%r15)
vmovdqa %ymm1, 0(%rdi)
andnq %r13, %r12, %rax
vpsrlq $41, %ymm2, %ymm1
xorq %rbp, %rax
vpsllq $23, %ymm2, %ymm2
movq %rax, -8(%r15)
vpor %ymm1, %ymm2, %ymm1
andnq %r8, %r13, %rax
vpandn %ymm1, %ymm4, %ymm2
xorq %r12, %rax
vpxor %ymm1, %ymm6, %ymm6
movq %rax, 0(%r15)
vpxor %ymm2, %ymm12, %ymm12
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
xorq %r13, %rax
vpxor %ymm8, %ymm14, %ymm6
movq %rax, 8(%r15)
vpxor 32(%rsp), %ymm9, %ymm1
andnq %rbp, %rbx, %rax
vpxor %ymm4, %ymm2, %ymm2
xorq %r8, %rax
vpsrlq $17, %ymm6, %ymm4
movq %rax, 16(%r15)
vpsllq $47, %ymm6, %ymm6
movq -64(%r14), %rbx
vpor %ymm4, %ymm6, %ymm6
xorq %r9, %rbx
vpsrlq $39, %ymm1, %ymm4
rorxq $37, %rbx, %rbx
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm4
xorq %r11, %rbp
vpxor 0(%rsp), %ymm11, %ymm7
rorxq $28, %rbp, %rbp
vpandn %ymm4, %ymm6, %ymm1
movq -8(%r14), %r12
vmovdqa %ymm2, -96(%rdi)
xorq %r10, %r12
vpxor %ymm1, %ymm7, %ymm1
rorxq $54, %r12, %r12
vmovdqa %ymm1, 64(%rdi)
movq 40(%r14), %r13
vpxor %ymm1, %ymm2, %ymm2
xorq %rcx, %r13
vpsrlq $23, %ymm3, %ymm1
rorxq $49, %r13, %r13
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
movq 88(%r14), %r8
vpor %ymm1, %ymm3, %ymm1
xorq %rdx, %r8
vpandn %ymm1, %ymm4, %ymm3
rorxq $8, %r8, %r8
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm3, %ymm3
xorq %rbx, %rax
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 24(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
andnq %r13, %r12, %rax
vmovdqa %ymm3, 96(%rdi)
xorq %rbp, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
movq %rax, 32(%r15)
vpxor %ymm4, %ymm3, %ymm4
andnq %r8, %r13, %rax
vpandn %ymm7, %ymm14, %ymm3
xorq %r12, %rax
vmovdqa %ymm6, 32(%rdi)
movq %rax, 40(%r15)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm15, %ymm6
xorq %r13, %rax
vpxor 64(%rsp), %ymm11, %ymm15
movq %rax, 48(%r15)
vpxor %ymm5, %ymm9, %ymm14
andnq %rbp, %rbx, %rax
vpsrlq $28, %ymm6, %ymm5
xorq %r8, %rax
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
movq %rax, 56(%r15)
vpxor 96(%rsp), %ymm8, %ymm1
xorq -80(%r14), %rcx
vpor %ymm5, %ymm6, %ymm6
rorxq $2, %rcx, %rcx
vpsrlq $57, %ymm15, %ymm5
xorq -32(%r14), %rdx
vpsllq $7, %ymm15, %ymm15
rorxq $9, %rdx, %rdx
vmovdqa %ymm12, -128(%rdi)
xorq 16(%r14), %r9
vpxor 128(%rsp), %ymm10, %ymm12
rorxq $25, %r9, %r9
vpor %ymm5, %ymm15, %ymm15
xorq 24(%r14), %r11
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
rorxq $23, %r11, %rax
vpsllq $54, %ymm14, %ymm14
xorq 72(%r14), %r10
vpor %ymm1, %ymm14, %ymm1
rorxq $62, %r10, %r10
vpsrlq $5, %ymm12, %ymm14
andnq %r9, %rdx, %rbx
vpsllq $59, %ymm12, %ymm12
xorq %rcx, %rbx
vpor %ymm12, %ymm14, %ymm12
movq %rbx, 64(%r15)
vpandn %ymm5, %ymm15, %ymm14
andnq %rax, %r9, %rbp
vmovdqa %ymm3, 160(%rdi)
xorq %rdx, %rbp
vpxor %ymm6, %ymm14, %ymm14
movq %rbp, 72(%r15)
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm5, %ymm3
xorq %r9, %r12
vpxor %ymm3, %ymm15, %ymm3
movq %r12, 80(%r15)
vpxor %ymm3, %ymm7, %ymm7
andnq %rcx, %r10, %r13
vmovdqa %ymm3, 352(%rdi)
xorq %rax, %r13
vpandn %ymm12, %ymm1, %ymm3
movq %r13, 88(%r15)
vpxor %ymm5, %ymm3, %ymm5
andnq %rdx, %rcx, %r8
vpandn %ymm6, %ymm12, %ymm3
xorq %r10, %r8
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq %r8, 96(%r15)
vpandn %ymm15, %ymm6, %ymm1
movq %r14, %rax
vpxor 256(%rsp), %ymm11, %ymm6
movq %r15, %r14
vpxor %ymm1, %ymm12, %ymm12
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm1
xorq -96(%r14), %rbx
vpsrlq $12, %ymm6, %ymm13
xorq -56(%r14), %rbx
vpsllq $52, %ymm6, %ymm6
xorq -16(%r14), %rbx
vpxor 160(%rsp), %ymm9, %ymm15
xorq 24(%r14), %rbx
vpor %ymm6, %ymm13, %ymm13
xorq -88(%r14), %rbp
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
xorq -48(%r14), %rbp
vpxor %ymm5, %ymm2, %ymm2
xorq -8(%r14), %rbp
vmovdqa %ymm5, 384(%rdi)
xorq 32(%r14), %rbp
vpxor 192(%rsp), %ymm10, %ymm5
xorq -80(%r14), %r12
vpor %ymm1, %ymm6, %ymm6
xorq -40(%r14), %r12
vpsrlq $19, %ymm15, %ymm1
xorq 0(%r14), %r12
vpsllq $45, %ymm15, %ymm15
xorq 40(%r14), %r12
vmovdqa %ymm4, 128(%rdi)
xorq -72(%r14), %r13
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm1, %ymm15, %ymm1
xorq 8(%r14), %r13
vpsrlq $14, %ymm5, %ymm15
xorq 48(%r14), %r13
vpsllq $50, %ymm5, %ymm5
xorq -64(%r14), %r8
vpor %ymm5, %ymm15, %ymm5
xorq -24(%r14), %r8
vpsrlq $59, %ymm4, %ymm15
xorq 16(%r14), %r8
vpsllq $5, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm15, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm1, %ymm6, %ymm15
xorq %r8, %r11
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm15, %ymm15
xorq %rbx, %r10
vpandn %ymm5, %ymm1, %ymm3
rorxq $63, %r13, %rcx
vpxor %ymm6, %ymm3, %ymm3
xorq %rbp, %rcx
vmovdqa %ymm3, 320(%rdi)
rorxq $63, %r8, %rdx
vpxor %ymm3, %ymm14, %ymm3
xorq %r12, %rdx
vpandn %ymm4, %ymm5, %ymm14
rorxq $63, %rbx, %r9
vpxor %ymm1, %ymm14, %ymm14
xorq %r13, %r9
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
movq -96(%r14), %rbx
vpxor %ymm5, %ymm2, %ymm1
xorq %r11, %rbx
vpandn %ymm6, %ymm13, %ymm2
movq -48(%r14), %rbp
vpxor 320(%rsp), %ymm10, %ymm10
xorq %r10, %rbp
vpxor %ymm4, %ymm2, %ymm4
rorxq $20, %rbp, %rbp
vpxor 352(%rsp), %ymm0, %ymm0
movq 0(%r14), %r12
vpxor -64(%rdi), %ymm4, %ymm13
xorq %rcx, %r12
vpxor -32(%rdi), %ymm15, %ymm2
rorxq $21, %r12, %r12
vpxor 96(%rdi), %ymm13, %ymm15
movq 48(%r14), %r13
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq %rdx, %r13
vpsllq $42, %ymm10, %ymm10
rorxq $43, %r13, %r13
vpxor 448(%rsp), %ymm9, %ymm9
movq 96(%r14), %r8
vpxor 416(%rsp), %ymm8, %ymm6
xorq %r9, %r8
vpsllq $35, %ymm0, %ymm8
rorxq $50, %r8, %r8
vpor %ymm11, %ymm10, %ymm11
andnq %r13, %r12, %rax
vpsrlq $29, %ymm0, %ymm10
xorq %rbp, %rax
vpsrlq $45, %ymm13, %ymm0
movq %rax, -88(%r15)
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
andnq %r8, %r13, %rax
vpsrlq $43, %ymm6, %ymm10
xorq %r12, %rax
vpsllq $21, %ymm6, %ymm6
movq %rax, -80(%r15)
vpor %ymm0, %ymm13, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $18, %ymm9, %ymm13
xorq %r13, %rax
vpsllq $46, %ymm9, %ymm9
movq %rax, -72(%r15)
vpor %ymm6, %ymm10, %ymm6
andnq %rbp, %rbx, %rax
vpor %ymm13, %ymm9, %ymm10
xorq %r8, %rax
vpandn %ymm0, %ymm8, %ymm13
movq %rax, -64(%r15)
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
andnq %r12, %rbp, %rax
vpxor %ymm7, %ymm13, %ymm9
xorq %rbx, %rax
vpandn %ymm6, %ymm0, %ymm7
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm8, %ymm7
movq %rax, -96(%r15)
vpxor 416(%rdi), %ymm15, %ymm15
movq -72(%r14), %rbx
vpxor %ymm1, %ymm7, %ymm1
xorq %rdx, %rbx
vmovdqa %ymm7, 544(%rdi)
rorxq $36, %rbx, %rbx
vpandn %ymm10, %ymm6, %ymm7
movq -24(%r14), %rbp
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
xorq %r9, %rbp
vpandn %ymm11, %ymm10, %ymm15
rorxq $44, %rbp, %rbp
vpandn %ymm8, %ymm11, %ymm11
movq -16(%r14), %r12
vpxor %ymm6, %ymm15, %ymm15
xorq %r11, %r12
vpxor 0(%rdi), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm10, %ymm11, %ymm6
movq 32(%r14), %r13
vpxor %ymm2, %ymm15, %ymm2
xorq %r10, %r13
vpxor %ymm6, %ymm3, %ymm8
rorxq $19, %r13, %r13
vpaddq %ymm2, %ymm2, %ymm10
movq 80(%r14), %r8
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
xorq %rcx, %r8
vpor %ymm3, %ymm10, %ymm3
rorxq $3, %r8, %r8
vpxor %ymm1, %ymm3, %ymm10
andnq %r12, %rbp, %rax
vpaddq %ymm9, %ymm9, %ymm3
xorq %rbx, %rax
vpor %ymm3, %ymm11, %ymm3
movq %rax, -56(%r15)
vpxor %ymm2, %ymm3, %ymm11
andnq %r13, %r12, %rax
vpsrlq $63, %ymm0, %ymm3
xorq %rbp, %rax
vpaddq %ymm0, %ymm0, %ymm2
movq %rax, -48(%r15)
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
andnq %r8, %r13, %rax
vpxor %ymm3, %ymm9, %ymm9
xorq %r12, %rax
vpaddq %ymm8, %ymm8, %ymm3
movq %rax, -40(%r15)
vpor %ymm2, %ymm3, %ymm2
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm2, %ymm0
xorq %r13, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -32(%r15)
vpaddq %ymm1, %ymm1, %ymm1
andnq %rbp, %rbx, %rax
vpor %ymm1, %ymm2, %ymm1
xorq %r8, %rax
vpxor %ymm1, %ymm8, %ymm8
movq %rax, -24(%r15)
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
movq -88(%r14), %rbx
vpxor %ymm4, %ymm10, %ymm6
xorq %r10, %rbx
vpsrlq $7, %ymm1, %ymm4
rorxq $63, %rbx, %rbx
vpsllq $57, %ymm1, %ymm1
movq -40(%r14), %rbp
vpxor -128(%rdi), %ymm8, %ymm2
xorq %rcx, %rbp
vpor %ymm1, %ymm4, %ymm1
rorxq $58, %rbp, %rbp
vpsrlq $14, %ymm3, %ymm4
movq 8(%r14), %r12
vpsllq $50, %ymm3, %ymm3
xorq %rdx, %r12
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
rorxq $39, %r12, %r12
vpsllq $36, %ymm2, %ymm2
movq 56(%r14), %r13
vpor %ymm4, %ymm2, %ymm2
xorq %r9, %r13
vpxor 64(%rdi), %ymm9, %ymm12
rorxq $56, %r13, %r13
vpandn %ymm2, %ymm3, %ymm4
movq 64(%r14), %r8
vpxor %ymm1, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rsp)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq %rbx, %rax
vmovdqa %ymm12, 64(%rsp)
movq %rax, -16(%r15)
vpsrlq $49, %ymm6, %ymm12
andnq %r13, %r12, %rax
vpsllq $15, %ymm6, %ymm6
xorq %rbp, %rax
vpor %ymm6, %ymm12, %ymm6
movq %rax, -8(%r15)
vpandn %ymm6, %ymm4, %ymm12
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm12, %ymm2
xorq %r12, %rax
vpxor 0(%rsi), %ymm2, %ymm12
movq %rax, 0(%r15)
vpandn %ymm1, %ymm6, %ymm2
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq %r13, %rax
vpxor 160(%rdi), %ymm11, %ymm4
movq %rax, 8(%r15)
vpxor %ymm1, %ymm6, %ymm3
andnq %rbp, %rbx, %rax
vpxor %ymm8, %ymm14, %ymm1
xorq %r8, %rax
vpxor %ymm7, %ymm10, %ymm6
movq %rax, 16(%r15)
vpxor 384(%rdi), %ymm9, %ymm7
movq -64(%r14), %rbx
vmovdqa %ymm3, 320(%rsp)
xorq %r9, %rbx
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
rorxq $37, %rbx, %rbx
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm1
xorq %r11, %rbp
vpsrlq $47, %ymm7, %ymm4
rorxq $28, %rbp, %rbp
vpsllq $17, %ymm7, %ymm7
movq -8(%r14), %r12
vpor %ymm4, %ymm7, %ymm7
xorq %r10, %r12
vpandn %ymm7, %ymm1, %ymm4
rorxq $54, %r12, %r12
vmovdqa %ymm2, 160(%rsp)
movq 40(%r14), %r13
vpxor %ymm4, %ymm3, %ymm4
xorq %rcx, %r13
vmovdqa %ymm4, -96(%rsp)
rorxq $49, %r13, %r13
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
movq 88(%r14), %r8
vpsllq $33, %ymm6, %ymm6
xorq %rdx, %r8
vpor %ymm2, %ymm6, %ymm2
rorxq $8, %r8, %r8
vpxor -32(%rdi), %ymm0, %ymm6
andnq %r12, %rbp, %rax
vpandn %ymm2, %ymm7, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
movq %rax, 24(%r15)
vmovdqa %ymm14, 192(%rsp)
andnq %r13, %r12, %rax
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rax
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
movq %rax, 32(%r15)
vpandn %ymm1, %ymm3, %ymm3
andnq %r8, %r13, %rax
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rax
vpxor %ymm6, %ymm3, %ymm1
movq %rax, 40(%r15)
vpxor %ymm0, %ymm15, %ymm3
andnq %rbx, %r8, %rax
vmovdqa %ymm1, 96(%rsp)
xorq %r13, %rax
vpxor %ymm1, %ymm12, %ymm6
movq %rax, 48(%r15)
vpxor 0(%rdi), %ymm11, %ymm1
andnq %rbp, %rbx, %rax
vpsrlq $36, %ymm3, %ymm12
xorq %r8, %rax
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
movq %rax, 56(%r15)
vpor %ymm3, %ymm12, %ymm12
xorq -80(%r14), %rcx
vpsrlq $1, %ymm1, %ymm3
rorxq $2, %rcx, %rcx
vpsllq $63, %ymm1, %ymm1
xorq -32(%r14), %rdx
vpxor %ymm2, %ymm7, %ymm2
rorxq $9, %rdx, %rdx
vpxor 32(%rdi), %ymm8, %ymm7
xorq 16(%r14), %r9
vpxor 416(%rdi), %ymm10, %ymm5
rorxq $25, %r9, %r9
vpor %ymm1, %ymm3, %ymm3
xorq 24(%r14), %r11
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
rorxq $23, %r11, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
xorq 72(%r14), %r10
vpor %ymm1, %ymm15, %ymm1
rorxq $62, %r10, %r10
vpsrlq $13, %ymm5, %ymm15
andnq %r9, %rdx, %rbx
vpsllq $51, %ymm5, %ymm5
xorq %rcx, %rbx
vpor %ymm5, %ymm15, %ymm5
movq %rbx, 64(%r15)
vpandn %ymm7, %ymm3, %ymm15
andnq %rax, %r9, %rbp
vmovdqa %ymm2, 0(%rsp)
xorq %rdx, %rbp
vpxor %ymm12, %ymm15, %ymm15
movq %rbp, 72(%r15)
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm7, %ymm2
xorq %r9, %r12
vpxor %ymm2, %ymm3, %ymm2
movq %r12, 80(%r15)
vmovdqa %ymm2, 416(%rsp)
andnq %rcx, %r10, %r13
vpxor %ymm2, %ymm6, %ymm2
xorq %rax, %r13
vpandn %ymm5, %ymm1, %ymm6
movq %r13, 88(%r15)
vpxor %ymm7, %ymm6, %ymm6
andnq %rdx, %rcx, %r8
vpandn %ymm12, %ymm5, %ymm7
xorq %r10, %r8
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
movq %r8, 96(%r15)
vmovdqa %ymm14, 352(%rsp)
movq %r14, %rax
vpxor %ymm1, %ymm5, %ymm12
movq %r15, %r14
vpxor %ymm12, %ymm14, %ymm3
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm14
xorq -96(%r14), %rbx
vpxor 480(%rdi), %ymm11, %ymm13
xorq -56(%r14), %rbx
vpxor -96(%rdi), %ymm9, %ymm5
xorq -16(%r14), %rbx
vpsrlq $20, %ymm13, %ymm1
xorq 24(%r14), %rbx
vpsllq $44, %ymm13, %ymm13
xorq -88(%r14), %rbp
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
xorq -48(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
xorq -8(%r14), %rbp
vpsllq $54, %ymm14, %ymm14
xorq 32(%r14), %rbp
vpxor 96(%rdi), %ymm10, %ymm7
xorq -80(%r14), %r12
vpor %ymm1, %ymm14, %ymm1
xorq -40(%r14), %r12
vpsrlq $27, %ymm5, %ymm14
xorq 0(%r14), %r12
vpsllq $37, %ymm5, %ymm5
xorq 40(%r14), %r12
vmovdqa %ymm6, 32(%rsp)
xorq -72(%r14), %r13
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm5, %ymm14, %ymm5
xorq 8(%r14), %r13
vpsrlq $22, %ymm7, %ymm14
xorq 48(%r14), %r13
vpsllq $42, %ymm7, %ymm7
xorq -64(%r14), %r8
vpor %ymm7, %ymm14, %ymm7
xorq -24(%r14), %r8
vpsrlq $3, %ymm4, %ymm14
xorq 16(%r14), %r8
vpsllq $61, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm14, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm5, %ymm1, %ymm14
xorq %r8, %r11
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm14, %ymm3
xorq %rbx, %r10
vpandn %ymm7, %ymm5, %ymm14
rorxq $63, %r13, %rcx
vpxor %ymm1, %ymm14, %ymm14
xorq %rbp, %rcx
vpxor -64(%rdi), %ymm10, %ymm10
rorxq $63, %r8, %rdx
vmovdqa %ymm14, 384(%rsp)
xorq %r12, %rdx
vpxor %ymm14, %ymm15, %ymm15
rorxq $63, %rbx, %r9
vpandn %ymm4, %ymm7, %ymm14
xorq %r13, %r9
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
movq -96(%r14), %rbx
vpandn %ymm13, %ymm4, %ymm5
xorq %r11, %rbx
vpandn %ymm1, %ymm13, %ymm13
movq -48(%r14), %rbp
vpxor 64(%rsp), %ymm15, %ymm1
xorq %r10, %rbp
vpxor 320(%rdi), %ymm11, %ymm15
rorxq $20, %rbp, %rbp
vpxor 352(%rdi), %ymm8, %ymm11
movq 0(%r14), %r12
vpsllq $34, %ymm10, %ymm8
xorq %rcx, %r12
vpxor %ymm4, %ymm13, %ymm4
rorxq $21, %r12, %r12
vpxor 544(%rdi), %ymm9, %ymm13
movq 48(%r14), %r13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %rdx, %r13
vpsrlq $37, %ymm0, %ymm8
rorxq $43, %r13, %r13
vpsllq $27, %ymm0, %ymm0
movq 96(%r14), %r8
vpor %ymm0, %ymm8, %ymm9
xorq %r9, %r8
vpsllq $11, %ymm15, %ymm8
rorxq $50, %r8, %r8
vpsrlq $53, %ymm15, %ymm0
andnq %r13, %r12, %rax
vpor %ymm0, %ymm8, %ymm15
xorq %rbp, %rax
vpsrlq $51, %ymm11, %ymm8
movq %rax, -88(%r15)
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
andnq %r8, %r13, %rax
vpor %ymm0, %ymm8, %ymm0
xorq %r12, %rax
vpsrlq $26, %ymm13, %ymm8
movq %rax, -80(%r15)
vpsllq $38, %ymm13, %ymm13
andnq %rbx, %r8, %rax
vpxor %ymm5, %ymm6, %ymm7
xorq %r13, %rax
vpor %ymm8, %ymm13, %ymm11
movq %rax, -72(%r15)
vpandn %ymm0, %ymm15, %ymm8
andnq %rbp, %rbx, %rax
vpxor %ymm9, %ymm8, %ymm8
xorq %r8, %rax
vpandn %ymm15, %ymm9, %ymm13
movq %rax, -64(%r15)
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
andnq %r12, %rbp, %rax
vpandn %ymm11, %ymm0, %ymm7
xorq %rbx, %rax
vpxor -32(%rsp), %ymm3, %ymm6
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm15, %ymm7
movq %rax, -96(%r15)
vpandn %ymm10, %ymm11, %ymm15
movq -72(%r14), %rbx
vpxor %ymm0, %ymm15, %ymm15
xorq %rdx, %rbx
vpxor 320(%rsp), %ymm4, %ymm3
rorxq $36, %rbx, %rbx
vpxor %ymm6, %ymm15, %ymm0
movq -24(%r14), %rbp
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
xorq %r9, %rbp
vpandn %ymm9, %ymm10, %ymm6
rorxq $44, %rbp, %rbp
vpaddq %ymm0, %ymm0, %ymm10
movq -16(%r14), %r12
vpsrlq $63, %ymm0, %ymm9
xorq %r11, %r12
vpxor 192(%rsp), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm2, %ymm13, %ymm2
movq 32(%r14), %r13
vpxor %ymm6, %ymm11, %ymm6
xorq %r10, %r13
vpor %ymm9, %ymm10, %ymm11
rorxq $19, %r13, %r13
vpxor 128(%rsp), %ymm3, %ymm3
movq 80(%r14), %r8
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
xorq %rcx, %r8
vpsrlq $63, %ymm2, %ymm11
rorxq $3, %r8, %r8
vpxor %ymm7, %ymm3, %ymm3
andnq %r12, %rbp, %rax
vpor %ymm11, %ymm9, %ymm11
xorq %rbx, %rax
vpsrlq $63, %ymm3, %ymm9
movq %rax, -56(%r15)
vpxor %ymm0, %ymm11, %ymm11
andnq %r13, %r12, %rax
vpaddq %ymm3, %ymm3, %ymm0
xorq %rbp, %rax
vpxor %ymm1, %ymm6, %ymm1
movq %rax, -48(%r15)
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm9, %ymm9
xorq %r12, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -40(%r15)
vpor %ymm0, %ymm2, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $63, %ymm8, %ymm2
xorq %r13, %rax
vpxor %ymm0, %ymm3, %ymm0
movq %rax, -32(%r15)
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
.globl rk_k8
rk_k8:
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
movq $7, 608(%rsp)
2:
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
rorxq $39, %r12, %r12
vpandn %ymm6, %ymm3, %ymm6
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
movq 64(%r14), %r8
vmovdqa %ymm6, -64(%rdi)
vpxor %ymm8, %ymm14, %ymm6
xorq %r11, %r8
vpxor 32(%rsp), %ymm9, %ymm1
vpxor %ymm4, %ymm2, %ymm2
vpsrlq $17, %ymm6, %ymm4
rorxq $46, %r8, %r8
vpsllq $47, %ymm6, %ymm6
vpor %ymm4, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpsrlq $39, %ymm1, %ymm4
vpsllq $25, %ymm1, %ymm1
xorq %rbx, %rax
vpxor %ymm7, %ymm10, %ymm3
vpor %ymm1, %ymm4, %ymm4
movq %rax, -16(%r15)
vpxor 0(%rsp), %ymm11, %ymm7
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
andnq %r8, %r13, %rax
vpor %ymm1, %ymm3, %ymm1
vpandn %ymm1, %ymm4, %ymm3
xorq %r12, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
vpxor %ymm6, %ymm3, %ymm3
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 0(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
vmovdqa %ymm3, 96(%rdi)
andnq %rbx, %r8, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
xorq %r13, %rax
vpxor %ymm4, %ymm3, %ymm4
vpandn %ymm7, %ymm14, %ymm3
movq %rax, 8(%r15)
vmovdqa %ymm6, 32(%rdi)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbp, %rbx, %rax
vpxor %ymm0, %ymm15, %ymm6
vpxor 64(%rsp), %ymm11, %ymm15
vpxor %ymm5, %ymm9, %ymm14
xorq %r8, %rax
vpsrlq $28, %ymm6, %ymm5
vpsllq $36, %ymm6, %ymm6
movq %rax, 16(%r15)
vpxor %ymm1, %ymm3, %ymm3
vpxor 96(%rsp), %ymm8, %ymm1
movq -64(%r14), %rbx
vpor %ymm5, %ymm6, %ymm6
vpsrlq $57, %ymm15, %ymm5
xorq %r9, %rbx
vpsllq $7, %ymm15, %ymm15
vmovdqa %ymm12, -128(%rdi)
rorxq $37, %rbx, %rbx
vpxor 128(%rsp), %ymm10, %ymm12
vpor %ymm5, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
movq -56(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
vpsllq $54, %ymm14, %ymm14
xorq %r11, %rbp
vpor %ymm1, %ymm14, %ymm1
vpsrlq $5, %ymm12, %ymm14
rorxq $28, %rbp, %rbp
vpsllq $59, %ymm12, %ymm12
vpor %ymm12, %ymm14, %ymm12
movq -8(%r14), %r12
vpandn %ymm5, %ymm15, %ymm14
vmovdqa %ymm3, 160(%rdi)
vpxor %ymm6, %ymm14, %ymm14
xorq %r10, %r12
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
rorxq $54, %r12, %r12
vpandn %ymm1, %ymm5, %ymm3
vpxor %ymm3, %ymm15, %ymm3
movq 40(%r14), %r13
vpxor %ymm3, %ymm7, %ymm7
vmovdqa %ymm3, 352(%rdi)
xorq %rcx, %r13
vpandn %ymm12, %ymm1, %ymm3
vpxor %ymm5, %ymm3, %ymm5
rorxq $49, %r13, %r13
vpandn %ymm6, %ymm12, %ymm3
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq 88(%r14), %r8
vpandn %ymm15, %ymm6, %ymm1
vpxor 256(%rsp), %ymm11, %ymm6
xorq %rdx, %r8
vpxor %ymm1, %ymm12, %ymm12
vpxor %ymm13, %ymm8, %ymm1
rorxq $8, %r8, %r8
vpsrlq $12, %ymm6, %ymm13
vpsllq $52, %ymm6, %ymm6
andnq %r12, %rbp, %rax
vpxor 160(%rsp), %ymm9, %ymm15
vpor %ymm6, %ymm13, %ymm13
xorq %rbx, %rax
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
vpxor %ymm5, %ymm2, %ymm2
movq %rax, 24(%r15)
vmovdqa %ymm5, 384(%rdi)
vpxor 192(%rsp), %ymm10, %ymm5
andnq %r13, %r12, %rax
vpor %ymm1, %ymm6, %ymm6
vpsrlq $19, %ymm15, %ymm1
xorq %rbp, %rax
vpsllq $45, %ymm15, %ymm15
vmovdqa %ymm4, 128(%rdi)
movq %rax, 32(%r15)
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
andnq %r8, %r13, %rax
vpor %ymm1, %ymm15, %ymm1
vpsrlq $14, %ymm5, %ymm15
vpsllq $50, %ymm5, %ymm5
xorq %r12, %rax
vpor %ymm5, %ymm15, %ymm5
vpsrlq $59, %ymm4, %ymm15
movq %rax, 40(%r15)
vpsllq $5, %ymm4, %ymm4
vpor %ymm4, %ymm15, %ymm4
andnq %rbx, %r8, %rax
vpandn %ymm1, %ymm6, %ymm15
vpxor %ymm13, %ymm15, %ymm15
xorq %r13, %rax
vmovdqa %ymm15, 288(%rdi)
vpxor %ymm3, %ymm15, %ymm15
vpandn %ymm5, %ymm1, %ymm3
movq %rax, 48(%r15)
vpxor %ymm6, %ymm3, %ymm3
vmovdqa %ymm3, 320(%rdi)
andnq %rbp, %rbx, %rax
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm4, %ymm5, %ymm14
xorq %r8, %rax
vpxor %ymm1, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm1
movq %rax, 56(%r15)
vpxor %ymm1, %ymm5, %ymm5
vpxor %ymm5, %ymm2, %ymm1
xorq -80(%r14), %rcx
vpandn %ymm6, %ymm13, %ymm2
vpxor 320(%rsp), %ymm10, %ymm10
vpxor %ymm4, %ymm2, %ymm4
rorxq $2, %rcx, %rcx
vpxor 352(%rsp), %ymm0, %ymm0
vpxor -64(%rdi), %ymm4, %ymm13
xorq -32(%r14), %rdx
vpxor -32(%rdi), %ymm15, %ymm2
vpxor 96(%rdi), %ymm13, %ymm15
rorxq $9, %rdx, %rdx
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq 16(%r14), %r9
vpsllq $42, %ymm10, %ymm10
vpxor 448(%rsp), %ymm9, %ymm9
rorxq $25, %r9, %r9
vpxor 416(%rsp), %ymm8, %ymm6
vpsllq $35, %ymm0, %ymm8
vpor %ymm11, %ymm10, %ymm11
xorq 24(%r14), %r11
vpsrlq $29, %ymm0, %ymm10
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
vpor %ymm13, %ymm9, %ymm10
andnq %r9, %rdx, %rbx
vpandn %ymm0, %ymm8, %ymm13
vpxor %ymm7, %ymm14, %ymm7
xorq %rcx, %rbx
vpxor %ymm11, %ymm13, %ymm13
vpxor %ymm7, %ymm13, %ymm9
movq %rbx, 64(%r15)
vpandn %ymm6, %ymm0, %ymm7
vpxor %ymm7, %ymm8, %ymm7
andnq %rax, %r9, %rbp
vpxor 416(%rdi), %ymm15, %ymm15
vpxor %ymm1, %ymm7, %ymm1
vmovdqa %ymm7, 544(%rdi)
xorq %rdx, %rbp
vpandn %ymm10, %ymm6, %ymm7
vpxor %ymm0, %ymm7, %ymm7
movq %rbp, 72(%r15)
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
vpaddq %ymm2, %ymm2, %ymm10
andnq %rcx, %r10, %r13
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
movq %r15, %r14
movq %rax, %r15
vpor %ymm2, %ymm3, %ymm2
vpxor %ymm0, %ymm2, %ymm0
xorq -96(%r14), %rbx
vpsrlq $63, %ymm1, %ymm2
vpaddq %ymm1, %ymm1, %ymm1
xorq -56(%r14), %rbx
vpor %ymm1, %ymm2, %ymm1
vpxor %ymm1, %ymm8, %ymm8
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
vpxor %ymm4, %ymm10, %ymm6
xorq -16(%r14), %rbx
vpsrlq $7, %ymm1, %ymm4
vpsllq $57, %ymm1, %ymm1
xorq 24(%r14), %rbx
vpxor -128(%rdi), %ymm8, %ymm2
vpor %ymm1, %ymm4, %ymm1
xorq -88(%r14), %rbp
vpsrlq $14, %ymm3, %ymm4
vpsllq $50, %ymm3, %ymm3
xorq -48(%r14), %rbp
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
vpsllq $36, %ymm2, %ymm2
xorq -8(%r14), %rbp
vpor %ymm4, %ymm2, %ymm2
vpxor 64(%rdi), %ymm9, %ymm12
xorq 32(%r14), %rbp
vpandn %ymm2, %ymm3, %ymm4
vpxor %ymm1, %ymm4, %ymm4
xorq -80(%r14), %r12
vmovdqa %ymm4, -32(%rsp)
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
xorq -40(%r14), %r12
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq 0(%r14), %r12
vmovdqa %ymm12, 64(%rsp)
vpsrlq $49, %ymm6, %ymm12
vpsllq $15, %ymm6, %ymm6
xorq 40(%r14), %r12
vpor %ymm6, %ymm12, %ymm6
vpandn %ymm6, %ymm4, %ymm12
xorq -72(%r14), %r13
vpxor %ymm2, %ymm12, %ymm2
vpxor 0(%rsi), %ymm2, %ymm12
xorq -32(%r14), %r13
vpandn %ymm1, %ymm6, %ymm2
vpandn %ymm3, %ymm1, %ymm1
xorq 8(%r14), %r13
vpxor %ymm4, %ymm2, %ymm2
vpxor 160(%rdi), %ymm11, %ymm4
xorq 48(%r14), %r13
vpxor %ymm1, %ymm6, %ymm3
vpxor %ymm8, %ymm14, %ymm1
vpxor %ymm7, %ymm10, %ymm6
xorq -64(%r14), %r8
vpxor 384(%rdi), %ymm9, %ymm7
vmovdqa %ymm3, 320(%rsp)
xorq -24(%r14), %r8
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
vpsrlq $25, %ymm1, %ymm4
xorq 16(%r14), %r8
vpsllq $39, %ymm1, %ymm1
vpor %ymm1, %ymm4, %ymm1
xorq 56(%r14), %r8
vpsrlq $47, %ymm7, %ymm4
vpsllq $17, %ymm7, %ymm7
vpor %ymm4, %ymm7, %ymm7
rorxq $63, %rbp, %r11
vpandn %ymm7, %ymm1, %ymm4
vmovdqa %ymm2, 160(%rsp)
xorq %r8, %r11
vpxor %ymm4, %ymm3, %ymm4
vmovdqa %ymm4, -96(%rsp)
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
rorxq $63, %r12, %r10
vpsllq $33, %ymm6, %ymm6
vpor %ymm2, %ymm6, %ymm2
xorq %rbx, %r10
vpxor -32(%rdi), %ymm0, %ymm6
vpandn %ymm2, %ymm7, %ymm14
vpxor %ymm1, %ymm14, %ymm14
rorxq $63, %r13, %rcx
vmovdqa %ymm14, 192(%rsp)
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rcx
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
rorxq $63, %r8, %rdx
vpandn %ymm1, %ymm3, %ymm3
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rdx
vpxor %ymm6, %ymm3, %ymm1
vpxor %ymm0, %ymm15, %ymm3
rorxq $63, %rbx, %r9
vmovdqa %ymm1, 96(%rsp)
vpxor %ymm1, %ymm12, %ymm6
vpxor 0(%rdi), %ymm11, %ymm1
xorq %r13, %r9
vpsrlq $36, %ymm3, %ymm12
vpsllq $28, %ymm3, %ymm3
movq -96(%r14), %rbx
vpxor %ymm5, %ymm9, %ymm15
vpor %ymm3, %ymm12, %ymm12
xorq %r11, %rbx
vpsrlq $1, %ymm1, %ymm3
vpsllq $63, %ymm1, %ymm1
movq -48(%r14), %rbp
vpxor %ymm2, %ymm7, %ymm2
vpxor 32(%rdi), %ymm8, %ymm7
xorq %r10, %rbp
vpxor 416(%rdi), %ymm10, %ymm5
vpor %ymm1, %ymm3, %ymm3
vpsrlq $18, %ymm15, %ymm1
rorxq $20, %rbp, %rbp
vpsllq $46, %ymm15, %ymm15
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
movq 0(%r14), %r12
vpor %ymm1, %ymm15, %ymm1
vpsrlq $13, %ymm5, %ymm15
xorq %rcx, %r12
vpsllq $51, %ymm5, %ymm5
vpor %ymm5, %ymm15, %ymm5
rorxq $21, %r12, %r12
vpandn %ymm7, %ymm3, %ymm15
vmovdqa %ymm2, 0(%rsp)
vpxor %ymm12, %ymm15, %ymm15
movq 48(%r14), %r13
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
xorq %rdx, %r13
vpandn %ymm1, %ymm7, %ymm2
vpxor %ymm2, %ymm3, %ymm2
rorxq $43, %r13, %r13
vmovdqa %ymm2, 416(%rsp)
vpxor %ymm2, %ymm6, %ymm2
movq 96(%r14), %r8
vpandn %ymm5, %ymm1, %ymm6
vpxor %ymm7, %ymm6, %ymm6
xorq %r9, %r8
vpandn %ymm12, %ymm5, %ymm7
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
rorxq $50, %r8, %r8
vmovdqa %ymm14, 352(%rsp)
vpxor %ymm1, %ymm5, %ymm12
andnq %r13, %r12, %rax
vpxor %ymm12, %ymm14, %ymm3
vpxor %ymm13, %ymm8, %ymm14
xorq %rbp, %rax
vpxor 480(%rdi), %ymm11, %ymm13
vpxor -96(%rdi), %ymm9, %ymm5
movq %rax, -88(%r15)
vpsrlq $20, %ymm13, %ymm1
vpsllq $44, %ymm13, %ymm13
andnq %r8, %r13, %rax
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
vpsrlq $10, %ymm14, %ymm1
xorq %r12, %rax
vpsllq $54, %ymm14, %ymm14
vpxor 96(%rdi), %ymm10, %ymm7
movq %rax, -80(%r15)
vpor %ymm1, %ymm14, %ymm1
vpsrlq $27, %ymm5, %ymm14
andnq %rbx, %r8, %rax
vpsllq $37, %ymm5, %ymm5
vmovdqa %ymm6, 32(%rsp)
xorq %r13, %rax
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
movq %rax, -72(%r15)
vpor %ymm5, %ymm14, %ymm5
vpsrlq $22, %ymm7, %ymm14
vpsllq $42, %ymm7, %ymm7
andnq %rbp, %rbx, %rax
vpor %ymm7, %ymm14, %ymm7
vpsrlq $3, %ymm4, %ymm14
xorq %r8, %rax
vpsllq $61, %ymm4, %ymm4
vpor %ymm4, %ymm14, %ymm4
movq %rax, -64(%r15)
vpandn %ymm5, %ymm1, %ymm14
vpxor %ymm13, %ymm14, %ymm14
andnq %r12, %rbp, %rax
vmovdqa %ymm14, 224(%rsp)
vpxor %ymm3, %ymm14, %ymm3
vpandn %ymm7, %ymm5, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
vpxor -64(%rdi), %ymm10, %ymm10
xorq 64(%rsi), %rax
vmovdqa %ymm14, 384(%rsp)
vpxor %ymm14, %ymm15, %ymm15
vpandn %ymm4, %ymm7, %ymm14
vpxor 128(%rdi), %ymm0, %ymm0
movq %rax, -96(%r15)
vpxor %ymm5, %ymm14, %ymm14
vpandn %ymm13, %ymm4, %ymm5
movq -72(%r14), %rbx
vpandn %ymm1, %ymm13, %ymm13
vpxor 64(%rsp), %ymm15, %ymm1
vpxor 320(%rdi), %ymm11, %ymm15
xorq %rdx, %rbx
vpxor 352(%rdi), %ymm8, %ymm11
vpsllq $34, %ymm10, %ymm8
rorxq $36, %rbx, %rbx
vpxor %ymm4, %ymm13, %ymm4
vpxor 544(%rdi), %ymm9, %ymm13
movq -24(%r14), %rbp
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %r9, %rbp
vpsrlq $37, %ymm0, %ymm8
vpsllq $27, %ymm0, %ymm0
rorxq $44, %rbp, %rbp
vpor %ymm0, %ymm8, %ymm9
vpsllq $11, %ymm15, %ymm8
vpsrlq $53, %ymm15, %ymm0
movq -16(%r14), %r12
vpor %ymm0, %ymm8, %ymm15
vpsrlq $51, %ymm11, %ymm8
xorq %r11, %r12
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
vpxor %ymm9, %ymm8, %ymm8
rorxq $19, %r13, %r13
vpandn %ymm15, %ymm9, %ymm13
vmovdqa %ymm8, 448(%rsp)
movq 80(%r14), %r8
vpxor %ymm7, %ymm8, %ymm8
vpandn %ymm11, %ymm0, %ymm7
xorq %rcx, %r8
vpxor -32(%rsp), %ymm3, %ymm6
vpxor %ymm7, %ymm15, %ymm7
rorxq $3, %r8, %r8
vpandn %ymm10, %ymm11, %ymm15
vpxor %ymm0, %ymm15, %ymm15
vpxor 320(%rsp), %ymm4, %ymm3
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm15, %ymm0
vpxor %ymm2, %ymm14, %ymm2
xorq %rbx, %rax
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
vpxor 128(%rsp), %ymm3, %ymm3
movq %rax, -48(%r15)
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
decq 608(%rsp)
jne 2b
vpxor %ymm0, %ymm12, %ymm3
vpxor %ymm6, %ymm11, %ymm6
movq -88(%r14), %rbx
vpsrlq $63, %ymm3, %ymm12
xorq %r10, %rbx
vpaddq %ymm3, %ymm3, %ymm3
rorxq $63, %rbx, %rbx
vpxor %ymm4, %ymm10, %ymm2
movq -40(%r14), %rbp
vpxor -128(%rsp), %ymm8, %ymm4
xorq %rcx, %rbp
vpor %ymm3, %ymm12, %ymm3
rorxq $58, %rbp, %rbp
vpsrlq $6, %ymm6, %ymm12
movq 8(%r14), %r12
vpsllq $58, %ymm6, %ymm6
xorq %rdx, %r12
vpor %ymm6, %ymm12, %ymm6
vpsrlq $20, %ymm4, %ymm12
rorxq $39, %r12, %r12
vpsllq $44, %ymm4, %ymm4
movq 56(%r14), %r13
vpor %ymm4, %ymm12, %ymm12
xorq %r9, %r13
vpxor -96(%rsp), %ymm9, %ymm1
rorxq $56, %r13, %r13
vpandn %ymm12, %ymm6, %ymm4
movq 64(%r14), %r8
vpxor %ymm3, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rdi)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+64(%rip), %ymm1, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm12, %ymm1
vpxor %ymm1, %ymm6, %ymm1
xorq %rbx, %rax
vpandn %ymm6, %ymm3, %ymm6
movq %rax, -16(%r15)
vmovdqa %ymm1, 0(%rdi)
andnq %r13, %r12, %rax
vpsrlq $41, %ymm2, %ymm1
xorq %rbp, %rax
vpsllq $23, %ymm2, %ymm2
movq %rax, -8(%r15)
vpor %ymm1, %ymm2, %ymm1
andnq %r8, %r13, %rax
vpandn %ymm1, %ymm4, %ymm2
xorq %r12, %rax
vpxor %ymm1, %ymm6, %ymm6
movq %rax, 0(%r15)
vpxor %ymm2, %ymm12, %ymm12
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm2
vmovdqa %ymm6, -64(%rdi)
xorq %r13, %rax
vpxor %ymm8, %ymm14, %ymm6
movq %rax, 8(%r15)
vpxor 32(%rsp), %ymm9, %ymm1
andnq %rbp, %rbx, %rax
vpxor %ymm4, %ymm2, %ymm2
xorq %r8, %rax
vpsrlq $17, %ymm6, %ymm4
movq %rax, 16(%r15)
vpsllq $47, %ymm6, %ymm6
movq -64(%r14), %rbx
vpor %ymm4, %ymm6, %ymm6
xorq %r9, %rbx
vpsrlq $39, %ymm1, %ymm4
rorxq $37, %rbx, %rbx
vpsllq $25, %ymm1, %ymm1
vpxor %ymm7, %ymm10, %ymm3
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm4
xorq %r11, %rbp
vpxor 0(%rsp), %ymm11, %ymm7
rorxq $28, %rbp, %rbp
vpandn %ymm4, %ymm6, %ymm1
movq -8(%r14), %r12
vmovdqa %ymm2, -96(%rdi)
xorq %r10, %r12
vpxor %ymm1, %ymm7, %ymm1
rorxq $54, %r12, %r12
vmovdqa %ymm1, 64(%rdi)
movq 40(%r14), %r13
vpxor %ymm1, %ymm2, %ymm2
xorq %rcx, %r13
vpsrlq $23, %ymm3, %ymm1
rorxq $49, %r13, %r13
vpsllq $41, %ymm3, %ymm3
vpxor -32(%rsp), %ymm0, %ymm14
movq 88(%r14), %r8
vpor %ymm1, %ymm3, %ymm1
xorq %rdx, %r8
vpandn %ymm1, %ymm4, %ymm3
rorxq $8, %r8, %r8
vpshufb mb_pq_shift_masks+0(%rip), %ymm14, %ymm14
andnq %r12, %rbp, %rax
vpxor %ymm6, %ymm3, %ymm3
xorq %rbx, %rax
vpandn %ymm6, %ymm7, %ymm6
movq %rax, 24(%r15)
vpxor 32(%rsi), %ymm12, %ymm12
andnq %r13, %r12, %rax
vmovdqa %ymm3, 96(%rdi)
xorq %rbp, %rax
vpandn %ymm14, %ymm1, %ymm3
vpxor %ymm6, %ymm14, %ymm6
movq %rax, 32(%r15)
vpxor %ymm4, %ymm3, %ymm4
andnq %r8, %r13, %rax
vpandn %ymm7, %ymm14, %ymm3
xorq %r12, %rax
vmovdqa %ymm6, 32(%rdi)
movq %rax, 40(%r15)
vpxor %ymm6, %ymm12, %ymm7
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm15, %ymm6
xorq %r13, %rax
vpxor 64(%rsp), %ymm11, %ymm15
movq %rax, 48(%r15)
vpxor %ymm5, %ymm9, %ymm14
andnq %rbp, %rbx, %rax
vpsrlq $28, %ymm6, %ymm5
xorq %r8, %rax
vpsllq $36, %ymm6, %ymm6
vpxor %ymm1, %ymm3, %ymm3
movq %rax, 56(%r15)
vpxor 96(%rsp), %ymm8, %ymm1
xorq -80(%r14), %rcx
vpor %ymm5, %ymm6, %ymm6
rorxq $2, %rcx, %rcx
vpsrlq $57, %ymm15, %ymm5
xorq -32(%r14), %rdx
vpsllq $7, %ymm15, %ymm15
rorxq $9, %rdx, %rdx
vmovdqa %ymm12, -128(%rdi)
xorq 16(%r14), %r9
vpxor 128(%rsp), %ymm10, %ymm12
rorxq $25, %r9, %r9
vpor %ymm5, %ymm15, %ymm15
xorq 24(%r14), %r11
vpshufb mb_pq_shift_masks+32(%rip), %ymm1, %ymm5
vpsrlq $10, %ymm14, %ymm1
rorxq $23, %r11, %rax
vpsllq $54, %ymm14, %ymm14
xorq 72(%r14), %r10
vpor %ymm1, %ymm14, %ymm1
rorxq $62, %r10, %r10
vpsrlq $5, %ymm12, %ymm14
andnq %r9, %rdx, %rbx
vpsllq $59, %ymm12, %ymm12
xorq %rcx, %rbx
vpor %ymm12, %ymm14, %ymm12
movq %rbx, 64(%r15)
vpandn %ymm5, %ymm15, %ymm14
andnq %rax, %r9, %rbp
vmovdqa %ymm3, 160(%rdi)
xorq %rdx, %rbp
vpxor %ymm6, %ymm14, %ymm14
movq %rbp, 72(%r15)
vmovdqa %ymm14, 480(%rdi)
vpxor %ymm3, %ymm14, %ymm14
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm5, %ymm3
xorq %r9, %r12
vpxor %ymm3, %ymm15, %ymm3
movq %r12, 80(%r15)
vpxor %ymm3, %ymm7, %ymm7
andnq %rcx, %r10, %r13
vmovdqa %ymm3, 352(%rdi)
xorq %rax, %r13
vpandn %ymm12, %ymm1, %ymm3
movq %r13, 88(%r15)
vpxor %ymm5, %ymm3, %ymm5
andnq %rdx, %rcx, %r8
vpandn %ymm6, %ymm12, %ymm3
xorq %r10, %r8
vpxor %ymm1, %ymm3, %ymm1
vmovdqa %ymm1, 416(%rdi)
movq %r8, 96(%r15)
vpandn %ymm15, %ymm6, %ymm1
movq %r14, %rax
vpxor 256(%rsp), %ymm11, %ymm6
movq %r15, %r14
vpxor %ymm1, %ymm12, %ymm12
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm1
xorq -96(%r14), %rbx
vpsrlq $12, %ymm6, %ymm13
xorq -56(%r14), %rbx
vpsllq $52, %ymm6, %ymm6
xorq -16(%r14), %rbx
vpxor 160(%rsp), %ymm9, %ymm15
xorq 24(%r14), %rbx
vpor %ymm6, %ymm13, %ymm13
xorq -88(%r14), %rbp
vpsrlq $2, %ymm1, %ymm6
vpsllq $62, %ymm1, %ymm1
xorq -48(%r14), %rbp
vpxor %ymm5, %ymm2, %ymm2
xorq -8(%r14), %rbp
vmovdqa %ymm5, 384(%rdi)
xorq 32(%r14), %rbp
vpxor 192(%rsp), %ymm10, %ymm5
xorq -80(%r14), %r12
vpor %ymm1, %ymm6, %ymm6
xorq -40(%r14), %r12
vpsrlq $19, %ymm15, %ymm1
xorq 0(%r14), %r12
vpsllq $45, %ymm15, %ymm15
xorq 40(%r14), %r12
vmovdqa %ymm4, 128(%rdi)
xorq -72(%r14), %r13
vpxor %ymm4, %ymm12, %ymm3
vpxor 224(%rsp), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm1, %ymm15, %ymm1
xorq 8(%r14), %r13
vpsrlq $14, %ymm5, %ymm15
xorq 48(%r14), %r13
vpsllq $50, %ymm5, %ymm5
xorq -64(%r14), %r8
vpor %ymm5, %ymm15, %ymm5
xorq -24(%r14), %r8
vpsrlq $59, %ymm4, %ymm15
xorq 16(%r14), %r8
vpsllq $5, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm15, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm1, %ymm6, %ymm15
xorq %r8, %r11
vpxor %ymm13, %ymm15, %ymm15
vmovdqa %ymm15, 288(%rdi)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm15, %ymm15
xorq %rbx, %r10
vpandn %ymm5, %ymm1, %ymm3
rorxq $63, %r13, %rcx
vpxor %ymm6, %ymm3, %ymm3
xorq %rbp, %rcx
vmovdqa %ymm3, 320(%rdi)
rorxq $63, %r8, %rdx
vpxor %ymm3, %ymm14, %ymm3
xorq %r12, %rdx
vpandn %ymm4, %ymm5, %ymm14
rorxq $63, %rbx, %r9
vpxor %ymm1, %ymm14, %ymm14
xorq %r13, %r9
vpandn %ymm13, %ymm4, %ymm1
vpxor %ymm1, %ymm5, %ymm5
movq -96(%r14), %rbx
vpxor %ymm5, %ymm2, %ymm1
xorq %r11, %rbx
vpandn %ymm6, %ymm13, %ymm2
movq -48(%r14), %rbp
vpxor 320(%rsp), %ymm10, %ymm10
xorq %r10, %rbp
vpxor %ymm4, %ymm2, %ymm4
rorxq $20, %rbp, %rbp
vpxor 352(%rsp), %ymm0, %ymm0
movq 0(%r14), %r12
vpxor -64(%rdi), %ymm4, %ymm13
xorq %rcx, %r12
vpxor -32(%rdi), %ymm15, %ymm2
rorxq $21, %r12, %r12
vpxor 96(%rdi), %ymm13, %ymm15
movq 48(%r14), %r13
vpxor 384(%rsp), %ymm11, %ymm13
vpsrlq $22, %ymm10, %ymm11
xorq %rdx, %r13
vpsllq $42, %ymm10, %ymm10
rorxq $43, %r13, %r13
vpxor 448(%rsp), %ymm9, %ymm9
movq 96(%r14), %r8
vpxor 416(%rsp), %ymm8, %ymm6
xorq %r9, %r8
vpsllq $35, %ymm0, %ymm8
rorxq $50, %r8, %r8
vpor %ymm11, %ymm10, %ymm11
andnq %r13, %r12, %rax
vpsrlq $29, %ymm0, %ymm10
xorq %rbp, %rax
vpsrlq $45, %ymm13, %ymm0
movq %rax, -88(%r15)
vpsllq $19, %ymm13, %ymm13
vpor %ymm10, %ymm8, %ymm8
andnq %r8, %r13, %rax
vpsrlq $43, %ymm6, %ymm10
xorq %r12, %rax
vpsllq $21, %ymm6, %ymm6
movq %rax, -80(%r15)
vpor %ymm0, %ymm13, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $18, %ymm9, %ymm13
xorq %r13, %rax
vpsllq $46, %ymm9, %ymm9
movq %rax, -72(%r15)
vpor %ymm6, %ymm10, %ymm6
andnq %rbp, %rbx, %rax
vpor %ymm13, %ymm9, %ymm10
xorq %r8, %rax
vpandn %ymm0, %ymm8, %ymm13
movq %rax, -64(%r15)
vpxor %ymm7, %ymm14, %ymm7
vpxor %ymm11, %ymm13, %ymm13
andnq %r12, %rbp, %rax
vpxor %ymm7, %ymm13, %ymm9
xorq %rbx, %rax
vpandn %ymm6, %ymm0, %ymm7
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm8, %ymm7
movq %rax, -96(%r15)
vpxor 416(%rdi), %ymm15, %ymm15
movq -72(%r14), %rbx
vpxor %ymm1, %ymm7, %ymm1
xorq %rdx, %rbx
vmovdqa %ymm7, 544(%rdi)
rorxq $36, %rbx, %rbx
vpandn %ymm10, %ymm6, %ymm7
movq -24(%r14), %rbp
vpxor %ymm0, %ymm7, %ymm7
vpxor %ymm7, %ymm15, %ymm0
xorq %r9, %rbp
vpandn %ymm11, %ymm10, %ymm15
rorxq $44, %rbp, %rbp
vpandn %ymm8, %ymm11, %ymm11
movq -16(%r14), %r12
vpxor %ymm6, %ymm15, %ymm15
xorq %r11, %r12
vpxor 0(%rdi), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm10, %ymm11, %ymm6
movq 32(%r14), %r13
vpxor %ymm2, %ymm15, %ymm2
xorq %r10, %r13
vpxor %ymm6, %ymm3, %ymm8
rorxq $19, %r13, %r13
vpaddq %ymm2, %ymm2, %ymm10
movq 80(%r14), %r8
vpsrlq $63, %ymm2, %ymm3
vpsrlq $63, %ymm9, %ymm11
xorq %rcx, %r8
vpor %ymm3, %ymm10, %ymm3
rorxq $3, %r8, %r8
vpxor %ymm1, %ymm3, %ymm10
andnq %r12, %rbp, %rax
vpaddq %ymm9, %ymm9, %ymm3
xorq %rbx, %rax
vpor %ymm3, %ymm11, %ymm3
movq %rax, -56(%r15)
vpxor %ymm2, %ymm3, %ymm11
andnq %r13, %r12, %rax
vpsrlq $63, %ymm0, %ymm3
xorq %rbp, %rax
vpaddq %ymm0, %ymm0, %ymm2
movq %rax, -48(%r15)
vpor %ymm3, %ymm2, %ymm3
vpsrlq $63, %ymm8, %ymm2
andnq %r8, %r13, %rax
vpxor %ymm3, %ymm9, %ymm9
xorq %r12, %rax
vpaddq %ymm8, %ymm8, %ymm3
movq %rax, -40(%r15)
vpor %ymm2, %ymm3, %ymm2
andnq %rbx, %r8, %rax
vpxor %ymm0, %ymm2, %ymm0
xorq %r13, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -32(%r15)
vpaddq %ymm1, %ymm1, %ymm1
andnq %rbp, %rbx, %rax
vpor %ymm1, %ymm2, %ymm1
xorq %r8, %rax
vpxor %ymm1, %ymm8, %ymm8
movq %rax, -24(%r15)
vpxor %ymm0, %ymm12, %ymm1
vpxor %ymm6, %ymm11, %ymm3
movq -88(%r14), %rbx
vpxor %ymm4, %ymm10, %ymm6
xorq %r10, %rbx
vpsrlq $7, %ymm1, %ymm4
rorxq $63, %rbx, %rbx
vpsllq $57, %ymm1, %ymm1
movq -40(%r14), %rbp
vpxor -128(%rdi), %ymm8, %ymm2
xorq %rcx, %rbp
vpor %ymm1, %ymm4, %ymm1
rorxq $58, %rbp, %rbp
vpsrlq $14, %ymm3, %ymm4
movq 8(%r14), %r12
vpsllq $50, %ymm3, %ymm3
xorq %rdx, %r12
vpor %ymm4, %ymm3, %ymm3
vpsrlq $28, %ymm2, %ymm4
rorxq $39, %r12, %r12
vpsllq $36, %ymm2, %ymm2
movq 56(%r14), %r13
vpor %ymm4, %ymm2, %ymm2
xorq %r9, %r13
vpxor 64(%rdi), %ymm9, %ymm12
rorxq $56, %r13, %r13
vpandn %ymm2, %ymm3, %ymm4
movq 64(%r14), %r8
vpxor %ymm1, %ymm4, %ymm4
xorq %r11, %r8
vmovdqa %ymm4, -32(%rsp)
rorxq $46, %r8, %r8
vpshufb mb_pq_shift_masks+32(%rip), %ymm12, %ymm4
andnq %r12, %rbp, %rax
vpandn %ymm4, %ymm2, %ymm12
vpxor %ymm3, %ymm12, %ymm12
xorq %rbx, %rax
vmovdqa %ymm12, 64(%rsp)
movq %rax, -16(%r15)
vpsrlq $49, %ymm6, %ymm12
andnq %r13, %r12, %rax
vpsllq $15, %ymm6, %ymm6
xorq %rbp, %rax
vpor %ymm6, %ymm12, %ymm6
movq %rax, -8(%r15)
vpandn %ymm6, %ymm4, %ymm12
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm12, %ymm2
xorq %r12, %rax
vpxor 0(%rsi), %ymm2, %ymm12
movq %rax, 0(%r15)
vpandn %ymm1, %ymm6, %ymm2
andnq %rbx, %r8, %rax
vpandn %ymm3, %ymm1, %ymm1
vpxor %ymm4, %ymm2, %ymm2
xorq %r13, %rax
vpxor 160(%rdi), %ymm11, %ymm4
movq %rax, 8(%r15)
vpxor %ymm1, %ymm6, %ymm3
andnq %rbp, %rbx, %rax
vpxor %ymm8, %ymm14, %ymm1
xorq %r8, %rax
vpxor %ymm7, %ymm10, %ymm6
movq %rax, 16(%r15)
vpxor 384(%rdi), %ymm9, %ymm7
movq -64(%r14), %rbx
vmovdqa %ymm3, 320(%rsp)
xorq %r9, %rbx
vpshufb mb_pq_shift_masks+96(%rip), %ymm4, %ymm3
rorxq $37, %rbx, %rbx
vpsrlq $25, %ymm1, %ymm4
vpsllq $39, %ymm1, %ymm1
movq -56(%r14), %rbp
vpor %ymm1, %ymm4, %ymm1
xorq %r11, %rbp
vpsrlq $47, %ymm7, %ymm4
rorxq $28, %rbp, %rbp
vpsllq $17, %ymm7, %ymm7
movq -8(%r14), %r12
vpor %ymm4, %ymm7, %ymm7
xorq %r10, %r12
vpandn %ymm7, %ymm1, %ymm4
rorxq $54, %r12, %r12
vmovdqa %ymm2, 160(%rsp)
movq 40(%r14), %r13
vpxor %ymm4, %ymm3, %ymm4
xorq %rcx, %r13
vmovdqa %ymm4, -96(%rsp)
rorxq $49, %r13, %r13
vpxor %ymm4, %ymm2, %ymm4
vpsrlq $31, %ymm6, %ymm2
movq 88(%r14), %r8
vpsllq $33, %ymm6, %ymm6
xorq %rdx, %r8
vpor %ymm2, %ymm6, %ymm2
rorxq $8, %r8, %r8
vpxor -32(%rdi), %ymm0, %ymm6
andnq %r12, %rbp, %rax
vpandn %ymm2, %ymm7, %ymm14
xorq %rbx, %rax
vpxor %ymm1, %ymm14, %ymm14
movq %rax, 24(%r15)
vmovdqa %ymm14, 192(%rsp)
andnq %r13, %r12, %rax
vpandn %ymm6, %ymm2, %ymm14
xorq %rbp, %rax
vpxor %ymm7, %ymm14, %ymm14
vpandn %ymm3, %ymm6, %ymm7
movq %rax, 32(%r15)
vpandn %ymm1, %ymm3, %ymm3
andnq %r8, %r13, %rax
vmovdqa %ymm12, -128(%rsp)
xorq %r12, %rax
vpxor %ymm6, %ymm3, %ymm1
movq %rax, 40(%r15)
vpxor %ymm0, %ymm15, %ymm3
andnq %rbx, %r8, %rax
vmovdqa %ymm1, 96(%rsp)
xorq %r13, %rax
vpxor %ymm1, %ymm12, %ymm6
movq %rax, 48(%r15)
vpxor 0(%rdi), %ymm11, %ymm1
andnq %rbp, %rbx, %rax
vpsrlq $36, %ymm3, %ymm12
xorq %r8, %rax
vpsllq $28, %ymm3, %ymm3
vpxor %ymm5, %ymm9, %ymm15
movq %rax, 56(%r15)
vpor %ymm3, %ymm12, %ymm12
xorq -80(%r14), %rcx
vpsrlq $1, %ymm1, %ymm3
rorxq $2, %rcx, %rcx
vpsllq $63, %ymm1, %ymm1
xorq -32(%r14), %rdx
vpxor %ymm2, %ymm7, %ymm2
rorxq $9, %rdx, %rdx
vpxor 32(%rdi), %ymm8, %ymm7
xorq 16(%r14), %r9
vpxor 416(%rdi), %ymm10, %ymm5
rorxq $25, %r9, %r9
vpor %ymm1, %ymm3, %ymm3
xorq 24(%r14), %r11
vpsrlq $18, %ymm15, %ymm1
vpsllq $46, %ymm15, %ymm15
rorxq $23, %r11, %rax
vpshufb mb_pq_shift_masks+0(%rip), %ymm7, %ymm7
xorq 72(%r14), %r10
vpor %ymm1, %ymm15, %ymm1
rorxq $62, %r10, %r10
vpsrlq $13, %ymm5, %ymm15
andnq %r9, %rdx, %rbx
vpsllq $51, %ymm5, %ymm5
xorq %rcx, %rbx
vpor %ymm5, %ymm15, %ymm5
movq %rbx, 64(%r15)
vpandn %ymm7, %ymm3, %ymm15
andnq %rax, %r9, %rbp
vmovdqa %ymm2, 0(%rsp)
xorq %rdx, %rbp
vpxor %ymm12, %ymm15, %ymm15
movq %rbp, 72(%r15)
vmovdqa %ymm15, 256(%rsp)
vpxor %ymm2, %ymm15, %ymm15
andnq %r10, %rax, %r12
vpandn %ymm1, %ymm7, %ymm2
xorq %r9, %r12
vpxor %ymm2, %ymm3, %ymm2
movq %r12, 80(%r15)
vmovdqa %ymm2, 416(%rsp)
andnq %rcx, %r10, %r13
vpxor %ymm2, %ymm6, %ymm2
xorq %rax, %r13
vpandn %ymm5, %ymm1, %ymm6
movq %r13, 88(%r15)
vpxor %ymm7, %ymm6, %ymm6
andnq %rdx, %rcx, %r8
vpandn %ymm12, %ymm5, %ymm7
xorq %r10, %r8
vpxor %ymm1, %ymm7, %ymm7
vpandn %ymm3, %ymm12, %ymm1
movq %r8, 96(%r15)
vmovdqa %ymm14, 352(%rsp)
movq %r14, %rax
vpxor %ymm1, %ymm5, %ymm12
movq %r15, %r14
vpxor %ymm12, %ymm14, %ymm3
movq %rax, %r15
vpxor %ymm13, %ymm8, %ymm14
xorq -96(%r14), %rbx
vpxor 480(%rdi), %ymm11, %ymm13
xorq -56(%r14), %rbx
vpxor -96(%rdi), %ymm9, %ymm5
xorq -16(%r14), %rbx
vpsrlq $20, %ymm13, %ymm1
xorq 24(%r14), %rbx
vpsllq $44, %ymm13, %ymm13
xorq -88(%r14), %rbp
vmovdqa %ymm7, 128(%rsp)
vpor %ymm1, %ymm13, %ymm13
xorq -48(%r14), %rbp
vpsrlq $10, %ymm14, %ymm1
xorq -8(%r14), %rbp
vpsllq $54, %ymm14, %ymm14
xorq 32(%r14), %rbp
vpxor 96(%rdi), %ymm10, %ymm7
xorq -80(%r14), %r12
vpor %ymm1, %ymm14, %ymm1
xorq -40(%r14), %r12
vpsrlq $27, %ymm5, %ymm14
xorq 0(%r14), %r12
vpsllq $37, %ymm5, %ymm5
xorq 40(%r14), %r12
vmovdqa %ymm6, 32(%rsp)
xorq -72(%r14), %r13
vpxor %ymm6, %ymm4, %ymm6
vpxor 288(%rdi), %ymm0, %ymm4
xorq -32(%r14), %r13
vpor %ymm5, %ymm14, %ymm5
xorq 8(%r14), %r13
vpsrlq $22, %ymm7, %ymm14
xorq 48(%r14), %r13
vpsllq $42, %ymm7, %ymm7
xorq -64(%r14), %r8
vpor %ymm7, %ymm14, %ymm7
xorq -24(%r14), %r8
vpsrlq $3, %ymm4, %ymm14
xorq 16(%r14), %r8
vpsllq $61, %ymm4, %ymm4
xorq 56(%r14), %r8
vpor %ymm4, %ymm14, %ymm4
rorxq $63, %rbp, %r11
vpandn %ymm5, %ymm1, %ymm14
xorq %r8, %r11
vpxor %ymm13, %ymm14, %ymm14
vmovdqa %ymm14, 224(%rsp)
rorxq $63, %r12, %r10
vpxor %ymm3, %ymm14, %ymm3
xorq %rbx, %r10
vpandn %ymm7, %ymm5, %ymm14
rorxq $63, %r13, %rcx
vpxor %ymm1, %ymm14, %ymm14
xorq %rbp, %rcx
vpxor -64(%rdi), %ymm10, %ymm10
rorxq $63, %r8, %rdx
vmovdqa %ymm14, 384(%rsp)
xorq %r12, %rdx
vpxor %ymm14, %ymm15, %ymm15
rorxq $63, %rbx, %r9
vpandn %ymm4, %ymm7, %ymm14
xorq %r13, %r9
vpxor 128(%rdi), %ymm0, %ymm0
vpxor %ymm5, %ymm14, %ymm14
movq -96(%r14), %rbx
vpandn %ymm13, %ymm4, %ymm5
xorq %r11, %rbx
vpandn %ymm1, %ymm13, %ymm13
movq -48(%r14), %rbp
vpxor 64(%rsp), %ymm15, %ymm1
xorq %r10, %rbp
vpxor 320(%rdi), %ymm11, %ymm15
rorxq $20, %rbp, %rbp
vpxor 352(%rdi), %ymm8, %ymm11
movq 0(%r14), %r12
vpsllq $34, %ymm10, %ymm8
xorq %rcx, %r12
vpxor %ymm4, %ymm13, %ymm4
rorxq $21, %r12, %r12
vpxor 544(%rdi), %ymm9, %ymm13
movq 48(%r14), %r13
vpsrlq $30, %ymm10, %ymm9
vpor %ymm9, %ymm8, %ymm10
xorq %rdx, %r13
vpsrlq $37, %ymm0, %ymm8
rorxq $43, %r13, %r13
vpsllq $27, %ymm0, %ymm0
movq 96(%r14), %r8
vpor %ymm0, %ymm8, %ymm9
xorq %r9, %r8
vpsllq $11, %ymm15, %ymm8
rorxq $50, %r8, %r8
vpsrlq $53, %ymm15, %ymm0
andnq %r13, %r12, %rax
vpor %ymm0, %ymm8, %ymm15
xorq %rbp, %rax
vpsrlq $51, %ymm11, %ymm8
movq %rax, -88(%r15)
vpsllq $13, %ymm11, %ymm0
vpxor %ymm7, %ymm5, %ymm5
andnq %r8, %r13, %rax
vpor %ymm0, %ymm8, %ymm0
xorq %r12, %rax
vpsrlq $26, %ymm13, %ymm8
movq %rax, -80(%r15)
vpsllq $38, %ymm13, %ymm13
andnq %rbx, %r8, %rax
vpxor %ymm5, %ymm6, %ymm7
xorq %r13, %rax
vpor %ymm8, %ymm13, %ymm11
movq %rax, -72(%r15)
vpandn %ymm0, %ymm15, %ymm8
andnq %rbp, %rbx, %rax
vpxor %ymm9, %ymm8, %ymm8
xorq %r8, %rax
vpandn %ymm15, %ymm9, %ymm13
movq %rax, -64(%r15)
vmovdqa %ymm8, 448(%rsp)
vpxor %ymm7, %ymm8, %ymm8
andnq %r12, %rbp, %rax
vpandn %ymm11, %ymm0, %ymm7
xorq %rbx, %rax
vpxor -32(%rsp), %ymm3, %ymm6
xorq 64(%rsi), %rax
vpxor %ymm7, %ymm15, %ymm7
movq %rax, -96(%r15)
vpandn %ymm10, %ymm11, %ymm15
movq -72(%r14), %rbx
vpxor %ymm0, %ymm15, %ymm15
xorq %rdx, %rbx
vpxor 320(%rsp), %ymm4, %ymm3
rorxq $36, %rbx, %rbx
vpxor %ymm6, %ymm15, %ymm0
movq -24(%r14), %rbp
vpxor %ymm2, %ymm14, %ymm2
vpxor %ymm10, %ymm13, %ymm13
xorq %r9, %rbp
vpandn %ymm9, %ymm10, %ymm6
rorxq $44, %rbp, %rbp
vpaddq %ymm0, %ymm0, %ymm10
movq -16(%r14), %r12
vpsrlq $63, %ymm0, %ymm9
xorq %r11, %r12
vpxor 192(%rsp), %ymm3, %ymm3
rorxq $61, %r12, %r12
vpxor %ymm2, %ymm13, %ymm2
movq 32(%r14), %r13
vpxor %ymm6, %ymm11, %ymm6
xorq %r10, %r13
vpor %ymm9, %ymm10, %ymm11
rorxq $19, %r13, %r13
vpxor 128(%rsp), %ymm3, %ymm3
movq 80(%r14), %r8
vpaddq %ymm2, %ymm2, %ymm9
vpxor %ymm8, %ymm11, %ymm10
xorq %rcx, %r8
vpsrlq $63, %ymm2, %ymm11
rorxq $3, %r8, %r8
vpxor %ymm7, %ymm3, %ymm3
andnq %r12, %rbp, %rax
vpor %ymm11, %ymm9, %ymm11
xorq %rbx, %rax
vpsrlq $63, %ymm3, %ymm9
movq %rax, -56(%r15)
vpxor %ymm0, %ymm11, %ymm11
andnq %r13, %r12, %rax
vpaddq %ymm3, %ymm3, %ymm0
xorq %rbp, %rax
vpxor %ymm1, %ymm6, %ymm1
movq %rax, -48(%r15)
vpor %ymm0, %ymm9, %ymm9
vpaddq %ymm1, %ymm1, %ymm0
andnq %r8, %r13, %rax
vpxor %ymm2, %ymm9, %ymm9
xorq %r12, %rax
vpsrlq $63, %ymm1, %ymm2
movq %rax, -40(%r15)
vpor %ymm0, %ymm2, %ymm0
andnq %rbx, %r8, %rax
vpsrlq $63, %ymm8, %ymm2
xorq %r13, %rax
vpxor %ymm0, %ymm3, %ymm0
movq %rax, -32(%r15)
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
