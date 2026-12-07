	.file	"f_enum_switch_loop.cpp"
	.text
	.p2align 4
	.globl	_Z5apply2Opii
	.type	_Z5apply2Opii, @function
_Z5apply2Opii:
.LFB0:
	.cfi_startproc
	endbr64
	leal	(%rsi,%rdx), %eax
	testl	%edi, %edi
	je	.L1
	movl	%esi, %eax
	subl	%edx, %eax
	cmpl	$1, %edi
	je	.L1
	movl	%esi, %eax
	imull	%edx, %eax
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z5apply2Opii, .-_Z5apply2Opii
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
	movl	$2863311531, %edi
	.p2align 4,,10
	.p2align 3
.L14:
	movl	%eax, %edx
	leal	2(%rax), %ecx
	imulq	%rdi, %rdx
	shrq	$33, %rdx
	leal	(%rdx,%rdx,2), %esi
	movl	%eax, %edx
	subl	%esi, %edx
	je	.L13
	leal	(%rax,%rax), %esi
	leal	-2(%rax), %ecx
	cmpl	$1, %edx
	cmovne	%esi, %ecx
.L13:
	addl	$1, %eax
	addl	%ecx, %r8d
	cmpl	$10, %eax
	jne	.L14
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
