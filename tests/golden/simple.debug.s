	.file	"simple.cpp"            # asm-explain: x86.directive.file
	.text                           # x86.directive.text
	.globl	_Z3addii                # x86.directive.globl name=_Z3addii
	.type	_Z3addii, @function     # x86.directive.type
_Z3addii:
.LFB0:
	.cfi_startproc                  # x86.directive.cfi
	endbr64                         # x86.endbr64
	pushq	%rbp                    # x86.push src=rbp
	.cfi_def_cfa_offset 16          # x86.directive.cfi
	.cfi_offset 6, -16              # x86.directive.cfi
	movq	%rsp, %rbp              # x86.prologue dst=rbp src=rsp
	.cfi_def_cfa_register 6         # x86.directive.cfi
	movl	%edi, -4(%rbp)          # x86.mov_store dst=[rbp - 4] src=edi
	movl	%esi, -8(%rbp)          # x86.mov_store dst=[rbp - 8] src=esi
	movl	-4(%rbp), %edx          # x86.mov_load dst=edx src=[rbp - 4]
	movl	-8(%rbp), %eax          # x86.mov_load dst=eax src=[rbp - 8]
	addl	%edx, %eax              # x86.add dst=eax src=edx
	popq	%rbp                    # x86.pop dst=rbp
	.cfi_def_cfa 7, 8               # x86.directive.cfi
	ret                             # x86.epilogue
	.cfi_endproc                    # x86.directive.cfi
.LFE0:
	.size	_Z3addii, .-_Z3addii    # x86.directive.size
	.globl	main                    # x86.directive.globl name=main
	.type	main, @function         # x86.directive.type
main:
.LFB1:
	.cfi_startproc                  # x86.directive.cfi
	endbr64                         # x86.endbr64
	pushq	%rbp                    # x86.push src=rbp
	.cfi_def_cfa_offset 16          # x86.directive.cfi
	.cfi_offset 6, -16              # x86.directive.cfi
	movq	%rsp, %rbp              # x86.prologue dst=rbp src=rsp
	.cfi_def_cfa_register 6         # x86.directive.cfi
	subq	$16, %rsp               # x86.sub dst=rsp src=16
	movl	$3, -8(%rbp)            # x86.mov_store dst=[rbp - 8] src=3
	movl	-8(%rbp), %eax          # x86.mov_load dst=eax src=[rbp - 8]
	addl	$5, %eax                # x86.add dst=eax src=5
	movl	%eax, -4(%rbp)          # x86.mov_store dst=[rbp - 4] src=eax
	movl	-4(%rbp), %edx          # x86.mov_load dst=edx src=[rbp - 4]
	movl	-8(%rbp), %eax          # x86.mov_load dst=eax src=[rbp - 8]
	movl	%edx, %esi              # x86.mov dst=esi src=edx
	movl	%eax, %edi              # x86.mov dst=edi src=eax
	call	_Z3addii                # x86.call target=_Z3addii
	nop                             # x86.nop
	leave                           # x86.leave
	.cfi_def_cfa 7, 8               # x86.directive.cfi
	ret                             # x86.epilogue
	.cfi_endproc                    # x86.directive.cfi
.LFE1:
	.size	main, .-main            # x86.directive.size
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"  # x86.directive.ident
	.section	.note.GNU-stack,"",@progbits  # x86.directive.section section=指定段（.note.GNU-stack）
	.section	.note.gnu.property,"a"  # x86.directive.section section=指定段（.note.gnu.property）
	.align 8                        # x86.directive.align
	.long	1f - 0f                 # x86.directive.long
	.long	4f - 1f                 # x86.directive.long
	.long	5                       # x86.directive.long
0:
	.string	"GNU"                   # x86.directive.string
1:
	.align 8                        # x86.directive.align
	.long	0xc0000002              # x86.directive.long
	.long	3f - 2f                 # x86.directive.long
2:
	.long	0x3                     # x86.directive.long
3:
	.align 8                        # x86.directive.align
4:
