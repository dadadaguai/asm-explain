	.file	"i_collatz_long.cpp"
	.text
	.p2align 4
	.globl	_Z1fl
	.type	_Z1fl, @function
_Z1fl:
.LFB0:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	cmpq	$1, %rdi
	jne	.L5
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L10:
	movq	%rdi, %rdx
	addq	$1, %rax
	shrq	$63, %rdx
	addq	%rdx, %rdi
	sarq	%rdi
	cmpq	$1, %rdi
	je	.L9
.L5:
	testb	$1, %dil
	je	.L10
	leaq	1(%rdi,%rdi,2), %rdi
	addq	$1, %rax
	cmpq	$1, %rdi
	jne	.L5
.L9:
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fl, .-_Z1fl
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	movl	$27, %edx
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L17:
	movq	%rdx, %rcx
	addq	$1, %rax
	shrq	$63, %rcx
	addq	%rcx, %rdx
	sarq	%rdx
	cmpq	$1, %rdx
	je	.L16
.L14:
	testb	$1, %dl
	je	.L17
	leaq	1(%rdx,%rdx,2), %rdx
	addq	$1, %rax
	cmpq	$1, %rdx
	jne	.L14
.L16:
	ret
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
