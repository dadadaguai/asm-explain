	.file	"g_arith_double.cpp"
	.text
	.p2align 4
	.globl	_Z1fdd
	.type	_Z1fdd, @function
_Z1fdd:
.LFB0:
	.cfi_startproc
	endbr64
	movapd	%xmm0, %xmm2
	addsd	%xmm1, %xmm0
	mulsd	%xmm2, %xmm1
	addsd	.LC0(%rip), %xmm2
	divsd	%xmm2, %xmm1
	subsd	%xmm1, %xmm0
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
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1072693248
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
