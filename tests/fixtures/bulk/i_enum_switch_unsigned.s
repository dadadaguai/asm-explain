	.file	"i_enum_switch_unsigned.cpp"
	.text
	.p2align 4
	.globl	_Z1f5Color
	.type	_Z1f5Color, @function
_Z1f5Color:
.LFB0:
	.cfi_startproc
	endbr64
	movl	$10, %eax
	cmpl	$1, %edi
	je	.L1
	cmpl	$2, %edi
	movl	$30, %eax
	movl	$20, %edx
	cmove	%edx, %eax
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1f5Color, .-_Z1f5Color
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movl	$30, %eax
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
