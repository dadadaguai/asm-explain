	.file	"f_stl_sort.cpp"
	.text
	.p2align 4
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEEliNS0_5__ops15_Iter_less_iterEEvT_T0_SA_T1_T2_.isra.0, @function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEEliNS0_5__ops15_Iter_less_iterEEvT_T0_SA_T1_T2_.isra.0:
.LFB2252:
	.cfi_startproc
	leaq	-1(%rdx), %rax
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rdx, %r13
	movq	%rsi, %r8
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movl	%ecx, %r9d
	movq	%rdx, %r12
	andl	$1, %r13d
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rax, %rbp
	shrq	$63, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	addq	%rax, %rbp
	sarq	%rbp
	cmpq	%rbp, %rsi
	jl	.L4
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L9:
	movq	%rax, %rsi
.L4:
	leaq	1(%rsi), %rcx
	leaq	(%rcx,%rcx), %r10
	leaq	(%rdi,%rcx,8), %r11
	leaq	-1(%r10), %rax
	movl	(%r11), %ebx
	leaq	(%rdi,%rax,4), %rdx
	movl	(%rdx), %ecx
	cmpl	%ecx, %ebx
	jl	.L3
	movl	%ebx, %ecx
	movq	%r11, %rdx
	movq	%r10, %rax
.L3:
	movl	%ecx, (%rdi,%rsi,4)
	cmpq	%rbp, %rax
	jl	.L9
	testq	%r13, %r13
	je	.L8
.L5:
	leaq	-1(%rax), %rsi
	movq	%rsi, %rcx
	shrq	$63, %rcx
	addq	%rsi, %rcx
	sarq	%rcx
	cmpq	%r8, %rax
	jg	.L7
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L16:
	movl	%esi, (%rdx)
	leaq	-1(%rcx), %rdx
	movq	%rdx, %rax
	shrq	$63, %rax
	addq	%rdx, %rax
	sarq	%rax
	movq	%rax, %rdx
	movq	%rcx, %rax
	cmpq	%rcx, %r8
	jge	.L15
	movq	%rdx, %rcx
.L7:
	leaq	(%rdi,%rcx,4), %r10
	leaq	(%rdi,%rax,4), %rdx
	movl	(%r10), %esi
	cmpl	%esi, %r9d
	jg	.L16
.L6:
	movl	%r9d, (%rdx)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	.cfi_restore_state
	leaq	(%rdi,%rsi,4), %rdx
	testq	%r13, %r13
	jne	.L6
	movq	%r8, %rax
	.p2align 4,,10
	.p2align 3
.L8:
	subq	$2, %r12
	movq	%r12, %rcx
	shrq	$63, %rcx
	addq	%r12, %rcx
	sarq	%rcx
	cmpq	%rax, %rcx
	jne	.L5
	leaq	1(%rax,%rax), %rax
	leaq	(%rdi,%rax,4), %rcx
	movl	(%rcx), %esi
	movl	%esi, (%rdx)
	movq	%rcx, %rdx
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L15:
	movq	%r10, %rdx
	movl	%r9d, (%rdx)
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2252:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEEliNS0_5__ops15_Iter_less_iterEEvT_T0_SA_T1_T2_.isra.0, .-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEEliNS0_5__ops15_Iter_less_iterEEvT_T0_SA_T1_T2_.isra.0
	.p2align 4
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops15_Iter_less_iterEEvT_S9_T0_.isra.0, @function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops15_Iter_less_iterEEvT_S9_T0_.isra.0:
.LFB2254:
	.cfi_startproc
	cmpq	%rsi, %rdi
	je	.L29
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movq	%rsi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	movq	%rdi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	leaq	4(%rdi), %rbx
	cmpq	%rbx, %rsi
	je	.L17
	movl	$4, %r12d
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L32:
	cmpq	%rbx, %r13
	je	.L21
	movq	%rbx, %rdx
	leaq	0(%r13,%r12), %rdi
	movq	%r13, %rsi
	subq	%r13, %rdx
	call	memmove@PLT
.L21:
	addq	$4, %rbx
	movl	%ebp, 0(%r13)
	cmpq	%rbx, %r14
	je	.L17
.L25:
	movl	(%rbx), %ebp
	movq	%rbx, %rcx
	cmpl	0(%r13), %ebp
	jl	.L32
	movl	-4(%rbx), %edx
	leaq	-4(%rbx), %rax
	cmpl	%edx, %ebp
	jge	.L23
	.p2align 4,,10
	.p2align 3
.L24:
	movl	%edx, 4(%rax)
	movq	%rax, %rcx
	movl	-4(%rax), %edx
	subq	$4, %rax
	cmpl	%edx, %ebp
	jl	.L24
