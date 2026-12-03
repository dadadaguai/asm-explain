	.file	"i_popcount_unsigned.cpp"
	.text
	.p2align 4
	.globl	_Z1fj
	.type	_Z1fj, @function
_Z1fj:
.LFB0:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	testl	%edi, %edi
	je	.L4
	.p2align 4,,10
	.p2align 3
.L3:
	movl	%edi, %edx
	andl	$1, %edx
	addl	%edx, %eax
	shrl	%edi
	jne	.L3
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fj, .-_Z1fj
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movl	$24, %edx
	xorl	%r8d, %r8d
	movl	$11259375, %eax
	.p2align 4,,10
	.p2align 3
.L8:
	movl	%eax, %ecx
	shrl	%eax
	andl	$1, %ecx
	addl	%ecx, %r8d
	subl	$1, %edx
	jne	.L8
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
