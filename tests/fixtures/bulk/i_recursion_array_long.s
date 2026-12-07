	.file	"i_recursion_array_long.cpp"
	.text
	.p2align 4
	.globl	_Z3sumPKli
	.type	_Z3sumPKli, @function
_Z3sumPKli:
.LFB0:
	.cfi_startproc
	endbr64
	testl	%esi, %esi
	je	.L4
	movl	%esi, %esi
	xorl	%eax, %eax
	leaq	(%rdi,%rsi,8), %rcx
	.p2align 4,,10
	.p2align 3
.L3:
	movq	(%rdi), %rdx
	addq	$8, %rdi
	addq	%rdx, %rax
	cmpq	%rcx, %rdi
	jne	.L3
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	xorl	%eax, %eax
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3sumPKli, .-_Z3sumPKli
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	movl	$2, %ecx
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rdx
	leaq	40(%rsp), %rsi
	movq	$2, (%rsp)
	movq	$4, 8(%rsp)
	movq	$6, 16(%rsp)
	movq	$8, 24(%rsp)
	movq	$10, 32(%rsp)
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L12:
	movq	(%rdx), %rcx
.L9:
	addq	$8, %rdx
	addq	%rcx, %rax
	cmpq	%rsi, %rdx
	jne	.L12
	movq	40(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L13
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L13:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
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
