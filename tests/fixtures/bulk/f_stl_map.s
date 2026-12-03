	.file	"f_stl_map.cpp"
	.text
	.align 2
	.p2align 4
	.type	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0, @function
_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0:
.LFB1417:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	%rdi, 16(%rsp)
	testq	%rdi, %rdi
	je	.L1
.L19:
	movq	16(%rsp), %rax
	movq	24(%rax), %r14
	testq	%r14, %r14
	je	.L3
.L18:
	movq	24(%r14), %r15
	testq	%r15, %r15
	je	.L4
.L17:
	movq	24(%r15), %rax
	movq	%rax, 8(%rsp)
	testq	%rax, %rax
	je	.L5
.L16:
	movq	8(%rsp), %rax
	movq	24(%rax), %rbp
	testq	%rbp, %rbp
	je	.L6
.L15:
	movq	24(%rbp), %r13
	testq	%r13, %r13
	je	.L7
.L14:
	movq	24(%r13), %r12
	testq	%r12, %r12
	je	.L8
.L13:
	movq	24(%r12), %r9
	testq	%r9, %r9
	je	.L9
.L12:
	movq	24(%r9), %rbx
	testq	%rbx, %rbx
	je	.L10
.L11:
	movq	24(%rbx), %rdi
	movq	%r9, 24(%rsp)
	call	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0
	movq	%rbx, %rdi
	movq	16(%rbx), %rbx
	movl	$40, %esi
	call	_ZdlPvm@PLT
	movq	24(%rsp), %r9
	testq	%rbx, %rbx
	jne	.L11
.L10:
	movq	16(%r9), %rbx
	movl	$40, %esi
	movq	%r9, %rdi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L9
	movq	%rbx, %r9
	jmp	.L12
.L7:
	movq	16(%rbp), %r12
	movl	$40, %esi
	movq	%rbp, %rdi
	call	_ZdlPvm@PLT
	testq	%r12, %r12
	je	.L6
	movq	%r12, %rbp
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L8:
	movq	16(%r13), %r12
	movl	$40, %esi
	movq	%r13, %rdi
	call	_ZdlPvm@PLT
	testq	%r12, %r12
	je	.L7
	movq	%r12, %r13
	jmp	.L14
.L6:
	movq	8(%rsp), %rdi
	movl	$40, %esi
	movq	16(%rdi), %rbp
	call	_ZdlPvm@PLT
	testq	%rbp, %rbp
	je	.L5
	movq	%rbp, 8(%rsp)
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L9:
	movq	16(%r12), %rax
	movl	$40, %esi
	movq	%r12, %rdi
	movq	%rax, 24(%rsp)
	call	_ZdlPvm@PLT
	movq	24(%rsp), %rax
	testq	%rax, %rax
	je	.L8
	movq	%rax, %r12
	jmp	.L13
.L5:
	movq	16(%r15), %rbx
	movl	$40, %esi
	movq	%r15, %rdi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L4
	movq	%rbx, %r15
	jmp	.L17
.L4:
	movq	16(%r14), %rbx
	movl	$40, %esi
	movq	%r14, %rdi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L3
	movq	%rbx, %r14
	jmp	.L18
.L3:
	movq	16(%rsp), %rdi
	movl	$40, %esi
	movq	16(%rdi), %rbx
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L1
	movq	%rbx, 16(%rsp)
	jmp	.L19
.L1:
	addq	$40, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE1417:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0, .-_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE24_M_get_insert_unique_posERS1_,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE24_M_get_insert_unique_posERS1_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE24_M_get_insert_unique_posERS1_
	.type	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE24_M_get_insert_unique_posERS1_, @function
_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE24_M_get_insert_unique_posERS1_:
.LFB1368:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rsi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	16(%rdi), %r12
	testq	%r12, %r12
	je	.L72
	movl	(%rsi), %ecx
	jmp	.L62
	.p2align 4,,10
	.p2align 3
