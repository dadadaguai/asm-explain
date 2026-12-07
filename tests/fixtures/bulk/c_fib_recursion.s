	.file	"c_fib_recursion.c"
	.text
	.p2align 4
	.globl	fib
	.type	fib, @function
fib:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	movl	%edi, 8(%rsp)
	cmpl	$1, %edi
	jle	.L2
	movl	%edi, 4(%rsp)
	movl	$0, 12(%rsp)
.L19:
	movl	4(%rsp), %edi
	movl	$1, %eax
	leal	-1(%rdi), %r11d
	cmpl	$2, %edi
	je	.L3
	movl	$0, 16(%rsp)
.L18:
	leal	-1(%r11), %r10d
	movl	$1, %eax
	cmpl	$2, %r11d
	je	.L4
	movl	$0, 20(%rsp)
	movl	%r11d, 28(%rsp)
.L17:
	leal	-1(%r10), %r11d
	movl	$1, %eax
	cmpl	$2, %r10d
	je	.L5
	movl	$0, 24(%rsp)
	movl	%r10d, 32(%rsp)
.L16:
	leal	-1(%r11), %ebp
	movl	$1, %eax
	cmpl	$2, %r11d
	je	.L6
	xorl	%r15d, %r15d
.L15:
	leal	-1(%rbp), %r13d
	movl	$1, %eax
	cmpl	$2, %ebp
	je	.L7
	xorl	%edx, %edx
.L14:
	movl	$1, %eax
	cmpl	$2, %r13d
	je	.L8
	leal	-3(%r13), %r12d
	leal	-6(%r13), %ecx
	xorl	%r8d, %r8d
	movl	%r12d, %eax
	leal	-4(%r13), %esi
	andl	$-2, %eax
	subl	%eax, %ecx
.L13:
	leal	2(%rsi), %ebx
	cmpl	$-1, %esi
	je	.L9
	movl	%r12d, %r9d
	xorl	%r14d, %r14d
	movl	%ebp, %r12d
.L12:
	leal	-1(%rbx), %ebp
	movl	$1, %eax
	cmpl	$2, %ebx
	je	.L10
	xorl	%r10d, %r10d
.L11:
	leal	-1(%rbp), %edi
	movl	%esi, 60(%rsp)
	subl	$2, %ebp
	movl	%r9d, 56(%rsp)
	movl	%ecx, 52(%rsp)
	movl	%r10d, 48(%rsp)
	movl	%r8d, 44(%rsp)
	movl	%edx, 40(%rsp)
	movl	%r11d, 36(%rsp)
	call	fib
	movl	48(%rsp), %r10d
	movl	36(%rsp), %r11d
	movl	40(%rsp), %edx
	movl	44(%rsp), %r8d
	addl	%eax, %r10d
	cmpl	$1, %ebp
	movl	52(%rsp), %ecx
	movl	56(%rsp), %r9d
	movl	60(%rsp), %esi
	jg	.L11
	leal	-3(%rbx), %eax
	andl	$1, %eax
	addl	%r10d, %eax
.L10:
	subl	$2, %ebx
	addl	%eax, %r14d
	cmpl	$1, %ebx
	jg	.L12
	movl	%esi, %ebx
	movl	%r12d, %ebp
	movl	%r9d, %r12d
	andl	$1, %ebx
	addl	%r14d, %ebx
.L9:
	subl	$2, %esi
	addl	%ebx, %r8d
	cmpl	%esi, %ecx
	jne	.L13
	andl	$1, %r12d
	leal	(%r12,%r8), %eax
.L8:
	subl	$2, %r13d
	addl	%eax, %edx
	cmpl	$1, %r13d
	jg	.L14
	leal	-3(%rbp), %eax
	andl	$1, %eax
	addl	%edx, %eax
.L7:
	subl	$2, %ebp
	addl	%eax, %r15d
	cmpl	$1, %ebp
	jg	.L15
	leal	-3(%r11), %eax
	andl	$1, %eax
	addl	%r15d, %eax
.L6:
	subl	$2, %r11d
	addl	%eax, 24(%rsp)
	cmpl	$1, %r11d
	jg	.L16
	movl	32(%rsp), %r10d
	leal	-3(%r10), %eax
	andl	$1, %eax
	addl	24(%rsp), %eax
.L5:
	subl	$2, %r10d
	addl	%eax, 20(%rsp)
	cmpl	$1, %r10d
	jg	.L17
	movl	28(%rsp), %r11d
	leal	-3(%r11), %eax
	andl	$1, %eax
	addl	20(%rsp), %eax
.L4:
	subl	$2, %r11d
	addl	%eax, 16(%rsp)
	cmpl	$1, %r11d
	jg	.L18
	movl	4(%rsp), %eax
	subl	$3, %eax
	andl	$1, %eax
	addl	16(%rsp), %eax
.L3:
	subl	$2, 4(%rsp)
	movl	4(%rsp), %edi
	addl	%eax, 12(%rsp)
	cmpl	$1, %edi
	jg	.L19
	movl	8(%rsp), %eax
	andl	$1, %eax
	addl	12(%rsp), %eax
	movl	%eax, 8(%rsp)
.L2:
	movl	8(%rsp), %eax
	addq	$72, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE0:
	.size	fib, .-fib
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movl	$15, %edi
	jmp	fib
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
