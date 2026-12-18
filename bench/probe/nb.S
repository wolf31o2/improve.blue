.text
.globl nb_fwd_0
nb_fwd_0:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 2000(%rsp)
leaq 4096(%rdi), %r10
leaq 8192(%rdi), %rdx
leaq 12288(%rdi), %rsi
1:
vmovdqa 96(%r10), %ymm1
vpbroadcastd -152(%rsi), %ymm3
vmovdqa -32(%r10), %ymm0
vpbroadcastd -160(%rsi), %ymm2
vpbroadcastd -156(%rsi), %ymm6
vpbroadcastd -148(%rsi), %ymm7
vmovdqa -64(%r10), %ymm9
vpxor %ymm15, %ymm0, %ymm0
vpxor %ymm15, %ymm1, %ymm1
vpmaddwd %ymm3, %ymm1, %ymm5
vpmaddwd %ymm2, %ymm0, %ymm4
vmovdqa -96(%r10), %ymm8
vpxor %ymm15, %ymm4, %ymm4
vmovdqa 32(%r10), %ymm10
vpmaddwd %ymm6, %ymm0, %ymm0
vpxor %ymm15, %ymm5, %ymm5
vpmaddwd %ymm14, %ymm4, %ymm4
vpxor %ymm15, %ymm9, %ymm9
vmovdqa 64(%r10), %ymm11
vpmaddwd %ymm14, %ymm5, %ymm5
vpmaddwd %ymm7, %ymm1, %ymm1
vpmaddwd %ymm2, %ymm9, %ymm2
vpaddd %ymm4, %ymm0, %ymm0
vpaddd %ymm5, %ymm1, %ymm1
vpsubd %ymm0, %ymm8, %ymm4
vpaddd %ymm0, %ymm8, %ymm0
vpxor %ymm15, %ymm2, %ymm2
vpxor %ymm15, %ymm0, %ymm0
vpmaddwd -128(%rsi), %ymm0, %ymm8
vpsubd %ymm1, %ymm10, %ymm5
vpxor %ymm15, %ymm11, %ymm11
vpaddd %ymm1, %ymm10, %ymm1
vpmaddwd %ymm6, %ymm9, %ymm6
vpxor %ymm15, %ymm4, %ymm4
vpmaddwd -64(%rsi), %ymm4, %ymm10
vpmaddwd %ymm14, %ymm2, %ymm2
vpmaddwd %ymm3, %ymm11, %ymm3
vpxor %ymm15, %ymm1, %ymm1
vpmaddwd 0(%rsi), %ymm1, %ymm12
vmovdqa -128(%r10), %ymm9
vpxor %ymm15, %ymm5, %ymm5
vpaddd %ymm2, %ymm6, %ymm2
vpmaddwd 64(%rsi), %ymm5, %ymm6
vpxor %ymm15, %ymm3, %ymm3
vpmaddwd -96(%rsi), %ymm0, %ymm0
vpmaddwd %ymm7, %ymm11, %ymm7
vmovdqa 0(%r10), %ymm11
vpmaddwd %ymm14, %ymm3, %ymm3
vpmaddwd 32(%rsi), %ymm1, %ymm1
vpxor %ymm15, %ymm8, %ymm8
vpmaddwd -32(%rsi), %ymm4, %ymm4
vpmaddwd 96(%rsi), %ymm5, %ymm5
vpxor %ymm15, %ymm10, %ymm10
vpxor %ymm15, %ymm6, %ymm6
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm10, %ymm10
vpaddd %ymm3, %ymm7, %ymm3
vpmaddwd %ymm14, %ymm6, %ymm6
vpmaddwd %ymm14, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm8, %ymm8
vpsubd %ymm2, %ymm9, %ymm7
vpaddd %ymm2, %ymm9, %ymm2
vpsubd %ymm3, %ymm11, %ymm9
vpaddd %ymm3, %ymm11, %ymm3
vpaddd %ymm12, %ymm1, %ymm1
vpaddd %ymm8, %ymm0, %ymm0
vpaddd %ymm6, %ymm5, %ymm5
vpaddd %ymm10, %ymm4, %ymm4
vpsubd %ymm0, %ymm2, %ymm6
vpaddd %ymm0, %ymm2, %ymm0
vpsubd %ymm4, %ymm7, %ymm2
vpaddd %ymm4, %ymm7, %ymm4
vpsubd %ymm1, %ymm3, %ymm7
vpunpckhdq %ymm6, %ymm0, %ymm8
vpaddd %ymm1, %ymm3, %ymm1
vpunpckhdq %ymm7, %ymm1, %ymm10
vpsubd %ymm5, %ymm9, %ymm3
vpaddd %ymm5, %ymm9, %ymm5
vpunpckhdq %ymm2, %ymm4, %ymm9
vpunpckhqdq %ymm9, %ymm8, %ymm12
vpunpckhdq %ymm3, %ymm5, %ymm11
vpunpckldq %ymm6, %ymm0, %ymm0
vpunpckhqdq %ymm11, %ymm10, %ymm6
vpunpckldq %ymm2, %ymm4, %ymm2
vperm2i128 $0x31, %ymm6, %ymm12, %ymm4
vpunpckldq %ymm7, %ymm1, %ymm1
vmovdqa 128(%rsi), %ymm7
vpxor %ymm15, %ymm4, %ymm4
vpunpckldq %ymm3, %ymm5, %ymm3
vpmaddwd %ymm7, %ymm4, %ymm5
vpunpcklqdq %ymm9, %ymm8, %ymm8
vmovdqa 160(%rsi), %ymm9
vpxor %ymm15, %ymm5, %ymm5
vpunpcklqdq %ymm11, %ymm10, %ymm10
vpunpckhqdq %ymm2, %ymm0, %ymm11
vpmaddwd %ymm9, %ymm4, %ymm4
vpmaddwd %ymm14, %ymm5, %ymm5
vperm2i128 $0x20, %ymm6, %ymm12, %ymm6
vpunpckhqdq %ymm3, %ymm1, %ymm12
vpaddd %ymm5, %ymm4, %ymm4
vperm2i128 $0x31, %ymm12, %ymm11, %ymm5
vpunpcklqdq %ymm3, %ymm1, %ymm1
vpxor %ymm15, %ymm5, %ymm5
vpsubd %ymm4, %ymm6, %ymm3
vpaddd %ymm4, %ymm6, %ymm4
vpmaddwd %ymm7, %ymm5, %ymm6
vpunpcklqdq %ymm2, %ymm0, %ymm0
vperm2i128 $0x31, %ymm10, %ymm8, %ymm2
vpmaddwd %ymm9, %ymm5, %ymm5
vpxor %ymm15, %ymm6, %ymm6
vpmaddwd %ymm14, %ymm6, %ymm6
vpxor %ymm15, %ymm2, %ymm2
vperm2i128 $0x20, %ymm12, %ymm11, %ymm11
vpmaddwd %ymm7, %ymm2, %ymm12
vpaddd %ymm6, %ymm5, %ymm5
vmovdqa 256(%rsi), %ymm6
vperm2i128 $0x20, %ymm1, %ymm0, %ymm13
vpxor %ymm15, %ymm4, %ymm4
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm9, %ymm2, %ymm2
vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
vperm2i128 $0x20, %ymm10, %ymm8, %ymm8
vmovdqa 192(%rsi), %ymm10
vpmaddwd %ymm14, %ymm12, %ymm12
vpxor %ymm15, %ymm0, %ymm0
vpxor %ymm15, %ymm3, %ymm3
vpmaddwd %ymm7, %ymm0, %ymm7
vpmaddwd %ymm9, %ymm0, %ymm0
vmovdqa 288(%rsi), %ymm9
vpmaddwd %ymm6, %ymm3, %ymm1
vpaddd %ymm12, %ymm2, %ymm2
vpxor %ymm15, %ymm7, %ymm7
vpmaddwd %ymm10, %ymm4, %ymm12
vpxor %ymm15, %ymm1, %ymm1
vpmaddwd %ymm14, %ymm1, %ymm1
vpmaddwd %ymm14, %ymm7, %ymm7
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
vpmaddwd %ymm9, %ymm3, %ymm3
vpaddd %ymm7, %ymm0, %ymm0
vmovdqa 224(%rsi), %ymm7
vpmaddwd %ymm7, %ymm4, %ymm4
vpaddd %ymm1, %ymm3, %ymm1
vpsubd %ymm5, %ymm11, %ymm3
vpaddd %ymm5, %ymm11, %ymm5
vpsubd %ymm2, %ymm8, %ymm11
vpaddd %ymm2, %ymm8, %ymm2
vpxor %ymm15, %ymm2, %ymm2
vpaddd %ymm12, %ymm4, %ymm4
vpxor %ymm15, %ymm11, %ymm11
vpsubd %ymm4, %ymm5, %ymm8
vpmaddwd %ymm6, %ymm11, %ymm6
vpmaddwd %ymm10, %ymm2, %ymm10
vpaddd %ymm4, %ymm5, %ymm4
vpxor %ymm15, %ymm10, %ymm10
vpsubd %ymm1, %ymm3, %ymm5
vpxor %ymm15, %ymm6, %ymm6
vpmaddwd %ymm7, %ymm2, %ymm2
vpmaddwd %ymm9, %ymm11, %ymm9
vpaddd %ymm1, %ymm3, %ymm1
vpxor %ymm15, %ymm4, %ymm4
vpmaddwd 320(%rsi), %ymm4, %ymm3
vpmaddwd %ymm14, %ymm10, %ymm10
vpmaddwd %ymm14, %ymm6, %ymm6
vpxor %ymm15, %ymm1, %ymm1
vpxor %ymm15, %ymm5, %ymm5
vpxor %ymm15, %ymm8, %ymm8
vpmaddwd 384(%rsi), %ymm8, %ymm12
vpaddd %ymm10, %ymm2, %ymm2
vpmaddwd 448(%rsi), %ymm1, %ymm10
vpaddd %ymm6, %ymm9, %ymm6
vpmaddwd 512(%rsi), %ymm5, %ymm9
vpmaddwd 352(%rsi), %ymm4, %ymm4
vpxor %ymm15, %ymm12, %ymm12
vpxor %ymm15, %ymm3, %ymm3
vpsubd %ymm0, %ymm13, %ymm11
vpaddd %ymm0, %ymm13, %ymm0
vpmaddwd 416(%rsi), %ymm8, %ymm7
vpmaddwd 480(%rsi), %ymm1, %ymm1
vpxor %ymm15, %ymm10, %ymm10
vpmaddwd 544(%rsi), %ymm5, %ymm5
vpxor %ymm15, %ymm9, %ymm9
vpmaddwd %ymm14, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm3, %ymm3
vpmaddwd %ymm14, %ymm9, %ymm9
vpmaddwd %ymm14, %ymm10, %ymm10
vpsubd %ymm2, %ymm0, %ymm8
vpaddd %ymm2, %ymm0, %ymm0
vpsubd %ymm6, %ymm11, %ymm2
vpaddd %ymm3, %ymm4, %ymm3
vpaddd %ymm6, %ymm11, %ymm6
vpaddd %ymm10, %ymm1, %ymm1
vpaddd %ymm12, %ymm7, %ymm7
vpsubd %ymm3, %ymm0, %ymm4
vpaddd %ymm3, %ymm0, %ymm0
vpsubd %ymm7, %ymm8, %ymm3
vpaddd %ymm7, %ymm8, %ymm7
vpaddd %ymm9, %ymm5, %ymm5
vpsubd %ymm1, %ymm6, %ymm8
vpaddd %ymm1, %ymm6, %ymm1
vpsubd %ymm5, %ymm2, %ymm6
vpaddd %ymm5, %ymm2, %ymm2
vpunpckldq %ymm4, %ymm0, %ymm5
vpunpckhdq %ymm4, %ymm0, %ymm0
vpunpckldq %ymm3, %ymm7, %ymm4
vpunpckhdq %ymm3, %ymm7, %ymm3
vpunpckldq %ymm8, %ymm1, %ymm7
vpunpckhdq %ymm8, %ymm1, %ymm1
vpunpckldq %ymm6, %ymm2, %ymm8
vpunpckhdq %ymm6, %ymm2, %ymm2
vpunpcklqdq %ymm4, %ymm5, %ymm6
vpunpckhqdq %ymm4, %ymm5, %ymm4
vpunpcklqdq %ymm3, %ymm0, %ymm5
vpunpckhqdq %ymm3, %ymm0, %ymm0
vpunpcklqdq %ymm8, %ymm7, %ymm3
vpunpckhqdq %ymm8, %ymm7, %ymm7
vpunpcklqdq %ymm2, %ymm1, %ymm8
vpunpckhqdq %ymm2, %ymm1, %ymm1
vperm2i128 $0x20, %ymm3, %ymm6, %ymm2
vperm2i128 $0x31, %ymm3, %ymm6, %ymm3
vperm2i128 $0x20, %ymm7, %ymm4, %ymm6
vperm2i128 $0x31, %ymm7, %ymm4, %ymm4
vperm2i128 $0x20, %ymm8, %ymm5, %ymm7
vpaddd -128(%rdx), %ymm2, %ymm2
vpaddd -96(%rdx), %ymm6, %ymm6
vpaddd 32(%rdx), %ymm4, %ymm4
vperm2i128 $0x31, %ymm8, %ymm5, %ymm5
vperm2i128 $0x20, %ymm1, %ymm0, %ymm8
vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
vpaddd 64(%rdx), %ymm5, %ymm5
vpaddd -64(%rdx), %ymm7, %ymm7
vpaddd 0(%rdx), %ymm3, %ymm3
vpaddd -32(%rdx), %ymm8, %ymm8
vpaddd 96(%rdx), %ymm0, %ymm0
vmovdqa %ymm6, -96(%r10)
vmovdqa %ymm2, -128(%r10)
vmovdqa %ymm3, 0(%r10)
vmovdqa %ymm7, -64(%r10)
vmovdqa %ymm8, -32(%r10)
vmovdqa %ymm4, 32(%r10)
vmovdqa %ymm5, 64(%r10)
vmovdqa %ymm0, 96(%r10)
decq 2000(%rsp)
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
.globl nb_fwd_1
nb_fwd_1:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 2000(%rsp)
leaq 4096(%rdi), %r10
leaq 8192(%rdi), %rdx
leaq 12288(%rdi), %rsi
1:
vmovdqa 96(%r10), %ymm1
vpbroadcastd -152(%rsi), %ymm3
movq 936(%rsp), %r12
vmovdqa -32(%r10), %ymm0
xorq %rax, %r12
vpbroadcastd -160(%rsi), %ymm2
vpbroadcastd -156(%rsi), %ymm6
rorxq $63, %r12, %r12
vpbroadcastd -148(%rsi), %ymm7
movq 984(%rsp), %r11
vmovdqa -64(%r10), %ymm9
xorq %r13, %r11
vpxor %ymm15, %ymm0, %ymm0
vpxor %ymm15, %ymm1, %ymm1
rorxq $58, %r11, %r11
vpmaddwd %ymm3, %ymm1, %ymm5
movq 1032(%rsp), %rcx
vpmaddwd %ymm2, %ymm0, %ymm4
vmovdqa -96(%r10), %ymm8
xorq %r14, %rcx
vpxor %ymm15, %ymm4, %ymm4
rorxq $39, %rcx, %rcx
vmovdqa 32(%r10), %ymm10
movq 1080(%rsp), %rdi
vpmaddwd %ymm6, %ymm0, %ymm0
vpxor %ymm15, %ymm5, %ymm5
xorq %r8, %rdi
vpmaddwd %ymm14, %ymm4, %ymm4
rorxq $56, %rdi, %rdi
vpxor %ymm15, %ymm9, %ymm9
movq 1088(%rsp), %rbp
vmovdqa 64(%r10), %ymm11
vpmaddwd %ymm14, %ymm5, %ymm5
xorq %rbx, %rbp
vpmaddwd %ymm7, %ymm1, %ymm1
rorxq $46, %rbp, %rbp
vpmaddwd %ymm2, %ymm9, %ymm2
vpaddd %ymm4, %ymm0, %ymm0
andnq %rcx, %r11, %r9
vpaddd %ymm5, %ymm1, %ymm1
xorq %r12, %r9
vpsubd %ymm0, %ymm8, %ymm4
movq %r9, 1208(%rsp)
vpaddd %ymm0, %ymm8, %ymm0
vpxor %ymm15, %ymm2, %ymm2
andnq %rdi, %rcx, %r9
vpxor %ymm15, %ymm0, %ymm0
xorq %r11, %r9
vpmaddwd -128(%rsi), %ymm0, %ymm8
vpsubd %ymm1, %ymm10, %ymm5
movq %r9, 1216(%rsp)
vpxor %ymm15, %ymm11, %ymm11
andnq %rbp, %rdi, %r9
vpaddd %ymm1, %ymm10, %ymm1
xorq %rcx, %r9
vpmaddwd %ymm6, %ymm9, %ymm6
vpxor %ymm15, %ymm4, %ymm4
movq %r9, 1224(%rsp)
vpmaddwd -64(%rsi), %ymm4, %ymm10
andnq %r12, %rbp, %r9
vpmaddwd %ymm14, %ymm2, %ymm2
xorq %rdi, %r9
vpmaddwd %ymm3, %ymm11, %ymm3
vpxor %ymm15, %ymm1, %ymm1
movq %r9, 1232(%rsp)
vpmaddwd 0(%rsi), %ymm1, %ymm12
andnq %r11, %r12, %r9
vmovdqa -128(%r10), %ymm9
vpxor %ymm15, %ymm5, %ymm5
xorq %rbp, %r9
vpaddd %ymm2, %ymm6, %ymm2
movq %r9, 1240(%rsp)
vpmaddwd 64(%rsi), %ymm5, %ymm6
movq 960(%rsp), %r12
vpxor %ymm15, %ymm3, %ymm3
vpmaddwd -96(%rsi), %ymm0, %ymm0
xorq %r8, %r12
vpmaddwd %ymm7, %ymm11, %ymm7
rorxq $37, %r12, %r12
vmovdqa 0(%r10), %ymm11
vpmaddwd %ymm14, %ymm3, %ymm3
movq 968(%rsp), %r11
vpmaddwd 32(%rsi), %ymm1, %ymm1
xorq %rbx, %r11
vpxor %ymm15, %ymm8, %ymm8
rorxq $28, %r11, %r11
vpmaddwd -32(%rsi), %ymm4, %ymm4
vpmaddwd 96(%rsi), %ymm5, %ymm5
movq 1016(%rsp), %rcx
vpxor %ymm15, %ymm10, %ymm10
xorq %rax, %rcx
vpxor %ymm15, %ymm6, %ymm6
rorxq $54, %rcx, %rcx
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm10, %ymm10
movq 1064(%rsp), %rdi
vpaddd %ymm3, %ymm7, %ymm3
xorq %r13, %rdi
vpmaddwd %ymm14, %ymm6, %ymm6
vpmaddwd %ymm14, %ymm12, %ymm12
rorxq $49, %rdi, %rdi
vpmaddwd %ymm14, %ymm8, %ymm8
movq 1112(%rsp), %rbp
vpsubd %ymm2, %ymm9, %ymm7
xorq %r14, %rbp
vpaddd %ymm2, %ymm9, %ymm2
vpsubd %ymm3, %ymm11, %ymm9
rorxq $8, %rbp, %rbp
vpaddd %ymm3, %ymm11, %ymm3
andnq %rcx, %r11, %r9
vpaddd %ymm12, %ymm1, %ymm1
xorq %r12, %r9
vpaddd %ymm8, %ymm0, %ymm0
vpaddd %ymm6, %ymm5, %ymm5
movq %r9, 1248(%rsp)
vpaddd %ymm10, %ymm4, %ymm4
andnq %rdi, %rcx, %r9
vpsubd %ymm0, %ymm2, %ymm6
vpaddd %ymm0, %ymm2, %ymm0
xorq %r11, %r9
vpsubd %ymm4, %ymm7, %ymm2
movq %r9, 1256(%rsp)
vpaddd %ymm4, %ymm7, %ymm4
andnq %rbp, %rdi, %r9
vpsubd %ymm1, %ymm3, %ymm7
vpunpckhdq %ymm6, %ymm0, %ymm8
xorq %rcx, %r9
vpaddd %ymm1, %ymm3, %ymm1
movq %r9, 1264(%rsp)
vpunpckhdq %ymm7, %ymm1, %ymm10
vpsubd %ymm5, %ymm9, %ymm3
andnq %r12, %rbp, %r9
vpaddd %ymm5, %ymm9, %ymm5
xorq %rdi, %r9
vpunpckhdq %ymm2, %ymm4, %ymm9
movq %r9, 1272(%rsp)
vpunpckhqdq %ymm9, %ymm8, %ymm12
vpunpckhdq %ymm3, %ymm5, %ymm11
andnq %r11, %r12, %r9
vpunpckldq %ymm6, %ymm0, %ymm0
xorq %rbp, %r9
vpunpckhqdq %ymm11, %ymm10, %ymm6
movq %r9, 1280(%rsp)
vpunpckldq %ymm2, %ymm4, %ymm2
vperm2i128 $0x31, %ymm6, %ymm12, %ymm4
xorq 944(%rsp), %r13
vpunpckldq %ymm7, %ymm1, %ymm1
rorxq $2, %r13, %r13
vmovdqa 128(%rsi), %ymm7
vpxor %ymm15, %ymm4, %ymm4
xorq 992(%rsp), %r14
vpunpckldq %ymm3, %ymm5, %ymm3
rorxq $9, %r14, %r14
vpmaddwd %ymm7, %ymm4, %ymm5
xorq 1040(%rsp), %r8
vpunpcklqdq %ymm9, %ymm8, %ymm8
vmovdqa 160(%rsi), %ymm9
rorxq $25, %r8, %r8
vpxor %ymm15, %ymm5, %ymm5
xorq 1048(%rsp), %rbx
vpunpcklqdq %ymm11, %ymm10, %ymm10
vpunpckhqdq %ymm2, %ymm0, %ymm11
rorxq $23, %rbx, %r9
vpmaddwd %ymm9, %ymm4, %ymm4
xorq 1096(%rsp), %rax
vpmaddwd %ymm14, %ymm5, %ymm5
rorxq $62, %rax, %rax
vperm2i128 $0x20, %ymm6, %ymm12, %ymm6
vpunpckhqdq %ymm3, %ymm1, %ymm12
andnq %r8, %r14, %r12
vpaddd %ymm5, %ymm4, %ymm4
xorq %r13, %r12
vperm2i128 $0x31, %ymm12, %ymm11, %ymm5
movq %r12, 1288(%rsp)
vpunpcklqdq %ymm3, %ymm1, %ymm1
vpxor %ymm15, %ymm5, %ymm5
andnq %r9, %r8, %r11
vpsubd %ymm4, %ymm6, %ymm3
xorq %r14, %r11
vpaddd %ymm4, %ymm6, %ymm4
vpmaddwd %ymm7, %ymm5, %ymm6
movq %r11, 1296(%rsp)
vpunpcklqdq %ymm2, %ymm0, %ymm0
andnq %rax, %r9, %rcx
vperm2i128 $0x31, %ymm10, %ymm8, %ymm2
xorq %r8, %rcx
vpmaddwd %ymm9, %ymm5, %ymm5
vpxor %ymm15, %ymm6, %ymm6
movq %rcx, 1304(%rsp)
vpmaddwd %ymm14, %ymm6, %ymm6
andnq %r13, %rax, %rdi
vpxor %ymm15, %ymm2, %ymm2
vperm2i128 $0x20, %ymm12, %ymm11, %ymm11
xorq %r9, %rdi
vpmaddwd %ymm7, %ymm2, %ymm12
movq %rdi, 1312(%rsp)
vpaddd %ymm6, %ymm5, %ymm5
andnq %r14, %r13, %rbp
vmovdqa 256(%rsi), %ymm6
vperm2i128 $0x20, %ymm1, %ymm0, %ymm13
xorq %rax, %rbp
vpxor %ymm15, %ymm4, %ymm4
movq %rbp, 1320(%rsp)
vpxor %ymm15, %ymm12, %ymm12
xorq 928(%rsp), %r12
vpmaddwd %ymm9, %ymm2, %ymm2
vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
xorq 968(%rsp), %r12
vperm2i128 $0x20, %ymm10, %ymm8, %ymm8
xorq 1008(%rsp), %r12
vmovdqa 192(%rsi), %ymm10
vpmaddwd %ymm14, %ymm12, %ymm12
xorq 1048(%rsp), %r12
vpxor %ymm15, %ymm0, %ymm0
xorq 936(%rsp), %r11
vpxor %ymm15, %ymm3, %ymm3
xorq 976(%rsp), %r11
vpmaddwd %ymm7, %ymm0, %ymm7
vpmaddwd %ymm9, %ymm0, %ymm0
xorq 1016(%rsp), %r11
vmovdqa 288(%rsi), %ymm9
xorq 1056(%rsp), %r11
vpmaddwd %ymm6, %ymm3, %ymm1
xorq 944(%rsp), %rcx
vpaddd %ymm12, %ymm2, %ymm2
vpxor %ymm15, %ymm7, %ymm7
xorq 984(%rsp), %rcx
vpmaddwd %ymm10, %ymm4, %ymm12
xorq 1024(%rsp), %rcx
vpxor %ymm15, %ymm1, %ymm1
vpmaddwd %ymm14, %ymm1, %ymm1
xorq 1064(%rsp), %rcx
vpmaddwd %ymm14, %ymm7, %ymm7
xorq 952(%rsp), %rdi
vpxor %ymm15, %ymm12, %ymm12
xorq 992(%rsp), %rdi
vpmaddwd %ymm14, %ymm12, %ymm12
vpmaddwd %ymm9, %ymm3, %ymm3
xorq 1032(%rsp), %rdi
vpaddd %ymm7, %ymm0, %ymm0
xorq 1072(%rsp), %rdi
vmovdqa 224(%rsi), %ymm7
vpmaddwd %ymm7, %ymm4, %ymm4
xorq 960(%rsp), %rbp
vpaddd %ymm1, %ymm3, %ymm1
xorq 1000(%rsp), %rbp
vpsubd %ymm5, %ymm11, %ymm3
xorq 1040(%rsp), %rbp
vpaddd %ymm5, %ymm11, %ymm5
vpsubd %ymm2, %ymm8, %ymm11
xorq 1080(%rsp), %rbp
vpaddd %ymm2, %ymm8, %ymm2
rorxq $63, %r11, %rbx
vpxor %ymm15, %ymm2, %ymm2
xorq %rbp, %rbx
vpaddd %ymm12, %ymm4, %ymm4
vpxor %ymm15, %ymm11, %ymm11
rorxq $63, %rcx, %rax
vpsubd %ymm4, %ymm5, %ymm8
xorq %r12, %rax
vpmaddwd %ymm6, %ymm11, %ymm6
vpmaddwd %ymm10, %ymm2, %ymm10
rorxq $63, %rdi, %r13
vpaddd %ymm4, %ymm5, %ymm4
xorq %r11, %r13
vpxor %ymm15, %ymm10, %ymm10
rorxq $63, %rbp, %r14
vpsubd %ymm1, %ymm3, %ymm5
vpxor %ymm15, %ymm6, %ymm6
xorq %rcx, %r14
vpmaddwd %ymm7, %ymm2, %ymm2
rorxq $63, %r12, %r8
vpmaddwd %ymm9, %ymm11, %ymm9
vpaddd %ymm1, %ymm3, %ymm1
xorq %rdi, %r8
vpxor %ymm15, %ymm4, %ymm4
movq 928(%rsp), %r12
vpmaddwd 320(%rsi), %ymm4, %ymm3
xorq %rbx, %r12
vpmaddwd %ymm14, %ymm10, %ymm10
vpmaddwd %ymm14, %ymm6, %ymm6
movq 976(%rsp), %r11
vpxor %ymm15, %ymm1, %ymm1
xorq %rax, %r11
vpxor %ymm15, %ymm5, %ymm5
rorxq $20, %r11, %r11
vpxor %ymm15, %ymm8, %ymm8
vpmaddwd 384(%rsi), %ymm8, %ymm12
movq 1024(%rsp), %rcx
vpaddd %ymm10, %ymm2, %ymm2
xorq %r13, %rcx
vpmaddwd 448(%rsi), %ymm1, %ymm10
vpaddd %ymm6, %ymm9, %ymm6
rorxq $21, %rcx, %rcx
vpmaddwd 512(%rsi), %ymm5, %ymm9
movq 1072(%rsp), %rdi
vpmaddwd 352(%rsi), %ymm4, %ymm4
xorq %r14, %rdi
vpxor %ymm15, %ymm12, %ymm12
vpxor %ymm15, %ymm3, %ymm3
rorxq $43, %rdi, %rdi
vpsubd %ymm0, %ymm13, %ymm11
movq 1120(%rsp), %rbp
vpaddd %ymm0, %ymm13, %ymm0
vpmaddwd 416(%rsi), %ymm8, %ymm7
xorq %r8, %rbp
vpmaddwd 480(%rsi), %ymm1, %ymm1
rorxq $50, %rbp, %rbp
vpxor %ymm15, %ymm10, %ymm10
andnq %rdi, %rcx, %r9
vpmaddwd 544(%rsi), %ymm5, %ymm5
vpxor %ymm15, %ymm9, %ymm9
xorq %r11, %r9
vpmaddwd %ymm14, %ymm12, %ymm12
movq %r9, 1136(%rsp)
vpmaddwd %ymm14, %ymm3, %ymm3
andnq %rbp, %rdi, %r9
vpmaddwd %ymm14, %ymm9, %ymm9
vpmaddwd %ymm14, %ymm10, %ymm10
xorq %rcx, %r9
vpsubd %ymm2, %ymm0, %ymm8
movq %r9, 1144(%rsp)
vpaddd %ymm2, %ymm0, %ymm0
vpsubd %ymm6, %ymm11, %ymm2
andnq %r12, %rbp, %r9
vpaddd %ymm3, %ymm4, %ymm3
xorq %rdi, %r9
vpaddd %ymm6, %ymm11, %ymm6
movq %r9, 1152(%rsp)
vpaddd %ymm10, %ymm1, %ymm1
vpaddd %ymm12, %ymm7, %ymm7
andnq %r11, %r12, %r9
vpsubd %ymm3, %ymm0, %ymm4
xorq %rbp, %r9
vpaddd %ymm3, %ymm0, %ymm0
movq %r9, 1160(%rsp)
vpsubd %ymm7, %ymm8, %ymm3
vpaddd %ymm7, %ymm8, %ymm7
andnq %rcx, %r11, %r9
vpaddd %ymm9, %ymm5, %ymm5
xorq %r12, %r9
vpsubd %ymm1, %ymm6, %ymm8
vpaddd %ymm1, %ymm6, %ymm1
xorq mb_iota+64(%rip), %r9
vpsubd %ymm5, %ymm2, %ymm6
movq %r9, 1128(%rsp)
vpaddd %ymm5, %ymm2, %ymm2
movq 952(%rsp), %r12
vpunpckldq %ymm4, %ymm0, %ymm5
vpunpckhdq %ymm4, %ymm0, %ymm0
xorq %r14, %r12
vpunpckldq %ymm3, %ymm7, %ymm4
rorxq $36, %r12, %r12
vpunpckhdq %ymm3, %ymm7, %ymm3
vpunpckldq %ymm8, %ymm1, %ymm7
movq 1000(%rsp), %r11
vpunpckhdq %ymm8, %ymm1, %ymm1
xorq %r8, %r11
vpunpckldq %ymm6, %ymm2, %ymm8
rorxq $44, %r11, %r11
vpunpckhdq %ymm6, %ymm2, %ymm2
vpunpcklqdq %ymm4, %ymm5, %ymm6
movq 1008(%rsp), %rcx
vpunpckhqdq %ymm4, %ymm5, %ymm4
xorq %rbx, %rcx
vpunpcklqdq %ymm3, %ymm0, %ymm5
rorxq $61, %rcx, %rcx
vpunpckhqdq %ymm3, %ymm0, %ymm0
vpunpcklqdq %ymm8, %ymm7, %ymm3
movq 1056(%rsp), %rdi
vpunpckhqdq %ymm8, %ymm7, %ymm7
xorq %rax, %rdi
vpunpcklqdq %ymm2, %ymm1, %ymm8
vpunpckhqdq %ymm2, %ymm1, %ymm1
rorxq $19, %rdi, %rdi
vperm2i128 $0x20, %ymm3, %ymm6, %ymm2
movq 1104(%rsp), %rbp
vperm2i128 $0x31, %ymm3, %ymm6, %ymm3
xorq %r13, %rbp
vperm2i128 $0x20, %ymm7, %ymm4, %ymm6
vperm2i128 $0x31, %ymm7, %ymm4, %ymm4
rorxq $3, %rbp, %rbp
vperm2i128 $0x20, %ymm8, %ymm5, %ymm7
andnq %rcx, %r11, %r9
vpaddd -128(%rdx), %ymm2, %ymm2
vpaddd -96(%rdx), %ymm6, %ymm6
xorq %r12, %r9
vpaddd 32(%rdx), %ymm4, %ymm4
movq %r9, 1168(%rsp)
vperm2i128 $0x31, %ymm8, %ymm5, %ymm5
andnq %rdi, %rcx, %r9
vperm2i128 $0x20, %ymm1, %ymm0, %ymm8
vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
xorq %r11, %r9
vpaddd 64(%rdx), %ymm5, %ymm5
movq %r9, 1176(%rsp)
vpaddd -64(%rdx), %ymm7, %ymm7
andnq %rbp, %rdi, %r9
vpaddd 0(%rdx), %ymm3, %ymm3
vpaddd -32(%rdx), %ymm8, %ymm8
xorq %rcx, %r9
vpaddd 96(%rdx), %ymm0, %ymm0
movq %r9, 1184(%rsp)
vmovdqa %ymm6, -96(%r10)
vmovdqa %ymm2, -128(%r10)
andnq %r12, %rbp, %r9
vmovdqa %ymm3, 0(%r10)
xorq %rdi, %r9
vmovdqa %ymm7, -64(%r10)
movq %r9, 1192(%rsp)
vmovdqa %ymm8, -32(%r10)
vmovdqa %ymm4, 32(%r10)
andnq %r11, %r12, %r9
vmovdqa %ymm5, 64(%r10)
xorq %rbp, %r9
vmovdqa %ymm0, 96(%r10)
movq %r9, 1200(%rsp)
decq 2000(%rsp)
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
.globl nb_fwd_2
nb_fwd_2:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 2000(%rsp)
leaq 4096(%rdi), %r10
leaq 8192(%rdi), %rdx
leaq 12288(%rdi), %rsi
1:
vmovdqa 96(%r10), %ymm1
movq 936(%rsp), %r12
vpbroadcastd -152(%rsi), %ymm3
xorq %rax, %r12
vmovdqa -32(%r10), %ymm0
rorxq $63, %r12, %r12
movq 984(%rsp), %r11
vpbroadcastd -160(%rsi), %ymm2
xorq %r13, %r11
vpbroadcastd -156(%rsi), %ymm6
rorxq $58, %r11, %r11
movq 1032(%rsp), %rcx
vpbroadcastd -148(%rsi), %ymm7
xorq %r14, %rcx
vmovdqa -64(%r10), %ymm9
rorxq $39, %rcx, %rcx
movq 1080(%rsp), %rdi
vpxor %ymm15, %ymm0, %ymm0
xorq %r8, %rdi
vpxor %ymm15, %ymm1, %ymm1
rorxq $56, %rdi, %rdi
movq 1088(%rsp), %rbp
vpmaddwd %ymm3, %ymm1, %ymm5
xorq %rbx, %rbp
vpmaddwd %ymm2, %ymm0, %ymm4
rorxq $46, %rbp, %rbp
vmovdqa -96(%r10), %ymm8
andnq %rcx, %r11, %r9
xorq %r12, %r9
vpxor %ymm15, %ymm4, %ymm4
movq %r9, 1208(%rsp)
vmovdqa 32(%r10), %ymm10
andnq %rdi, %rcx, %r9
xorq %r11, %r9
vpmaddwd %ymm6, %ymm0, %ymm0
movq %r9, 1216(%rsp)
vpxor %ymm15, %ymm5, %ymm5
andnq %rbp, %rdi, %r9
xorq %rcx, %r9
vpmaddwd %ymm14, %ymm4, %ymm4
movq %r9, 1224(%rsp)
vpxor %ymm15, %ymm9, %ymm9
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vmovdqa 64(%r10), %ymm11
movq %r9, 1232(%rsp)
vpmaddwd %ymm14, %ymm5, %ymm5
andnq %r11, %r12, %r9
vpmaddwd %ymm7, %ymm1, %ymm1
xorq %rbp, %r9
movq %r9, 1240(%rsp)
vpmaddwd %ymm2, %ymm9, %ymm2
movq 960(%rsp), %r12
vpaddd %ymm4, %ymm0, %ymm0
xorq %r8, %r12
rorxq $37, %r12, %r12
vpaddd %ymm5, %ymm1, %ymm1
movq 968(%rsp), %r11
vpsubd %ymm0, %ymm8, %ymm4
xorq %rbx, %r11
rorxq $28, %r11, %r11
vpaddd %ymm0, %ymm8, %ymm0
movq 1016(%rsp), %rcx
vpxor %ymm15, %ymm2, %ymm2
xorq %rax, %rcx
rorxq $54, %rcx, %rcx
vpxor %ymm15, %ymm0, %ymm0
movq 1064(%rsp), %rdi
vpmaddwd -128(%rsi), %ymm0, %ymm8
xorq %r13, %rdi
vpsubd %ymm1, %ymm10, %ymm5
rorxq $49, %rdi, %rdi
movq 1112(%rsp), %rbp
vpxor %ymm15, %ymm11, %ymm11
xorq %r14, %rbp
vpaddd %ymm1, %ymm10, %ymm1
rorxq $8, %rbp, %rbp
andnq %rcx, %r11, %r9
vpmaddwd %ymm6, %ymm9, %ymm6
xorq %r12, %r9
vpxor %ymm15, %ymm4, %ymm4
movq %r9, 1248(%rsp)
andnq %rdi, %rcx, %r9
vpmaddwd -64(%rsi), %ymm4, %ymm10
xorq %r11, %r9
vpmaddwd %ymm14, %ymm2, %ymm2
movq %r9, 1256(%rsp)
andnq %rbp, %rdi, %r9
vpmaddwd %ymm3, %ymm11, %ymm3
xorq %rcx, %r9
vpxor %ymm15, %ymm1, %ymm1
movq %r9, 1264(%rsp)
vpmaddwd 0(%rsi), %ymm1, %ymm12
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vmovdqa -128(%r10), %ymm9
movq %r9, 1272(%rsp)
vpxor %ymm15, %ymm5, %ymm5
andnq %r11, %r12, %r9
xorq %rbp, %r9
vpaddd %ymm2, %ymm6, %ymm2
movq %r9, 1280(%rsp)
vpmaddwd 64(%rsi), %ymm5, %ymm6
xorq 944(%rsp), %r13
rorxq $2, %r13, %r13
vpxor %ymm15, %ymm3, %ymm3
xorq 992(%rsp), %r14
vpmaddwd -96(%rsi), %ymm0, %ymm0
rorxq $9, %r14, %r14
xorq 1040(%rsp), %r8
vpmaddwd %ymm7, %ymm11, %ymm7
rorxq $25, %r8, %r8
vmovdqa 0(%r10), %ymm11
xorq 1048(%rsp), %rbx
vpmaddwd %ymm14, %ymm3, %ymm3
rorxq $23, %rbx, %r9
xorq 1096(%rsp), %rax
vpmaddwd 32(%rsi), %ymm1, %ymm1
rorxq $62, %rax, %rax
vpxor %ymm15, %ymm8, %ymm8
andnq %r8, %r14, %r12
xorq %r13, %r12
vpmaddwd -32(%rsi), %ymm4, %ymm4
movq %r12, 1288(%rsp)
vpmaddwd 96(%rsi), %ymm5, %ymm5
andnq %r9, %r8, %r11
xorq %r14, %r11
vpxor %ymm15, %ymm10, %ymm10
movq %r11, 1296(%rsp)
vpxor %ymm15, %ymm6, %ymm6
andnq %rax, %r9, %rcx
xorq %r8, %rcx
vpxor %ymm15, %ymm12, %ymm12
movq %rcx, 1304(%rsp)
vpmaddwd %ymm14, %ymm10, %ymm10
andnq %r13, %rax, %rdi
vpaddd %ymm3, %ymm7, %ymm3
xorq %r9, %rdi
movq %rdi, 1312(%rsp)
vpmaddwd %ymm14, %ymm6, %ymm6
andnq %r14, %r13, %rbp
vpmaddwd %ymm14, %ymm12, %ymm12
xorq %rax, %rbp
movq %rbp, 1320(%rsp)
vpmaddwd %ymm14, %ymm8, %ymm8
xorq 928(%rsp), %r12
vpsubd %ymm2, %ymm9, %ymm7
xorq 968(%rsp), %r12
xorq 1008(%rsp), %r12
vpaddd %ymm2, %ymm9, %ymm2
xorq 1048(%rsp), %r12
vpsubd %ymm3, %ymm11, %ymm9
xorq 936(%rsp), %r11
xorq 976(%rsp), %r11
vpaddd %ymm3, %ymm11, %ymm3
xorq 1016(%rsp), %r11
vpaddd %ymm12, %ymm1, %ymm1
xorq 1056(%rsp), %r11
xorq 944(%rsp), %rcx
vpaddd %ymm8, %ymm0, %ymm0
xorq 984(%rsp), %rcx
vpaddd %ymm6, %ymm5, %ymm5
xorq 1024(%rsp), %rcx
vpaddd %ymm10, %ymm4, %ymm4
xorq 1064(%rsp), %rcx
xorq 952(%rsp), %rdi
vpsubd %ymm0, %ymm2, %ymm6
xorq 992(%rsp), %rdi
vpaddd %ymm0, %ymm2, %ymm0
xorq 1032(%rsp), %rdi
xorq 1072(%rsp), %rdi
vpsubd %ymm4, %ymm7, %ymm2
xorq 960(%rsp), %rbp
vpaddd %ymm4, %ymm7, %ymm4
xorq 1000(%rsp), %rbp
xorq 1040(%rsp), %rbp
vpsubd %ymm1, %ymm3, %ymm7
xorq 1080(%rsp), %rbp
vpunpckhdq %ymm6, %ymm0, %ymm8
rorxq $63, %r11, %rbx
xorq %rbp, %rbx
vpaddd %ymm1, %ymm3, %ymm1
rorxq $63, %rcx, %rax
vpunpckhdq %ymm7, %ymm1, %ymm10
xorq %r12, %rax
vpsubd %ymm5, %ymm9, %ymm3
rorxq $63, %rdi, %r13
xorq %r11, %r13
vpaddd %ymm5, %ymm9, %ymm5
rorxq $63, %rbp, %r14
vpunpckhdq %ymm2, %ymm4, %ymm9
xorq %rcx, %r14
rorxq $63, %r12, %r8
vpunpckhqdq %ymm9, %ymm8, %ymm12
xorq %rdi, %r8
vpunpckhdq %ymm3, %ymm5, %ymm11
movq 928(%rsp), %r12
xorq %rbx, %r12
vpunpckldq %ymm6, %ymm0, %ymm0
movq 976(%rsp), %r11
vpunpckhqdq %ymm11, %ymm10, %ymm6
xorq %rax, %r11
rorxq $20, %r11, %r11
vpunpckldq %ymm2, %ymm4, %ymm2
movq 1024(%rsp), %rcx
vperm2i128 $0x31, %ymm6, %ymm12, %ymm4
xorq %r13, %rcx
vpunpckldq %ymm7, %ymm1, %ymm1
rorxq $21, %rcx, %rcx
movq 1072(%rsp), %rdi
vmovdqa 128(%rsi), %ymm7
xorq %r14, %rdi
vpxor %ymm15, %ymm4, %ymm4
rorxq $43, %rdi, %rdi
movq 1120(%rsp), %rbp
vpunpckldq %ymm3, %ymm5, %ymm3
xorq %r8, %rbp
vpmaddwd %ymm7, %ymm4, %ymm5
rorxq $50, %rbp, %rbp
andnq %rdi, %rcx, %r9
vpunpcklqdq %ymm9, %ymm8, %ymm8
xorq %r11, %r9
vmovdqa 160(%rsi), %ymm9
movq %r9, 1136(%rsp)
andnq %rbp, %rdi, %r9
vpxor %ymm15, %ymm5, %ymm5
xorq %rcx, %r9
vpunpcklqdq %ymm11, %ymm10, %ymm10
movq %r9, 1144(%rsp)
vpunpckhqdq %ymm2, %ymm0, %ymm11
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vpmaddwd %ymm9, %ymm4, %ymm4
movq %r9, 1152(%rsp)
vpmaddwd %ymm14, %ymm5, %ymm5
andnq %r11, %r12, %r9
xorq %rbp, %r9
vperm2i128 $0x20, %ymm6, %ymm12, %ymm6
movq %r9, 1160(%rsp)
vpunpckhqdq %ymm3, %ymm1, %ymm12
andnq %rcx, %r11, %r9
xorq %r12, %r9
vpaddd %ymm5, %ymm4, %ymm4
xorq mb_iota+64(%rip), %r9
vperm2i128 $0x31, %ymm12, %ymm11, %ymm5
movq %r9, 1128(%rsp)
movq 952(%rsp), %r12
vpunpcklqdq %ymm3, %ymm1, %ymm1
xorq %r14, %r12
vpxor %ymm15, %ymm5, %ymm5
rorxq $36, %r12, %r12
vpsubd %ymm4, %ymm6, %ymm3
movq 1000(%rsp), %r11
xorq %r8, %r11
vpaddd %ymm4, %ymm6, %ymm4
rorxq $44, %r11, %r11
vpmaddwd %ymm7, %ymm5, %ymm6
movq 1008(%rsp), %rcx
xorq %rbx, %rcx
vpunpcklqdq %ymm2, %ymm0, %ymm0
rorxq $61, %rcx, %rcx
vperm2i128 $0x31, %ymm10, %ymm8, %ymm2
movq 1056(%rsp), %rdi
xorq %rax, %rdi
vpmaddwd %ymm9, %ymm5, %ymm5
rorxq $19, %rdi, %rdi
vpxor %ymm15, %ymm6, %ymm6
movq 1104(%rsp), %rbp
xorq %r13, %rbp
vpmaddwd %ymm14, %ymm6, %ymm6
rorxq $3, %rbp, %rbp
vpxor %ymm15, %ymm2, %ymm2
andnq %rcx, %r11, %r9
vperm2i128 $0x20, %ymm12, %ymm11, %ymm11
xorq %r12, %r9
movq %r9, 1168(%rsp)
vpmaddwd %ymm7, %ymm2, %ymm12
andnq %rdi, %rcx, %r9
vpaddd %ymm6, %ymm5, %ymm5
xorq %r11, %r9
movq %r9, 1176(%rsp)
vmovdqa 256(%rsi), %ymm6
andnq %rbp, %rdi, %r9
vperm2i128 $0x20, %ymm1, %ymm0, %ymm13
xorq %rcx, %r9
movq %r9, 1184(%rsp)
vpxor %ymm15, %ymm4, %ymm4
andnq %r12, %rbp, %r9
vpxor %ymm15, %ymm12, %ymm12
xorq %rdi, %r9
movq %r9, 1192(%rsp)
vpmaddwd %ymm9, %ymm2, %ymm2
andnq %r11, %r12, %r9
vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
xorq %rbp, %r9
movq %r9, 1200(%rsp)
vperm2i128 $0x20, %ymm10, %ymm8, %ymm8
movq 936(%rsp), %r12
vmovdqa 192(%rsi), %ymm10
xorq %rax, %r12
vpmaddwd %ymm14, %ymm12, %ymm12
rorxq $63, %r12, %r12
movq 984(%rsp), %r11
vpxor %ymm15, %ymm0, %ymm0
xorq %r13, %r11
vpxor %ymm15, %ymm3, %ymm3
rorxq $58, %r11, %r11
movq 1032(%rsp), %rcx
vpmaddwd %ymm7, %ymm0, %ymm7
xorq %r14, %rcx
vpmaddwd %ymm9, %ymm0, %ymm0
rorxq $39, %rcx, %rcx
movq 1080(%rsp), %rdi
vmovdqa 288(%rsi), %ymm9
xorq %r8, %rdi
vpmaddwd %ymm6, %ymm3, %ymm1
rorxq $56, %rdi, %rdi
movq 1088(%rsp), %rbp
vpaddd %ymm12, %ymm2, %ymm2
xorq %rbx, %rbp
vpxor %ymm15, %ymm7, %ymm7
rorxq $46, %rbp, %rbp
vpmaddwd %ymm10, %ymm4, %ymm12
andnq %rcx, %r11, %r9
xorq %r12, %r9
vpxor %ymm15, %ymm1, %ymm1
movq %r9, 1208(%rsp)
vpmaddwd %ymm14, %ymm1, %ymm1
andnq %rdi, %rcx, %r9
xorq %r11, %r9
vpmaddwd %ymm14, %ymm7, %ymm7
movq %r9, 1216(%rsp)
vpxor %ymm15, %ymm12, %ymm12
andnq %rbp, %rdi, %r9
xorq %rcx, %r9
vpmaddwd %ymm14, %ymm12, %ymm12
movq %r9, 1224(%rsp)
vpmaddwd %ymm9, %ymm3, %ymm3
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vpaddd %ymm7, %ymm0, %ymm0
movq %r9, 1232(%rsp)
vmovdqa 224(%rsi), %ymm7
andnq %r11, %r12, %r9
vpmaddwd %ymm7, %ymm4, %ymm4
xorq %rbp, %r9
movq %r9, 1240(%rsp)
vpaddd %ymm1, %ymm3, %ymm1
movq 960(%rsp), %r12
vpsubd %ymm5, %ymm11, %ymm3
xorq %r8, %r12
rorxq $37, %r12, %r12
vpaddd %ymm5, %ymm11, %ymm5
movq 968(%rsp), %r11
vpsubd %ymm2, %ymm8, %ymm11
xorq %rbx, %r11
rorxq $28, %r11, %r11
vpaddd %ymm2, %ymm8, %ymm2
movq 1016(%rsp), %rcx
vpxor %ymm15, %ymm2, %ymm2
xorq %rax, %rcx
rorxq $54, %rcx, %rcx
vpaddd %ymm12, %ymm4, %ymm4
movq 1064(%rsp), %rdi
vpxor %ymm15, %ymm11, %ymm11
xorq %r13, %rdi
vpsubd %ymm4, %ymm5, %ymm8
rorxq $49, %rdi, %rdi
movq 1112(%rsp), %rbp
vpmaddwd %ymm6, %ymm11, %ymm6
xorq %r14, %rbp
vpmaddwd %ymm10, %ymm2, %ymm10
rorxq $8, %rbp, %rbp
andnq %rcx, %r11, %r9
vpaddd %ymm4, %ymm5, %ymm4
xorq %r12, %r9
vpxor %ymm15, %ymm10, %ymm10
movq %r9, 1248(%rsp)
andnq %rdi, %rcx, %r9
vpsubd %ymm1, %ymm3, %ymm5
xorq %r11, %r9
vpxor %ymm15, %ymm6, %ymm6
movq %r9, 1256(%rsp)
andnq %rbp, %rdi, %r9
vpmaddwd %ymm7, %ymm2, %ymm2
xorq %rcx, %r9
vpmaddwd %ymm9, %ymm11, %ymm9
movq %r9, 1264(%rsp)
vpaddd %ymm1, %ymm3, %ymm1
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vpxor %ymm15, %ymm4, %ymm4
movq %r9, 1272(%rsp)
vpmaddwd 320(%rsi), %ymm4, %ymm3
andnq %r11, %r12, %r9
xorq %rbp, %r9
vpmaddwd %ymm14, %ymm10, %ymm10
movq %r9, 1280(%rsp)
vpmaddwd %ymm14, %ymm6, %ymm6
xorq 944(%rsp), %r13
rorxq $2, %r13, %r13
vpxor %ymm15, %ymm1, %ymm1
xorq 992(%rsp), %r14
vpxor %ymm15, %ymm5, %ymm5
rorxq $9, %r14, %r14
xorq 1040(%rsp), %r8
vpxor %ymm15, %ymm8, %ymm8
rorxq $25, %r8, %r8
vpmaddwd 384(%rsi), %ymm8, %ymm12
xorq 1048(%rsp), %rbx
vpaddd %ymm10, %ymm2, %ymm2
rorxq $23, %rbx, %r9
xorq 1096(%rsp), %rax
vpmaddwd 448(%rsi), %ymm1, %ymm10
rorxq $62, %rax, %rax
vpaddd %ymm6, %ymm9, %ymm6
andnq %r8, %r14, %r12
xorq %r13, %r12
vpmaddwd 512(%rsi), %ymm5, %ymm9
movq %r12, 1288(%rsp)
vpmaddwd 352(%rsi), %ymm4, %ymm4
andnq %r9, %r8, %r11
xorq %r14, %r11
vpxor %ymm15, %ymm12, %ymm12
movq %r11, 1296(%rsp)
vpxor %ymm15, %ymm3, %ymm3
andnq %rax, %r9, %rcx
xorq %r8, %rcx
vpsubd %ymm0, %ymm13, %ymm11
movq %rcx, 1304(%rsp)
vpaddd %ymm0, %ymm13, %ymm0
andnq %r13, %rax, %rdi
vpmaddwd 416(%rsi), %ymm8, %ymm7
xorq %r9, %rdi
movq %rdi, 1312(%rsp)
vpmaddwd 480(%rsi), %ymm1, %ymm1
andnq %r14, %r13, %rbp
vpxor %ymm15, %ymm10, %ymm10
xorq %rax, %rbp
movq %rbp, 1320(%rsp)
vpmaddwd 544(%rsi), %ymm5, %ymm5
xorq 928(%rsp), %r12
vpxor %ymm15, %ymm9, %ymm9
xorq 968(%rsp), %r12
xorq 1008(%rsp), %r12
vpmaddwd %ymm14, %ymm12, %ymm12
xorq 1048(%rsp), %r12
vpmaddwd %ymm14, %ymm3, %ymm3
xorq 936(%rsp), %r11
xorq 976(%rsp), %r11
vpmaddwd %ymm14, %ymm9, %ymm9
xorq 1016(%rsp), %r11
vpmaddwd %ymm14, %ymm10, %ymm10
xorq 1056(%rsp), %r11
xorq 944(%rsp), %rcx
vpsubd %ymm2, %ymm0, %ymm8
xorq 984(%rsp), %rcx
vpaddd %ymm2, %ymm0, %ymm0
xorq 1024(%rsp), %rcx
vpsubd %ymm6, %ymm11, %ymm2
xorq 1064(%rsp), %rcx
xorq 952(%rsp), %rdi
vpaddd %ymm3, %ymm4, %ymm3
xorq 992(%rsp), %rdi
vpaddd %ymm6, %ymm11, %ymm6
xorq 1032(%rsp), %rdi
xorq 1072(%rsp), %rdi
vpaddd %ymm10, %ymm1, %ymm1
xorq 960(%rsp), %rbp
vpaddd %ymm12, %ymm7, %ymm7
xorq 1000(%rsp), %rbp
xorq 1040(%rsp), %rbp
vpsubd %ymm3, %ymm0, %ymm4
xorq 1080(%rsp), %rbp
vpaddd %ymm3, %ymm0, %ymm0
rorxq $63, %r11, %rbx
xorq %rbp, %rbx
vpsubd %ymm7, %ymm8, %ymm3
rorxq $63, %rcx, %rax
vpaddd %ymm7, %ymm8, %ymm7
xorq %r12, %rax
vpaddd %ymm9, %ymm5, %ymm5
rorxq $63, %rdi, %r13
xorq %r11, %r13
vpsubd %ymm1, %ymm6, %ymm8
rorxq $63, %rbp, %r14
vpaddd %ymm1, %ymm6, %ymm1
xorq %rcx, %r14
rorxq $63, %r12, %r8
vpsubd %ymm5, %ymm2, %ymm6
xorq %rdi, %r8
vpaddd %ymm5, %ymm2, %ymm2
movq 928(%rsp), %r12
xorq %rbx, %r12
vpunpckldq %ymm4, %ymm0, %ymm5
movq 976(%rsp), %r11
vpunpckhdq %ymm4, %ymm0, %ymm0
xorq %rax, %r11
rorxq $20, %r11, %r11
vpunpckldq %ymm3, %ymm7, %ymm4
movq 1024(%rsp), %rcx
vpunpckhdq %ymm3, %ymm7, %ymm3
xorq %r13, %rcx
vpunpckldq %ymm8, %ymm1, %ymm7
rorxq $21, %rcx, %rcx
movq 1072(%rsp), %rdi
vpunpckhdq %ymm8, %ymm1, %ymm1
xorq %r14, %rdi
vpunpckldq %ymm6, %ymm2, %ymm8
rorxq $43, %rdi, %rdi
movq 1120(%rsp), %rbp
vpunpckhdq %ymm6, %ymm2, %ymm2
xorq %r8, %rbp
vpunpcklqdq %ymm4, %ymm5, %ymm6
rorxq $50, %rbp, %rbp
andnq %rdi, %rcx, %r9
vpunpckhqdq %ymm4, %ymm5, %ymm4
xorq %r11, %r9
vpunpcklqdq %ymm3, %ymm0, %ymm5
movq %r9, 1136(%rsp)
andnq %rbp, %rdi, %r9
vpunpckhqdq %ymm3, %ymm0, %ymm0
xorq %rcx, %r9
vpunpcklqdq %ymm8, %ymm7, %ymm3
movq %r9, 1144(%rsp)
vpunpckhqdq %ymm8, %ymm7, %ymm7
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vpunpcklqdq %ymm2, %ymm1, %ymm8
movq %r9, 1152(%rsp)
vpunpckhqdq %ymm2, %ymm1, %ymm1
andnq %r11, %r12, %r9
xorq %rbp, %r9
vperm2i128 $0x20, %ymm3, %ymm6, %ymm2
movq %r9, 1160(%rsp)
vperm2i128 $0x31, %ymm3, %ymm6, %ymm3
andnq %rcx, %r11, %r9
xorq %r12, %r9
vperm2i128 $0x20, %ymm7, %ymm4, %ymm6
xorq mb_iota+64(%rip), %r9
vperm2i128 $0x31, %ymm7, %ymm4, %ymm4
movq %r9, 1128(%rsp)
movq 952(%rsp), %r12
vperm2i128 $0x20, %ymm8, %ymm5, %ymm7
xorq %r14, %r12
vpaddd -128(%rdx), %ymm2, %ymm2
rorxq $36, %r12, %r12
vpaddd -96(%rdx), %ymm6, %ymm6
movq 1000(%rsp), %r11
xorq %r8, %r11
vpaddd 32(%rdx), %ymm4, %ymm4
rorxq $44, %r11, %r11
vperm2i128 $0x31, %ymm8, %ymm5, %ymm5
movq 1008(%rsp), %rcx
xorq %rbx, %rcx
vperm2i128 $0x20, %ymm1, %ymm0, %ymm8
rorxq $61, %rcx, %rcx
vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
movq 1056(%rsp), %rdi
xorq %rax, %rdi
vpaddd 64(%rdx), %ymm5, %ymm5
rorxq $19, %rdi, %rdi
vpaddd -64(%rdx), %ymm7, %ymm7
movq 1104(%rsp), %rbp
xorq %r13, %rbp
vpaddd 0(%rdx), %ymm3, %ymm3
rorxq $3, %rbp, %rbp
vpaddd -32(%rdx), %ymm8, %ymm8
andnq %rcx, %r11, %r9
vpaddd 96(%rdx), %ymm0, %ymm0
xorq %r12, %r9
movq %r9, 1168(%rsp)
vmovdqa %ymm6, -96(%r10)
andnq %rdi, %rcx, %r9
vmovdqa %ymm2, -128(%r10)
xorq %r11, %r9
movq %r9, 1176(%rsp)
vmovdqa %ymm3, 0(%r10)
andnq %rbp, %rdi, %r9
vmovdqa %ymm7, -64(%r10)
xorq %rcx, %r9
movq %r9, 1184(%rsp)
vmovdqa %ymm8, -32(%r10)
andnq %r12, %rbp, %r9
vmovdqa %ymm4, 32(%r10)
xorq %rdi, %r9
movq %r9, 1192(%rsp)
vmovdqa %ymm5, 64(%r10)
andnq %r11, %r12, %r9
vmovdqa %ymm0, 96(%r10)
xorq %rbp, %r9
movq %r9, 1200(%rsp)
decq 2000(%rsp)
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
.globl nb_fwd_3
nb_fwd_3:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 2000(%rsp)
leaq 4096(%rdi), %r10
leaq 8192(%rdi), %rdx
leaq 12288(%rdi), %rsi
1:
vmovdqa 96(%r10), %ymm1
movq 936(%rsp), %r12
xorq %rax, %r12
vpbroadcastd -152(%rsi), %ymm3
rorxq $63, %r12, %r12
movq 984(%rsp), %r11
vmovdqa -32(%r10), %ymm0
xorq %r13, %r11
rorxq $58, %r11, %r11
vpbroadcastd -160(%rsi), %ymm2
movq 1032(%rsp), %rcx
xorq %r14, %rcx
vpbroadcastd -156(%rsi), %ymm6
rorxq $39, %rcx, %rcx
movq 1080(%rsp), %rdi
vpbroadcastd -148(%rsi), %ymm7
xorq %r8, %rdi
rorxq $56, %rdi, %rdi
movq 1088(%rsp), %rbp
vmovdqa -64(%r10), %ymm9
xorq %rbx, %rbp
rorxq $46, %rbp, %rbp
vpxor %ymm15, %ymm0, %ymm0
andnq %rcx, %r11, %r9
xorq %r12, %r9
vpxor %ymm15, %ymm1, %ymm1
movq %r9, 1208(%rsp)
andnq %rdi, %rcx, %r9
vpmaddwd %ymm3, %ymm1, %ymm5
xorq %r11, %r9
movq %r9, 1216(%rsp)
vpmaddwd %ymm2, %ymm0, %ymm4
andnq %rbp, %rdi, %r9
xorq %rcx, %r9
vmovdqa -96(%r10), %ymm8
movq %r9, 1224(%rsp)
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vpxor %ymm15, %ymm4, %ymm4
movq %r9, 1232(%rsp)
andnq %r11, %r12, %r9
vmovdqa 32(%r10), %ymm10
xorq %rbp, %r9
movq %r9, 1240(%rsp)
vpmaddwd %ymm6, %ymm0, %ymm0
movq 960(%rsp), %r12
xorq %r8, %r12
vpxor %ymm15, %ymm5, %ymm5
rorxq $37, %r12, %r12
movq 968(%rsp), %r11
vpmaddwd %ymm14, %ymm4, %ymm4
xorq %rbx, %r11
rorxq $28, %r11, %r11
vpxor %ymm15, %ymm9, %ymm9
movq 1016(%rsp), %rcx
xorq %rax, %rcx
rorxq $54, %rcx, %rcx
vmovdqa 64(%r10), %ymm11
movq 1064(%rsp), %rdi
xorq %r13, %rdi
vpmaddwd %ymm14, %ymm5, %ymm5
rorxq $49, %rdi, %rdi
movq 1112(%rsp), %rbp
vpmaddwd %ymm7, %ymm1, %ymm1
xorq %r14, %rbp
rorxq $8, %rbp, %rbp
vpmaddwd %ymm2, %ymm9, %ymm2
andnq %rcx, %r11, %r9
xorq %r12, %r9
vpaddd %ymm4, %ymm0, %ymm0
movq %r9, 1248(%rsp)
andnq %rdi, %rcx, %r9
vpaddd %ymm5, %ymm1, %ymm1
xorq %r11, %r9
movq %r9, 1256(%rsp)
andnq %rbp, %rdi, %r9
vpsubd %ymm0, %ymm8, %ymm4
xorq %rcx, %r9
movq %r9, 1264(%rsp)
vpaddd %ymm0, %ymm8, %ymm0
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vpxor %ymm15, %ymm2, %ymm2
movq %r9, 1272(%rsp)
andnq %r11, %r12, %r9
vpxor %ymm15, %ymm0, %ymm0
xorq %rbp, %r9
movq %r9, 1280(%rsp)
vpmaddwd -128(%rsi), %ymm0, %ymm8
xorq 944(%rsp), %r13
rorxq $2, %r13, %r13
vpsubd %ymm1, %ymm10, %ymm5
xorq 992(%rsp), %r14
rorxq $9, %r14, %r14
xorq 1040(%rsp), %r8
vpxor %ymm15, %ymm11, %ymm11
rorxq $25, %r8, %r8
xorq 1048(%rsp), %rbx
vpaddd %ymm1, %ymm10, %ymm1
rorxq $23, %rbx, %r9
xorq 1096(%rsp), %rax
vpmaddwd %ymm6, %ymm9, %ymm6
rorxq $62, %rax, %rax
andnq %r8, %r14, %r12
vpxor %ymm15, %ymm4, %ymm4
xorq %r13, %r12
movq %r12, 1288(%rsp)
vpmaddwd -64(%rsi), %ymm4, %ymm10
andnq %r9, %r8, %r11
xorq %r14, %r11
vpmaddwd %ymm14, %ymm2, %ymm2
movq %r11, 1296(%rsp)
andnq %rax, %r9, %rcx
xorq %r8, %rcx
vpmaddwd %ymm3, %ymm11, %ymm3
movq %rcx, 1304(%rsp)
andnq %r13, %rax, %rdi
vpxor %ymm15, %ymm1, %ymm1
xorq %r9, %rdi
movq %rdi, 1312(%rsp)
vpmaddwd 0(%rsi), %ymm1, %ymm12
andnq %r14, %r13, %rbp
xorq %rax, %rbp
vmovdqa -128(%r10), %ymm9
movq %rbp, 1320(%rsp)
xorq 928(%rsp), %r12
vpxor %ymm15, %ymm5, %ymm5
xorq 968(%rsp), %r12
xorq 1008(%rsp), %r12
vpaddd %ymm2, %ymm6, %ymm2
xorq 1048(%rsp), %r12
xorq 936(%rsp), %r11
xorq 976(%rsp), %r11
vpmaddwd 64(%rsi), %ymm5, %ymm6
xorq 1016(%rsp), %r11
xorq 1056(%rsp), %r11
vpxor %ymm15, %ymm3, %ymm3
xorq 944(%rsp), %rcx
xorq 984(%rsp), %rcx
vpmaddwd -96(%rsi), %ymm0, %ymm0
xorq 1024(%rsp), %rcx
xorq 1064(%rsp), %rcx
vpmaddwd %ymm7, %ymm11, %ymm7
xorq 952(%rsp), %rdi
xorq 992(%rsp), %rdi
vmovdqa 0(%r10), %ymm11
xorq 1032(%rsp), %rdi
xorq 1072(%rsp), %rdi
vpmaddwd %ymm14, %ymm3, %ymm3
xorq 960(%rsp), %rbp
xorq 1000(%rsp), %rbp
xorq 1040(%rsp), %rbp
vpmaddwd 32(%rsi), %ymm1, %ymm1
xorq 1080(%rsp), %rbp
rorxq $63, %r11, %rbx
vpxor %ymm15, %ymm8, %ymm8
xorq %rbp, %rbx
rorxq $63, %rcx, %rax
vpmaddwd -32(%rsi), %ymm4, %ymm4
xorq %r12, %rax
rorxq $63, %rdi, %r13
vpmaddwd 96(%rsi), %ymm5, %ymm5
xorq %r11, %r13
rorxq $63, %rbp, %r14
vpxor %ymm15, %ymm10, %ymm10
xorq %rcx, %r14
rorxq $63, %r12, %r8
vpxor %ymm15, %ymm6, %ymm6
xorq %rdi, %r8
movq 928(%rsp), %r12
xorq %rbx, %r12
vpxor %ymm15, %ymm12, %ymm12
movq 976(%rsp), %r11
xorq %rax, %r11
vpmaddwd %ymm14, %ymm10, %ymm10
rorxq $20, %r11, %r11
movq 1024(%rsp), %rcx
vpaddd %ymm3, %ymm7, %ymm3
xorq %r13, %rcx
rorxq $21, %rcx, %rcx
vpmaddwd %ymm14, %ymm6, %ymm6
movq 1072(%rsp), %rdi
xorq %r14, %rdi
vpmaddwd %ymm14, %ymm12, %ymm12
rorxq $43, %rdi, %rdi
movq 1120(%rsp), %rbp
vpmaddwd %ymm14, %ymm8, %ymm8
xorq %r8, %rbp
rorxq $50, %rbp, %rbp
andnq %rdi, %rcx, %r9
vpsubd %ymm2, %ymm9, %ymm7
xorq %r11, %r9
movq %r9, 1136(%rsp)
vpaddd %ymm2, %ymm9, %ymm2
andnq %rbp, %rdi, %r9
xorq %rcx, %r9
vpsubd %ymm3, %ymm11, %ymm9
movq %r9, 1144(%rsp)
andnq %r12, %rbp, %r9
vpaddd %ymm3, %ymm11, %ymm3
xorq %rdi, %r9
movq %r9, 1152(%rsp)
vpaddd %ymm12, %ymm1, %ymm1
andnq %r11, %r12, %r9
xorq %rbp, %r9
movq %r9, 1160(%rsp)
vpaddd %ymm8, %ymm0, %ymm0
andnq %rcx, %r11, %r9
xorq %r12, %r9
vpaddd %ymm6, %ymm5, %ymm5
xorq mb_iota+64(%rip), %r9
movq %r9, 1128(%rsp)
vpaddd %ymm10, %ymm4, %ymm4
movq 952(%rsp), %r12
xorq %r14, %r12
vpsubd %ymm0, %ymm2, %ymm6
rorxq $36, %r12, %r12
movq 1000(%rsp), %r11
vpaddd %ymm0, %ymm2, %ymm0
xorq %r8, %r11
rorxq $44, %r11, %r11
vpsubd %ymm4, %ymm7, %ymm2
movq 1008(%rsp), %rcx
xorq %rbx, %rcx
rorxq $61, %rcx, %rcx
vpaddd %ymm4, %ymm7, %ymm4
movq 1056(%rsp), %rdi
xorq %rax, %rdi
vpsubd %ymm1, %ymm3, %ymm7
rorxq $19, %rdi, %rdi
movq 1104(%rsp), %rbp
vpunpckhdq %ymm6, %ymm0, %ymm8
xorq %r13, %rbp
rorxq $3, %rbp, %rbp
vpaddd %ymm1, %ymm3, %ymm1
andnq %rcx, %r11, %r9
xorq %r12, %r9
vpunpckhdq %ymm7, %ymm1, %ymm10
movq %r9, 1168(%rsp)
andnq %rdi, %rcx, %r9
vpsubd %ymm5, %ymm9, %ymm3
xorq %r11, %r9
movq %r9, 1176(%rsp)
andnq %rbp, %rdi, %r9
vpaddd %ymm5, %ymm9, %ymm5
xorq %rcx, %r9
movq %r9, 1184(%rsp)
vpunpckhdq %ymm2, %ymm4, %ymm9
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vpunpckhqdq %ymm9, %ymm8, %ymm12
movq %r9, 1192(%rsp)
andnq %r11, %r12, %r9
vpunpckhdq %ymm3, %ymm5, %ymm11
xorq %rbp, %r9
movq %r9, 1200(%rsp)
vpunpckldq %ymm6, %ymm0, %ymm0
movq 936(%rsp), %r12
xorq %rax, %r12
vpunpckhqdq %ymm11, %ymm10, %ymm6
rorxq $63, %r12, %r12
movq 984(%rsp), %r11
xorq %r13, %r11
vpunpckldq %ymm2, %ymm4, %ymm2
rorxq $58, %r11, %r11
movq 1032(%rsp), %rcx
vperm2i128 $0x31, %ymm6, %ymm12, %ymm4
xorq %r14, %rcx
rorxq $39, %rcx, %rcx
vpunpckldq %ymm7, %ymm1, %ymm1
movq 1080(%rsp), %rdi
xorq %r8, %rdi
vmovdqa 128(%rsi), %ymm7
rorxq $56, %rdi, %rdi
movq 1088(%rsp), %rbp
vpxor %ymm15, %ymm4, %ymm4
xorq %rbx, %rbp
rorxq $46, %rbp, %rbp
vpunpckldq %ymm3, %ymm5, %ymm3
andnq %rcx, %r11, %r9
xorq %r12, %r9
movq %r9, 1208(%rsp)
vpmaddwd %ymm7, %ymm4, %ymm5
andnq %rdi, %rcx, %r9
xorq %r11, %r9
vpunpcklqdq %ymm9, %ymm8, %ymm8
movq %r9, 1216(%rsp)
andnq %rbp, %rdi, %r9
vmovdqa 160(%rsi), %ymm9
xorq %rcx, %r9
movq %r9, 1224(%rsp)
vpxor %ymm15, %ymm5, %ymm5
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vpunpcklqdq %ymm11, %ymm10, %ymm10
movq %r9, 1232(%rsp)
andnq %r11, %r12, %r9
vpunpckhqdq %ymm2, %ymm0, %ymm11
xorq %rbp, %r9
movq %r9, 1240(%rsp)
movq 960(%rsp), %r12
vpmaddwd %ymm9, %ymm4, %ymm4
xorq %r8, %r12
rorxq $37, %r12, %r12
vpmaddwd %ymm14, %ymm5, %ymm5
movq 968(%rsp), %r11
xorq %rbx, %r11
vperm2i128 $0x20, %ymm6, %ymm12, %ymm6
rorxq $28, %r11, %r11
movq 1016(%rsp), %rcx
vpunpckhqdq %ymm3, %ymm1, %ymm12
xorq %rax, %rcx
rorxq $54, %rcx, %rcx
vpaddd %ymm5, %ymm4, %ymm4
movq 1064(%rsp), %rdi
xorq %r13, %rdi
vperm2i128 $0x31, %ymm12, %ymm11, %ymm5
rorxq $49, %rdi, %rdi
movq 1112(%rsp), %rbp
xorq %r14, %rbp
vpunpcklqdq %ymm3, %ymm1, %ymm1
rorxq $8, %rbp, %rbp
andnq %rcx, %r11, %r9
vpxor %ymm15, %ymm5, %ymm5
xorq %r12, %r9
movq %r9, 1248(%rsp)
vpsubd %ymm4, %ymm6, %ymm3
andnq %rdi, %rcx, %r9
xorq %r11, %r9
vpaddd %ymm4, %ymm6, %ymm4
movq %r9, 1256(%rsp)
andnq %rbp, %rdi, %r9
vpmaddwd %ymm7, %ymm5, %ymm6
xorq %rcx, %r9
movq %r9, 1264(%rsp)
vpunpcklqdq %ymm2, %ymm0, %ymm0
andnq %r12, %rbp, %r9
xorq %rdi, %r9
movq %r9, 1272(%rsp)
vperm2i128 $0x31, %ymm10, %ymm8, %ymm2
andnq %r11, %r12, %r9
xorq %rbp, %r9
vpmaddwd %ymm9, %ymm5, %ymm5
movq %r9, 1280(%rsp)
xorq 944(%rsp), %r13
vpxor %ymm15, %ymm6, %ymm6
rorxq $2, %r13, %r13
xorq 992(%rsp), %r14
vpmaddwd %ymm14, %ymm6, %ymm6
rorxq $9, %r14, %r14
xorq 1040(%rsp), %r8
vpxor %ymm15, %ymm2, %ymm2
rorxq $25, %r8, %r8
xorq 1048(%rsp), %rbx
vperm2i128 $0x20, %ymm12, %ymm11, %ymm11
rorxq $23, %rbx, %r9
xorq 1096(%rsp), %rax
rorxq $62, %rax, %rax
vpmaddwd %ymm7, %ymm2, %ymm12
andnq %r8, %r14, %r12
xorq %r13, %r12
vpaddd %ymm6, %ymm5, %ymm5
movq %r12, 1288(%rsp)
andnq %r9, %r8, %r11
vmovdqa 256(%rsi), %ymm6
xorq %r14, %r11
movq %r11, 1296(%rsp)
vperm2i128 $0x20, %ymm1, %ymm0, %ymm13
andnq %rax, %r9, %rcx
xorq %r8, %rcx
vpxor %ymm15, %ymm4, %ymm4
movq %rcx, 1304(%rsp)
andnq %r13, %rax, %rdi
vpxor %ymm15, %ymm12, %ymm12
xorq %r9, %rdi
movq %rdi, 1312(%rsp)
andnq %r14, %r13, %rbp
vpmaddwd %ymm9, %ymm2, %ymm2
xorq %rax, %rbp
movq %rbp, 1320(%rsp)
vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
xorq 928(%rsp), %r12
xorq 968(%rsp), %r12
vperm2i128 $0x20, %ymm10, %ymm8, %ymm8
xorq 1008(%rsp), %r12
xorq 1048(%rsp), %r12
vmovdqa 192(%rsi), %ymm10
xorq 936(%rsp), %r11
xorq 976(%rsp), %r11
vpmaddwd %ymm14, %ymm12, %ymm12
xorq 1016(%rsp), %r11
xorq 1056(%rsp), %r11
xorq 944(%rsp), %rcx
vpxor %ymm15, %ymm0, %ymm0
xorq 984(%rsp), %rcx
xorq 1024(%rsp), %rcx
vpxor %ymm15, %ymm3, %ymm3
xorq 1064(%rsp), %rcx
xorq 952(%rsp), %rdi
vpmaddwd %ymm7, %ymm0, %ymm7
xorq 992(%rsp), %rdi
xorq 1032(%rsp), %rdi
vpmaddwd %ymm9, %ymm0, %ymm0
xorq 1072(%rsp), %rdi
xorq 960(%rsp), %rbp
vmovdqa 288(%rsi), %ymm9
xorq 1000(%rsp), %rbp
xorq 1040(%rsp), %rbp
vpmaddwd %ymm6, %ymm3, %ymm1
xorq 1080(%rsp), %rbp
rorxq $63, %r11, %rbx
xorq %rbp, %rbx
vpaddd %ymm12, %ymm2, %ymm2
rorxq $63, %rcx, %rax
xorq %r12, %rax
vpxor %ymm15, %ymm7, %ymm7
rorxq $63, %rdi, %r13
xorq %r11, %r13
vpmaddwd %ymm10, %ymm4, %ymm12
rorxq $63, %rbp, %r14
xorq %rcx, %r14
vpxor %ymm15, %ymm1, %ymm1
rorxq $63, %r12, %r8
xorq %rdi, %r8
vpmaddwd %ymm14, %ymm1, %ymm1
movq 928(%rsp), %r12
xorq %rbx, %r12
vpmaddwd %ymm14, %ymm7, %ymm7
movq 976(%rsp), %r11
xorq %rax, %r11
rorxq $20, %r11, %r11
vpxor %ymm15, %ymm12, %ymm12
movq 1024(%rsp), %rcx
xorq %r13, %rcx
vpmaddwd %ymm14, %ymm12, %ymm12
rorxq $21, %rcx, %rcx
movq 1072(%rsp), %rdi
vpmaddwd %ymm9, %ymm3, %ymm3
xorq %r14, %rdi
rorxq $43, %rdi, %rdi
vpaddd %ymm7, %ymm0, %ymm0
movq 1120(%rsp), %rbp
xorq %r8, %rbp
vmovdqa 224(%rsi), %ymm7
rorxq $50, %rbp, %rbp
andnq %rdi, %rcx, %r9
vpmaddwd %ymm7, %ymm4, %ymm4
xorq %r11, %r9
movq %r9, 1136(%rsp)
andnq %rbp, %rdi, %r9
vpaddd %ymm1, %ymm3, %ymm1
xorq %rcx, %r9
movq %r9, 1144(%rsp)
vpsubd %ymm5, %ymm11, %ymm3
andnq %r12, %rbp, %r9
xorq %rdi, %r9
vpaddd %ymm5, %ymm11, %ymm5
movq %r9, 1152(%rsp)
andnq %r11, %r12, %r9
vpsubd %ymm2, %ymm8, %ymm11
xorq %rbp, %r9
movq %r9, 1160(%rsp)
vpaddd %ymm2, %ymm8, %ymm2
andnq %rcx, %r11, %r9
xorq %r12, %r9
vpxor %ymm15, %ymm2, %ymm2
xorq mb_iota+64(%rip), %r9
movq %r9, 1128(%rsp)
movq 952(%rsp), %r12
vpaddd %ymm12, %ymm4, %ymm4
xorq %r14, %r12
rorxq $36, %r12, %r12
vpxor %ymm15, %ymm11, %ymm11
movq 1000(%rsp), %r11
xorq %r8, %r11
vpsubd %ymm4, %ymm5, %ymm8
rorxq $44, %r11, %r11
movq 1008(%rsp), %rcx
vpmaddwd %ymm6, %ymm11, %ymm6
xorq %rbx, %rcx
rorxq $61, %rcx, %rcx
vpmaddwd %ymm10, %ymm2, %ymm10
movq 1056(%rsp), %rdi
xorq %rax, %rdi
vpaddd %ymm4, %ymm5, %ymm4
rorxq $19, %rdi, %rdi
movq 1104(%rsp), %rbp
xorq %r13, %rbp
vpxor %ymm15, %ymm10, %ymm10
rorxq $3, %rbp, %rbp
andnq %rcx, %r11, %r9
vpsubd %ymm1, %ymm3, %ymm5
xorq %r12, %r9
movq %r9, 1168(%rsp)
vpxor %ymm15, %ymm6, %ymm6
andnq %rdi, %rcx, %r9
xorq %r11, %r9
vpmaddwd %ymm7, %ymm2, %ymm2
movq %r9, 1176(%rsp)
andnq %rbp, %rdi, %r9
vpmaddwd %ymm9, %ymm11, %ymm9
xorq %rcx, %r9
movq %r9, 1184(%rsp)
vpaddd %ymm1, %ymm3, %ymm1
andnq %r12, %rbp, %r9
xorq %rdi, %r9
movq %r9, 1192(%rsp)
vpxor %ymm15, %ymm4, %ymm4
andnq %r11, %r12, %r9
xorq %rbp, %r9
vpmaddwd 320(%rsi), %ymm4, %ymm3
movq %r9, 1200(%rsp)
movq 936(%rsp), %r12
vpmaddwd %ymm14, %ymm10, %ymm10
xorq %rax, %r12
rorxq $63, %r12, %r12
vpmaddwd %ymm14, %ymm6, %ymm6
movq 984(%rsp), %r11
xorq %r13, %r11
vpxor %ymm15, %ymm1, %ymm1
rorxq $58, %r11, %r11
movq 1032(%rsp), %rcx
vpxor %ymm15, %ymm5, %ymm5
xorq %r14, %rcx
rorxq $39, %rcx, %rcx
movq 1080(%rsp), %rdi
vpxor %ymm15, %ymm8, %ymm8
xorq %r8, %rdi
rorxq $56, %rdi, %rdi
vpmaddwd 384(%rsi), %ymm8, %ymm12
movq 1088(%rsp), %rbp
xorq %rbx, %rbp
vpaddd %ymm10, %ymm2, %ymm2
rorxq $46, %rbp, %rbp
andnq %rcx, %r11, %r9
vpmaddwd 448(%rsi), %ymm1, %ymm10
xorq %r12, %r9
movq %r9, 1208(%rsp)
vpaddd %ymm6, %ymm9, %ymm6
andnq %rdi, %rcx, %r9
xorq %r11, %r9
vpmaddwd 512(%rsi), %ymm5, %ymm9
movq %r9, 1216(%rsp)
andnq %rbp, %rdi, %r9
xorq %rcx, %r9
vpmaddwd 352(%rsi), %ymm4, %ymm4
movq %r9, 1224(%rsp)
andnq %r12, %rbp, %r9
vpxor %ymm15, %ymm12, %ymm12
xorq %rdi, %r9
movq %r9, 1232(%rsp)
vpxor %ymm15, %ymm3, %ymm3
andnq %r11, %r12, %r9
xorq %rbp, %r9
vpsubd %ymm0, %ymm13, %ymm11
movq %r9, 1240(%rsp)
movq 960(%rsp), %r12
vpaddd %ymm0, %ymm13, %ymm0
xorq %r8, %r12
rorxq $37, %r12, %r12
vpmaddwd 416(%rsi), %ymm8, %ymm7
movq 968(%rsp), %r11
xorq %rbx, %r11
rorxq $28, %r11, %r11
vpmaddwd 480(%rsi), %ymm1, %ymm1
movq 1016(%rsp), %rcx
xorq %rax, %rcx
vpxor %ymm15, %ymm10, %ymm10
rorxq $54, %rcx, %rcx
movq 1064(%rsp), %rdi
vpmaddwd 544(%rsi), %ymm5, %ymm5
xorq %r13, %rdi
rorxq $49, %rdi, %rdi
vpxor %ymm15, %ymm9, %ymm9
movq 1112(%rsp), %rbp
xorq %r14, %rbp
vpmaddwd %ymm14, %ymm12, %ymm12
rorxq $8, %rbp, %rbp
andnq %rcx, %r11, %r9
xorq %r12, %r9
vpmaddwd %ymm14, %ymm3, %ymm3
movq %r9, 1248(%rsp)
andnq %rdi, %rcx, %r9
vpmaddwd %ymm14, %ymm9, %ymm9
xorq %r11, %r9
movq %r9, 1256(%rsp)
vpmaddwd %ymm14, %ymm10, %ymm10
andnq %rbp, %rdi, %r9
xorq %rcx, %r9
vpsubd %ymm2, %ymm0, %ymm8
movq %r9, 1264(%rsp)
andnq %r12, %rbp, %r9
vpaddd %ymm2, %ymm0, %ymm0
xorq %rdi, %r9
movq %r9, 1272(%rsp)
vpsubd %ymm6, %ymm11, %ymm2
andnq %r11, %r12, %r9
xorq %rbp, %r9
movq %r9, 1280(%rsp)
vpaddd %ymm3, %ymm4, %ymm3
xorq 944(%rsp), %r13
rorxq $2, %r13, %r13
vpaddd %ymm6, %ymm11, %ymm6
xorq 992(%rsp), %r14
rorxq $9, %r14, %r14
vpaddd %ymm10, %ymm1, %ymm1
xorq 1040(%rsp), %r8
rorxq $25, %r8, %r8
vpaddd %ymm12, %ymm7, %ymm7
xorq 1048(%rsp), %rbx
rorxq $23, %rbx, %r9
vpsubd %ymm3, %ymm0, %ymm4
xorq 1096(%rsp), %rax
rorxq $62, %rax, %rax
vpaddd %ymm3, %ymm0, %ymm0
andnq %r8, %r14, %r12
xorq %r13, %r12
movq %r12, 1288(%rsp)
vpsubd %ymm7, %ymm8, %ymm3
andnq %r9, %r8, %r11
xorq %r14, %r11
vpaddd %ymm7, %ymm8, %ymm7
movq %r11, 1296(%rsp)
andnq %rax, %r9, %rcx
vpaddd %ymm9, %ymm5, %ymm5
xorq %r8, %rcx
movq %rcx, 1304(%rsp)
vpsubd %ymm1, %ymm6, %ymm8
andnq %r13, %rax, %rdi
xorq %r9, %rdi
vpaddd %ymm1, %ymm6, %ymm1
movq %rdi, 1312(%rsp)
andnq %r14, %r13, %rbp
vpsubd %ymm5, %ymm2, %ymm6
xorq %rax, %rbp
movq %rbp, 1320(%rsp)
xorq 928(%rsp), %r12
vpaddd %ymm5, %ymm2, %ymm2
xorq 968(%rsp), %r12
xorq 1008(%rsp), %r12
vpunpckldq %ymm4, %ymm0, %ymm5
xorq 1048(%rsp), %r12
xorq 936(%rsp), %r11
vpunpckhdq %ymm4, %ymm0, %ymm0
xorq 976(%rsp), %r11
xorq 1016(%rsp), %r11
vpunpckldq %ymm3, %ymm7, %ymm4
xorq 1056(%rsp), %r11
xorq 944(%rsp), %rcx
vpunpckhdq %ymm3, %ymm7, %ymm3
xorq 984(%rsp), %rcx
xorq 1024(%rsp), %rcx
vpunpckldq %ymm8, %ymm1, %ymm7
xorq 1064(%rsp), %rcx
xorq 952(%rsp), %rdi
xorq 992(%rsp), %rdi
vpunpckhdq %ymm8, %ymm1, %ymm1
xorq 1032(%rsp), %rdi
xorq 1072(%rsp), %rdi
vpunpckldq %ymm6, %ymm2, %ymm8
xorq 960(%rsp), %rbp
xorq 1000(%rsp), %rbp
vpunpckhdq %ymm6, %ymm2, %ymm2
xorq 1040(%rsp), %rbp
xorq 1080(%rsp), %rbp
vpunpcklqdq %ymm4, %ymm5, %ymm6
rorxq $63, %r11, %rbx
xorq %rbp, %rbx
vpunpckhqdq %ymm4, %ymm5, %ymm4
rorxq $63, %rcx, %rax
xorq %r12, %rax
vpunpcklqdq %ymm3, %ymm0, %ymm5
rorxq $63, %rdi, %r13
xorq %r11, %r13
rorxq $63, %rbp, %r14
vpunpckhqdq %ymm3, %ymm0, %ymm0
xorq %rcx, %r14
rorxq $63, %r12, %r8
vpunpcklqdq %ymm8, %ymm7, %ymm3
xorq %rdi, %r8
movq 928(%rsp), %r12
vpunpckhqdq %ymm8, %ymm7, %ymm7
xorq %rbx, %r12
movq 976(%rsp), %r11
vpunpcklqdq %ymm2, %ymm1, %ymm8
xorq %rax, %r11
rorxq $20, %r11, %r11
vpunpckhqdq %ymm2, %ymm1, %ymm1
movq 1024(%rsp), %rcx
xorq %r13, %rcx
vperm2i128 $0x20, %ymm3, %ymm6, %ymm2
rorxq $21, %rcx, %rcx
movq 1072(%rsp), %rdi
xorq %r14, %rdi
vperm2i128 $0x31, %ymm3, %ymm6, %ymm3
rorxq $43, %rdi, %rdi
movq 1120(%rsp), %rbp
vperm2i128 $0x20, %ymm7, %ymm4, %ymm6
xorq %r8, %rbp
rorxq $50, %rbp, %rbp
vperm2i128 $0x31, %ymm7, %ymm4, %ymm4
andnq %rdi, %rcx, %r9
xorq %r11, %r9
vperm2i128 $0x20, %ymm8, %ymm5, %ymm7
movq %r9, 1136(%rsp)
andnq %rbp, %rdi, %r9
vpaddd -128(%rdx), %ymm2, %ymm2
xorq %rcx, %r9
movq %r9, 1144(%rsp)
vpaddd -96(%rdx), %ymm6, %ymm6
andnq %r12, %rbp, %r9
xorq %rdi, %r9
movq %r9, 1152(%rsp)
vpaddd 32(%rdx), %ymm4, %ymm4
andnq %r11, %r12, %r9
xorq %rbp, %r9
vperm2i128 $0x31, %ymm8, %ymm5, %ymm5
movq %r9, 1160(%rsp)
andnq %rcx, %r11, %r9
vperm2i128 $0x20, %ymm1, %ymm0, %ymm8
xorq %r12, %r9
xorq mb_iota+64(%rip), %r9
vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
movq %r9, 1128(%rsp)
movq 952(%rsp), %r12
vpaddd 64(%rdx), %ymm5, %ymm5
xorq %r14, %r12
rorxq $36, %r12, %r12
vpaddd -64(%rdx), %ymm7, %ymm7
movq 1000(%rsp), %r11
xorq %r8, %r11
rorxq $44, %r11, %r11
vpaddd 0(%rdx), %ymm3, %ymm3
movq 1008(%rsp), %rcx
xorq %rbx, %rcx
vpaddd -32(%rdx), %ymm8, %ymm8
rorxq $61, %rcx, %rcx
movq 1056(%rsp), %rdi
vpaddd 96(%rdx), %ymm0, %ymm0
xorq %rax, %rdi
rorxq $19, %rdi, %rdi
vmovdqa %ymm6, -96(%r10)
movq 1104(%rsp), %rbp
xorq %r13, %rbp
vmovdqa %ymm2, -128(%r10)
rorxq $3, %rbp, %rbp
andnq %rcx, %r11, %r9
vmovdqa %ymm3, 0(%r10)
xorq %r12, %r9
movq %r9, 1168(%rsp)
andnq %rdi, %rcx, %r9
vmovdqa %ymm7, -64(%r10)
xorq %r11, %r9
movq %r9, 1176(%rsp)
vmovdqa %ymm8, -32(%r10)
andnq %rbp, %rdi, %r9
xorq %rcx, %r9
vmovdqa %ymm4, 32(%r10)
movq %r9, 1184(%rsp)
andnq %r12, %rbp, %r9
vmovdqa %ymm5, 64(%r10)
xorq %rdi, %r9
movq %r9, 1192(%rsp)
vmovdqa %ymm0, 96(%r10)
andnq %r11, %r12, %r9
xorq %rbp, %r9
movq %r9, 1200(%rsp)
decq 2000(%rsp)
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
.globl nb_inv_0
nb_inv_0:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 2000(%rsp)
leaq 4096(%rdi), %r8
leaq 8192(%rdi), %r9
leaq 12288(%rdi), %rdx
leaq 16384(%rdi), %rsi
1:
vmovdqa 1248(%rdx), %ymm15
vmovshdup -128(%r8), %ymm11
vmovdqa 1216(%rdx), %ymm14
vmovdqa -128(%r8), %ymm10
vpmuldq -128(%r9), %ymm10, %ymm0
vmovdqa -96(%r8), %ymm10
vpmuldq -96(%r9), %ymm10, %ymm2
vmovdqa 992(%r8), %ymm10
vpmuldq 896(%r9), %ymm10, %ymm12
vmovdqa 1024(%r8), %ymm10
vpmuldq -124(%r9), %ymm11, %ymm1
vmovshdup -96(%r9), %ymm11
vpmuldq -92(%r8), %ymm11, %ymm3
vmovdqu 996(%r8), %ymm11
vpmuldq 900(%r9), %ymm11, %ymm13
vmovshdup %ymm10, %ymm11
vpaddq %ymm12, %ymm0, %ymm0
vpmuldq 928(%r9), %ymm10, %ymm12
vmovshdup 928(%r9), %ymm10
vpaddq %ymm13, %ymm1, %ymm1
vpmuldq %ymm10, %ymm11, %ymm13
vmovshdup 2112(%r8), %ymm11
vmovdqa 2112(%r8), %ymm10
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq 1920(%r9), %ymm10, %ymm12
vmovdqa 2144(%r8), %ymm10
vpaddq %ymm13, %ymm3, %ymm3
vpmuldq 1924(%r9), %ymm11, %ymm13
vmovshdup 1952(%r9), %ymm11
vpaddq %ymm13, %ymm1, %ymm1
vpmuldq 2148(%r8), %ymm11, %ymm13
vmovdqu 3236(%r8), %ymm11
vpaddq %ymm12, %ymm0, %ymm0
vpmuldq 1952(%r9), %ymm10, %ymm12
vmovdqa 3232(%r8), %ymm10
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq 2944(%r9), %ymm10, %ymm12
vmovdqa 3264(%r8), %ymm10
vpaddq %ymm12, %ymm0, %ymm0
vpmuldq 2976(%r9), %ymm10, %ymm12
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq %ymm2, %ymm14, %ymm12
vpmuldq %ymm12, %ymm15, %ymm12
vpsubd %ymm12, %ymm2, %ymm2
vpaddq %ymm13, %ymm3, %ymm3
vpmuldq 2948(%r9), %ymm11, %ymm13
vmovshdup %ymm10, %ymm11
vmovshdup 2976(%r9), %ymm10
vpaddq %ymm13, %ymm1, %ymm1
vpmuldq %ymm10, %ymm11, %ymm13
vpmuldq %ymm1, %ymm14, %ymm11
vpmuldq %ymm0, %ymm14, %ymm10
vpmuldq %ymm10, %ymm15, %ymm10
vpmuldq %ymm11, %ymm15, %ymm11
vpaddq %ymm13, %ymm3, %ymm3
vpmuldq %ymm3, %ymm14, %ymm13
vpsubd %ymm11, %ymm1, %ymm1
vmovshdup -64(%r8), %ymm11
vpmuldq %ymm13, %ymm15, %ymm13
vpsubd %ymm13, %ymm3, %ymm3
vshufps $0xdd, %ymm3, %ymm1, %ymm1
vpmuldq -60(%r9), %ymm11, %ymm3
vmovshdup -32(%r9), %ymm11
vpmuldq -28(%r8), %ymm11, %ymm5
vmovdqu 1060(%r8), %ymm11
vpmuldq 964(%r9), %ymm11, %ymm13
vpsubd %ymm10, %ymm0, %ymm0
vmovdqa -64(%r8), %ymm10
vshufps $0xdd, %ymm2, %ymm0, %ymm0
vpmuldq -64(%r9), %ymm10, %ymm2
vmovdqa -32(%r8), %ymm10
vpmuldq -32(%r9), %ymm10, %ymm4
vmovdqa 1056(%r8), %ymm10
vpmuldq 960(%r9), %ymm10, %ymm12
vmovdqa 1088(%r8), %ymm10
vmovshdup %ymm10, %ymm11
vpaddq %ymm13, %ymm3, %ymm3
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq 992(%r9), %ymm10, %ymm12
vmovshdup 992(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
vmovshdup 2176(%r8), %ymm11
vmovdqa 2176(%r8), %ymm10
vpaddq %ymm13, %ymm5, %ymm5
vpmuldq 1988(%r9), %ymm11, %ymm13
vmovshdup 2016(%r9), %ymm11
vpaddq %ymm12, %ymm4, %ymm4
vpmuldq 1984(%r9), %ymm10, %ymm12
vmovdqa 2208(%r8), %ymm10
vpaddq %ymm13, %ymm3, %ymm3
vpmuldq 2212(%r8), %ymm11, %ymm13
vmovdqu 3300(%r8), %ymm11
vpaddq %ymm13, %ymm5, %ymm5
vpmuldq 3012(%r9), %ymm11, %ymm13
vpaddq %ymm13, %ymm3, %ymm3
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq 2016(%r9), %ymm10, %ymm12
vmovdqa 3296(%r8), %ymm10
vpaddq %ymm12, %ymm4, %ymm4
vpmuldq 3008(%r9), %ymm10, %ymm12
vmovdqa 3328(%r8), %ymm10
vmovshdup %ymm10, %ymm11
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq 3040(%r9), %ymm10, %ymm12
vmovshdup 3040(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
vpmuldq %ymm3, %ymm14, %ymm11
vpmuldq %ymm2, %ymm14, %ymm10
vpmuldq %ymm10, %ymm15, %ymm10
vpmuldq %ymm11, %ymm15, %ymm11
vpsubd %ymm10, %ymm2, %ymm2
vmovdqa 0(%r8), %ymm10
vpsubd %ymm11, %ymm3, %ymm3
vmovshdup 0(%r8), %ymm11
vpaddq %ymm13, %ymm5, %ymm5
vpmuldq %ymm5, %ymm14, %ymm13
vpmuldq %ymm13, %ymm15, %ymm13
vpsubd %ymm13, %ymm5, %ymm5
vshufps $0xdd, %ymm5, %ymm3, %ymm3
vpmuldq 4(%r9), %ymm11, %ymm5
vmovshdup 32(%r9), %ymm11
vpmuldq 36(%r8), %ymm11, %ymm7
vmovdqu 1124(%r8), %ymm11
vpmuldq 1028(%r9), %ymm11, %ymm13
vpaddq %ymm12, %ymm4, %ymm4
vpmuldq %ymm4, %ymm14, %ymm12
vpmuldq %ymm12, %ymm15, %ymm12
vpsubd %ymm12, %ymm4, %ymm4
vshufps $0xdd, %ymm4, %ymm2, %ymm2
vpmuldq 0(%r9), %ymm10, %ymm4
vmovdqa 32(%r8), %ymm10
vpmuldq 32(%r9), %ymm10, %ymm6
vmovdqa 1120(%r8), %ymm10
vpmuldq 1024(%r9), %ymm10, %ymm12
vmovdqa 1152(%r8), %ymm10
vmovshdup %ymm10, %ymm11
vpaddq %ymm13, %ymm5, %ymm5
vpaddq %ymm12, %ymm4, %ymm4
vpmuldq 1056(%r9), %ymm10, %ymm12
vmovshdup 1056(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
vmovshdup 2240(%r8), %ymm11
vmovdqa 2240(%r8), %ymm10
vpaddq %ymm13, %ymm7, %ymm7
vpmuldq 2052(%r9), %ymm11, %ymm13
vmovshdup 2080(%r9), %ymm11
vpaddq %ymm13, %ymm5, %ymm5
vpmuldq 2276(%r8), %ymm11, %ymm13
vmovdqu 3364(%r8), %ymm11
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 2048(%r9), %ymm10, %ymm12
vmovdqa 2272(%r8), %ymm10
vpaddq %ymm13, %ymm7, %ymm7
vpmuldq 3076(%r9), %ymm11, %ymm13
vpaddq %ymm13, %ymm5, %ymm5
vpaddq %ymm12, %ymm4, %ymm4
vpmuldq 2080(%r9), %ymm10, %ymm12
vmovdqa 3360(%r8), %ymm10
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 3072(%r9), %ymm10, %ymm12
vmovdqa 3392(%r8), %ymm10
vmovshdup %ymm10, %ymm11
vpaddq %ymm12, %ymm4, %ymm4
vpmuldq 3104(%r9), %ymm10, %ymm12
vmovshdup 3104(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
vpmuldq %ymm5, %ymm14, %ymm11
vpmuldq %ymm4, %ymm14, %ymm10
vpmuldq %ymm11, %ymm15, %ymm11
vpsubd %ymm11, %ymm5, %ymm5
vmovshdup 64(%r8), %ymm11
vpaddq %ymm13, %ymm7, %ymm7
vpmuldq %ymm7, %ymm14, %ymm13
vpmuldq %ymm13, %ymm15, %ymm13
vpsubd %ymm13, %ymm7, %ymm7
vshufps $0xdd, %ymm7, %ymm5, %ymm5
vpmuldq 68(%r9), %ymm11, %ymm7
vpmuldq %ymm10, %ymm15, %ymm10
vpsubd %ymm10, %ymm4, %ymm4
vmovdqa 64(%r8), %ymm10
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq %ymm6, %ymm14, %ymm12
vpmuldq %ymm12, %ymm15, %ymm12
vpsubd %ymm12, %ymm6, %ymm6
vshufps $0xdd, %ymm6, %ymm4, %ymm4
vpmuldq 64(%r9), %ymm10, %ymm6
vmovdqa 96(%r8), %ymm10
vpmuldq 96(%r9), %ymm10, %ymm8
vmovshdup %ymm10, %ymm11
vmovshdup 96(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm9
vmovdqu 1188(%r8), %ymm11
vmovdqa 1184(%r8), %ymm10
vpmuldq 1092(%r9), %ymm11, %ymm13
vpmuldq 1088(%r9), %ymm10, %ymm12
vmovdqa 1216(%r8), %ymm10
vmovshdup %ymm10, %ymm11
vpaddq %ymm13, %ymm7, %ymm7
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 1120(%r9), %ymm10, %ymm12
vmovshdup 1120(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
vmovshdup 2304(%r8), %ymm11
vmovdqa 2304(%r8), %ymm10
vpaddq %ymm13, %ymm9, %ymm9
vpmuldq 2116(%r9), %ymm11, %ymm13
vpaddq %ymm13, %ymm7, %ymm7
vpaddq %ymm12, %ymm8, %ymm8
vpmuldq 2112(%r9), %ymm10, %ymm12
vmovdqa 2336(%r8), %ymm10
vmovshdup %ymm10, %ymm11
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 2144(%r9), %ymm10, %ymm12
vmovshdup 2144(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
vmovdqa 3424(%r8), %ymm10
vmovdqu 3428(%r8), %ymm11
vpaddq %ymm13, %ymm9, %ymm9
vpmuldq 3140(%r9), %ymm11, %ymm13
vmovshdup 3456(%r8), %ymm11
vpaddq %ymm13, %ymm7, %ymm7
vpaddq %ymm12, %ymm8, %ymm8
vpmuldq 3136(%r9), %ymm10, %ymm12
vmovdqa 3456(%r8), %ymm10
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 3168(%r9), %ymm10, %ymm12
vmovshdup 3168(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
vpmuldq %ymm6, %ymm14, %ymm10
vpmuldq %ymm7, %ymm14, %ymm11
vpmuldq %ymm10, %ymm15, %ymm10
vpsubd %ymm10, %ymm6, %ymm6
vshufps $0x88, %ymm3, %ymm1, %ymm10
vpmuldq %ymm11, %ymm15, %ymm11
vpsubd %ymm11, %ymm7, %ymm7
vpaddq %ymm13, %ymm9, %ymm9
vpmuldq %ymm9, %ymm14, %ymm13
vpmuldq %ymm13, %ymm15, %ymm13
vpsubd %ymm13, %ymm9, %ymm9
vshufps $0xdd, %ymm9, %ymm7, %ymm7
vshufps $0x88, %ymm2, %ymm0, %ymm9
vpaddq %ymm12, %ymm8, %ymm8
vpmuldq %ymm8, %ymm14, %ymm12
vmovdqa 1312(%rdx), %ymm14
vpmuldq %ymm12, %ymm15, %ymm12
vmovdqa 1280(%rdx), %ymm15
vpsubd %ymm12, %ymm8, %ymm8
vshufps $0xdd, %ymm8, %ymm6, %ymm6
vshufps $0xdd, %ymm2, %ymm0, %ymm8
vshufps $0xdd, %ymm6, %ymm4, %ymm11
vshufps $0x88, %ymm6, %ymm4, %ymm2
vperm2i128 $0x20, %ymm2, %ymm9, %ymm6
vperm2i128 $0x31, %ymm2, %ymm9, %ymm2
vshufps $0xdd, %ymm3, %ymm1, %ymm0
vshufps $0xdd, %ymm7, %ymm5, %ymm4
vshufps $0x88, %ymm7, %ymm5, %ymm3
vperm2i128 $0x20, %ymm3, %ymm10, %ymm7
vperm2i128 $0x31, %ymm3, %ymm10, %ymm1
vperm2i128 $0x20, %ymm11, %ymm8, %ymm3
vperm2i128 $0x31, %ymm11, %ymm8, %ymm5
vperm2i128 $0x20, %ymm4, %ymm0, %ymm8
vperm2i128 $0x31, %ymm4, %ymm0, %ymm0
vpsubd %ymm1, %ymm2, %ymm10
vpsubd %ymm8, %ymm3, %ymm9
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm7, %ymm6, %ymm4
vpxor %ymm15, %ymm4, %ymm4
vpmaddwd 320(%rsi), %ymm4, %ymm12
vpmaddwd 352(%rsi), %ymm4, %ymm4
vpaddd %ymm7, %ymm6, %ymm6
vpmaddwd 384(%rsi), %ymm9, %ymm7
vpsubd %ymm0, %ymm5, %ymm11
vpxor %ymm15, %ymm11, %ymm11
vpxor %ymm15, %ymm10, %ymm10
vpaddd %ymm1, %ymm2, %ymm1
vpmaddwd 512(%rsi), %ymm11, %ymm2
vpaddd %ymm8, %ymm3, %ymm3
vpmaddwd 448(%rsi), %ymm10, %ymm8
vpaddd %ymm0, %ymm5, %ymm0
vpmaddwd 416(%rsi), %ymm9, %ymm5
vpmaddwd 480(%rsi), %ymm10, %ymm9
vpmaddwd 544(%rsi), %ymm11, %ymm10
vpxor %ymm15, %ymm7, %ymm7
vpmaddwd %ymm14, %ymm7, %ymm7
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
vpaddd %ymm12, %ymm4, %ymm4
vmovdqa 192(%rsi), %ymm12
vpxor %ymm15, %ymm2, %ymm2
vpmaddwd %ymm14, %ymm2, %ymm2
vpaddd %ymm7, %ymm5, %ymm5
vpsubd %ymm3, %ymm6, %ymm7
vpaddd %ymm3, %ymm6, %ymm3
vmovdqa 256(%rsi), %ymm6
vpxor %ymm15, %ymm7, %ymm7
vpaddd %ymm2, %ymm10, %ymm2
vpsubd %ymm0, %ymm1, %ymm10
vpxor %ymm15, %ymm10, %ymm10
vpaddd %ymm0, %ymm1, %ymm0
vpmaddwd %ymm6, %ymm10, %ymm1
vpxor %ymm15, %ymm8, %ymm8
vpmaddwd %ymm14, %ymm8, %ymm8
vpaddd %ymm8, %ymm9, %ymm8
vpsubd %ymm5, %ymm4, %ymm9
vpaddd %ymm5, %ymm4, %ymm4
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm2, %ymm8, %ymm11
vpaddd %ymm2, %ymm8, %ymm2
vmovdqa 224(%rsi), %ymm8
vpmaddwd %ymm12, %ymm7, %ymm5
vpmaddwd %ymm12, %ymm9, %ymm12
vpxor %ymm15, %ymm11, %ymm11
vpmaddwd %ymm6, %ymm11, %ymm6
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
vpxor %ymm15, %ymm1, %ymm1
vpmaddwd %ymm14, %ymm1, %ymm1
vpxor %ymm15, %ymm5, %ymm5
vpmaddwd %ymm14, %ymm5, %ymm5
vpmaddwd %ymm8, %ymm7, %ymm7
vpmaddwd %ymm8, %ymm9, %ymm8
vmovdqa 288(%rsi), %ymm9
vpxor %ymm15, %ymm6, %ymm6
vpmaddwd %ymm14, %ymm6, %ymm6
vpaddd %ymm12, %ymm8, %ymm8
vmovdqa 128(%rsi), %ymm12
vpmaddwd %ymm9, %ymm10, %ymm10
vpmaddwd %ymm9, %ymm11, %ymm9
vpaddd %ymm1, %ymm10, %ymm1
vpaddd %ymm5, %ymm7, %ymm5
vpsubd %ymm0, %ymm3, %ymm7
vpxor %ymm15, %ymm7, %ymm7
vpaddd %ymm0, %ymm3, %ymm0
vpsubd %ymm1, %ymm5, %ymm10
vpaddd %ymm1, %ymm5, %ymm1
vpxor %ymm15, %ymm10, %ymm10
vpmaddwd %ymm12, %ymm10, %ymm5
vpmaddwd %ymm12, %ymm7, %ymm3
vpxor %ymm15, %ymm3, %ymm3
vpmaddwd %ymm14, %ymm3, %ymm3
vpaddd %ymm6, %ymm9, %ymm6
vpsubd %ymm2, %ymm4, %ymm9
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm6, %ymm8, %ymm11
vpxor %ymm15, %ymm11, %ymm11
vpaddd %ymm2, %ymm4, %ymm2
vpmaddwd %ymm12, %ymm9, %ymm4
vpaddd %ymm6, %ymm8, %ymm6
vmovdqa 160(%rsi), %ymm8
vpmaddwd %ymm12, %ymm11, %ymm12
vpmaddwd %ymm8, %ymm7, %ymm7
vpxor %ymm15, %ymm5, %ymm5
vpmaddwd %ymm14, %ymm5, %ymm5
vpmaddwd %ymm8, %ymm9, %ymm9
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
vpaddd %ymm3, %ymm7, %ymm3
vpunpckldq %ymm2, %ymm0, %ymm7
vpunpckhdq %ymm2, %ymm0, %ymm0
vpunpckldq %ymm6, %ymm1, %ymm2
vpunpckhdq %ymm6, %ymm1, %ymm1
vpmaddwd %ymm8, %ymm10, %ymm10
vpxor %ymm15, %ymm4, %ymm4
vpmaddwd %ymm14, %ymm4, %ymm4
vpmaddwd %ymm8, %ymm11, %ymm8
vpaddd %ymm12, %ymm8, %ymm8
vpaddd %ymm5, %ymm10, %ymm5
vpaddd %ymm4, %ymm9, %ymm4
vpunpckldq %ymm4, %ymm3, %ymm6
vpunpckhdq %ymm4, %ymm3, %ymm3
vpunpckldq %ymm8, %ymm5, %ymm4
vpunpckhdq %ymm8, %ymm5, %ymm5
vpunpcklqdq %ymm2, %ymm7, %ymm8
vpunpckhqdq %ymm2, %ymm7, %ymm2
vpunpcklqdq %ymm1, %ymm0, %ymm7
vpunpckhqdq %ymm1, %ymm0, %ymm0
vpunpcklqdq %ymm4, %ymm6, %ymm1
vpunpckhqdq %ymm4, %ymm6, %ymm4
vpunpcklqdq %ymm5, %ymm3, %ymm6
vpunpckhqdq %ymm5, %ymm3, %ymm3
vperm2i128 $0x20, %ymm1, %ymm8, %ymm5
vperm2i128 $0x31, %ymm1, %ymm8, %ymm1
vperm2i128 $0x20, %ymm4, %ymm2, %ymm8
vperm2i128 $0x31, %ymm4, %ymm2, %ymm2
vperm2i128 $0x20, %ymm6, %ymm7, %ymm4
vperm2i128 $0x31, %ymm6, %ymm7, %ymm6
vperm2i128 $0x20, %ymm3, %ymm0, %ymm7
vperm2i128 $0x31, %ymm3, %ymm0, %ymm0
vpsubd %ymm7, %ymm4, %ymm9
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm0, %ymm6, %ymm11
vpaddd %ymm0, %ymm6, %ymm0
vpmaddwd -32(%rsi), %ymm9, %ymm6
vpsubd %ymm2, %ymm1, %ymm10
vpxor %ymm15, %ymm10, %ymm10
vpsubd %ymm8, %ymm5, %ymm3
vpxor %ymm15, %ymm3, %ymm3
vpmaddwd -128(%rsi), %ymm3, %ymm12
vpmaddwd -96(%rsi), %ymm3, %ymm3
vpaddd %ymm8, %ymm5, %ymm5
vpmaddwd -64(%rsi), %ymm9, %ymm8
vpmaddwd 32(%rsi), %ymm10, %ymm9
vpaddd %ymm7, %ymm4, %ymm4
vpmaddwd 0(%rsi), %ymm10, %ymm7
vpaddd %ymm2, %ymm1, %ymm1
vpxor %ymm15, %ymm11, %ymm11
vpmaddwd 96(%rsi), %ymm11, %ymm10
vpmaddwd 64(%rsi), %ymm11, %ymm2
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
vpaddd %ymm12, %ymm3, %ymm3
vpbroadcastd -160(%rsi), %ymm12
vpxor %ymm15, %ymm7, %ymm7
vpmaddwd %ymm14, %ymm7, %ymm7
vpaddd %ymm7, %ymm9, %ymm7
vpxor %ymm15, %ymm8, %ymm8
vpmaddwd %ymm14, %ymm8, %ymm8
vpaddd %ymm8, %ymm6, %ymm6
vpsubd %ymm6, %ymm3, %ymm9
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm4, %ymm5, %ymm8
vpaddd %ymm6, %ymm3, %ymm3
vpxor %ymm15, %ymm8, %ymm8
vpaddd %ymm4, %ymm5, %ymm4
vpbroadcastd -152(%rsi), %ymm5
vpmaddwd %ymm12, %ymm8, %ymm6
vpmaddwd %ymm12, %ymm9, %ymm12
vpxor %ymm15, %ymm6, %ymm6
vpmaddwd %ymm14, %ymm6, %ymm6
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
vpxor %ymm15, %ymm2, %ymm2
vpmaddwd %ymm14, %ymm2, %ymm2
vpaddd %ymm2, %ymm10, %ymm2
vpsubd %ymm0, %ymm1, %ymm10
vpxor %ymm15, %ymm10, %ymm10
vpaddd %ymm0, %ymm1, %ymm0
vpmaddwd %ymm5, %ymm10, %ymm1
vpsubd %ymm2, %ymm7, %ymm11
vpaddd %ymm2, %ymm7, %ymm2
vpbroadcastd -156(%rsi), %ymm7
vpxor %ymm15, %ymm11, %ymm11
vpmaddwd %ymm5, %ymm11, %ymm5
vpxor %ymm15, %ymm5, %ymm5
vpmaddwd %ymm14, %ymm5, %ymm5
vpxor %ymm15, %ymm1, %ymm1
vpmaddwd %ymm14, %ymm1, %ymm1
vpmaddwd %ymm7, %ymm8, %ymm8
vpmaddwd %ymm7, %ymm9, %ymm7
vpbroadcastd -148(%rsi), %ymm9
vmovdqa %ymm3, -96(%r8)
vpmaddwd %ymm9, %ymm10, %ymm10
vmovdqa %ymm4, -128(%r8)
vpaddd %ymm6, %ymm8, %ymm6
vmovdqa %ymm6, -64(%r8)
vmovdqa %ymm0, 0(%r8)
vpmaddwd %ymm9, %ymm11, %ymm9
vpaddd %ymm5, %ymm9, %ymm5
vmovdqa %ymm2, 32(%r8)
vmovdqa %ymm5, 96(%r8)
vpaddd %ymm12, %ymm7, %ymm7
vmovdqa %ymm7, -32(%r8)
vpaddd %ymm1, %ymm10, %ymm1
vmovdqa %ymm1, 64(%r8)
decq 2000(%rsp)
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
.globl nb_inv_1
nb_inv_1:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 2000(%rsp)
leaq 4096(%rdi), %r8
leaq 8192(%rdi), %r9
leaq 12288(%rdi), %rdx
leaq 16384(%rdi), %rsi
1:
vmovdqa 1248(%rdx), %ymm15
vmovshdup -128(%r8), %ymm11
vmovdqa 1216(%rdx), %ymm14
movq 936(%rsp), %r13
vmovdqa -128(%r8), %ymm10
vpmuldq -128(%r9), %ymm10, %ymm0
vmovdqa -96(%r8), %ymm10
xorq %rax, %r13
vpmuldq -96(%r9), %ymm10, %ymm2
vmovdqa 992(%r8), %ymm10
rorxq $63, %r13, %r13
vpmuldq 896(%r9), %ymm10, %ymm12
vmovdqa 1024(%r8), %ymm10
vpmuldq -124(%r9), %ymm11, %ymm1
movq 984(%rsp), %r12
vmovshdup -96(%r9), %ymm11
vpmuldq -92(%r8), %ymm11, %ymm3
vmovdqu 996(%r8), %ymm11
xorq %r14, %r12
vpmuldq 900(%r9), %ymm11, %ymm13
vmovshdup %ymm10, %ymm11
rorxq $58, %r12, %r12
vpaddq %ymm12, %ymm0, %ymm0
vpmuldq 928(%r9), %ymm10, %ymm12
vmovshdup 928(%r9), %ymm10
movq 1032(%rsp), %rcx
vpaddq %ymm13, %ymm1, %ymm1
vpmuldq %ymm10, %ymm11, %ymm13
vmovshdup 2112(%r8), %ymm11
xorq %r15, %rcx
vmovdqa 2112(%r8), %ymm10
vpaddq %ymm12, %ymm2, %ymm2
rorxq $39, %rcx, %rcx
vpmuldq 1920(%r9), %ymm10, %ymm12
vmovdqa 2144(%r8), %ymm10
vpaddq %ymm13, %ymm3, %ymm3
movq 1080(%rsp), %rdi
vpmuldq 1924(%r9), %ymm11, %ymm13
vmovshdup 1952(%r9), %ymm11
vpaddq %ymm13, %ymm1, %ymm1
xorq %r10, %rdi
vpmuldq 2148(%r8), %ymm11, %ymm13
vmovdqu 3236(%r8), %ymm11
rorxq $56, %rdi, %rdi
vpaddq %ymm12, %ymm0, %ymm0
vpmuldq 1952(%r9), %ymm10, %ymm12
vmovdqa 3232(%r8), %ymm10
movq 1088(%rsp), %rbp
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq 2944(%r9), %ymm10, %ymm12
vmovdqa 3264(%r8), %ymm10
xorq %rbx, %rbp
vpaddq %ymm12, %ymm0, %ymm0
vpmuldq 2976(%r9), %ymm10, %ymm12
rorxq $46, %rbp, %rbp
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq %ymm2, %ymm14, %ymm12
vpmuldq %ymm12, %ymm15, %ymm12
andnq %rcx, %r12, %r11
vpsubd %ymm12, %ymm2, %ymm2
vpaddq %ymm13, %ymm3, %ymm3
vpmuldq 2948(%r9), %ymm11, %ymm13
xorq %r13, %r11
vmovshdup %ymm10, %ymm11
vmovshdup 2976(%r9), %ymm10
movq %r11, 1208(%rsp)
vpaddq %ymm13, %ymm1, %ymm1
vpmuldq %ymm10, %ymm11, %ymm13
vpmuldq %ymm1, %ymm14, %ymm11
andnq %rdi, %rcx, %r11
vpmuldq %ymm0, %ymm14, %ymm10
vpmuldq %ymm10, %ymm15, %ymm10
vpmuldq %ymm11, %ymm15, %ymm11
xorq %r12, %r11
vpaddq %ymm13, %ymm3, %ymm3
vpmuldq %ymm3, %ymm14, %ymm13
movq %r11, 1216(%rsp)
vpsubd %ymm11, %ymm1, %ymm1
vmovshdup -64(%r8), %ymm11
vpmuldq %ymm13, %ymm15, %ymm13
andnq %rbp, %rdi, %r11
vpsubd %ymm13, %ymm3, %ymm3
vshufps $0xdd, %ymm3, %ymm1, %ymm1
xorq %rcx, %r11
vpmuldq -60(%r9), %ymm11, %ymm3
vmovshdup -32(%r9), %ymm11
vpmuldq -28(%r8), %ymm11, %ymm5
movq %r11, 1224(%rsp)
vmovdqu 1060(%r8), %ymm11
vpmuldq 964(%r9), %ymm11, %ymm13
vpsubd %ymm10, %ymm0, %ymm0
andnq %r13, %rbp, %r11
vmovdqa -64(%r8), %ymm10
vshufps $0xdd, %ymm2, %ymm0, %ymm0
xorq %rdi, %r11
vpmuldq -64(%r9), %ymm10, %ymm2
vmovdqa -32(%r8), %ymm10
vpmuldq -32(%r9), %ymm10, %ymm4
movq %r11, 1232(%rsp)
vmovdqa 1056(%r8), %ymm10
vpmuldq 960(%r9), %ymm10, %ymm12
vmovdqa 1088(%r8), %ymm10
andnq %r12, %r13, %r11
vmovshdup %ymm10, %ymm11
vpaddq %ymm13, %ymm3, %ymm3
xorq %rbp, %r11
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq 992(%r9), %ymm10, %ymm12
vmovshdup 992(%r9), %ymm10
movq %r11, 1240(%rsp)
vpmuldq %ymm10, %ymm11, %ymm13
vmovshdup 2176(%r8), %ymm11
vmovdqa 2176(%r8), %ymm10
movq 960(%rsp), %r13
vpaddq %ymm13, %ymm5, %ymm5
vpmuldq 1988(%r9), %ymm11, %ymm13
xorq %r10, %r13
vmovshdup 2016(%r9), %ymm11
vpaddq %ymm12, %ymm4, %ymm4
vpmuldq 1984(%r9), %ymm10, %ymm12
rorxq $37, %r13, %r13
vmovdqa 2208(%r8), %ymm10
vpaddq %ymm13, %ymm3, %ymm3
vpmuldq 2212(%r8), %ymm11, %ymm13
movq 968(%rsp), %r12
vmovdqu 3300(%r8), %ymm11
vpaddq %ymm13, %ymm5, %ymm5
xorq %rbx, %r12
vpmuldq 3012(%r9), %ymm11, %ymm13
vpaddq %ymm13, %ymm3, %ymm3
vpaddq %ymm12, %ymm2, %ymm2
rorxq $28, %r12, %r12
vpmuldq 2016(%r9), %ymm10, %ymm12
vmovdqa 3296(%r8), %ymm10
vpaddq %ymm12, %ymm4, %ymm4
movq 1016(%rsp), %rcx
vpmuldq 3008(%r9), %ymm10, %ymm12
vmovdqa 3328(%r8), %ymm10
xorq %rax, %rcx
vmovshdup %ymm10, %ymm11
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq 3040(%r9), %ymm10, %ymm12
rorxq $54, %rcx, %rcx
vmovshdup 3040(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
vpmuldq %ymm3, %ymm14, %ymm11
movq 1064(%rsp), %rdi
vpmuldq %ymm2, %ymm14, %ymm10
vpmuldq %ymm10, %ymm15, %ymm10
xorq %r14, %rdi
vpmuldq %ymm11, %ymm15, %ymm11
vpsubd %ymm10, %ymm2, %ymm2
vmovdqa 0(%r8), %ymm10
rorxq $49, %rdi, %rdi
vpsubd %ymm11, %ymm3, %ymm3
vmovshdup 0(%r8), %ymm11
vpaddq %ymm13, %ymm5, %ymm5
movq 1112(%rsp), %rbp
vpmuldq %ymm5, %ymm14, %ymm13
vpmuldq %ymm13, %ymm15, %ymm13
xorq %r15, %rbp
vpsubd %ymm13, %ymm5, %ymm5
vshufps $0xdd, %ymm5, %ymm3, %ymm3
vpmuldq 4(%r9), %ymm11, %ymm5
rorxq $8, %rbp, %rbp
vmovshdup 32(%r9), %ymm11
vpmuldq 36(%r8), %ymm11, %ymm7
andnq %rcx, %r12, %r11
vmovdqu 1124(%r8), %ymm11
vpmuldq 1028(%r9), %ymm11, %ymm13
vpaddq %ymm12, %ymm4, %ymm4
xorq %r13, %r11
vpmuldq %ymm4, %ymm14, %ymm12
vpmuldq %ymm12, %ymm15, %ymm12
vpsubd %ymm12, %ymm4, %ymm4
movq %r11, 1248(%rsp)
vshufps $0xdd, %ymm4, %ymm2, %ymm2
vpmuldq 0(%r9), %ymm10, %ymm4
andnq %rdi, %rcx, %r11
vmovdqa 32(%r8), %ymm10
vpmuldq 32(%r9), %ymm10, %ymm6
vmovdqa 1120(%r8), %ymm10
xorq %r12, %r11
vpmuldq 1024(%r9), %ymm10, %ymm12
vmovdqa 1152(%r8), %ymm10
vmovshdup %ymm10, %ymm11
movq %r11, 1256(%rsp)
vpaddq %ymm13, %ymm5, %ymm5
vpaddq %ymm12, %ymm4, %ymm4
andnq %rbp, %rdi, %r11
vpmuldq 1056(%r9), %ymm10, %ymm12
vmovshdup 1056(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
xorq %rcx, %r11
vmovshdup 2240(%r8), %ymm11
vmovdqa 2240(%r8), %ymm10
vpaddq %ymm13, %ymm7, %ymm7
movq %r11, 1264(%rsp)
vpmuldq 2052(%r9), %ymm11, %ymm13
vmovshdup 2080(%r9), %ymm11
andnq %r13, %rbp, %r11
vpaddq %ymm13, %ymm5, %ymm5
vpmuldq 2276(%r8), %ymm11, %ymm13
vmovdqu 3364(%r8), %ymm11
xorq %rdi, %r11
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 2048(%r9), %ymm10, %ymm12
vmovdqa 2272(%r8), %ymm10
movq %r11, 1272(%rsp)
vpaddq %ymm13, %ymm7, %ymm7
vpmuldq 3076(%r9), %ymm11, %ymm13
andnq %r12, %r13, %r11
vpaddq %ymm13, %ymm5, %ymm5
vpaddq %ymm12, %ymm4, %ymm4
vpmuldq 2080(%r9), %ymm10, %ymm12
xorq %rbp, %r11
vmovdqa 3360(%r8), %ymm10
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 3072(%r9), %ymm10, %ymm12
movq %r11, 1280(%rsp)
vmovdqa 3392(%r8), %ymm10
vmovshdup %ymm10, %ymm11
xorq 944(%rsp), %r14
vpaddq %ymm12, %ymm4, %ymm4
vpmuldq 3104(%r9), %ymm10, %ymm12
vmovshdup 3104(%r9), %ymm10
rorxq $2, %r14, %r14
vpmuldq %ymm10, %ymm11, %ymm13
vpmuldq %ymm5, %ymm14, %ymm11
vpmuldq %ymm4, %ymm14, %ymm10
xorq 992(%rsp), %r15
vpmuldq %ymm11, %ymm15, %ymm11
vpsubd %ymm11, %ymm5, %ymm5
rorxq $9, %r15, %r15
vmovshdup 64(%r8), %ymm11
vpaddq %ymm13, %ymm7, %ymm7
vpmuldq %ymm7, %ymm14, %ymm13
xorq 1040(%rsp), %r10
vpmuldq %ymm13, %ymm15, %ymm13
vpsubd %ymm13, %ymm7, %ymm7
rorxq $25, %r10, %r10
vshufps $0xdd, %ymm7, %ymm5, %ymm5
vpmuldq 68(%r9), %ymm11, %ymm7
vpmuldq %ymm10, %ymm15, %ymm10
xorq 1048(%rsp), %rbx
vpsubd %ymm10, %ymm4, %ymm4
vmovdqa 64(%r8), %ymm10
vpaddq %ymm12, %ymm6, %ymm6
rorxq $23, %rbx, %r11
vpmuldq %ymm6, %ymm14, %ymm12
vpmuldq %ymm12, %ymm15, %ymm12
xorq 1096(%rsp), %rax
vpsubd %ymm12, %ymm6, %ymm6
vshufps $0xdd, %ymm6, %ymm4, %ymm4
vpmuldq 64(%r9), %ymm10, %ymm6
rorxq $62, %rax, %rax
vmovdqa 96(%r8), %ymm10
vpmuldq 96(%r9), %ymm10, %ymm8
vmovshdup %ymm10, %ymm11
andnq %r10, %r15, %r13
vmovshdup 96(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm9
xorq %r14, %r13
vmovdqu 1188(%r8), %ymm11
vmovdqa 1184(%r8), %ymm10
vpmuldq 1092(%r9), %ymm11, %ymm13
movq %r13, 1288(%rsp)
vpmuldq 1088(%r9), %ymm10, %ymm12
vmovdqa 1216(%r8), %ymm10
vmovshdup %ymm10, %ymm11
andnq %r11, %r10, %r12
vpaddq %ymm13, %ymm7, %ymm7
vpaddq %ymm12, %ymm6, %ymm6
xorq %r15, %r12
vpmuldq 1120(%r9), %ymm10, %ymm12
vmovshdup 1120(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
movq %r12, 1296(%rsp)
vmovshdup 2304(%r8), %ymm11
vmovdqa 2304(%r8), %ymm10
vpaddq %ymm13, %ymm9, %ymm9
andnq %rax, %r11, %rcx
vpmuldq 2116(%r9), %ymm11, %ymm13
vpaddq %ymm13, %ymm7, %ymm7
xorq %r10, %rcx
vpaddq %ymm12, %ymm8, %ymm8
vpmuldq 2112(%r9), %ymm10, %ymm12
vmovdqa 2336(%r8), %ymm10
movq %rcx, 1304(%rsp)
vmovshdup %ymm10, %ymm11
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 2144(%r9), %ymm10, %ymm12
andnq %r14, %rax, %rdi
vmovshdup 2144(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
xorq %r11, %rdi
vmovdqa 3424(%r8), %ymm10
vmovdqu 3428(%r8), %ymm11
vpaddq %ymm13, %ymm9, %ymm9
movq %rdi, 1312(%rsp)
vpmuldq 3140(%r9), %ymm11, %ymm13
vmovshdup 3456(%r8), %ymm11
vpaddq %ymm13, %ymm7, %ymm7
andnq %r15, %r14, %rbp
vpaddq %ymm12, %ymm8, %ymm8
vpmuldq 3136(%r9), %ymm10, %ymm12
xorq %rax, %rbp
vmovdqa 3456(%r8), %ymm10
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 3168(%r9), %ymm10, %ymm12
movq %rbp, 1320(%rsp)
vmovshdup 3168(%r9), %ymm10
vpmuldq %ymm10, %ymm11, %ymm13
vpmuldq %ymm6, %ymm14, %ymm10
xorq 928(%rsp), %r13
vpmuldq %ymm7, %ymm14, %ymm11
vpmuldq %ymm10, %ymm15, %ymm10
xorq 968(%rsp), %r13
vpsubd %ymm10, %ymm6, %ymm6
vshufps $0x88, %ymm3, %ymm1, %ymm10
vpmuldq %ymm11, %ymm15, %ymm11
xorq 1008(%rsp), %r13
vpsubd %ymm11, %ymm7, %ymm7
vpaddq %ymm13, %ymm9, %ymm9
xorq 1048(%rsp), %r13
vpmuldq %ymm9, %ymm14, %ymm13
vpmuldq %ymm13, %ymm15, %ymm13
vpsubd %ymm13, %ymm9, %ymm9
xorq 936(%rsp), %r12
vshufps $0xdd, %ymm9, %ymm7, %ymm7
vshufps $0x88, %ymm2, %ymm0, %ymm9
vpaddq %ymm12, %ymm8, %ymm8
xorq 976(%rsp), %r12
vpmuldq %ymm8, %ymm14, %ymm12
vmovdqa 1312(%rdx), %ymm14
xorq 1016(%rsp), %r12
vpmuldq %ymm12, %ymm15, %ymm12
vmovdqa 1280(%rdx), %ymm15
vpsubd %ymm12, %ymm8, %ymm8
xorq 1056(%rsp), %r12
vshufps $0xdd, %ymm8, %ymm6, %ymm6
vshufps $0xdd, %ymm2, %ymm0, %ymm8
vshufps $0xdd, %ymm6, %ymm4, %ymm11
xorq 944(%rsp), %rcx
vshufps $0x88, %ymm6, %ymm4, %ymm2
vperm2i128 $0x20, %ymm2, %ymm9, %ymm6
xorq 984(%rsp), %rcx
vperm2i128 $0x31, %ymm2, %ymm9, %ymm2
vshufps $0xdd, %ymm3, %ymm1, %ymm0
vshufps $0xdd, %ymm7, %ymm5, %ymm4
xorq 1024(%rsp), %rcx
vshufps $0x88, %ymm7, %ymm5, %ymm3
vperm2i128 $0x20, %ymm3, %ymm10, %ymm7
vperm2i128 $0x31, %ymm3, %ymm10, %ymm1
xorq 1064(%rsp), %rcx
vperm2i128 $0x20, %ymm11, %ymm8, %ymm3
vperm2i128 $0x31, %ymm11, %ymm8, %ymm5
xorq 952(%rsp), %rdi
vperm2i128 $0x20, %ymm4, %ymm0, %ymm8
vperm2i128 $0x31, %ymm4, %ymm0, %ymm0
vpsubd %ymm1, %ymm2, %ymm10
xorq 992(%rsp), %rdi
vpsubd %ymm8, %ymm3, %ymm9
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm7, %ymm6, %ymm4
xorq 1032(%rsp), %rdi
vpxor %ymm15, %ymm4, %ymm4
vpmaddwd 320(%rsi), %ymm4, %ymm12
xorq 1072(%rsp), %rdi
vpmaddwd 352(%rsi), %ymm4, %ymm4
vpaddd %ymm7, %ymm6, %ymm6
vpmaddwd 384(%rsi), %ymm9, %ymm7
xorq 960(%rsp), %rbp
vpsubd %ymm0, %ymm5, %ymm11
vpxor %ymm15, %ymm11, %ymm11
vpxor %ymm15, %ymm10, %ymm10
xorq 1000(%rsp), %rbp
vpaddd %ymm1, %ymm2, %ymm1
vpmaddwd 512(%rsi), %ymm11, %ymm2
xorq 1040(%rsp), %rbp
vpaddd %ymm8, %ymm3, %ymm3
vpmaddwd 448(%rsi), %ymm10, %ymm8
vpaddd %ymm0, %ymm5, %ymm0
xorq 1080(%rsp), %rbp
vpmaddwd 416(%rsi), %ymm9, %ymm5
vpmaddwd 480(%rsi), %ymm10, %ymm9
vpmaddwd 544(%rsi), %ymm11, %ymm10
rorxq $63, %r12, %rbx
vpxor %ymm15, %ymm7, %ymm7
vpmaddwd %ymm14, %ymm7, %ymm7
xorq %rbp, %rbx
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
vpaddd %ymm12, %ymm4, %ymm4
rorxq $63, %rcx, %rax
vmovdqa 192(%rsi), %ymm12
vpxor %ymm15, %ymm2, %ymm2
vpmaddwd %ymm14, %ymm2, %ymm2
xorq %r13, %rax
vpaddd %ymm7, %ymm5, %ymm5
vpsubd %ymm3, %ymm6, %ymm7
rorxq $63, %rdi, %r14
vpaddd %ymm3, %ymm6, %ymm3
vmovdqa 256(%rsi), %ymm6
vpxor %ymm15, %ymm7, %ymm7
xorq %r12, %r14
vpaddd %ymm2, %ymm10, %ymm2
vpsubd %ymm0, %ymm1, %ymm10
rorxq $63, %rbp, %r15
vpxor %ymm15, %ymm10, %ymm10
vpaddd %ymm0, %ymm1, %ymm0
vpmaddwd %ymm6, %ymm10, %ymm1
xorq %rcx, %r15
vpxor %ymm15, %ymm8, %ymm8
vpmaddwd %ymm14, %ymm8, %ymm8
vpaddd %ymm8, %ymm9, %ymm8
rorxq $63, %r13, %r10
vpsubd %ymm5, %ymm4, %ymm9
vpaddd %ymm5, %ymm4, %ymm4
xorq %rdi, %r10
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm2, %ymm8, %ymm11
vpaddd %ymm2, %ymm8, %ymm2
movq 928(%rsp), %r13
vmovdqa 224(%rsi), %ymm8
vpmaddwd %ymm12, %ymm7, %ymm5
vpmaddwd %ymm12, %ymm9, %ymm12
xorq %rbx, %r13
vpxor %ymm15, %ymm11, %ymm11
vpmaddwd %ymm6, %ymm11, %ymm6
movq 976(%rsp), %r12
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
vpxor %ymm15, %ymm1, %ymm1
xorq %rax, %r12
vpmaddwd %ymm14, %ymm1, %ymm1
vpxor %ymm15, %ymm5, %ymm5
vpmaddwd %ymm14, %ymm5, %ymm5
rorxq $20, %r12, %r12
vpmaddwd %ymm8, %ymm7, %ymm7
vpmaddwd %ymm8, %ymm9, %ymm8
movq 1024(%rsp), %rcx
vmovdqa 288(%rsi), %ymm9
vpxor %ymm15, %ymm6, %ymm6
vpmaddwd %ymm14, %ymm6, %ymm6
xorq %r14, %rcx
vpaddd %ymm12, %ymm8, %ymm8
vmovdqa 128(%rsi), %ymm12
vpmaddwd %ymm9, %ymm10, %ymm10
rorxq $21, %rcx, %rcx
vpmaddwd %ymm9, %ymm11, %ymm9
vpaddd %ymm1, %ymm10, %ymm1
movq 1072(%rsp), %rdi
vpaddd %ymm5, %ymm7, %ymm5
vpsubd %ymm0, %ymm3, %ymm7
vpxor %ymm15, %ymm7, %ymm7
xorq %r15, %rdi
vpaddd %ymm0, %ymm3, %ymm0
vpsubd %ymm1, %ymm5, %ymm10
vpaddd %ymm1, %ymm5, %ymm1
rorxq $43, %rdi, %rdi
vpxor %ymm15, %ymm10, %ymm10
vpmaddwd %ymm12, %ymm10, %ymm5
movq 1120(%rsp), %rbp
vpmaddwd %ymm12, %ymm7, %ymm3
vpxor %ymm15, %ymm3, %ymm3
vpmaddwd %ymm14, %ymm3, %ymm3
xorq %r10, %rbp
vpaddd %ymm6, %ymm9, %ymm6
vpsubd %ymm2, %ymm4, %ymm9
vpxor %ymm15, %ymm9, %ymm9
rorxq $50, %rbp, %rbp
vpsubd %ymm6, %ymm8, %ymm11
vpxor %ymm15, %ymm11, %ymm11
andnq %rdi, %rcx, %r11
vpaddd %ymm2, %ymm4, %ymm2
vpmaddwd %ymm12, %ymm9, %ymm4
vpaddd %ymm6, %ymm8, %ymm6
xorq %r12, %r11
vmovdqa 160(%rsi), %ymm8
vpmaddwd %ymm12, %ymm11, %ymm12
movq %r11, 1136(%rsp)
vpmaddwd %ymm8, %ymm7, %ymm7
vpxor %ymm15, %ymm5, %ymm5
vpmaddwd %ymm14, %ymm5, %ymm5
andnq %rbp, %rdi, %r11
vpmaddwd %ymm8, %ymm9, %ymm9
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
xorq %rcx, %r11
vpaddd %ymm3, %ymm7, %ymm3
vpunpckldq %ymm2, %ymm0, %ymm7
movq %r11, 1144(%rsp)
vpunpckhdq %ymm2, %ymm0, %ymm0
vpunpckldq %ymm6, %ymm1, %ymm2
vpunpckhdq %ymm6, %ymm1, %ymm1
andnq %r13, %rbp, %r11
vpmaddwd %ymm8, %ymm10, %ymm10
vpxor %ymm15, %ymm4, %ymm4
vpmaddwd %ymm14, %ymm4, %ymm4
xorq %rdi, %r11
vpmaddwd %ymm8, %ymm11, %ymm8
vpaddd %ymm12, %ymm8, %ymm8
movq %r11, 1152(%rsp)
vpaddd %ymm5, %ymm10, %ymm5
vpaddd %ymm4, %ymm9, %ymm4
vpunpckldq %ymm4, %ymm3, %ymm6
andnq %r12, %r13, %r11
vpunpckhdq %ymm4, %ymm3, %ymm3
vpunpckldq %ymm8, %ymm5, %ymm4
vpunpckhdq %ymm8, %ymm5, %ymm5
xorq %rbp, %r11
vpunpcklqdq %ymm2, %ymm7, %ymm8
vpunpckhqdq %ymm2, %ymm7, %ymm2
movq %r11, 1160(%rsp)
vpunpcklqdq %ymm1, %ymm0, %ymm7
vpunpckhqdq %ymm1, %ymm0, %ymm0
vpunpcklqdq %ymm4, %ymm6, %ymm1
andnq %rcx, %r12, %r11
vpunpckhqdq %ymm4, %ymm6, %ymm4
vpunpcklqdq %ymm5, %ymm3, %ymm6
vpunpckhqdq %ymm5, %ymm3, %ymm3
xorq %r13, %r11
vperm2i128 $0x20, %ymm1, %ymm8, %ymm5
vperm2i128 $0x31, %ymm1, %ymm8, %ymm1
xorq mb_iota+64(%rip), %r11
vperm2i128 $0x20, %ymm4, %ymm2, %ymm8
vperm2i128 $0x31, %ymm4, %ymm2, %ymm2
vperm2i128 $0x20, %ymm6, %ymm7, %ymm4
movq %r11, 1128(%rsp)
vperm2i128 $0x31, %ymm6, %ymm7, %ymm6
vperm2i128 $0x20, %ymm3, %ymm0, %ymm7
vperm2i128 $0x31, %ymm3, %ymm0, %ymm0
movq 952(%rsp), %r13
vpsubd %ymm7, %ymm4, %ymm9
vpxor %ymm15, %ymm9, %ymm9
xorq %r15, %r13
vpsubd %ymm0, %ymm6, %ymm11
vpaddd %ymm0, %ymm6, %ymm0
vpmaddwd -32(%rsi), %ymm9, %ymm6
rorxq $36, %r13, %r13
vpsubd %ymm2, %ymm1, %ymm10
vpxor %ymm15, %ymm10, %ymm10
vpsubd %ymm8, %ymm5, %ymm3
movq 1000(%rsp), %r12
vpxor %ymm15, %ymm3, %ymm3
vpmaddwd -128(%rsi), %ymm3, %ymm12
xorq %r10, %r12
vpmaddwd -96(%rsi), %ymm3, %ymm3
vpaddd %ymm8, %ymm5, %ymm5
vpmaddwd -64(%rsi), %ymm9, %ymm8
rorxq $44, %r12, %r12
vpmaddwd 32(%rsi), %ymm10, %ymm9
vpaddd %ymm7, %ymm4, %ymm4
vpmaddwd 0(%rsi), %ymm10, %ymm7
movq 1008(%rsp), %rcx
vpaddd %ymm2, %ymm1, %ymm1
vpxor %ymm15, %ymm11, %ymm11
xorq %rbx, %rcx
vpmaddwd 96(%rsi), %ymm11, %ymm10
vpmaddwd 64(%rsi), %ymm11, %ymm2
vpxor %ymm15, %ymm12, %ymm12
rorxq $61, %rcx, %rcx
vpmaddwd %ymm14, %ymm12, %ymm12
vpaddd %ymm12, %ymm3, %ymm3
movq 1056(%rsp), %rdi
vpbroadcastd -160(%rsi), %ymm12
vpxor %ymm15, %ymm7, %ymm7
vpmaddwd %ymm14, %ymm7, %ymm7
xorq %rax, %rdi
vpaddd %ymm7, %ymm9, %ymm7
vpxor %ymm15, %ymm8, %ymm8
vpmaddwd %ymm14, %ymm8, %ymm8
rorxq $19, %rdi, %rdi
vpaddd %ymm8, %ymm6, %ymm6
vpsubd %ymm6, %ymm3, %ymm9
movq 1104(%rsp), %rbp
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm4, %ymm5, %ymm8
vpaddd %ymm6, %ymm3, %ymm3
xorq %r14, %rbp
vpxor %ymm15, %ymm8, %ymm8
vpaddd %ymm4, %ymm5, %ymm4
vpbroadcastd -152(%rsi), %ymm5
rorxq $3, %rbp, %rbp
vpmaddwd %ymm12, %ymm8, %ymm6
vpmaddwd %ymm12, %ymm9, %ymm12
andnq %rcx, %r12, %r11
vpxor %ymm15, %ymm6, %ymm6
vpmaddwd %ymm14, %ymm6, %ymm6
vpxor %ymm15, %ymm12, %ymm12
xorq %r13, %r11
vpmaddwd %ymm14, %ymm12, %ymm12
vpxor %ymm15, %ymm2, %ymm2
vpmaddwd %ymm14, %ymm2, %ymm2
movq %r11, 1168(%rsp)
vpaddd %ymm2, %ymm10, %ymm2
vpsubd %ymm0, %ymm1, %ymm10
andnq %rdi, %rcx, %r11
vpxor %ymm15, %ymm10, %ymm10
vpaddd %ymm0, %ymm1, %ymm0
vpmaddwd %ymm5, %ymm10, %ymm1
xorq %r12, %r11
vpsubd %ymm2, %ymm7, %ymm11
vpaddd %ymm2, %ymm7, %ymm2
vpbroadcastd -156(%rsi), %ymm7
movq %r11, 1176(%rsp)
vpxor %ymm15, %ymm11, %ymm11
vpmaddwd %ymm5, %ymm11, %ymm5
andnq %rbp, %rdi, %r11
vpxor %ymm15, %ymm5, %ymm5
vpmaddwd %ymm14, %ymm5, %ymm5
vpxor %ymm15, %ymm1, %ymm1
xorq %rcx, %r11
vpmaddwd %ymm14, %ymm1, %ymm1
vpmaddwd %ymm7, %ymm8, %ymm8
vpmaddwd %ymm7, %ymm9, %ymm7
movq %r11, 1184(%rsp)
vpbroadcastd -148(%rsi), %ymm9
vmovdqa %ymm3, -96(%r8)
andnq %r13, %rbp, %r11
vpmaddwd %ymm9, %ymm10, %ymm10
vmovdqa %ymm4, -128(%r8)
vpaddd %ymm6, %ymm8, %ymm6
xorq %rdi, %r11
vmovdqa %ymm6, -64(%r8)
vmovdqa %ymm0, 0(%r8)
vpmaddwd %ymm9, %ymm11, %ymm9
movq %r11, 1192(%rsp)
vpaddd %ymm5, %ymm9, %ymm5
vmovdqa %ymm2, 32(%r8)
andnq %r12, %r13, %r11
vmovdqa %ymm5, 96(%r8)
vpaddd %ymm12, %ymm7, %ymm7
vmovdqa %ymm7, -32(%r8)
xorq %rbp, %r11
vpaddd %ymm1, %ymm10, %ymm1
vmovdqa %ymm1, 64(%r8)
movq %r11, 1200(%rsp)
decq 2000(%rsp)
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
.globl nb_inv_2
nb_inv_2:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 2000(%rsp)
leaq 4096(%rdi), %r8
leaq 8192(%rdi), %r9
leaq 12288(%rdi), %rdx
leaq 16384(%rdi), %rsi
1:
vmovdqa 1248(%rdx), %ymm15
vmovshdup -128(%r8), %ymm11
movq 936(%rsp), %r13
vmovdqa 1216(%rdx), %ymm14
xorq %rax, %r13
vmovdqa -128(%r8), %ymm10
rorxq $63, %r13, %r13
vpmuldq -128(%r9), %ymm10, %ymm0
vmovdqa -96(%r8), %ymm10
movq 984(%rsp), %r12
vpmuldq -96(%r9), %ymm10, %ymm2
xorq %r14, %r12
vmovdqa 992(%r8), %ymm10
rorxq $58, %r12, %r12
vpmuldq 896(%r9), %ymm10, %ymm12
vmovdqa 1024(%r8), %ymm10
movq 1032(%rsp), %rcx
vpmuldq -124(%r9), %ymm11, %ymm1
xorq %r15, %rcx
vmovshdup -96(%r9), %ymm11
rorxq $39, %rcx, %rcx
vpmuldq -92(%r8), %ymm11, %ymm3
vmovdqu 996(%r8), %ymm11
movq 1080(%rsp), %rdi
vpmuldq 900(%r9), %ymm11, %ymm13
xorq %r10, %rdi
vmovshdup %ymm10, %ymm11
rorxq $56, %rdi, %rdi
vpaddq %ymm12, %ymm0, %ymm0
vpmuldq 928(%r9), %ymm10, %ymm12
movq 1088(%rsp), %rbp
vmovshdup 928(%r9), %ymm10
xorq %rbx, %rbp
vpaddq %ymm13, %ymm1, %ymm1
rorxq $46, %rbp, %rbp
vpmuldq %ymm10, %ymm11, %ymm13
vmovshdup 2112(%r8), %ymm11
andnq %rcx, %r12, %r11
vmovdqa 2112(%r8), %ymm10
xorq %r13, %r11
vpaddq %ymm12, %ymm2, %ymm2
movq %r11, 1208(%rsp)
vpmuldq 1920(%r9), %ymm10, %ymm12
vmovdqa 2144(%r8), %ymm10
andnq %rdi, %rcx, %r11
vpaddq %ymm13, %ymm3, %ymm3
xorq %r12, %r11
vpmuldq 1924(%r9), %ymm11, %ymm13
movq %r11, 1216(%rsp)
vmovshdup 1952(%r9), %ymm11
vpaddq %ymm13, %ymm1, %ymm1
andnq %rbp, %rdi, %r11
vpmuldq 2148(%r8), %ymm11, %ymm13
xorq %rcx, %r11
vmovdqu 3236(%r8), %ymm11
movq %r11, 1224(%rsp)
vpaddq %ymm12, %ymm0, %ymm0
vpmuldq 1952(%r9), %ymm10, %ymm12
andnq %r13, %rbp, %r11
vmovdqa 3232(%r8), %ymm10
xorq %rdi, %r11
vpaddq %ymm12, %ymm2, %ymm2
movq %r11, 1232(%rsp)
vpmuldq 2944(%r9), %ymm10, %ymm12
vmovdqa 3264(%r8), %ymm10
andnq %r12, %r13, %r11
vpaddq %ymm12, %ymm0, %ymm0
xorq %rbp, %r11
vpmuldq 2976(%r9), %ymm10, %ymm12
movq %r11, 1240(%rsp)
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq %ymm2, %ymm14, %ymm12
movq 960(%rsp), %r13
vpmuldq %ymm12, %ymm15, %ymm12
xorq %r10, %r13
vpsubd %ymm12, %ymm2, %ymm2
rorxq $37, %r13, %r13
vpaddq %ymm13, %ymm3, %ymm3
vpmuldq 2948(%r9), %ymm11, %ymm13
movq 968(%rsp), %r12
vmovshdup %ymm10, %ymm11
xorq %rbx, %r12
vmovshdup 2976(%r9), %ymm10
rorxq $28, %r12, %r12
vpaddq %ymm13, %ymm1, %ymm1
vpmuldq %ymm10, %ymm11, %ymm13
movq 1016(%rsp), %rcx
vpmuldq %ymm1, %ymm14, %ymm11
xorq %rax, %rcx
vpmuldq %ymm0, %ymm14, %ymm10
rorxq $54, %rcx, %rcx
vpmuldq %ymm10, %ymm15, %ymm10
vpmuldq %ymm11, %ymm15, %ymm11
movq 1064(%rsp), %rdi
vpaddq %ymm13, %ymm3, %ymm3
xorq %r14, %rdi
vpmuldq %ymm3, %ymm14, %ymm13
rorxq $49, %rdi, %rdi
vpsubd %ymm11, %ymm1, %ymm1
vmovshdup -64(%r8), %ymm11
movq 1112(%rsp), %rbp
vpmuldq %ymm13, %ymm15, %ymm13
xorq %r15, %rbp
vpsubd %ymm13, %ymm3, %ymm3
rorxq $8, %rbp, %rbp
vshufps $0xdd, %ymm3, %ymm1, %ymm1
andnq %rcx, %r12, %r11
vpmuldq -60(%r9), %ymm11, %ymm3
vmovshdup -32(%r9), %ymm11
xorq %r13, %r11
vpmuldq -28(%r8), %ymm11, %ymm5
movq %r11, 1248(%rsp)
vmovdqu 1060(%r8), %ymm11
andnq %rdi, %rcx, %r11
vpmuldq 964(%r9), %ymm11, %ymm13
vpsubd %ymm10, %ymm0, %ymm0
xorq %r12, %r11
vmovdqa -64(%r8), %ymm10
movq %r11, 1256(%rsp)
vshufps $0xdd, %ymm2, %ymm0, %ymm0
andnq %rbp, %rdi, %r11
vpmuldq -64(%r9), %ymm10, %ymm2
vmovdqa -32(%r8), %ymm10
xorq %rcx, %r11
vpmuldq -32(%r9), %ymm10, %ymm4
movq %r11, 1264(%rsp)
vmovdqa 1056(%r8), %ymm10
andnq %r13, %rbp, %r11
vpmuldq 960(%r9), %ymm10, %ymm12
vmovdqa 1088(%r8), %ymm10
xorq %rdi, %r11
vmovshdup %ymm10, %ymm11
movq %r11, 1272(%rsp)
vpaddq %ymm13, %ymm3, %ymm3
andnq %r12, %r13, %r11
vpaddq %ymm12, %ymm2, %ymm2
vpmuldq 992(%r9), %ymm10, %ymm12
xorq %rbp, %r11
vmovshdup 992(%r9), %ymm10
movq %r11, 1280(%rsp)
vpmuldq %ymm10, %ymm11, %ymm13
xorq 944(%rsp), %r14
vmovshdup 2176(%r8), %ymm11
vmovdqa 2176(%r8), %ymm10
rorxq $2, %r14, %r14
vpaddq %ymm13, %ymm5, %ymm5
xorq 992(%rsp), %r15
vpmuldq 1988(%r9), %ymm11, %ymm13
rorxq $9, %r15, %r15
vmovshdup 2016(%r9), %ymm11
vpaddq %ymm12, %ymm4, %ymm4
xorq 1040(%rsp), %r10
vpmuldq 1984(%r9), %ymm10, %ymm12
rorxq $25, %r10, %r10
vmovdqa 2208(%r8), %ymm10
xorq 1048(%rsp), %rbx
vpaddq %ymm13, %ymm3, %ymm3
vpmuldq 2212(%r8), %ymm11, %ymm13
rorxq $23, %rbx, %r11
vmovdqu 3300(%r8), %ymm11
xorq 1096(%rsp), %rax
vpaddq %ymm13, %ymm5, %ymm5
rorxq $62, %rax, %rax
vpmuldq 3012(%r9), %ymm11, %ymm13
vpaddq %ymm13, %ymm3, %ymm3
andnq %r10, %r15, %r13
vpaddq %ymm12, %ymm2, %ymm2
xorq %r14, %r13
vpmuldq 2016(%r9), %ymm10, %ymm12
movq %r13, 1288(%rsp)
vmovdqa 3296(%r8), %ymm10
vpaddq %ymm12, %ymm4, %ymm4
andnq %r11, %r10, %r12
vpmuldq 3008(%r9), %ymm10, %ymm12
xorq %r15, %r12
vmovdqa 3328(%r8), %ymm10
movq %r12, 1296(%rsp)
vmovshdup %ymm10, %ymm11
vpaddq %ymm12, %ymm2, %ymm2
andnq %rax, %r11, %rcx
vpmuldq 3040(%r9), %ymm10, %ymm12
xorq %r10, %rcx
vmovshdup 3040(%r9), %ymm10
movq %rcx, 1304(%rsp)
vpmuldq %ymm10, %ymm11, %ymm13
vpmuldq %ymm3, %ymm14, %ymm11
andnq %r14, %rax, %rdi
vpmuldq %ymm2, %ymm14, %ymm10
xorq %r11, %rdi
vpmuldq %ymm10, %ymm15, %ymm10
movq %rdi, 1312(%rsp)
vpmuldq %ymm11, %ymm15, %ymm11
vpsubd %ymm10, %ymm2, %ymm2
andnq %r15, %r14, %rbp
vmovdqa 0(%r8), %ymm10
xorq %rax, %rbp
vpsubd %ymm11, %ymm3, %ymm3
movq %rbp, 1320(%rsp)
vmovshdup 0(%r8), %ymm11
vpaddq %ymm13, %ymm5, %ymm5
xorq 928(%rsp), %r13
vpmuldq %ymm5, %ymm14, %ymm13
xorq 968(%rsp), %r13
vpmuldq %ymm13, %ymm15, %ymm13
xorq 1008(%rsp), %r13
vpsubd %ymm13, %ymm5, %ymm5
xorq 1048(%rsp), %r13
vshufps $0xdd, %ymm5, %ymm3, %ymm3
vpmuldq 4(%r9), %ymm11, %ymm5
xorq 936(%rsp), %r12
vmovshdup 32(%r9), %ymm11
xorq 976(%rsp), %r12
vpmuldq 36(%r8), %ymm11, %ymm7
xorq 1016(%rsp), %r12
vmovdqu 1124(%r8), %ymm11
vpmuldq 1028(%r9), %ymm11, %ymm13
xorq 1056(%rsp), %r12
vpaddq %ymm12, %ymm4, %ymm4
xorq 944(%rsp), %rcx
vpmuldq %ymm4, %ymm14, %ymm12
xorq 984(%rsp), %rcx
vpmuldq %ymm12, %ymm15, %ymm12
vpsubd %ymm12, %ymm4, %ymm4
xorq 1024(%rsp), %rcx
vshufps $0xdd, %ymm4, %ymm2, %ymm2
xorq 1064(%rsp), %rcx
vpmuldq 0(%r9), %ymm10, %ymm4
xorq 952(%rsp), %rdi
vmovdqa 32(%r8), %ymm10
vpmuldq 32(%r9), %ymm10, %ymm6
xorq 992(%rsp), %rdi
vmovdqa 1120(%r8), %ymm10
xorq 1032(%rsp), %rdi
vpmuldq 1024(%r9), %ymm10, %ymm12
xorq 1072(%rsp), %rdi
vmovdqa 1152(%r8), %ymm10
vmovshdup %ymm10, %ymm11
xorq 960(%rsp), %rbp
vpaddq %ymm13, %ymm5, %ymm5
xorq 1000(%rsp), %rbp
vpaddq %ymm12, %ymm4, %ymm4
xorq 1040(%rsp), %rbp
vpmuldq 1056(%r9), %ymm10, %ymm12
vmovshdup 1056(%r9), %ymm10
xorq 1080(%rsp), %rbp
vpmuldq %ymm10, %ymm11, %ymm13
rorxq $63, %r12, %rbx
vmovshdup 2240(%r8), %ymm11
xorq %rbp, %rbx
vmovdqa 2240(%r8), %ymm10
vpaddq %ymm13, %ymm7, %ymm7
rorxq $63, %rcx, %rax
vpmuldq 2052(%r9), %ymm11, %ymm13
xorq %r13, %rax
vmovshdup 2080(%r9), %ymm11
rorxq $63, %rdi, %r14
vpaddq %ymm13, %ymm5, %ymm5
vpmuldq 2276(%r8), %ymm11, %ymm13
xorq %r12, %r14
vmovdqu 3364(%r8), %ymm11
rorxq $63, %rbp, %r15
vpaddq %ymm12, %ymm6, %ymm6
xorq %rcx, %r15
vpmuldq 2048(%r9), %ymm10, %ymm12
vmovdqa 2272(%r8), %ymm10
rorxq $63, %r13, %r10
vpaddq %ymm13, %ymm7, %ymm7
xorq %rdi, %r10
vpmuldq 3076(%r9), %ymm11, %ymm13
movq 928(%rsp), %r13
vpaddq %ymm13, %ymm5, %ymm5
vpaddq %ymm12, %ymm4, %ymm4
xorq %rbx, %r13
vpmuldq 2080(%r9), %ymm10, %ymm12
movq 976(%rsp), %r12
vmovdqa 3360(%r8), %ymm10
xorq %rax, %r12
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 3072(%r9), %ymm10, %ymm12
rorxq $20, %r12, %r12
vmovdqa 3392(%r8), %ymm10
movq 1024(%rsp), %rcx
vmovshdup %ymm10, %ymm11
xorq %r14, %rcx
vpaddq %ymm12, %ymm4, %ymm4
vpmuldq 3104(%r9), %ymm10, %ymm12
rorxq $21, %rcx, %rcx
vmovshdup 3104(%r9), %ymm10
movq 1072(%rsp), %rdi
vpmuldq %ymm10, %ymm11, %ymm13
xorq %r15, %rdi
vpmuldq %ymm5, %ymm14, %ymm11
vpmuldq %ymm4, %ymm14, %ymm10
rorxq $43, %rdi, %rdi
vpmuldq %ymm11, %ymm15, %ymm11
movq 1120(%rsp), %rbp
vpsubd %ymm11, %ymm5, %ymm5
xorq %r10, %rbp
vmovshdup 64(%r8), %ymm11
vpaddq %ymm13, %ymm7, %ymm7
rorxq $50, %rbp, %rbp
vpmuldq %ymm7, %ymm14, %ymm13
andnq %rdi, %rcx, %r11
vpmuldq %ymm13, %ymm15, %ymm13
xorq %r12, %r11
vpsubd %ymm13, %ymm7, %ymm7
movq %r11, 1136(%rsp)
vshufps $0xdd, %ymm7, %ymm5, %ymm5
vpmuldq 68(%r9), %ymm11, %ymm7
andnq %rbp, %rdi, %r11
vpmuldq %ymm10, %ymm15, %ymm10
xorq %rcx, %r11
vpsubd %ymm10, %ymm4, %ymm4
movq %r11, 1144(%rsp)
vmovdqa 64(%r8), %ymm10
vpaddq %ymm12, %ymm6, %ymm6
andnq %r13, %rbp, %r11
vpmuldq %ymm6, %ymm14, %ymm12
xorq %rdi, %r11
vpmuldq %ymm12, %ymm15, %ymm12
movq %r11, 1152(%rsp)
vpsubd %ymm12, %ymm6, %ymm6
vshufps $0xdd, %ymm6, %ymm4, %ymm4
andnq %r12, %r13, %r11
vpmuldq 64(%r9), %ymm10, %ymm6
xorq %rbp, %r11
vmovdqa 96(%r8), %ymm10
movq %r11, 1160(%rsp)
vpmuldq 96(%r9), %ymm10, %ymm8
vmovshdup %ymm10, %ymm11
andnq %rcx, %r12, %r11
vmovshdup 96(%r9), %ymm10
xorq %r13, %r11
vpmuldq %ymm10, %ymm11, %ymm9
xorq mb_iota+64(%rip), %r11
vmovdqu 1188(%r8), %ymm11
vmovdqa 1184(%r8), %ymm10
movq %r11, 1128(%rsp)
vpmuldq 1092(%r9), %ymm11, %ymm13
movq 952(%rsp), %r13
vpmuldq 1088(%r9), %ymm10, %ymm12
xorq %r15, %r13
vmovdqa 1216(%r8), %ymm10
vmovshdup %ymm10, %ymm11
rorxq $36, %r13, %r13
vpaddq %ymm13, %ymm7, %ymm7
movq 1000(%rsp), %r12
vpaddq %ymm12, %ymm6, %ymm6
xorq %r10, %r12
vpmuldq 1120(%r9), %ymm10, %ymm12
vmovshdup 1120(%r9), %ymm10
rorxq $44, %r12, %r12
vpmuldq %ymm10, %ymm11, %ymm13
movq 1008(%rsp), %rcx
vmovshdup 2304(%r8), %ymm11
xorq %rbx, %rcx
vmovdqa 2304(%r8), %ymm10
vpaddq %ymm13, %ymm9, %ymm9
rorxq $61, %rcx, %rcx
vpmuldq 2116(%r9), %ymm11, %ymm13
movq 1056(%rsp), %rdi
vpaddq %ymm13, %ymm7, %ymm7
xorq %rax, %rdi
vpaddq %ymm12, %ymm8, %ymm8
vpmuldq 2112(%r9), %ymm10, %ymm12
rorxq $19, %rdi, %rdi
vmovdqa 2336(%r8), %ymm10
movq 1104(%rsp), %rbp
vmovshdup %ymm10, %ymm11
xorq %r14, %rbp
vpaddq %ymm12, %ymm6, %ymm6
vpmuldq 2144(%r9), %ymm10, %ymm12
rorxq $3, %rbp, %rbp
vmovshdup 2144(%r9), %ymm10
andnq %rcx, %r12, %r11
vpmuldq %ymm10, %ymm11, %ymm13
xorq %r13, %r11
vmovdqa 3424(%r8), %ymm10
vmovdqu 3428(%r8), %ymm11
movq %r11, 1168(%rsp)
vpaddq %ymm13, %ymm9, %ymm9
andnq %rdi, %rcx, %r11
vpmuldq 3140(%r9), %ymm11, %ymm13
xorq %r12, %r11
vmovshdup 3456(%r8), %ymm11
vpaddq %ymm13, %ymm7, %ymm7
movq %r11, 1176(%rsp)
vpaddq %ymm12, %ymm8, %ymm8
andnq %rbp, %rdi, %r11
vpmuldq 3136(%r9), %ymm10, %ymm12
xorq %rcx, %r11
vmovdqa 3456(%r8), %ymm10
vpaddq %ymm12, %ymm6, %ymm6
movq %r11, 1184(%rsp)
vpmuldq 3168(%r9), %ymm10, %ymm12
andnq %r13, %rbp, %r11
vmovshdup 3168(%r9), %ymm10
xorq %rdi, %r11
vpmuldq %ymm10, %ymm11, %ymm13
vpmuldq %ymm6, %ymm14, %ymm10
movq %r11, 1192(%rsp)
vpmuldq %ymm7, %ymm14, %ymm11
andnq %r12, %r13, %r11
vpmuldq %ymm10, %ymm15, %ymm10
xorq %rbp, %r11
vpsubd %ymm10, %ymm6, %ymm6
movq %r11, 1200(%rsp)
vshufps $0x88, %ymm3, %ymm1, %ymm10
vpmuldq %ymm11, %ymm15, %ymm11
movq 936(%rsp), %r13
vpsubd %ymm11, %ymm7, %ymm7
xorq %rax, %r13
vpaddq %ymm13, %ymm9, %ymm9
rorxq $63, %r13, %r13
vpmuldq %ymm9, %ymm14, %ymm13
vpmuldq %ymm13, %ymm15, %ymm13
movq 984(%rsp), %r12
vpsubd %ymm13, %ymm9, %ymm9
xorq %r14, %r12
vshufps $0xdd, %ymm9, %ymm7, %ymm7
rorxq $58, %r12, %r12
vshufps $0x88, %ymm2, %ymm0, %ymm9
vpaddq %ymm12, %ymm8, %ymm8
movq 1032(%rsp), %rcx
vpmuldq %ymm8, %ymm14, %ymm12
xorq %r15, %rcx
vmovdqa 1312(%rdx), %ymm14
rorxq $39, %rcx, %rcx
vpmuldq %ymm12, %ymm15, %ymm12
vmovdqa 1280(%rdx), %ymm15
movq 1080(%rsp), %rdi
vpsubd %ymm12, %ymm8, %ymm8
xorq %r10, %rdi
vshufps $0xdd, %ymm8, %ymm6, %ymm6
rorxq $56, %rdi, %rdi
vshufps $0xdd, %ymm2, %ymm0, %ymm8
vshufps $0xdd, %ymm6, %ymm4, %ymm11
movq 1088(%rsp), %rbp
vshufps $0x88, %ymm6, %ymm4, %ymm2
xorq %rbx, %rbp
vperm2i128 $0x20, %ymm2, %ymm9, %ymm6
rorxq $46, %rbp, %rbp
vperm2i128 $0x31, %ymm2, %ymm9, %ymm2
vshufps $0xdd, %ymm3, %ymm1, %ymm0
andnq %rcx, %r12, %r11
vshufps $0xdd, %ymm7, %ymm5, %ymm4
xorq %r13, %r11
vshufps $0x88, %ymm7, %ymm5, %ymm3
movq %r11, 1208(%rsp)
vperm2i128 $0x20, %ymm3, %ymm10, %ymm7
vperm2i128 $0x31, %ymm3, %ymm10, %ymm1
andnq %rdi, %rcx, %r11
vperm2i128 $0x20, %ymm11, %ymm8, %ymm3
xorq %r12, %r11
vperm2i128 $0x31, %ymm11, %ymm8, %ymm5
movq %r11, 1216(%rsp)
vperm2i128 $0x20, %ymm4, %ymm0, %ymm8
vperm2i128 $0x31, %ymm4, %ymm0, %ymm0
andnq %rbp, %rdi, %r11
vpsubd %ymm1, %ymm2, %ymm10
xorq %rcx, %r11
vpsubd %ymm8, %ymm3, %ymm9
movq %r11, 1224(%rsp)
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm7, %ymm6, %ymm4
andnq %r13, %rbp, %r11
vpxor %ymm15, %ymm4, %ymm4
xorq %rdi, %r11
vpmaddwd 320(%rsi), %ymm4, %ymm12
movq %r11, 1232(%rsp)
vpmaddwd 352(%rsi), %ymm4, %ymm4
vpaddd %ymm7, %ymm6, %ymm6
andnq %r12, %r13, %r11
vpmaddwd 384(%rsi), %ymm9, %ymm7
xorq %rbp, %r11
vpsubd %ymm0, %ymm5, %ymm11
movq %r11, 1240(%rsp)
vpxor %ymm15, %ymm11, %ymm11
vpxor %ymm15, %ymm10, %ymm10
movq 960(%rsp), %r13
vpaddd %ymm1, %ymm2, %ymm1
xorq %r10, %r13
vpmaddwd 512(%rsi), %ymm11, %ymm2
rorxq $37, %r13, %r13
vpaddd %ymm8, %ymm3, %ymm3
vpmaddwd 448(%rsi), %ymm10, %ymm8
movq 968(%rsp), %r12
vpaddd %ymm0, %ymm5, %ymm0
xorq %rbx, %r12
vpmaddwd 416(%rsi), %ymm9, %ymm5
rorxq $28, %r12, %r12
vpmaddwd 480(%rsi), %ymm10, %ymm9
vpmaddwd 544(%rsi), %ymm11, %ymm10
movq 1016(%rsp), %rcx
vpxor %ymm15, %ymm7, %ymm7
xorq %rax, %rcx
vpmaddwd %ymm14, %ymm7, %ymm7
rorxq $54, %rcx, %rcx
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
movq 1064(%rsp), %rdi
vpaddd %ymm12, %ymm4, %ymm4
xorq %r14, %rdi
vmovdqa 192(%rsi), %ymm12
rorxq $49, %rdi, %rdi
vpxor %ymm15, %ymm2, %ymm2
vpmaddwd %ymm14, %ymm2, %ymm2
movq 1112(%rsp), %rbp
vpaddd %ymm7, %ymm5, %ymm5
xorq %r15, %rbp
vpsubd %ymm3, %ymm6, %ymm7
rorxq $8, %rbp, %rbp
vpaddd %ymm3, %ymm6, %ymm3
andnq %rcx, %r12, %r11
vmovdqa 256(%rsi), %ymm6
vpxor %ymm15, %ymm7, %ymm7
xorq %r13, %r11
vpaddd %ymm2, %ymm10, %ymm2
movq %r11, 1248(%rsp)
vpsubd %ymm0, %ymm1, %ymm10
andnq %rdi, %rcx, %r11
vpxor %ymm15, %ymm10, %ymm10
vpaddd %ymm0, %ymm1, %ymm0
xorq %r12, %r11
vpmaddwd %ymm6, %ymm10, %ymm1
movq %r11, 1256(%rsp)
vpxor %ymm15, %ymm8, %ymm8
andnq %rbp, %rdi, %r11
vpmaddwd %ymm14, %ymm8, %ymm8
vpaddd %ymm8, %ymm9, %ymm8
xorq %rcx, %r11
vpsubd %ymm5, %ymm4, %ymm9
movq %r11, 1264(%rsp)
vpaddd %ymm5, %ymm4, %ymm4
andnq %r13, %rbp, %r11
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm2, %ymm8, %ymm11
xorq %rdi, %r11
vpaddd %ymm2, %ymm8, %ymm2
movq %r11, 1272(%rsp)
vmovdqa 224(%rsi), %ymm8
andnq %r12, %r13, %r11
vpmaddwd %ymm12, %ymm7, %ymm5
vpmaddwd %ymm12, %ymm9, %ymm12
xorq %rbp, %r11
vpxor %ymm15, %ymm11, %ymm11
movq %r11, 1280(%rsp)
vpmaddwd %ymm6, %ymm11, %ymm6
xorq 944(%rsp), %r14
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
rorxq $2, %r14, %r14
vpxor %ymm15, %ymm1, %ymm1
xorq 992(%rsp), %r15
vpmaddwd %ymm14, %ymm1, %ymm1
rorxq $9, %r15, %r15
vpxor %ymm15, %ymm5, %ymm5
vpmaddwd %ymm14, %ymm5, %ymm5
xorq 1040(%rsp), %r10
vpmaddwd %ymm8, %ymm7, %ymm7
rorxq $25, %r10, %r10
vpmaddwd %ymm8, %ymm9, %ymm8
xorq 1048(%rsp), %rbx
vmovdqa 288(%rsi), %ymm9
vpxor %ymm15, %ymm6, %ymm6
rorxq $23, %rbx, %r11
vpmaddwd %ymm14, %ymm6, %ymm6
xorq 1096(%rsp), %rax
vpaddd %ymm12, %ymm8, %ymm8
rorxq $62, %rax, %rax
vmovdqa 128(%rsi), %ymm12
vpmaddwd %ymm9, %ymm10, %ymm10
andnq %r10, %r15, %r13
vpmaddwd %ymm9, %ymm11, %ymm9
xorq %r14, %r13
vpaddd %ymm1, %ymm10, %ymm1
movq %r13, 1288(%rsp)
vpaddd %ymm5, %ymm7, %ymm5
vpsubd %ymm0, %ymm3, %ymm7
andnq %r11, %r10, %r12
vpxor %ymm15, %ymm7, %ymm7
xorq %r15, %r12
vpaddd %ymm0, %ymm3, %ymm0
movq %r12, 1296(%rsp)
vpsubd %ymm1, %ymm5, %ymm10
vpaddd %ymm1, %ymm5, %ymm1
andnq %rax, %r11, %rcx
vpxor %ymm15, %ymm10, %ymm10
xorq %r10, %rcx
vpmaddwd %ymm12, %ymm10, %ymm5
movq %rcx, 1304(%rsp)
vpmaddwd %ymm12, %ymm7, %ymm3
vpxor %ymm15, %ymm3, %ymm3
andnq %r14, %rax, %rdi
vpmaddwd %ymm14, %ymm3, %ymm3
xorq %r11, %rdi
vpaddd %ymm6, %ymm9, %ymm6
movq %rdi, 1312(%rsp)
vpsubd %ymm2, %ymm4, %ymm9
vpxor %ymm15, %ymm9, %ymm9
andnq %r15, %r14, %rbp
vpsubd %ymm6, %ymm8, %ymm11
xorq %rax, %rbp
vpxor %ymm15, %ymm11, %ymm11
movq %rbp, 1320(%rsp)
vpaddd %ymm2, %ymm4, %ymm2
vpmaddwd %ymm12, %ymm9, %ymm4
xorq 928(%rsp), %r13
vpaddd %ymm6, %ymm8, %ymm6
xorq 968(%rsp), %r13
vmovdqa 160(%rsi), %ymm8
xorq 1008(%rsp), %r13
vpmaddwd %ymm12, %ymm11, %ymm12
xorq 1048(%rsp), %r13
vpmaddwd %ymm8, %ymm7, %ymm7
vpxor %ymm15, %ymm5, %ymm5
xorq 936(%rsp), %r12
vpmaddwd %ymm14, %ymm5, %ymm5
xorq 976(%rsp), %r12
vpmaddwd %ymm8, %ymm9, %ymm9
xorq 1016(%rsp), %r12
vpxor %ymm15, %ymm12, %ymm12
vpmaddwd %ymm14, %ymm12, %ymm12
xorq 1056(%rsp), %r12
vpaddd %ymm3, %ymm7, %ymm3
xorq 944(%rsp), %rcx
vpunpckldq %ymm2, %ymm0, %ymm7
xorq 984(%rsp), %rcx
vpunpckhdq %ymm2, %ymm0, %ymm0
vpunpckldq %ymm6, %ymm1, %ymm2
xorq 1024(%rsp), %rcx
vpunpckhdq %ymm6, %ymm1, %ymm1
xorq 1064(%rsp), %rcx
vpmaddwd %ymm8, %ymm10, %ymm10
xorq 952(%rsp), %rdi
vpxor %ymm15, %ymm4, %ymm4
vpmaddwd %ymm14, %ymm4, %ymm4
xorq 992(%rsp), %rdi
vpmaddwd %ymm8, %ymm11, %ymm8
xorq 1032(%rsp), %rdi
vpaddd %ymm12, %ymm8, %ymm8
xorq 1072(%rsp), %rdi
vpaddd %ymm5, %ymm10, %ymm5
vpaddd %ymm4, %ymm9, %ymm4
xorq 960(%rsp), %rbp
vpunpckldq %ymm4, %ymm3, %ymm6
xorq 1000(%rsp), %rbp
vpunpckhdq %ymm4, %ymm3, %ymm3
xorq 1040(%rsp), %rbp
vpunpckldq %ymm8, %ymm5, %ymm4
vpunpckhdq %ymm8, %ymm5, %ymm5
xorq 1080(%rsp), %rbp
vpunpcklqdq %ymm2, %ymm7, %ymm8
rorxq $63, %r12, %rbx
vpunpckhqdq %ymm2, %ymm7, %ymm2
xorq %rbp, %rbx
vpunpcklqdq %ymm1, %ymm0, %ymm7
vpunpckhqdq %ymm1, %ymm0, %ymm0
rorxq $63, %rcx, %rax
vpunpcklqdq %ymm4, %ymm6, %ymm1
xorq %r13, %rax
vpunpckhqdq %ymm4, %ymm6, %ymm4
rorxq $63, %rdi, %r14
vpunpcklqdq %ymm5, %ymm3, %ymm6
vpunpckhqdq %ymm5, %ymm3, %ymm3
xorq %r12, %r14
vperm2i128 $0x20, %ymm1, %ymm8, %ymm5
rorxq $63, %rbp, %r15
vperm2i128 $0x31, %ymm1, %ymm8, %ymm1
xorq %rcx, %r15
vperm2i128 $0x20, %ymm4, %ymm2, %ymm8
vperm2i128 $0x31, %ymm4, %ymm2, %ymm2
rorxq $63, %r13, %r10
vperm2i128 $0x20, %ymm6, %ymm7, %ymm4
xorq %rdi, %r10
vperm2i128 $0x31, %ymm6, %ymm7, %ymm6
movq 928(%rsp), %r13
vperm2i128 $0x20, %ymm3, %ymm0, %ymm7
vperm2i128 $0x31, %ymm3, %ymm0, %ymm0
xorq %rbx, %r13
vpsubd %ymm7, %ymm4, %ymm9
movq 976(%rsp), %r12
vpxor %ymm15, %ymm9, %ymm9
xorq %rax, %r12
vpsubd %ymm0, %ymm6, %ymm11
vpaddd %ymm0, %ymm6, %ymm0
rorxq $20, %r12, %r12
vpmaddwd -32(%rsi), %ymm9, %ymm6
movq 1024(%rsp), %rcx
vpsubd %ymm2, %ymm1, %ymm10
xorq %r14, %rcx
vpxor %ymm15, %ymm10, %ymm10
vpsubd %ymm8, %ymm5, %ymm3
rorxq $21, %rcx, %rcx
vpxor %ymm15, %ymm3, %ymm3
movq 1072(%rsp), %rdi
vpmaddwd -128(%rsi), %ymm3, %ymm12
xorq %r15, %rdi
vpmaddwd -96(%rsi), %ymm3, %ymm3
vpaddd %ymm8, %ymm5, %ymm5
rorxq $43, %rdi, %rdi
vpmaddwd -64(%rsi), %ymm9, %ymm8
movq 1120(%rsp), %rbp
vpmaddwd 32(%rsi), %ymm10, %ymm9
xorq %r10, %rbp
vpaddd %ymm7, %ymm4, %ymm4
vpmaddwd 0(%rsi), %ymm10, %ymm7
rorxq $50, %rbp, %rbp
vpaddd %ymm2, %ymm1, %ymm1
andnq %rdi, %rcx, %r11
vpxor %ymm15, %ymm11, %ymm11
xorq %r12, %r11
vpmaddwd 96(%rsi), %ymm11, %ymm10
movq %r11, 1136(%rsp)
vpmaddwd 64(%rsi), %ymm11, %ymm2
vpxor %ymm15, %ymm12, %ymm12
andnq %rbp, %rdi, %r11
vpmaddwd %ymm14, %ymm12, %ymm12
xorq %rcx, %r11
vpaddd %ymm12, %ymm3, %ymm3
movq %r11, 1144(%rsp)
vpbroadcastd -160(%rsi), %ymm12
vpxor %ymm15, %ymm7, %ymm7
andnq %r13, %rbp, %r11
vpmaddwd %ymm14, %ymm7, %ymm7
xorq %rdi, %r11
vpaddd %ymm7, %ymm9, %ymm7
movq %r11, 1152(%rsp)
vpxor %ymm15, %ymm8, %ymm8
vpmaddwd %ymm14, %ymm8, %ymm8
andnq %r12, %r13, %r11
vpaddd %ymm8, %ymm6, %ymm6
xorq %rbp, %r11
vpsubd %ymm6, %ymm3, %ymm9
movq %r11, 1160(%rsp)
vpxor %ymm15, %ymm9, %ymm9
vpsubd %ymm4, %ymm5, %ymm8
andnq %rcx, %r12, %r11
vpaddd %ymm6, %ymm3, %ymm3
xorq %r13, %r11
vpxor %ymm15, %ymm8, %ymm8
xorq mb_iota+64(%rip), %r11
vpaddd %ymm4, %ymm5, %ymm4
vpbroadcastd -152(%rsi), %ymm5
movq %r11, 1128(%rsp)
vpmaddwd %ymm12, %ymm8, %ymm6
movq 952(%rsp), %r13
vpmaddwd %ymm12, %ymm9, %ymm12
xorq %r15, %r13
vpxor %ymm15, %ymm6, %ymm6
vpmaddwd %ymm14, %ymm6, %ymm6
rorxq $36, %r13, %r13
vpxor %ymm15, %ymm12, %ymm12
movq 1000(%rsp), %r12
vpmaddwd %ymm14, %ymm12, %ymm12
xorq %r10, %r12
vpxor %ymm15, %ymm2, %ymm2
vpmaddwd %ymm14, %ymm2, %ymm2
rorxq $44, %r12, %r12
vpaddd %ymm2, %ymm10, %ymm2
movq 1008(%rsp), %rcx
vpsubd %ymm0, %ymm1, %ymm10
xorq %rbx, %rcx
vpxor %ymm15, %ymm10, %ymm10
vpaddd %ymm0, %ymm1, %ymm0
rorxq $61, %rcx, %rcx
vpmaddwd %ymm5, %ymm10, %ymm1
movq 1056(%rsp), %rdi
vpsubd %ymm2, %ymm7, %ymm11
xorq %rax, %rdi
vpaddd %ymm2, %ymm7, %ymm2
vpbroadcastd -156(%rsi), %ymm7
rorxq $19, %rdi, %rdi
vpxor %ymm15, %ymm11, %ymm11
movq 1104(%rsp), %rbp
vpmaddwd %ymm5, %ymm11, %ymm5
xorq %r14, %rbp
vpxor %ymm15, %ymm5, %ymm5
vpmaddwd %ymm14, %ymm5, %ymm5
rorxq $3, %rbp, %rbp
vpxor %ymm15, %ymm1, %ymm1
andnq %rcx, %r12, %r11
vpmaddwd %ymm14, %ymm1, %ymm1
xorq %r13, %r11
vpmaddwd %ymm7, %ymm8, %ymm8
vpmaddwd %ymm7, %ymm9, %ymm7
movq %r11, 1168(%rsp)
vpbroadcastd -148(%rsi), %ymm9
andnq %rdi, %rcx, %r11
vmovdqa %ymm3, -96(%r8)
xorq %r12, %r11
vpmaddwd %ymm9, %ymm10, %ymm10
vmovdqa %ymm4, -128(%r8)
movq %r11, 1176(%rsp)
vpaddd %ymm6, %ymm8, %ymm6
andnq %rbp, %rdi, %r11
vmovdqa %ymm6, -64(%r8)
xorq %rcx, %r11
vmovdqa %ymm0, 0(%r8)
vpmaddwd %ymm9, %ymm11, %ymm9
movq %r11, 1184(%rsp)
vpaddd %ymm5, %ymm9, %ymm5
andnq %r13, %rbp, %r11
vmovdqa %ymm2, 32(%r8)
xorq %rdi, %r11
vmovdqa %ymm5, 96(%r8)
vpaddd %ymm12, %ymm7, %ymm7
movq %r11, 1192(%rsp)
vmovdqa %ymm7, -32(%r8)
andnq %r12, %r13, %r11
vpaddd %ymm1, %ymm10, %ymm1
xorq %rbp, %r11
vmovdqa %ymm1, 64(%r8)
movq %r11, 1200(%rsp)
decq 2000(%rsp)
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
.globl nb_inv_3
nb_inv_3:
push %rbx
push %rbp
push %r12
push %r13
push %r14
push %r15
movq %rsp, saved_rsp(%rip)
movq %rdx, %rsp
movq %rcx, 2000(%rsp)
leaq 4096(%rdi), %r8
leaq 8192(%rdi), %r9
leaq 12288(%rdi), %rdx
leaq 16384(%rdi), %rsi
1:
vmovdqa 1248(%rdx), %ymm15
movq 936(%rsp), %r13
vmovshdup -128(%r8), %ymm11
xorq %rax, %r13
vmovdqa 1216(%rdx), %ymm14
rorxq $63, %r13, %r13
vmovdqa -128(%r8), %ymm10
movq 984(%rsp), %r12
vpmuldq -128(%r9), %ymm10, %ymm0
xorq %r14, %r12
vmovdqa -96(%r8), %ymm10
rorxq $58, %r12, %r12
vpmuldq -96(%r9), %ymm10, %ymm2
movq 1032(%rsp), %rcx
vmovdqa 992(%r8), %ymm10
xorq %r15, %rcx
rorxq $39, %rcx, %rcx
vpmuldq 896(%r9), %ymm10, %ymm12
movq 1080(%rsp), %rdi
vmovdqa 1024(%r8), %ymm10
xorq %r10, %rdi
vpmuldq -124(%r9), %ymm11, %ymm1
rorxq $56, %rdi, %rdi
vmovshdup -96(%r9), %ymm11
movq 1088(%rsp), %rbp
vpmuldq -92(%r8), %ymm11, %ymm3
xorq %rbx, %rbp
vmovdqu 996(%r8), %ymm11
rorxq $46, %rbp, %rbp
vpmuldq 900(%r9), %ymm11, %ymm13
andnq %rcx, %r12, %r11
vmovshdup %ymm10, %ymm11
xorq %r13, %r11
movq %r11, 1208(%rsp)
vpaddq %ymm12, %ymm0, %ymm0
andnq %rdi, %rcx, %r11
vpmuldq 928(%r9), %ymm10, %ymm12
xorq %r12, %r11
vmovshdup 928(%r9), %ymm10
movq %r11, 1216(%rsp)
vpaddq %ymm13, %ymm1, %ymm1
andnq %rbp, %rdi, %r11
vpmuldq %ymm10, %ymm11, %ymm13
xorq %rcx, %r11
vmovshdup 2112(%r8), %ymm11
movq %r11, 1224(%rsp)
vmovdqa 2112(%r8), %ymm10
andnq %r13, %rbp, %r11
xorq %rdi, %r11
vpaddq %ymm12, %ymm2, %ymm2
movq %r11, 1232(%rsp)
vpmuldq 1920(%r9), %ymm10, %ymm12
andnq %r12, %r13, %r11
vmovdqa 2144(%r8), %ymm10
xorq %rbp, %r11
vpaddq %ymm13, %ymm3, %ymm3
movq %r11, 1240(%rsp)
vpmuldq 1924(%r9), %ymm11, %ymm13
movq 960(%rsp), %r13
vmovshdup 1952(%r9), %ymm11
xorq %r10, %r13
vpaddq %ymm13, %ymm1, %ymm1
rorxq $37, %r13, %r13
vpmuldq 2148(%r8), %ymm11, %ymm13
movq 968(%rsp), %r12
xorq %rbx, %r12
vmovdqu 3236(%r8), %ymm11
rorxq $28, %r12, %r12
vpaddq %ymm12, %ymm0, %ymm0
movq 1016(%rsp), %rcx
vpmuldq 1952(%r9), %ymm10, %ymm12
xorq %rax, %rcx
vmovdqa 3232(%r8), %ymm10
rorxq $54, %rcx, %rcx
vpaddq %ymm12, %ymm2, %ymm2
movq 1064(%rsp), %rdi
vpmuldq 2944(%r9), %ymm10, %ymm12
xorq %r14, %rdi
vmovdqa 3264(%r8), %ymm10
rorxq $49, %rdi, %rdi
vpaddq %ymm12, %ymm0, %ymm0
movq 1112(%rsp), %rbp
xorq %r15, %rbp
vpmuldq 2976(%r9), %ymm10, %ymm12
rorxq $8, %rbp, %rbp
vpaddq %ymm12, %ymm2, %ymm2
andnq %rcx, %r12, %r11
vpmuldq %ymm2, %ymm14, %ymm12
xorq %r13, %r11
vpmuldq %ymm12, %ymm15, %ymm12
movq %r11, 1248(%rsp)
vpsubd %ymm12, %ymm2, %ymm2
andnq %rdi, %rcx, %r11
vpaddq %ymm13, %ymm3, %ymm3
xorq %r12, %r11
vpmuldq 2948(%r9), %ymm11, %ymm13
movq %r11, 1256(%rsp)
andnq %rbp, %rdi, %r11
vmovshdup %ymm10, %ymm11
xorq %rcx, %r11
vmovshdup 2976(%r9), %ymm10
movq %r11, 1264(%rsp)
vpaddq %ymm13, %ymm1, %ymm1
andnq %r13, %rbp, %r11
vpmuldq %ymm10, %ymm11, %ymm13
xorq %rdi, %r11
vpmuldq %ymm1, %ymm14, %ymm11
movq %r11, 1272(%rsp)
vpmuldq %ymm0, %ymm14, %ymm10
andnq %r12, %r13, %r11
vpmuldq %ymm10, %ymm15, %ymm10
xorq %rbp, %r11
vpmuldq %ymm11, %ymm15, %ymm11
movq %r11, 1280(%rsp)
xorq 944(%rsp), %r14
vpaddq %ymm13, %ymm3, %ymm3
rorxq $2, %r14, %r14
vpmuldq %ymm3, %ymm14, %ymm13
xorq 992(%rsp), %r15
vpsubd %ymm11, %ymm1, %ymm1
rorxq $9, %r15, %r15
vmovshdup -64(%r8), %ymm11
xorq 1040(%rsp), %r10
vpmuldq %ymm13, %ymm15, %ymm13
rorxq $25, %r10, %r10
vpsubd %ymm13, %ymm3, %ymm3
xorq 1048(%rsp), %rbx
vshufps $0xdd, %ymm3, %ymm1, %ymm1
rorxq $23, %rbx, %r11
xorq 1096(%rsp), %rax
vpmuldq -60(%r9), %ymm11, %ymm3
rorxq $62, %rax, %rax
vmovshdup -32(%r9), %ymm11
andnq %r10, %r15, %r13
vpmuldq -28(%r8), %ymm11, %ymm5
xorq %r14, %r13
vmovdqu 1060(%r8), %ymm11
movq %r13, 1288(%rsp)
vpmuldq 964(%r9), %ymm11, %ymm13
andnq %r11, %r10, %r12
vpsubd %ymm10, %ymm0, %ymm0
xorq %r15, %r12
vmovdqa -64(%r8), %ymm10
movq %r12, 1296(%rsp)
vshufps $0xdd, %ymm2, %ymm0, %ymm0
andnq %rax, %r11, %rcx
xorq %r10, %rcx
vpmuldq -64(%r9), %ymm10, %ymm2
movq %rcx, 1304(%rsp)
vmovdqa -32(%r8), %ymm10
andnq %r14, %rax, %rdi
vpmuldq -32(%r9), %ymm10, %ymm4
xorq %r11, %rdi
vmovdqa 1056(%r8), %ymm10
movq %rdi, 1312(%rsp)
vpmuldq 960(%r9), %ymm10, %ymm12
andnq %r15, %r14, %rbp
vmovdqa 1088(%r8), %ymm10
xorq %rax, %rbp
vmovshdup %ymm10, %ymm11
movq %rbp, 1320(%rsp)
vpaddq %ymm13, %ymm3, %ymm3
xorq 928(%rsp), %r13
xorq 968(%rsp), %r13
vpaddq %ymm12, %ymm2, %ymm2
xorq 1008(%rsp), %r13
vpmuldq 992(%r9), %ymm10, %ymm12
xorq 1048(%rsp), %r13
vmovshdup 992(%r9), %ymm10
xorq 936(%rsp), %r12
vpmuldq %ymm10, %ymm11, %ymm13
xorq 976(%rsp), %r12
vmovshdup 2176(%r8), %ymm11
xorq 1016(%rsp), %r12
vmovdqa 2176(%r8), %ymm10
xorq 1056(%rsp), %r12
vpaddq %ymm13, %ymm5, %ymm5
xorq 944(%rsp), %rcx
xorq 984(%rsp), %rcx
vpmuldq 1988(%r9), %ymm11, %ymm13
xorq 1024(%rsp), %rcx
vmovshdup 2016(%r9), %ymm11
xorq 1064(%rsp), %rcx
vpaddq %ymm12, %ymm4, %ymm4
xorq 952(%rsp), %rdi
vpmuldq 1984(%r9), %ymm10, %ymm12
xorq 992(%rsp), %rdi
vmovdqa 2208(%r8), %ymm10
xorq 1032(%rsp), %rdi
vpaddq %ymm13, %ymm3, %ymm3
xorq 1072(%rsp), %rdi
vpmuldq 2212(%r8), %ymm11, %ymm13
xorq 960(%rsp), %rbp
vmovdqu 3300(%r8), %ymm11
xorq 1000(%rsp), %rbp
xorq 1040(%rsp), %rbp
vpaddq %ymm13, %ymm5, %ymm5
xorq 1080(%rsp), %rbp
vpmuldq 3012(%r9), %ymm11, %ymm13
rorxq $63, %r12, %rbx
vpaddq %ymm13, %ymm3, %ymm3
xorq %rbp, %rbx
vpaddq %ymm12, %ymm2, %ymm2
rorxq $63, %rcx, %rax
vpmuldq 2016(%r9), %ymm10, %ymm12
xorq %r13, %rax
vmovdqa 3296(%r8), %ymm10
rorxq $63, %rdi, %r14
vpaddq %ymm12, %ymm4, %ymm4
xorq %r12, %r14
rorxq $63, %rbp, %r15
vpmuldq 3008(%r9), %ymm10, %ymm12
xorq %rcx, %r15
vmovdqa 3328(%r8), %ymm10
rorxq $63, %r13, %r10
vmovshdup %ymm10, %ymm11
xorq %rdi, %r10
vpaddq %ymm12, %ymm2, %ymm2
movq 928(%rsp), %r13
vpmuldq 3040(%r9), %ymm10, %ymm12
xorq %rbx, %r13
vmovshdup 3040(%r9), %ymm10
movq 976(%rsp), %r12
vpmuldq %ymm10, %ymm11, %ymm13
xorq %rax, %r12
vpmuldq %ymm3, %ymm14, %ymm11
rorxq $20, %r12, %r12
movq 1024(%rsp), %rcx
vpmuldq %ymm2, %ymm14, %ymm10
xorq %r14, %rcx
vpmuldq %ymm10, %ymm15, %ymm10
rorxq $21, %rcx, %rcx
vpmuldq %ymm11, %ymm15, %ymm11
movq 1072(%rsp), %rdi
vpsubd %ymm10, %ymm2, %ymm2
xorq %r15, %rdi
vmovdqa 0(%r8), %ymm10
rorxq $43, %rdi, %rdi
vpsubd %ymm11, %ymm3, %ymm3
movq 1120(%rsp), %rbp
vmovshdup 0(%r8), %ymm11
xorq %r10, %rbp
vpaddq %ymm13, %ymm5, %ymm5
rorxq $50, %rbp, %rbp
andnq %rdi, %rcx, %r11
vpmuldq %ymm5, %ymm14, %ymm13
xorq %r12, %r11
vpmuldq %ymm13, %ymm15, %ymm13
movq %r11, 1136(%rsp)
vpsubd %ymm13, %ymm5, %ymm5
andnq %rbp, %rdi, %r11
vshufps $0xdd, %ymm5, %ymm3, %ymm3
xorq %rcx, %r11
vpmuldq 4(%r9), %ymm11, %ymm5
movq %r11, 1144(%rsp)
vmovshdup 32(%r9), %ymm11
andnq %r13, %rbp, %r11
vpmuldq 36(%r8), %ymm11, %ymm7
xorq %rdi, %r11
movq %r11, 1152(%rsp)
vmovdqu 1124(%r8), %ymm11
andnq %r12, %r13, %r11
vpmuldq 1028(%r9), %ymm11, %ymm13
xorq %rbp, %r11
vpaddq %ymm12, %ymm4, %ymm4
movq %r11, 1160(%rsp)
vpmuldq %ymm4, %ymm14, %ymm12
andnq %rcx, %r12, %r11
vpmuldq %ymm12, %ymm15, %ymm12
xorq %r13, %r11
vpsubd %ymm12, %ymm4, %ymm4
xorq mb_iota+64(%rip), %r11
vshufps $0xdd, %ymm4, %ymm2, %ymm2
movq %r11, 1128(%rsp)
vpmuldq 0(%r9), %ymm10, %ymm4
movq 952(%rsp), %r13
xorq %r15, %r13
vmovdqa 32(%r8), %ymm10
rorxq $36, %r13, %r13
vpmuldq 32(%r9), %ymm10, %ymm6
movq 1000(%rsp), %r12
vmovdqa 1120(%r8), %ymm10
xorq %r10, %r12
vpmuldq 1024(%r9), %ymm10, %ymm12
rorxq $44, %r12, %r12
vmovdqa 1152(%r8), %ymm10
movq 1008(%rsp), %rcx
vmovshdup %ymm10, %ymm11
xorq %rbx, %rcx
vpaddq %ymm13, %ymm5, %ymm5
rorxq $61, %rcx, %rcx
movq 1056(%rsp), %rdi
vpaddq %ymm12, %ymm4, %ymm4
xorq %rax, %rdi
vpmuldq 1056(%r9), %ymm10, %ymm12
rorxq $19, %rdi, %rdi
vmovshdup 1056(%r9), %ymm10
movq 1104(%rsp), %rbp
vpmuldq %ymm10, %ymm11, %ymm13
xorq %r14, %rbp
vmovshdup 2240(%r8), %ymm11
rorxq $3, %rbp, %rbp
vmovdqa 2240(%r8), %ymm10
andnq %rcx, %r12, %r11
vpaddq %ymm13, %ymm7, %ymm7
xorq %r13, %r11
vpmuldq 2052(%r9), %ymm11, %ymm13
movq %r11, 1168(%rsp)
andnq %rdi, %rcx, %r11
vmovshdup 2080(%r9), %ymm11
xorq %r12, %r11
vpaddq %ymm13, %ymm5, %ymm5
movq %r11, 1176(%rsp)
vpmuldq 2276(%r8), %ymm11, %ymm13
andnq %rbp, %rdi, %r11
vmovdqu 3364(%r8), %ymm11
xorq %rcx, %r11
vpaddq %ymm12, %ymm6, %ymm6
movq %r11, 1184(%rsp)
vpmuldq 2048(%r9), %ymm10, %ymm12
andnq %r13, %rbp, %r11
vmovdqa 2272(%r8), %ymm10
xorq %rdi, %r11
vpaddq %ymm13, %ymm7, %ymm7
movq %r11, 1192(%rsp)
andnq %r12, %r13, %r11
vpmuldq 3076(%r9), %ymm11, %ymm13
xorq %rbp, %r11
vpaddq %ymm13, %ymm5, %ymm5
movq %r11, 1200(%rsp)
vpaddq %ymm12, %ymm4, %ymm4
movq 936(%rsp), %r13
vpmuldq 2080(%r9), %ymm10, %ymm12
xorq %rax, %r13
vmovdqa 3360(%r8), %ymm10
rorxq $63, %r13, %r13
vpaddq %ymm12, %ymm6, %ymm6
movq 984(%rsp), %r12
vpmuldq 3072(%r9), %ymm10, %ymm12
xorq %r14, %r12
rorxq $58, %r12, %r12
vmovdqa 3392(%r8), %ymm10
movq 1032(%rsp), %rcx
vmovshdup %ymm10, %ymm11
xorq %r15, %rcx
vpaddq %ymm12, %ymm4, %ymm4
rorxq $39, %rcx, %rcx
vpmuldq 3104(%r9), %ymm10, %ymm12
movq 1080(%rsp), %rdi
vmovshdup 3104(%r9), %ymm10
xorq %r10, %rdi
vpmuldq %ymm10, %ymm11, %ymm13
rorxq $56, %rdi, %rdi
vpmuldq %ymm5, %ymm14, %ymm11
movq 1088(%rsp), %rbp
vpmuldq %ymm4, %ymm14, %ymm10
xorq %rbx, %rbp
rorxq $46, %rbp, %rbp
vpmuldq %ymm11, %ymm15, %ymm11
andnq %rcx, %r12, %r11
vpsubd %ymm11, %ymm5, %ymm5
xorq %r13, %r11
vmovshdup 64(%r8), %ymm11
movq %r11, 1208(%rsp)
vpaddq %ymm13, %ymm7, %ymm7
andnq %rdi, %rcx, %r11
vpmuldq %ymm7, %ymm14, %ymm13
xorq %r12, %r11
vpmuldq %ymm13, %ymm15, %ymm13
movq %r11, 1216(%rsp)
vpsubd %ymm13, %ymm7, %ymm7
andnq %rbp, %rdi, %r11
xorq %rcx, %r11
vshufps $0xdd, %ymm7, %ymm5, %ymm5
movq %r11, 1224(%rsp)
vpmuldq 68(%r9), %ymm11, %ymm7
andnq %r13, %rbp, %r11
vpmuldq %ymm10, %ymm15, %ymm10
xorq %rdi, %r11
vpsubd %ymm10, %ymm4, %ymm4
movq %r11, 1232(%rsp)
vmovdqa 64(%r8), %ymm10
andnq %r12, %r13, %r11
vpaddq %ymm12, %ymm6, %ymm6
xorq %rbp, %r11
vpmuldq %ymm6, %ymm14, %ymm12
movq %r11, 1240(%rsp)
vpmuldq %ymm12, %ymm15, %ymm12
movq 960(%rsp), %r13
xorq %r10, %r13
vpsubd %ymm12, %ymm6, %ymm6
rorxq $37, %r13, %r13
vshufps $0xdd, %ymm6, %ymm4, %ymm4
movq 968(%rsp), %r12
vpmuldq 64(%r9), %ymm10, %ymm6
xorq %rbx, %r12
vmovdqa 96(%r8), %ymm10
rorxq $28, %r12, %r12
vpmuldq 96(%r9), %ymm10, %ymm8
movq 1016(%rsp), %rcx
vmovshdup %ymm10, %ymm11
xorq %rax, %rcx
vmovshdup 96(%r9), %ymm10
rorxq $54, %rcx, %rcx
vpmuldq %ymm10, %ymm11, %ymm9
movq 1064(%rsp), %rdi
xorq %r14, %rdi
vmovdqu 1188(%r8), %ymm11
rorxq $49, %rdi, %rdi
vmovdqa 1184(%r8), %ymm10
movq 1112(%rsp), %rbp
vpmuldq 1092(%r9), %ymm11, %ymm13
xorq %r15, %rbp
vpmuldq 1088(%r9), %ymm10, %ymm12
rorxq $8, %rbp, %rbp
vmovdqa 1216(%r8), %ymm10
andnq %rcx, %r12, %r11
vmovshdup %ymm10, %ymm11
xorq %r13, %r11
vpaddq %ymm13, %ymm7, %ymm7
movq %r11, 1248(%rsp)
andnq %rdi, %rcx, %r11
vpaddq %ymm12, %ymm6, %ymm6
xorq %r12, %r11
vpmuldq 1120(%r9), %ymm10, %ymm12
movq %r11, 1256(%rsp)
vmovshdup 1120(%r9), %ymm10
andnq %rbp, %rdi, %r11
vpmuldq %ymm10, %ymm11, %ymm13
xorq %rcx, %r11
vmovshdup 2304(%r8), %ymm11
movq %r11, 1264(%rsp)
vmovdqa 2304(%r8), %ymm10
andnq %r13, %rbp, %r11
vpaddq %ymm13, %ymm9, %ymm9
xorq %rdi, %r11
vpmuldq 2116(%r9), %ymm11, %ymm13
movq %r11, 1272(%rsp)
andnq %r12, %r13, %r11
vpaddq %ymm13, %ymm7, %ymm7
xorq %rbp, %r11
vpaddq %ymm12, %ymm8, %ymm8
movq %r11, 1280(%rsp)
vpmuldq 2112(%r9), %ymm10, %ymm12
xorq 944(%rsp), %r14
vmovdqa 2336(%r8), %ymm10
rorxq $2, %r14, %r14
vmovshdup %ymm10, %ymm11
xorq 992(%rsp), %r15
vpaddq %ymm12, %ymm6, %ymm6
rorxq $9, %r15, %r15
vpmuldq 2144(%r9), %ymm10, %ymm12
xorq 1040(%rsp), %r10
rorxq $25, %r10, %r10
vmovshdup 2144(%r9), %ymm10
xorq 1048(%rsp), %rbx
vpmuldq %ymm10, %ymm11, %ymm13
rorxq $23, %rbx, %r11
vmovdqa 3424(%r8), %ymm10
xorq 1096(%rsp), %rax
vmovdqu 3428(%r8), %ymm11
rorxq $62, %rax, %rax
vpaddq %ymm13, %ymm9, %ymm9
andnq %r10, %r15, %r13
vpmuldq 3140(%r9), %ymm11, %ymm13
xorq %r14, %r13
vmovshdup 3456(%r8), %ymm11
movq %r13, 1288(%rsp)
vpaddq %ymm13, %ymm7, %ymm7
andnq %r11, %r10, %r12
xorq %r15, %r12
vpaddq %ymm12, %ymm8, %ymm8
movq %r12, 1296(%rsp)
vpmuldq 3136(%r9), %ymm10, %ymm12
andnq %rax, %r11, %rcx
vmovdqa 3456(%r8), %ymm10
xorq %r10, %rcx
vpaddq %ymm12, %ymm6, %ymm6
movq %rcx, 1304(%rsp)
vpmuldq 3168(%r9), %ymm10, %ymm12
andnq %r14, %rax, %rdi
vmovshdup 3168(%r9), %ymm10
xorq %r11, %rdi
vpmuldq %ymm10, %ymm11, %ymm13
movq %rdi, 1312(%rsp)
vpmuldq %ymm6, %ymm14, %ymm10
andnq %r15, %r14, %rbp
xorq %rax, %rbp
vpmuldq %ymm7, %ymm14, %ymm11
movq %rbp, 1320(%rsp)
vpmuldq %ymm10, %ymm15, %ymm10
xorq 928(%rsp), %r13
vpsubd %ymm10, %ymm6, %ymm6
xorq 968(%rsp), %r13
vshufps $0x88, %ymm3, %ymm1, %ymm10
xorq 1008(%rsp), %r13
vpmuldq %ymm11, %ymm15, %ymm11
xorq 1048(%rsp), %r13
vpsubd %ymm11, %ymm7, %ymm7
xorq 936(%rsp), %r12
vpaddq %ymm13, %ymm9, %ymm9
xorq 976(%rsp), %r12
xorq 1016(%rsp), %r12
vpmuldq %ymm9, %ymm14, %ymm13
xorq 1056(%rsp), %r12
vpmuldq %ymm13, %ymm15, %ymm13
xorq 944(%rsp), %rcx
vpsubd %ymm13, %ymm9, %ymm9
xorq 984(%rsp), %rcx
vshufps $0xdd, %ymm9, %ymm7, %ymm7
xorq 1024(%rsp), %rcx
vshufps $0x88, %ymm2, %ymm0, %ymm9
xorq 1064(%rsp), %rcx
vpaddq %ymm12, %ymm8, %ymm8
xorq 952(%rsp), %rdi
vpmuldq %ymm8, %ymm14, %ymm12
xorq 992(%rsp), %rdi
vmovdqa 1312(%rdx), %ymm14
xorq 1032(%rsp), %rdi
xorq 1072(%rsp), %rdi
vpmuldq %ymm12, %ymm15, %ymm12
xorq 960(%rsp), %rbp
vmovdqa 1280(%rdx), %ymm15
xorq 1000(%rsp), %rbp
vpsubd %ymm12, %ymm8, %ymm8
xorq 1040(%rsp), %rbp
vshufps $0xdd, %ymm8, %ymm6, %ymm6
xorq 1080(%rsp), %rbp
vshufps $0xdd, %ymm2, %ymm0, %ymm8
rorxq $63, %r12, %rbx
vshufps $0xdd, %ymm6, %ymm4, %ymm11
xorq %rbp, %rbx
vshufps $0x88, %ymm6, %ymm4, %ymm2
rorxq $63, %rcx, %rax
vperm2i128 $0x20, %ymm2, %ymm9, %ymm6
xorq %r13, %rax
rorxq $63, %rdi, %r14
vperm2i128 $0x31, %ymm2, %ymm9, %ymm2
xorq %r12, %r14
vshufps $0xdd, %ymm3, %ymm1, %ymm0
rorxq $63, %rbp, %r15
vshufps $0xdd, %ymm7, %ymm5, %ymm4
xorq %rcx, %r15
vshufps $0x88, %ymm7, %ymm5, %ymm3
rorxq $63, %r13, %r10
vperm2i128 $0x20, %ymm3, %ymm10, %ymm7
xorq %rdi, %r10
vperm2i128 $0x31, %ymm3, %ymm10, %ymm1
movq 928(%rsp), %r13
vperm2i128 $0x20, %ymm11, %ymm8, %ymm3
xorq %rbx, %r13
movq 976(%rsp), %r12
vperm2i128 $0x31, %ymm11, %ymm8, %ymm5
xorq %rax, %r12
vperm2i128 $0x20, %ymm4, %ymm0, %ymm8
rorxq $20, %r12, %r12
vperm2i128 $0x31, %ymm4, %ymm0, %ymm0
movq 1024(%rsp), %rcx
vpsubd %ymm1, %ymm2, %ymm10
xorq %r14, %rcx
vpsubd %ymm8, %ymm3, %ymm9
rorxq $21, %rcx, %rcx
vpxor %ymm15, %ymm9, %ymm9
movq 1072(%rsp), %rdi
vpsubd %ymm7, %ymm6, %ymm4
xorq %r15, %rdi
vpxor %ymm15, %ymm4, %ymm4
rorxq $43, %rdi, %rdi
movq 1120(%rsp), %rbp
vpmaddwd 320(%rsi), %ymm4, %ymm12
xorq %r10, %rbp
vpmaddwd 352(%rsi), %ymm4, %ymm4
rorxq $50, %rbp, %rbp
vpaddd %ymm7, %ymm6, %ymm6
andnq %rdi, %rcx, %r11
vpmaddwd 384(%rsi), %ymm9, %ymm7
xorq %r12, %r11
vpsubd %ymm0, %ymm5, %ymm11
movq %r11, 1136(%rsp)
vpxor %ymm15, %ymm11, %ymm11
andnq %rbp, %rdi, %r11
vpxor %ymm15, %ymm10, %ymm10
xorq %rcx, %r11
movq %r11, 1144(%rsp)
vpaddd %ymm1, %ymm2, %ymm1
andnq %r13, %rbp, %r11
vpmaddwd 512(%rsi), %ymm11, %ymm2
xorq %rdi, %r11
vpaddd %ymm8, %ymm3, %ymm3
movq %r11, 1152(%rsp)
vpmaddwd 448(%rsi), %ymm10, %ymm8
andnq %r12, %r13, %r11
vpaddd %ymm0, %ymm5, %ymm0
xorq %rbp, %r11
vpmaddwd 416(%rsi), %ymm9, %ymm5
movq %r11, 1160(%rsp)
vpmaddwd 480(%rsi), %ymm10, %ymm9
andnq %rcx, %r12, %r11
vpmaddwd 544(%rsi), %ymm11, %ymm10
xorq %r13, %r11
xorq mb_iota+64(%rip), %r11
vpxor %ymm15, %ymm7, %ymm7
movq %r11, 1128(%rsp)
vpmaddwd %ymm14, %ymm7, %ymm7
movq 952(%rsp), %r13
vpxor %ymm15, %ymm12, %ymm12
xorq %r15, %r13
vpmaddwd %ymm14, %ymm12, %ymm12
rorxq $36, %r13, %r13
vpaddd %ymm12, %ymm4, %ymm4
movq 1000(%rsp), %r12
vmovdqa 192(%rsi), %ymm12
xorq %r10, %r12
vpxor %ymm15, %ymm2, %ymm2
rorxq $44, %r12, %r12
vpmaddwd %ymm14, %ymm2, %ymm2
movq 1008(%rsp), %rcx
xorq %rbx, %rcx
vpaddd %ymm7, %ymm5, %ymm5
rorxq $61, %rcx, %rcx
vpsubd %ymm3, %ymm6, %ymm7
movq 1056(%rsp), %rdi
vpaddd %ymm3, %ymm6, %ymm3
xorq %rax, %rdi
vmovdqa 256(%rsi), %ymm6
rorxq $19, %rdi, %rdi
vpxor %ymm15, %ymm7, %ymm7
movq 1104(%rsp), %rbp
vpaddd %ymm2, %ymm10, %ymm2
xorq %r14, %rbp
vpsubd %ymm0, %ymm1, %ymm10
rorxq $3, %rbp, %rbp
andnq %rcx, %r12, %r11
vpxor %ymm15, %ymm10, %ymm10
xorq %r13, %r11
vpaddd %ymm0, %ymm1, %ymm0
movq %r11, 1168(%rsp)
vpmaddwd %ymm6, %ymm10, %ymm1
andnq %rdi, %rcx, %r11
vpxor %ymm15, %ymm8, %ymm8
xorq %r12, %r11
vpmaddwd %ymm14, %ymm8, %ymm8
movq %r11, 1176(%rsp)
vpaddd %ymm8, %ymm9, %ymm8
andnq %rbp, %rdi, %r11
vpsubd %ymm5, %ymm4, %ymm9
xorq %rcx, %r11
vpaddd %ymm5, %ymm4, %ymm4
movq %r11, 1184(%rsp)
andnq %r13, %rbp, %r11
vpxor %ymm15, %ymm9, %ymm9
xorq %rdi, %r11
vpsubd %ymm2, %ymm8, %ymm11
movq %r11, 1192(%rsp)
vpaddd %ymm2, %ymm8, %ymm2
andnq %r12, %r13, %r11
vmovdqa 224(%rsi), %ymm8
xorq %rbp, %r11
vpmaddwd %ymm12, %ymm7, %ymm5
movq %r11, 1200(%rsp)
vpmaddwd %ymm12, %ymm9, %ymm12
movq 936(%rsp), %r13
vpxor %ymm15, %ymm11, %ymm11
xorq %rax, %r13
rorxq $63, %r13, %r13
vpmaddwd %ymm6, %ymm11, %ymm6
movq 984(%rsp), %r12
vpxor %ymm15, %ymm12, %ymm12
xorq %r14, %r12
vpmaddwd %ymm14, %ymm12, %ymm12
rorxq $58, %r12, %r12
vpxor %ymm15, %ymm1, %ymm1
movq 1032(%rsp), %rcx
vpmaddwd %ymm14, %ymm1, %ymm1
xorq %r15, %rcx
vpxor %ymm15, %ymm5, %ymm5
rorxq $39, %rcx, %rcx
vpmaddwd %ymm14, %ymm5, %ymm5
movq 1080(%rsp), %rdi
vpmaddwd %ymm8, %ymm7, %ymm7
xorq %r10, %rdi
rorxq $56, %rdi, %rdi
vpmaddwd %ymm8, %ymm9, %ymm8
movq 1088(%rsp), %rbp
vmovdqa 288(%rsi), %ymm9
xorq %rbx, %rbp
vpxor %ymm15, %ymm6, %ymm6
rorxq $46, %rbp, %rbp
vpmaddwd %ymm14, %ymm6, %ymm6
andnq %rcx, %r12, %r11
vpaddd %ymm12, %ymm8, %ymm8
xorq %r13, %r11
vmovdqa 128(%rsi), %ymm12
movq %r11, 1208(%rsp)
vpmaddwd %ymm9, %ymm10, %ymm10
andnq %rdi, %rcx, %r11
vpmaddwd %ymm9, %ymm11, %ymm9
xorq %r12, %r11
movq %r11, 1216(%rsp)
vpaddd %ymm1, %ymm10, %ymm1
andnq %rbp, %rdi, %r11
vpaddd %ymm5, %ymm7, %ymm5
xorq %rcx, %r11
vpsubd %ymm0, %ymm3, %ymm7
movq %r11, 1224(%rsp)
vpxor %ymm15, %ymm7, %ymm7
andnq %r13, %rbp, %r11
vpaddd %ymm0, %ymm3, %ymm0
xorq %rdi, %r11
vpsubd %ymm1, %ymm5, %ymm10
movq %r11, 1232(%rsp)
vpaddd %ymm1, %ymm5, %ymm1
andnq %r12, %r13, %r11
xorq %rbp, %r11
vpxor %ymm15, %ymm10, %ymm10
movq %r11, 1240(%rsp)
vpmaddwd %ymm12, %ymm10, %ymm5
movq 960(%rsp), %r13
vpmaddwd %ymm12, %ymm7, %ymm3
xorq %r10, %r13
vpxor %ymm15, %ymm3, %ymm3
rorxq $37, %r13, %r13
vpmaddwd %ymm14, %ymm3, %ymm3
movq 968(%rsp), %r12
vpaddd %ymm6, %ymm9, %ymm6
xorq %rbx, %r12
vpsubd %ymm2, %ymm4, %ymm9
rorxq $28, %r12, %r12
vpxor %ymm15, %ymm9, %ymm9
movq 1016(%rsp), %rcx
xorq %rax, %rcx
vpsubd %ymm6, %ymm8, %ymm11
rorxq $54, %rcx, %rcx
vpxor %ymm15, %ymm11, %ymm11
movq 1064(%rsp), %rdi
vpaddd %ymm2, %ymm4, %ymm2
xorq %r14, %rdi
vpmaddwd %ymm12, %ymm9, %ymm4
rorxq $49, %rdi, %rdi
vpaddd %ymm6, %ymm8, %ymm6
movq 1112(%rsp), %rbp
vmovdqa 160(%rsi), %ymm8
xorq %r15, %rbp
vpmaddwd %ymm12, %ymm11, %ymm12
rorxq $8, %rbp, %rbp
andnq %rcx, %r12, %r11
vpmaddwd %ymm8, %ymm7, %ymm7
xorq %r13, %r11
vpxor %ymm15, %ymm5, %ymm5
movq %r11, 1248(%rsp)
vpmaddwd %ymm14, %ymm5, %ymm5
andnq %rdi, %rcx, %r11
vpmaddwd %ymm8, %ymm9, %ymm9
xorq %r12, %r11
vpxor %ymm15, %ymm12, %ymm12
movq %r11, 1256(%rsp)
vpmaddwd %ymm14, %ymm12, %ymm12
andnq %rbp, %rdi, %r11
vpaddd %ymm3, %ymm7, %ymm3
xorq %rcx, %r11
vpunpckldq %ymm2, %ymm0, %ymm7
movq %r11, 1264(%rsp)
andnq %r13, %rbp, %r11
vpunpckhdq %ymm2, %ymm0, %ymm0
xorq %rdi, %r11
vpunpckldq %ymm6, %ymm1, %ymm2
movq %r11, 1272(%rsp)
vpunpckhdq %ymm6, %ymm1, %ymm1
andnq %r12, %r13, %r11
vpmaddwd %ymm8, %ymm10, %ymm10
xorq %rbp, %r11
vpxor %ymm15, %ymm4, %ymm4
movq %r11, 1280(%rsp)
vpmaddwd %ymm14, %ymm4, %ymm4
xorq 944(%rsp), %r14
vpmaddwd %ymm8, %ymm11, %ymm8
rorxq $2, %r14, %r14
vpaddd %ymm12, %ymm8, %ymm8
xorq 992(%rsp), %r15
rorxq $9, %r15, %r15
vpaddd %ymm5, %ymm10, %ymm5
xorq 1040(%rsp), %r10
vpaddd %ymm4, %ymm9, %ymm4
rorxq $25, %r10, %r10
vpunpckldq %ymm4, %ymm3, %ymm6
xorq 1048(%rsp), %rbx
vpunpckhdq %ymm4, %ymm3, %ymm3
rorxq $23, %rbx, %r11
vpunpckldq %ymm8, %ymm5, %ymm4
xorq 1096(%rsp), %rax
vpunpckhdq %ymm8, %ymm5, %ymm5
rorxq $62, %rax, %rax
vpunpcklqdq %ymm2, %ymm7, %ymm8
andnq %r10, %r15, %r13
xorq %r14, %r13
vpunpckhqdq %ymm2, %ymm7, %ymm2
movq %r13, 1288(%rsp)
vpunpcklqdq %ymm1, %ymm0, %ymm7
andnq %r11, %r10, %r12
vpunpckhqdq %ymm1, %ymm0, %ymm0
xorq %r15, %r12
vpunpcklqdq %ymm4, %ymm6, %ymm1
movq %r12, 1296(%rsp)
vpunpckhqdq %ymm4, %ymm6, %ymm4
andnq %rax, %r11, %rcx
vpunpcklqdq %ymm5, %ymm3, %ymm6
xorq %r10, %rcx
vpunpckhqdq %ymm5, %ymm3, %ymm3
movq %rcx, 1304(%rsp)
vperm2i128 $0x20, %ymm1, %ymm8, %ymm5
andnq %r14, %rax, %rdi
xorq %r11, %rdi
vperm2i128 $0x31, %ymm1, %ymm8, %ymm1
movq %rdi, 1312(%rsp)
vperm2i128 $0x20, %ymm4, %ymm2, %ymm8
andnq %r15, %r14, %rbp
vperm2i128 $0x31, %ymm4, %ymm2, %ymm2
xorq %rax, %rbp
vperm2i128 $0x20, %ymm6, %ymm7, %ymm4
movq %rbp, 1320(%rsp)
vperm2i128 $0x31, %ymm6, %ymm7, %ymm6
xorq 928(%rsp), %r13
vperm2i128 $0x20, %ymm3, %ymm0, %ymm7
xorq 968(%rsp), %r13
vperm2i128 $0x31, %ymm3, %ymm0, %ymm0
xorq 1008(%rsp), %r13
xorq 1048(%rsp), %r13
vpsubd %ymm7, %ymm4, %ymm9
xorq 936(%rsp), %r12
vpxor %ymm15, %ymm9, %ymm9
xorq 976(%rsp), %r12
vpsubd %ymm0, %ymm6, %ymm11
xorq 1016(%rsp), %r12
vpaddd %ymm0, %ymm6, %ymm0
xorq 1056(%rsp), %r12
vpmaddwd -32(%rsi), %ymm9, %ymm6
xorq 944(%rsp), %rcx
vpsubd %ymm2, %ymm1, %ymm10
xorq 984(%rsp), %rcx
vpxor %ymm15, %ymm10, %ymm10
xorq 1024(%rsp), %rcx
vpsubd %ymm8, %ymm5, %ymm3
xorq 1064(%rsp), %rcx
xorq 952(%rsp), %rdi
vpxor %ymm15, %ymm3, %ymm3
xorq 992(%rsp), %rdi
vpmaddwd -128(%rsi), %ymm3, %ymm12
xorq 1032(%rsp), %rdi
vpmaddwd -96(%rsi), %ymm3, %ymm3
xorq 1072(%rsp), %rdi
vpaddd %ymm8, %ymm5, %ymm5
xorq 960(%rsp), %rbp
vpmaddwd -64(%rsi), %ymm9, %ymm8
xorq 1000(%rsp), %rbp
vpmaddwd 32(%rsi), %ymm10, %ymm9
xorq 1040(%rsp), %rbp
vpaddd %ymm7, %ymm4, %ymm4
xorq 1080(%rsp), %rbp
vpmaddwd 0(%rsi), %ymm10, %ymm7
rorxq $63, %r12, %rbx
xorq %rbp, %rbx
vpaddd %ymm2, %ymm1, %ymm1
rorxq $63, %rcx, %rax
vpxor %ymm15, %ymm11, %ymm11
xorq %r13, %rax
vpmaddwd 96(%rsi), %ymm11, %ymm10
rorxq $63, %rdi, %r14
vpmaddwd 64(%rsi), %ymm11, %ymm2
xorq %r12, %r14
vpxor %ymm15, %ymm12, %ymm12
rorxq $63, %rbp, %r15
vpmaddwd %ymm14, %ymm12, %ymm12
xorq %rcx, %r15
vpaddd %ymm12, %ymm3, %ymm3
rorxq $63, %r13, %r10
xorq %rdi, %r10
vpbroadcastd -160(%rsi), %ymm12
movq 928(%rsp), %r13
vpxor %ymm15, %ymm7, %ymm7
xorq %rbx, %r13
vpmaddwd %ymm14, %ymm7, %ymm7
movq 976(%rsp), %r12
vpaddd %ymm7, %ymm9, %ymm7
xorq %rax, %r12
vpxor %ymm15, %ymm8, %ymm8
rorxq $20, %r12, %r12
vpmaddwd %ymm14, %ymm8, %ymm8
movq 1024(%rsp), %rcx
vpaddd %ymm8, %ymm6, %ymm6
xorq %r14, %rcx
vpsubd %ymm6, %ymm3, %ymm9
rorxq $21, %rcx, %rcx
movq 1072(%rsp), %rdi
vpxor %ymm15, %ymm9, %ymm9
xorq %r15, %rdi
vpsubd %ymm4, %ymm5, %ymm8
rorxq $43, %rdi, %rdi
vpaddd %ymm6, %ymm3, %ymm3
movq 1120(%rsp), %rbp
vpxor %ymm15, %ymm8, %ymm8
xorq %r10, %rbp
vpaddd %ymm4, %ymm5, %ymm4
rorxq $50, %rbp, %rbp
vpbroadcastd -152(%rsi), %ymm5
andnq %rdi, %rcx, %r11
vpmaddwd %ymm12, %ymm8, %ymm6
xorq %r12, %r11
movq %r11, 1136(%rsp)
vpmaddwd %ymm12, %ymm9, %ymm12
andnq %rbp, %rdi, %r11
vpxor %ymm15, %ymm6, %ymm6
xorq %rcx, %r11
vpmaddwd %ymm14, %ymm6, %ymm6
movq %r11, 1144(%rsp)
vpxor %ymm15, %ymm12, %ymm12
andnq %r13, %rbp, %r11
vpmaddwd %ymm14, %ymm12, %ymm12
xorq %rdi, %r11
vpxor %ymm15, %ymm2, %ymm2
movq %r11, 1152(%rsp)
vpmaddwd %ymm14, %ymm2, %ymm2
andnq %r12, %r13, %r11
vpaddd %ymm2, %ymm10, %ymm2
xorq %rbp, %r11
movq %r11, 1160(%rsp)
vpsubd %ymm0, %ymm1, %ymm10
andnq %rcx, %r12, %r11
vpxor %ymm15, %ymm10, %ymm10
xorq %r13, %r11
vpaddd %ymm0, %ymm1, %ymm0
xorq mb_iota+64(%rip), %r11
vpmaddwd %ymm5, %ymm10, %ymm1
movq %r11, 1128(%rsp)
vpsubd %ymm2, %ymm7, %ymm11
movq 952(%rsp), %r13
vpaddd %ymm2, %ymm7, %ymm2
xorq %r15, %r13
vpbroadcastd -156(%rsi), %ymm7
rorxq $36, %r13, %r13
vpxor %ymm15, %ymm11, %ymm11
movq 1000(%rsp), %r12
xorq %r10, %r12
vpmaddwd %ymm5, %ymm11, %ymm5
rorxq $44, %r12, %r12
vpxor %ymm15, %ymm5, %ymm5
movq 1008(%rsp), %rcx
vpmaddwd %ymm14, %ymm5, %ymm5
xorq %rbx, %rcx
vpxor %ymm15, %ymm1, %ymm1
rorxq $61, %rcx, %rcx
vpmaddwd %ymm14, %ymm1, %ymm1
movq 1056(%rsp), %rdi
vpmaddwd %ymm7, %ymm8, %ymm8
xorq %rax, %rdi
vpmaddwd %ymm7, %ymm9, %ymm7
rorxq $19, %rdi, %rdi
movq 1104(%rsp), %rbp
vpbroadcastd -148(%rsi), %ymm9
xorq %r14, %rbp
vmovdqa %ymm3, -96(%r8)
rorxq $3, %rbp, %rbp
vpmaddwd %ymm9, %ymm10, %ymm10
andnq %rcx, %r12, %r11
vmovdqa %ymm4, -128(%r8)
xorq %r13, %r11
vpaddd %ymm6, %ymm8, %ymm6
movq %r11, 1168(%rsp)
vmovdqa %ymm6, -64(%r8)
andnq %rdi, %rcx, %r11
vmovdqa %ymm0, 0(%r8)
xorq %r12, %r11
vpmaddwd %ymm9, %ymm11, %ymm9
movq %r11, 1176(%rsp)
andnq %rbp, %rdi, %r11
vpaddd %ymm5, %ymm9, %ymm5
xorq %rcx, %r11
vmovdqa %ymm2, 32(%r8)
movq %r11, 1184(%rsp)
vmovdqa %ymm5, 96(%r8)
andnq %r13, %rbp, %r11
vpaddd %ymm12, %ymm7, %ymm7
xorq %rdi, %r11
vmovdqa %ymm7, -32(%r8)
movq %r11, 1192(%rsp)
vpaddd %ymm1, %ymm10, %ymm1
andnq %r12, %r13, %r11
vmovdqa %ymm1, 64(%r8)
xorq %rbp, %r11
movq %r11, 1200(%rsp)
decq 2000(%rsp)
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
mb_iota: .zero 4096
.bss
.align 8
saved_rsp: .quad 0
.section .note.GNU-stack,"",@progbits