.L66:
	movq	%rax, %r12
.L62:
	movl	32(%r12), %edx
	movq	24(%r12), %rax
	cmpl	%edx, %ecx
	cmovl	16(%r12), %rax
	setl	%r8b
	testq	%rax, %rax
	jne	.L66
	movq	%r12, %r9
	testb	%r8b, %r8b
	jne	.L60
.L63:
	xorl	%eax, %eax
	cmpl	%ecx, %edx
	cmovl	%rax, %r12
	cmovge	%rax, %r9
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	movq	%r12, %rax
	movq	%r9, %rdx
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L72:
	.cfi_restore_state
	leaq	8(%rdi), %r12
.L60:
	cmpq	%r12, 24(%rdi)
	je	.L68
	movq	%r12, %rdi
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base@PLT
	movq	%r12, %r9
	movl	(%rbx), %ecx
	movl	32(%rax), %edx
	movq	%rax, %r12
	jmp	.L63
	.p2align 4,,10
	.p2align 3
.L68:
	movq	%r12, %r9
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	xorl	%r12d, %r12d
	movq	%r12, %rax
	movq	%r9, %rdx
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE1368:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE24_M_get_insert_unique_posERS1_, .-_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE24_M_get_insert_unique_posERS1_
	.section	.text._ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS2_ERS1_,"axG",@progbits,_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS2_ERS1_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS2_ERS1_
	.type	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS2_ERS1_, @function
_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS2_ERS1_:
.LFB1329:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	leaq	8(%rdi), %rax
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	cmpq	%rax, %rsi
	je	.L85
	movl	(%rdx), %r13d
	movq	%rsi, %rbx
	cmpl	%r13d, 32(%rsi)
	jle	.L77
	movq	24(%rdi), %r8
	movq	%r8, %rdx
	cmpq	%rsi, %r8
	je	.L76
	movq	%rsi, %rdi
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base@PLT
	cmpl	%r13d, 32(%rax)
	jge	.L75
	xorl	%r8d, %r8d
	cmpq	$0, 24(%rax)
	cmovne	%rbx, %r8
	cmove	%rax, %rbx
	movq	%rbx, %rdx
.L76:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%r8, %rax
	popq	%rbx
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
.L77:
	.cfi_restore_state
	jge	.L80
	movq	32(%rdi), %rdx
	cmpq	%rsi, %rdx
	je	.L84
	movq	%rsi, %rdi
	call	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base@PLT
	cmpl	32(%rax), %r13d
	jge	.L75
	xorl	%r8d, %r8d
	cmpq	$0, 24(%rbx)
	cmovne	%rax, %rbx
	cmovne	%rax, %r8
	movq	%rbx, %rdx
	jmp	.L76
	.p2align 4,,10
	.p2align 3
.L85:
	cmpq	$0, 40(%rdi)
	jne	.L86
.L75:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%r12, %rsi
	movq	%rbp, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE24_M_get_insert_unique_posERS1_
	.p2align 4,,10
	.p2align 3
.L80:
	.cfi_restore_state
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%rsi, %r8
	xorl	%edx, %edx
	popq	%rbx
	.cfi_def_cfa_offset 32
	movq	%r8, %rax
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L86:
	.cfi_restore_state
	movq	32(%rdi), %rdx
	movl	32(%rdx), %eax
	cmpl	%eax, (%r12)
	jle	.L75
.L84:
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	xorl	%r8d, %r8d
	popq	%rbx
	.cfi_def_cfa_offset 32
	movq	%r8, %rax
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE1329:
	.size	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS2_ERS1_, .-_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS2_ERS1_
	.section	.text.unlikely,"ax",@progbits
.LCOLDB0:
	.section	.text.startup,"ax",@progbits
