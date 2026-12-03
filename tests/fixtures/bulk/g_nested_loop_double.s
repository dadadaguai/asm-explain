	.file	"g_nested_loop_double.cpp"
	.text
	.p2align 4
	.globl	_Z1fi
	.type	_Z1fi, @function
_Z1fi:
.LFB0:
	.cfi_startproc
	endbr64
	movsd	.LC1(%rip), %xmm1
	xorl	%esi, %esi
	pxor	%xmm0, %xmm0
	testl	%edi, %edi
	jle	.L10
	movl	%esi, %ecx
	addl	$1, %esi
	cmpl	%esi, %edi
	je	.L11
	.p2align 4,,10
	.p2align 3
.L6:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L4:
	movl	%eax, %edx
	addsd	%xmm1, %xmm0
	addl	$1, %eax
	cmpl	%edx, %ecx
	jne	.L4
	movl	%esi, %ecx
	addl	$1, %esi
	cmpl	%esi, %edi
	jne	.L6
.L11:
	ret
.L10:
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
	xorl	%esi, %esi
	movsd	.LC1(%rip), %xmm1
	pxor	%xmm0, %xmm0
	movl	%esi, %ecx
	addl	$1, %esi
	cmpl	$10, %esi
	je	.L17
	.p2align 4,,10
	.p2align 3
.L15:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L14:
	movl	%eax, %edx
	addsd	%xmm1, %xmm0
	addl	$1, %eax
	cmpl	%edx, %ecx
	jne	.L14
	movl	%esi, %ecx
	addl	$1, %esi
	cmpl	$10, %esi
	jne	.L15
.L17:
	cvttsd2sil	%xmm0, %eax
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
