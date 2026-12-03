	.file	"g_nested_loop_int.cpp"
	.text
	.p2align 4
	.globl	_Z1fi
	.type	_Z1fi, @function
_Z1fi:
.LFB0:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	testl	%edi, %edi
	jg	.L2
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L4:
	leal	1(%rax,%r8), %r8d
	movl	%edx, %eax
.L2:
	leal	1(%rax), %edx
	cmpl	%edx, %edi
	jne	.L4
.L1:
	movl	%r8d, %eax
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
	xorl	%r8d, %r8d
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L10:
	leal	1(%rax,%r8), %r8d
	movl	%edx, %eax
.L9:
	leal	1(%rax), %edx
	cmpl	$9, %eax
	jne	.L10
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
