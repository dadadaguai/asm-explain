	.file	"simple.cpp"            # asm-explain: x86.directive.file
	.text                           # asm-explain: x86.directive.text
	.globl	_Z3addii                # asm-explain: x86.directive.globl name=_Z3addii
	.type	_Z3addii, @function     # asm-explain: x86.directive.type
_Z3addii:
.LFB0:
	.cfi_startproc                  # asm-explain: x86.directive.cfi
	endbr64                         # asm-explain: x86.endbr64
	pushq	%rbp                    # asm-explain: x86.push src=rbp
	.cfi_def_cfa_offset 16          # asm-explain: x86.directive.cfi
	.cfi_offset 6, -16              # asm-explain: x86.directive.cfi
	movq	%rsp, %rbp              # asm-explain: x86.prologue dst=rbp src=rsp
	.cfi_def_cfa_register 6         # asm-explain: x86.directive.cfi
	movl	%edi, -4(%rbp)          # asm-explain: x86.mov dst=-4(%rbp) src=edi
	movl	%esi, -8(%rbp)          # asm-explain: x86.mov dst=-8(%rbp) src=esi
	movl	-4(%rbp), %edx          # asm-explain: x86.mov dst=edx src=-4(%rbp)
	movl	-8(%rbp), %eax          # asm-explain: x86.mov dst=eax src=-8(%rbp)
	addl	%edx, %eax              # asm-explain: x86.add dst=eax src=edx
	popq	%rbp                    # asm-explain: x86.pop dst=rbp
	.cfi_def_cfa 7, 8               # asm-explain: x86.directive.cfi
	ret                             # asm-explain: x86.epilogue
	.cfi_endproc                    # asm-explain: x86.directive.cfi
.LFE0:
	.size	_Z3addii, .-_Z3addii    # asm-explain: x86.directive.size
	.globl	main                    # asm-explain: x86.directive.globl name=main
	.type	main, @function         # asm-explain: x86.directive.type
main:
.LFB1:
	.cfi_startproc                  # asm-explain: x86.directive.cfi
	endbr64                         # asm-explain: x86.endbr64
	pushq	%rbp                    # asm-explain: x86.push src=rbp
	.cfi_def_cfa_offset 16          # asm-explain: x86.directive.cfi
	.cfi_offset 6, -16              # asm-explain: x86.directive.cfi
	movq	%rsp, %rbp              # asm-explain: x86.prologue dst=rbp src=rsp
	.cfi_def_cfa_register 6         # asm-explain: x86.directive.cfi
	subq	$16, %rsp               # asm-explain: x86.sub dst=rsp src=16
	movl	$3, -8(%rbp)            # asm-explain: x86.mov dst=-8(%rbp) src=3
	movl	-8(%rbp), %eax          # asm-explain: x86.mov dst=eax src=-8(%rbp)
	addl	$5, %eax                # asm-explain: x86.add dst=eax src=5
	movl	%eax, -4(%rbp)          # asm-explain: x86.mov dst=-4(%rbp) src=eax
	movl	-4(%rbp), %edx          # asm-explain: x86.mov dst=edx src=-4(%rbp)
	movl	-8(%rbp), %eax          # asm-explain: x86.mov dst=eax src=-8(%rbp)
	movl	%edx, %esi              # asm-explain: x86.mov dst=esi src=edx
	movl	%eax, %edi              # asm-explain: x86.mov dst=edi src=eax
	call	_Z3addii                # asm-explain: x86.call target=_Z3addii
	nop                             # asm-explain: x86.nop
	leave                           # asm-explain: x86.leave
	.cfi_def_cfa 7, 8               # asm-explain: x86.directive.cfi
	ret                             # asm-explain: x86.epilogue
	.cfi_endproc                    # asm-explain: x86.directive.cfi
.LFE1:
	.size	main, .-main            # asm-explain: x86.directive.size
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"  # asm-explain: x86.directive.ident
	.section	.note.GNU-stack,"",@progbits  # asm-explain: x86.directive.section section=指定段（.note.GNU-stack）
	.section	.note.gnu.property,"a"  # asm-explain: x86.directive.section section=指定段（.note.gnu.property）
	.align 8                        # asm-explain: x86.directive.align
	.long	1f - 0f                 # asm-explain: x86.directive.long
	.long	4f - 1f                 # asm-explain: x86.directive.long
	.long	5                       # asm-explain: x86.directive.long
0:
	.string	"GNU"                   # asm-explain: x86.directive.string
1:
	.align 8                        # asm-explain: x86.directive.align
	.long	0xc0000002              # asm-explain: x86.directive.long
	.long	3f - 2f                 # asm-explain: x86.directive.long
2:
	.long	0x3                     # asm-explain: x86.directive.long
3:
	.align 8                        # asm-explain: x86.directive.align
4:
