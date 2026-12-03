	.file	"f_class_virtual.cpp"
	.text
	.section	.text._ZN7Derived1fEi,"axG",@progbits,_ZN7Derived1fEi,comdat
	.align 2
	.p2align 4
	.weak	_ZN7Derived1fEi
	.type	_ZN7Derived1fEi, @function
_ZN7Derived1fEi:
.LFB1:
	.cfi_startproc
	endbr64
	leal	(%rsi,%rsi), %eax
	ret
	.cfi_endproc
.LFE1:
	.size	_ZN7Derived1fEi, .-_ZN7Derived1fEi
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB2:
	.cfi_startproc
	endbr64
	movl	$42, %eax
	ret
	.cfi_endproc
.LFE2:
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
