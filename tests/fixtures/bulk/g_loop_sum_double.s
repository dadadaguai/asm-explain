	.file	"g_loop_sum_double.cpp"
	.text
	.p2align 4
	.globl	_Z1fd
	.type	_Z1fd, @function
_Z1fd:
.LFB0:
	.cfi_startproc
	endbr64
	pxor	%xmm4, %xmm4
	comisd	%xmm4, %xmm0
	jbe	.L8
	pxor	%xmm1, %xmm1
	movsd	.LC1(%rip), %xmm3
	movapd	%xmm1, %xmm2
	.p2align 4,,10
	.p2align 3
.L4:
	addsd	%xmm1, %xmm2
	addsd	%xmm3, %xmm1
	comisd	%xmm1, %xmm0
	ja	.L4
	movapd	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	pxor	%xmm2, %xmm2
	movapd	%xmm2, %xmm0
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
	pxor	%xmm0, %xmm0
	movsd	.LC1(%rip), %xmm2
	movl	$50, %eax
	movapd	%xmm0, %xmm1
	.p2align 4,,10
	.p2align 3
.L11:
	addsd	%xmm0, %xmm1
	addsd	%xmm2, %xmm0
	subl	$1, %eax
	jne	.L11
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
