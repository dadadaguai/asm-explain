	.file	"f_class_stl.cpp"
	.text
	.section	.text._ZNSt12_Vector_baseI1WSaIS0_EED2Ev,"axG",@progbits,_ZNSt12_Vector_baseI1WSaIS0_EED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt12_Vector_baseI1WSaIS0_EED2Ev
	.type	_ZNSt12_Vector_baseI1WSaIS0_EED2Ev, @function
_ZNSt12_Vector_baseI1WSaIS0_EED2Ev:
.LFB887:
	.cfi_startproc
	endbr64
	movq	(%rdi), %r8
	testq	%r8, %r8
	je	.L1
	movq	16(%rdi), %rsi
	movq	%r8, %rdi
	subq	%r8, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L1:
	ret
	.cfi_endproc
.LFE887:
	.size	_ZNSt12_Vector_baseI1WSaIS0_EED2Ev, .-_ZNSt12_Vector_baseI1WSaIS0_EED2Ev
	.weak	_ZNSt12_Vector_baseI1WSaIS0_EED1Ev
	.set	_ZNSt12_Vector_baseI1WSaIS0_EED1Ev,_ZNSt12_Vector_baseI1WSaIS0_EED2Ev
	.section	.rodata._ZNSt6vectorI1WSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_.str1.1,"aMS",@progbits,1
.LC0:
	.string	"vector::_M_realloc_insert"
	.section	.text._ZNSt6vectorI1WSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"axG",@progbits,_ZNSt6vectorI1WSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorI1WSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.type	_ZNSt6vectorI1WSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_, @function
_ZNSt6vectorI1WSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_:
.LFB924:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdx, %rcx
	movabsq	$2305843009213693951, %rdx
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
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	8(%rdi), %r12
	movq	(%rdi), %r15
	movq	%r12, %rax
	subq	%r15, %rax
	sarq	$2, %rax
	cmpq	%rdx, %rax
	je	.L24
	testq	%rax, %rax
	movl	$1, %edx
	movq	%rsi, %r14
	movq	%rdi, %rbp
	cmovne	%rax, %rdx
	xorl	%esi, %esi
	addq	%rdx, %rax
	movq	%r14, %rdx
	setc	%sil
	subq	%r15, %rdx
	testq	%rsi, %rsi
	jne	.L17
	testq	%rax, %rax
	jne	.L9
	xorl	%ebx, %ebx
	xorl	%r13d, %r13d
.L15:
	movq	%r12, %r8
	movl	(%rcx), %eax
	leaq	4(%r13,%rdx), %r9
	subq	%r14, %r8
	movl	%eax, 0(%r13,%rdx)
	leaq	(%r9,%r8), %r12
	testq	%rdx, %rdx
	jg	.L25
	testq	%r8, %r8
	jg	.L13
	testq	%r15, %r15
	jne	.L23
.L14:
	movq	%r13, 0(%rbp)
	movq	%r12, 8(%rbp)
	movq	%rbx, 16(%rbp)
	addq	$24, %rsp
	.cfi_remember_state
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
	.p2align 4,,10
	.p2align 3
.L25:
	.cfi_restore_state
	movq	%r15, %rsi
	movq	%r13, %rdi
	movq	%r8, 8(%rsp)
	movq	%r9, (%rsp)
	call	memmove@PLT
	movq	8(%rsp), %r8
	movq	(%rsp), %r9
	testq	%r8, %r8
	jg	.L13
.L23:
	movq	16(%rbp), %rsi
	movq	%r15, %rdi
	subq	%r15, %rsi
	call	_ZdlPvm@PLT
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L13:
	movq	%r8, %rdx
	movq	%r14, %rsi
	movq	%r9, %rdi
	call	memcpy@PLT
	testq	%r15, %r15
	je	.L14
	jmp	.L23
	.p2align 4,,10
	.p2align 3
.L17:
	movabsq	$9223372036854775804, %rbx
.L8:
	movq	%rbx, %rdi
	movq	%rcx, 8(%rsp)
	movq	%rdx, (%rsp)
	call	_Znwm@PLT
	movq	(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	%rax, %r13
	addq	%rax, %rbx
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L9:
	movabsq	$2305843009213693951, %rsi
	cmpq	%rsi, %rax
	cmova	%rsi, %rax
	leaq	0(,%rax,4), %rbx
	jmp	.L8
.L24:
	leaq	.LC0(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
	.cfi_endproc
.LFE924:
	.size	_ZNSt6vectorI1WSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_, .-_ZNSt6vectorI1WSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.section	.text.unlikely,"ax",@progbits
.LCOLDB1:
	.section	.text.startup,"ax",@progbits
.LHOTB1:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB866:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA866
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xorl	%esi, %esi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	xorl	%ebx, %ebx
	subq	$48, %rsp
	.cfi_def_cfa_offset 80
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	leaq	16(%rsp), %rbp
	leaq	12(%rsp), %r12
	movq	$0, 16(%rsp)
	movq	$0, 24(%rsp)
	movq	$0, 32(%rsp)
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L40:
	movl	%ebx, (%rax)
	addq	$4, %rax
	addl	$1, %ebx
	movq	%rax, 24(%rsp)
	cmpl	$30, %ebx
	je	.L29
.L41:
	movq	32(%rsp), %rsi
.L30:
	movl	%ebx, 12(%rsp)
	cmpq	%rax, %rsi
	jne	.L40
	movq	%r12, %rdx
	movq	%rbp, %rdi
.LEHB0:
	call	_ZNSt6vectorI1WSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
.LEHE0:
	addl	$1, %ebx
	movq	24(%rsp), %rax
	cmpl	$30, %ebx
	jne	.L41
	.p2align 4,,10
	.p2align 3
.L29:
	movq	16(%rsp), %rdx
	xorl	%r12d, %r12d
	cmpq	%rax, %rdx
	je	.L31
	.p2align 4,,10
	.p2align 3
.L32:
	movl	(%rdx), %ecx
	addq	$4, %rdx
	leal	(%r12,%rcx,2), %r12d
	cmpq	%rax, %rdx
	jne	.L32
.L31:
	movq	%rbp, %rdi
	call	_ZNSt12_Vector_baseI1WSaIS0_EED2Ev
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L42
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	movl	%r12d, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L42:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
.L36:
	endbr64
	movq	%rax, %r12
	jmp	.L33
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA866:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE866-.LLSDACSB866
.LLSDACSB866:
	.uleb128 .LEHB0-.LFB866
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L36-.LFB866
	.uleb128 0
.LLSDACSE866:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC866
	.type	main.cold, @function
main.cold:
.LFSB866:
.L33:
	.cfi_def_cfa_offset 80
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
	movq	%rbp, %rdi
	call	_ZNSt12_Vector_baseI1WSaIS0_EED2Ev
	movq	%r12, %rdi
.LEHB1:
	call	_Unwind_Resume@PLT
.LEHE1:
	.cfi_endproc
.LFE866:
	.section	.gcc_except_table
.LLSDAC866:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC866-.LLSDACSBC866
.LLSDACSBC866:
	.uleb128 .LEHB1-.LCOLDB1
	.uleb128 .LEHE1-.LEHB1
	.uleb128 0
	.uleb128 0
.LLSDACSEC866:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE1:
	.section	.text.startup
.LHOTE1:
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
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
