	.file	"g_do_while_double.cpp"
	.text
	.p2align 4
	.globl	_Z1fd
	.type	_Z1fd, @function
_Z1fd:
.LFB0:
	.cfi_startproc
	endbr64
	pxor	%xmm2, %xmm2
	movsd	.LC1(%rip), %xmm3
	movapd	%xmm2, %xmm1
	.p2align 4,,10
	.p2align 3
.L2:
	addsd	%xmm0, %xmm1
	subsd	%xmm3, %xmm0
	comisd	%xmm2, %xmm0
	ja	.L2
	movapd	%xmm1, %xmm0
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fd, .-_Z1fd
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movsd	.LC2(%rip), %xmm0
	movsd	.LC1(%rip), %xmm2
	movl	$20, %eax
	pxor	%xmm1, %xmm1
	.p2align 4,,10
	.p2align 3
.L6:
	addsd	%xmm0, %xmm1
	subsd	%xmm2, %xmm0
	subl	$1, %eax
	jne	.L6
	cvttsd2sil	%xmm1, %eax
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	0
	.long	1077149696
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