.L23:
	addq	$4, %rbx
	movl	%ebp, (%rcx)
	cmpq	%rbx, %r14
	jne	.L25
.L17:
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
.L29:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	ret
	.cfi_endproc
.LFE2254:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops15_Iter_less_iterEEvT_S9_T0_.isra.0, .-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops15_Iter_less_iterEEvT_S9_T0_.isra.0
	.p2align 4
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEElNS0_5__ops15_Iter_less_iterEEvT_S9_T0_T1_.isra.0, @function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEElNS0_5__ops15_Iter_less_iterEEvT_S9_T0_T1_.isra.0:
.LFB2256:
	.cfi_startproc
	movq	%rsi, %rax
	subq	%rdi, %rax
	cmpq	$64, %rax
	jle	.L71
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rdx, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	testq	%rdx, %rdx
	je	.L36
	movq	%rsi, %r8
	leaq	4(%r12), %rbx
.L37:
	movq	%r8, %rax
	movl	-4(%r8), %esi
	movl	(%r12), %ecx
	subq	$1, %r13
	subq	%r12, %rax
	movq	%rax, %rdx
	shrq	$63, %rax
	sarq	$2, %rdx
	addq	%rdx, %rax
	movl	4(%r12), %edx
	sarq	%rax
	leaq	(%r12,%rax,4), %rdi
	movl	(%rdi), %eax
	cmpl	%eax, %edx
	jge	.L42
	cmpl	%esi, %eax
	jl	.L47
	cmpl	%esi, %edx
	jl	.L69
.L70:
	movl	%edx, (%r12)
	movl	%ecx, 4(%r12)
	movl	-4(%r8), %esi
.L44:
	movq	%r8, %rdi
	movq	%rbx, %rax
	cmpl	%ecx, %edx
	jle	.L56
	.p2align 4,,10
	.p2align 3
.L73:
	addq	$4, %rax
	.p2align 4,,10
	.p2align 3
.L49:
	movq	%rax, %rbp
	movl	(%rax), %ecx
	addq	$4, %rax
	cmpl	%ecx, %edx
	jg	.L49
	leaq	-4(%rdi), %rax
	cmpl	%esi, %edx
	jge	.L57
.L74:
	leaq	-8(%rdi), %rax
	.p2align 4,,10
	.p2align 3
.L51:
	movq	%rax, %rdi
	movl	(%rax), %esi
	subq	$4, %rax
	cmpl	%esi, %edx
	jl	.L51
	cmpq	%rdi, %rbp
	jnb	.L72
.L52:
	movl	%esi, 0(%rbp)
	leaq	4(%rbp), %rax
	movl	-4(%rdi), %esi
	movl	%ecx, (%rdi)
	movl	4(%rbp), %ecx
	movl	(%r12), %edx
	cmpl	%ecx, %edx
	jg	.L73
.L56:
	movq	%rax, %rbp
	leaq	-4(%rdi), %rax
	cmpl	%esi, %edx
	jl	.L74
	.p2align 4,,10
	.p2align 3
.L57:
	movq	%rax, %rdi
	cmpq	%rdi, %rbp
	jb	.L52
	.p2align 4,,10
	.p2align 3
.L72:
	movq	%r13, %rdx
	movq	%r8, %rsi
	movq	%rbp, %rdi
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEElNS0_5__ops15_Iter_less_iterEEvT_S9_T0_T1_.isra.0
	movq	%rbp, %rax
	subq	%r12, %rax
	cmpq	$64, %rax
	jle	.L33
	testq	%r13, %r13
	je	.L36
	movq	%rbp, %r8
	jmp	.L37
.L42:
	cmpl	%esi, %edx
	jl	.L70
	cmpl	%esi, %eax
	jge	.L47
.L69:
	movl	%esi, (%r12)
	movl	%ecx, %esi
	movl	%ecx, -4(%r8)
	movl	(%r12), %edx
	movl	4(%r12), %ecx
	jmp	.L44
.L47:
	movl	%eax, (%r12)
	movl	%ecx, (%rdi)
	movl	4(%r12), %ecx
	movl	(%r12), %edx
	movl	-4(%r8), %esi
	jmp	.L44
.L36:
	sarq	$2, %rax
	leaq	-2(%rax), %r13
	movq	%rax, %rbx
	sarq	%r13
	jmp	.L39
.L75:
	subq	$1, %r13
.L39:
	movl	(%r12,%r13,4), %ecx
	movq	%rbx, %rdx
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEEliNS0_5__ops15_Iter_less_iterEEvT_T0_SA_T1_T2_.isra.0
	testq	%r13, %r13
	jne	.L75
	subq	$4, %rbp
	.p2align 4,,10
	.p2align 3
