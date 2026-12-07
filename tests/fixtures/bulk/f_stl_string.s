	.file	"f_stl_string.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1240:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movl	$27762, %edx
	xorl	%r12d, %r12d
	movabsq	$8031924123371070824, %rsi
	subq	$48, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	leaq	16(%rsp), %rax
	movq	%rsi, 16(%rsp)
	leaq	27(%rsp), %rcx
	movq	%rax, (%rsp)
	movw	%dx, 24(%rsp)
	movb	$100, 26(%rsp)
	movq	$11, 8(%rsp)
	movb	$0, 27(%rsp)
	.p2align 4,,10
	.p2align 3
.L2:
	movsbl	(%rax), %edx
	addq	$1, %rax
	addl	%edx, %r12d
	cmpq	%rcx, %rax
	jne	.L2
	movq	%rsp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	movl	%r12d, %eax
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1240:
	.size	main, .-main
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
