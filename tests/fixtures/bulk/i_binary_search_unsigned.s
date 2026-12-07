	.file	"i_binary_search_unsigned.cpp"
	.text
	.p2align 4
	.globl	_Z1fPKjij
	.type	_Z1fPKjij, @function
_Z1fPKjij:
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
	cmpl	%edx, (%rdi,%r8,4)
	je	.L1
	jb	.L9
	leal	-1(%rax), %esi
	cmpl	%ecx, %esi
	jge	.L5
.L6:
	movl	$-1, %eax
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fPKjij, .-_Z1fPKjij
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
	movl	$11, %edx
	movl	$8, %esi
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	movabsq	$12884901889, %rax
	movq	%rsp, %rdi
	movq	%rax, (%rsp)
	movabsq	$30064771077, %rax
	movq	%rax, 8(%rsp)
	movabsq	$47244640265, %rax
	movq	%rax, 16(%rsp)
	movabsq	$64424509453, %rax
	movq	%rax, 24(%rsp)
	call	_Z1fPKjij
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
