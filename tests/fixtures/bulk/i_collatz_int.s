	.file	"i_collatz_int.cpp"
	.text
	.p2align 4
	.globl	_Z1fi
	.type	_Z1fi, @function
_Z1fi:
.LFB0:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	cmpl	$1, %edi
	jne	.L5
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L10:
	movl	%edi, %edx
	addl	$1, %eax
	shrl	$31, %edx
	addl	%edx, %edi
	sarl	%edi
	cmpl	$1, %edi
	je	.L9
.L5:
	testb	$1, %dil
	je	.L10
	leal	1(%rdi,%rdi,2), %edi
	addl	$1, %eax
	cmpl	$1, %edi
	jne	.L5
.L9:
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fi, .-_Z1fi
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	xorl	%r8d, %r8d
	movl	$27, %eax
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L17:
	movl	%eax, %edx
	addl	$1, %r8d
	shrl	$31, %edx
	addl	%edx, %eax
	sarl	%eax
	cmpl	$1, %eax
	je	.L16
.L14:
	testb	$1, %al
	je	.L17
	leal	1(%rax,%rax,2), %eax
	addl	$1, %r8d
	cmpl	$1, %eax
	jne	.L14
.L16:
	movl	%r8d, %eax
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
