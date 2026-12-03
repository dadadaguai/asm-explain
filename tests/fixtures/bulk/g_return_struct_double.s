	.file	"g_return_struct_double.cpp"
	.text
	.p2align 4
	.globl	_Z1fdd
	.type	_Z1fdd, @function
_Z1fdd:
.LFB0:
	.cfi_startproc
	endbr64
	movapd	%xmm0, %xmm2
	movapd	%xmm1, %xmm0
	comisd	%xmm2, %xmm1
	jbe	.L2
	movq	%xmm2, %rax
	movapd	%xmm1, %xmm2
	movq	%rax, %xmm0
.L2:
	movapd	%xmm2, %xmm1
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fdd, .-_Z1fdd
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
