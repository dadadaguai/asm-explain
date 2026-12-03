	.file	"g_nested_loop_long.cpp"
	.text
	.p2align 4
	.globl	_Z1fi
	.type	_Z1fi, @function
_Z1fi:
.LFB0:
	.cfi_startproc
	endbr64
	testl	%edi, %edi
	jle	.L6
	leal	-1(%rdi), %ecx
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L8:
	leal	1(%rax), %edx
	testl	%edx, %edx
	jle	.L5
	leaq	1(%rax,%r8), %r8
.L5:
	addq	$1, %rax
.L3:
	cmpq	%rax, %rcx
	jne	.L8
	movq	%r8, %rax
	ret
.L6:
	xorl	%r8d, %r8d
	movq	%r8, %rax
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
	xorl	%eax, %eax
	xorl	%edx, %edx
	.p2align 4,,10
	.p2align 3
.L10:
	leaq	1(%rdx,%rax), %rax
	addq	$1, %rdx
	cmpq	$9, %rdx
	jne	.L10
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