.LHOTB0:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1247:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA1247
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%r15d, %r15d
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	xorl	%ebx, %ebx
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %r12
	movl	$0, 8(%rsp)
	movq	%rsp, %r14
	movq	$0, 16(%rsp)
	movq	%r12, 24(%rsp)
	movq	%r12, 32(%rsp)
	movq	$0, 40(%rsp)
	.p2align 4,,10
	.p2align 3
.L95:
	leal	(%rbx,%rbx,2), %r13d
	testq	%r15, %r15
	je	.L100
	movq	%r15, %rax
	movq	%r12, %rbp
	jmp	.L90
	.p2align 4,,10
	.p2align 3
.L112:
	movq	%rcx, %rax
	testq	%rax, %rax
	je	.L111
.L90:
	movq	16(%rax), %rdx
	movq	24(%rax), %rcx
	cmpl	%ebx, 32(%rax)
	jl	.L112
	movq	%rax, %rbp
	movq	%rdx, %rax
	testq	%rax, %rax
	jne	.L90
.L111:
	cmpq	%r12, %rbp
	je	.L88
	cmpl	%ebx, 32(%rbp)
	jle	.L91
.L88:
	movl	$40, %edi
	movq	%rbp, %r15
.LEHB0:
	call	_Znwm@PLT
.LEHE0:
	movl	%ebx, 32(%rax)
	movq	%r15, %rsi
	leaq	32(%rax), %rdx
	movq	%r14, %rdi
	movl	$0, 36(%rax)
	movq	%rax, %rbp
	call	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS2_ERS1_
	movq	%rax, %r15
	testq	%rdx, %rdx
	je	.L92
	cmpq	%rdx, %r12
	je	.L103
	testq	%rax, %rax
	je	.L113
.L103:
	movl	$1, %edi
.L93:
	movq	%r12, %rcx
	movq	%rbp, %rsi
	call	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_@PLT
	addq	$1, 40(%rsp)
.L94:
	movq	16(%rsp), %r15
.L91:
	addl	$1, %ebx
	movl	%r13d, 36(%rbp)
	cmpl	$20, %ebx
	jne	.L95
	movq	24(%rsp), %rdi
	xorl	%r13d, %r13d
	cmpq	%r12, %rdi
	je	.L96
	.p2align 4,,10
	.p2align 3
.L97:
	addl	36(%rdi), %r13d
	call	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base@PLT
	movq	%rax, %rdi
	cmpq	%r12, %rax
	jne	.L97
.L96:
	movq	%r15, %rdi
	call	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L114
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	%r13d, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L92:
	.cfi_restore_state
	movq	%rbp, %rdi
	movl	$40, %esi
	movq	%r15, %rbp
	call	_ZdlPvm@PLT
	jmp	.L94
.L100:
	movq	%r12, %rbp
	jmp	.L88
.L113:
	xorl	%edi, %edi
	cmpl	32(%rdx), %ebx
	setl	%dil
	jmp	.L93
.L114:
	call	__stack_chk_fail@PLT
.L105:
	endbr64
	movq	%rax, %rbp
	jmp	.L98
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA1247:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1247-.LLSDACSB1247
.LLSDACSB1247:
	.uleb128 .LEHB0-.LFB1247
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L105-.LFB1247
	.uleb128 0
.LLSDACSE1247:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC1247
	.type	main.cold, @function
main.cold:
.LFSB1247:
.L98:
	.cfi_def_cfa_offset 128
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	16(%rsp), %rdi
	call	_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0
	movq	%rbp, %rdi
.LEHB1:
	call	_Unwind_Resume@PLT
.LEHE1:
	.cfi_endproc
.LFE1247:
	.section	.gcc_except_table
.LLSDAC1247:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC1247-.LLSDACSBC1247
.LLSDACSBC1247:
	.uleb128 .LEHB1-.LCOLDB0
	.uleb128 .LEHE1-.LEHB1
	.uleb128 0
	.uleb128 0
.LLSDACSEC1247:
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
