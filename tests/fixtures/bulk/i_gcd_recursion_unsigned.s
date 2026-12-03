	.file	"i_gcd_recursion_unsigned.cpp"
	.text
	.p2align 4
	.globl	_Z3gcdjj
	.type	_Z3gcdjj, @function
_Z3gcdjj:
.LFB0:
	.cfi_startproc
	endbr64
	movl	%edi, %eax
	movl	%esi, %r8d
	testl	%esi, %esi
	jne	.L3
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L5:
	movl	%edx, %r8d
.L3:
	xorl	%edx, %edx
	divl	%r8d
	movl	%r8d, %eax
	testl	%edx, %edx
	jne	.L5
	movl	%r8d, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	movl	%edi, %r8d
	movl	%r8d, %eax
	ret
	.cfi_endproc
.LFE0:
	.size	_Z3gcdjj, .-_Z3gcdjj
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movl	$48, %eax
	movl	$36, %r8d
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L10:
	movl	%edx, %r8d
.L9:
	xorl	%edx, %edx
	divl	%r8d
	movl	%r8d, %eax
	testl	%edx, %edx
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
