	.file	"i_binary_search_long.cpp"
	.text
	.p2align 4
	.globl	_Z1fPKlil
	.type	_Z1fPKlil, @function
_Z1fPKlil:
.LFB0:
	.cfi_startproc
	endbr64
	subl	$1, %esi
	js	.L6
	xorl	%ecx, %ecx
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L9:
	leal	1(%rax), %ecx
	cmpl	%ecx, %esi
	jl	.L6
.L5:
	leal	(%rsi,%rcx), %eax
	sarl	%eax
	movslq	%eax, %r8
	cmpq	%rdx, (%rdi,%r8,8)
	je	.L1
	jl	.L9
	leal	-1(%rax), %esi
	cmpl	%ecx, %esi
	jge	.L5
.L6:
	movl	$-1, %eax
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fPKlil, .-_Z1fPKlil
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	subq	$88, %rsp
	.cfi_def_cfa_offset 96
	movl	$11, %edx
	movl	$8, %esi
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rdi
	movq	$1, (%rsp)
	movq	$3, 8(%rsp)
	movq	$5, 16(%rsp)
	movq	$7, 24(%rsp)
	movq	$9, 32(%rsp)
	movq	$11, 40(%rsp)
	movq	$13, 48(%rsp)
	movq	$15, 56(%rsp)
	call	_Z1fPKlil
	movq	72(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L13
	addq	$88, %rsp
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
