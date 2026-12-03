	.file	"f_stl_set.cpp"
	.text
	.align 2
	.p2align 4
	.type	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0, @function
_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0:
.LFB1103:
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
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0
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
.LFE1103:
	.size	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0, .-_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0
	.section	.text.unlikely,"ax",@progbits
.LCOLDB0:
	.section	.text.startup,"ax",@progbits
.LHOTB0:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB958:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA958
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	xorl	%r14d, %r14d
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	movl	$20, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	subq	$64, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %r13
	movl	$0, 8(%rsp)
	movq	$0, 16(%rsp)
	movq	%r13, 24(%rsp)
	movq	%r13, 32(%rsp)
	movq	$0, 40(%rsp)
	.p2align 4,,10
	.p2align 3
.L65:
	movl	%ebp, %eax
	movl	%ebp, %ebx
	imulq	$613566757, %rax, %rax
	shrq	$32, %rax
	subl	%eax, %ebx
	shrl	%ebx
	addl	%eax, %ebx
	shrl	$2, %ebx
	leal	0(,%rbx,8), %eax
	subl	%ebx, %eax
	movl	%ebp, %ebx
	subl	%eax, %ebx
	testq	%r14, %r14
	je	.L70
	movq	%r14, %r12
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L72:
	movq	%rax, %r12
.L61:
	movl	32(%r12), %edx
	movq	24(%r12), %rax
	cmpl	%edx, %ebx
	cmovl	16(%r12), %rax
	setl	%cl
	testq	%rax, %rax
	jne	.L72
	testb	%cl, %cl
	jne	.L59
	cmpl	%edx, %ebx
	jle	.L63
.L67:
	movl	$1, %r14d
	cmpq	%r13, %r12
	jne	.L80
.L64:
	movl	$40, %edi
.LEHB0:
	call	_Znwm@PLT
.LEHE0:
	movl	%ebx, 32(%rax)
	movzbl	%r14b, %edi
	movq	%rax, %rsi
	movq	%r13, %rcx
	movq	%r12, %rdx
	call	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_@PLT
	addq	$1, 40(%rsp)
	movq	16(%rsp), %r14
.L63:
	subl	$1, %ebp
	jne	.L65
	movq	%r14, %rdi
	movl	40(%rsp), %r12d
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L81
	addq	$64, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	movl	%r12d, %eax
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
	.p2align 4,,10
	.p2align 3
.L70:
	.cfi_restore_state
	movq	%r13, %r12
.L59:
	cmpq	%r12, 24(%rsp)
	je	.L67
	movq	%r12, %rdi
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base@PLT
	cmpl	32(%rax), %ebx
	jle	.L63
	movl	$1, %r14d
	cmpq	%r13, %r12
	je	.L64
.L80:
	cmpl	32(%r12), %ebx
	setl	%r14b
	jmp	.L64
.L81:
	call	__stack_chk_fail@PLT
.L74:
	endbr64
	movq	%rax, %rbp
	jmp	.L66
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA958:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE958-.LLSDACSB958
.LLSDACSB958:
	.uleb128 .LEHB0-.LFB958
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L74-.LFB958
	.uleb128 0
.LLSDACSE958:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC958
	.type	main.cold, @function
main.cold:
.LFSB958:
.L66:
	.cfi_def_cfa_offset 112
	.cfi_offset 3, -48
	.cfi_offset 6, -40
	.cfi_offset 12, -32
	.cfi_offset 13, -24
	.cfi_offset 14, -16
	movq	16(%rsp), %rdi
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0
	movq	%rbp, %rdi
.LEHB1:
	call	_Unwind_Resume@PLT
.LEHE1:
	.cfi_endproc
.LFE958:
	.section	.gcc_except_table
.LLSDAC958:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC958-.LLSDACSBC958
.LLSDACSBC958:
	.uleb128 .LEHB1-.LCOLDB0
	.uleb128 .LEHE1-.LEHB1
	.uleb128 0
	.uleb128 0
.LLSDACSEC958:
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