.L40:
	movl	(%r12), %eax
	movq	%rbp, %rbx
	movl	0(%rbp), %ecx
	xorl	%esi, %esi
	subq	%r12, %rbx
	movq	%r12, %rdi
	subq	$4, %rbp
	movl	%eax, 4(%rbp)
	movq	%rbx, %rdx
	sarq	$2, %rdx
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEEliNS0_5__ops15_Iter_less_iterEEvT_T0_SA_T1_T2_.isra.0
	cmpq	$4, %rbx
	jg	.L40
.L33:
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
.L71:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	ret
	.cfi_endproc
.LFE2256:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEElNS0_5__ops15_Iter_less_iterEEvT_S9_T0_T1_.isra.0, .-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEElNS0_5__ops15_Iter_less_iterEEvT_S9_T0_T1_.isra.0
	.section	.text._ZNSt12_Vector_baseIiSaIiEED2Ev,"axG",@progbits,_ZNSt12_Vector_baseIiSaIiEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt12_Vector_baseIiSaIiEED2Ev
	.type	_ZNSt12_Vector_baseIiSaIiEED2Ev, @function
_ZNSt12_Vector_baseIiSaIiEED2Ev:
.LFB2159:
	.cfi_startproc
	endbr64
	movq	(%rdi), %r8
	testq	%r8, %r8
	je	.L76
	movq	16(%rdi), %rsi
	movq	%r8, %rdi
	subq	%r8, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L76:
	ret
	.cfi_endproc
.LFE2159:
	.size	_ZNSt12_Vector_baseIiSaIiEED2Ev, .-_ZNSt12_Vector_baseIiSaIiEED2Ev
	.weak	_ZNSt12_Vector_baseIiSaIiEED1Ev
	.set	_ZNSt12_Vector_baseIiSaIiEED1Ev,_ZNSt12_Vector_baseIiSaIiEED2Ev
	.section	.text.unlikely,"ax",@progbits
.LCOLDB0:
	.section	.text.startup,"ax",@progbits
.LHOTB0:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB2114:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA2114
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movl	$36, %edi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$80, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	movabsq	$12884901897, %rax
	movl	$5, 64(%rsp)
	movq	$0, (%rsp)
	movq	$0, 8(%rsp)
	movq	$0, 16(%rsp)
	movq	%rax, 32(%rsp)
	movabsq	$4294967304, %rax
	movq	%rax, 40(%rsp)
	movabsq	$8589934598, %rax
	movq	%rax, 48(%rsp)
	movabsq	$17179869191, %rax
	movq	%rax, 56(%rsp)
.LEHB0:
	call	_Znwm@PLT
.LEHE0:
	movq	%rax, %rbx
	leaq	36(%rax), %rbp
	movq	%rax, (%rsp)
	movl	$6, %edx
	movdqa	32(%rsp), %xmm0
	movdqa	48(%rsp), %xmm1
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	movq	%rbp, 16(%rsp)
	movups	%xmm0, (%rax)
	movups	%xmm1, 16(%rax)
	movl	64(%rsp), %eax
	movq	%rbp, 8(%rsp)
	movl	%eax, 32(%rbx)
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEElNS0_5__ops15_Iter_less_iterEEvT_S9_T0_T1_.isra.0
	movq	%rbx, %rdi
	movq	%rbp, %rsi
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops15_Iter_less_iterEEvT_S9_T0_.isra.0
	movq	%rsp, %rdi
	movl	16(%rbx), %r12d
	call	_ZNSt12_Vector_baseIiSaIiEED2Ev
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L84
	addq	$80, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	movl	%r12d, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L84:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
.L81:
	endbr64
	movq	%rax, %rbp
	jmp	.L79
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA2114:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2114-.LLSDACSB2114
.LLSDACSB2114:
	.uleb128 .LEHB0-.LFB2114
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L81-.LFB2114
	.uleb128 0
.LLSDACSE2114:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC2114
	.type	main.cold, @function
main.cold:
.LFSB2114:
.L79:
	.cfi_def_cfa_offset 112
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
	movq	%rsp, %rdi
	call	_ZNSt12_Vector_baseIiSaIiEED2Ev
	movq	%rbp, %rdi
.LEHB1:
	call	_Unwind_Resume@PLT
.LEHE1:
	.cfi_endproc
.LFE2114:
	.section	.gcc_except_table
.LLSDAC2114:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2114-.LLSDACSBC2114
.LLSDACSBC2114:
	.uleb128 .LEHB1-.LCOLDB0
	.uleb128 .LEHE1-.LEHB1
	.uleb128 0
	.uleb128 0
.LLSDACSEC2114:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE0:
	.section	.text.startup
.LHOTE0:
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
