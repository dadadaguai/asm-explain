	.file	"g_return_struct_unsigned.cpp"
	.text
	.p2align 4
	.globl	_Z1fjj
	.type	_Z1fjj, @function
_Z1fjj:
.LFB0:
	.cfi_startproc
	endbr64
	cmpl	%esi, %edi
	jb	.L2
	movl	%esi, %eax
	movl	%edi, %esi
	movl	%eax, %edi
.L2:
	salq	$32, %rsi
	movl	%edi, %eax
	orq	%rsi, %rax
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fjj, .-_Z1fjj
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movl	$11, %eax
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
