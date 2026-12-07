	.file	"f_recursion_array.cpp"
	.text
	.p2align 4
	.globl	_Z3maxPKii
	.type	_Z3maxPKii, @function
_Z3maxPKii:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdi, %rcx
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
	subq	$136, %rsp
	.cfi_def_cfa_offset 192
	movl	%esi, 64(%rsp)
.L19:
	movl	(%rcx), %eax
	movl	%eax, 36(%rsp)
	movl	64(%rsp), %eax
	cmpl	$1, %eax
	je	.L1
	subl	$1, %eax
	addq	$4, %rcx
	movl	%eax, 64(%rsp)
	movq	%rcx, %r10
	movl	%eax, 12(%rsp)
	movq	%rcx, 40(%rsp)
.L18:
	movl	(%r10), %eax
	movl	%eax, 32(%rsp)
	movl	12(%rsp), %eax
	cmpl	$1, %eax
	je	.L3
	subl	$1, %eax
	addq	$4, %r10
	movl	%eax, 12(%rsp)
	movq	%r10, %r8
	movl	%eax, 16(%rsp)
	movq	%r10, 48(%rsp)
.L17:
	movl	(%r8), %eax
	movl	%eax, 28(%rsp)
	movl	16(%rsp), %eax
	cmpl	$1, %eax
	je	.L4
	subl	$1, %eax
	addq	$4, %r8
	movl	%eax, 16(%rsp)
	movl	%eax, %r10d
	movq	%r8, %r9
	movq	%r8, 56(%rsp)
.L16:
	movl	(%r9), %eax
	movl	%eax, 24(%rsp)
	cmpl	$1, %r10d
	je	.L5
	subl	$1, %r10d
	addq	$4, %r9
	movl	%r10d, 68(%rsp)
	movl	%r10d, %ecx
	movq	%r9, %rdx
	movq	%r9, 72(%rsp)
.L15:
	movl	(%rdx), %eax
	movl	%eax, 20(%rsp)
	cmpl	$1, %ecx
	je	.L6
	subl	$1, %ecx
	addq	$4, %rdx
	movl	%ecx, %ebp
	movq	%rdx, %rbx
.L14:
	movl	(%rbx), %r9d
	cmpl	$1, %ebp
	je	.L7
	subl	$1, %ebp
	addq	$4, %rbx
	movl	%ebp, %r13d
	movq	%rbx, %r12
	movl	%ebp, %r10d
	movq	%rbx, %r11
.L13:
	movl	(%r12), %r8d
	cmpl	$1, %r13d
	je	.L8
	addq	$4, %r12
	subl	$1, %r13d
	movq	%r12, %r14
	movl	%r13d, %r15d
	movl	%r8d, %r12d
	movl	%r13d, %r8d
	movl	%r9d, %r13d
	movq	%r14, %r9
.L12:
	movl	(%r14), %ebx
	cmpl	$1, %r15d
	je	.L9
	subl	$1, %r15d
	addq	$4, %r14
	movl	%r15d, 96(%rsp)
	movl	%r15d, %esi
	movq	%r14, %rdi
	movq	%rdx, %r15
	movq	%r14, 80(%rsp)
	movl	%ecx, %r14d
.L11:
	movl	(%rdi), %ebp
	cmpl	$1, %esi
	je	.L10
	subl	$1, %esi
	addq	$4, %rdi
	movq	%r9, 120(%rsp)
	movl	%r8d, 116(%rsp)
	movq	%r11, 104(%rsp)
	movl	%r10d, 112(%rsp)
	movl	%esi, 100(%rsp)
	movq	%rdi, 88(%rsp)
	call	_Z3maxPKii
	movq	88(%rsp), %rdi
	movl	100(%rsp), %esi
	cmpl	%eax, %ebp
	movl	112(%rsp), %r10d
	movq	104(%rsp), %r11
	movl	116(%rsp), %r8d
	movq	120(%rsp), %r9
	jle	.L11
	.p2align 4,,10
	.p2align 3
.L10:
	movl	%r14d, %ecx
	movq	%r15, %rdx
	movq	80(%rsp), %r14
	movl	96(%rsp), %r15d
	cmpl	%ebx, %ebp
	jge	.L12
.L9:
	movq	%r9, %rax
	movl	%r13d, %r9d
	movl	%r8d, %r13d
	movl	%r12d, %r8d
	movq	%rax, %r12
	cmpl	%r8d, %ebx
	jge	.L13
.L8:
	movl	%r10d, %ebp
	movq	%r11, %rbx
	cmpl	%r9d, %r8d
	jge	.L14
.L7:
	cmpl	20(%rsp), %r9d
	jge	.L15
.L6:
	movl	68(%rsp), %r10d
	movq	72(%rsp), %r9
	movl	24(%rsp), %esi
	cmpl	%esi, 20(%rsp)
	jge	.L16
.L5:
	movq	56(%rsp), %r8
	movl	28(%rsp), %edi
	cmpl	%edi, 24(%rsp)
	jge	.L17
.L4:
	movq	48(%rsp), %r10
	movl	32(%rsp), %esi
	cmpl	%esi, 28(%rsp)
	jge	.L18
.L3:
	movq	40(%rsp), %rcx
	movl	36(%rsp), %edi
	cmpl	%edi, 32(%rsp)
	jge	.L19
.L1:
	movl	36(%rsp), %eax
	addq	$136, %rsp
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
	.size	_Z3maxPKii, .-_Z3maxPKii
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$6, %esi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	movabsq	$38654705667, %rax
	movq	%rsp, %rdi
	movq	%rax, (%rsp)
	movabsq	$34359738370, %rax
	movq	%rax, 8(%rsp)
	movabsq	$30064771073, %rax
	movq	%rax, 16(%rsp)
	call	_Z3maxPKii
	movq	24(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L61
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L61:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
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
