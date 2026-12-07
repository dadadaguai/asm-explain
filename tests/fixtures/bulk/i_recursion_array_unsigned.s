	.file	"i_recursion_array_unsigned.cpp"
	.text
	.p2align 4
	.globl	_Z3sumPKji
	.type	_Z3sumPKji, @function
_Z3sumPKji:
.LFB0:
	.cfi_startproc
	endbr64
	testl	%esi, %esi
	je	.L4
	movl	%esi, %esi
	xorl	%eax, %eax
	leaq	(%rdi,%rsi,4), %rcx
	.p2align 4,,10
	.p2align 3
.L3:
	movl	(%rdi), %edx
	addq	$4, %rdi
	addl	%edx, %eax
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
	.size	_Z3sumPKji, .-_Z3sumPKji
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$2, %edx
	xorl	%r8d, %r8d
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	movabsq	$17179869186, %rax
	leaq	20(%rsp), %rcx
	movl	$10, 16(%rsp)
	movq	%rax, (%rsp)
	movabsq	$34359738374, %rax
	movq	%rax, 8(%rsp)
	movq	%rsp, %rax
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L12:
	movl	(%rax), %edx
.L9:
	addq	$4, %rax
	addl	%edx, %r8d
	cmpq	%rcx, %rax
	jne	.L12
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L13
	movl	%r8d, %eax
	addq	$40, %rsp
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
