	.text
	.file	"ft_printf.c"
	.globl	ft_printf                       # -- Begin function ft_printf
	.p2align	4, 0x90
	.type	ft_printf,@function
ft_printf:                              # @ft_printf
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$416, %rsp                      # imm = 0x1A0
	movaps	%xmm7, -416(%rbp)               # 16-byte Spill
	movaps	%xmm6, -400(%rbp)               # 16-byte Spill
	movaps	%xmm5, -384(%rbp)               # 16-byte Spill
	movaps	%xmm4, -368(%rbp)               # 16-byte Spill
	movaps	%xmm3, -352(%rbp)               # 16-byte Spill
	movaps	%xmm2, -336(%rbp)               # 16-byte Spill
	movaps	%xmm1, -320(%rbp)               # 16-byte Spill
	movaps	%xmm0, -304(%rbp)               # 16-byte Spill
	movq	%r9, -288(%rbp)                 # 8-byte Spill
	movq	%r8, -280(%rbp)                 # 8-byte Spill
	movq	%rcx, -272(%rbp)                # 8-byte Spill
	movq	%rdx, -264(%rbp)                # 8-byte Spill
	movq	%rsi, -256(%rbp)                # 8-byte Spill
	movq	%rdi, -248(%rbp)                # 8-byte Spill
	testb	%al, %al
	je	.LBB0_13
# %bb.12:
	movaps	-416(%rbp), %xmm0               # 16-byte Reload
	movaps	-400(%rbp), %xmm1               # 16-byte Reload
	movaps	-384(%rbp), %xmm2               # 16-byte Reload
	movaps	-368(%rbp), %xmm3               # 16-byte Reload
	movaps	-352(%rbp), %xmm4               # 16-byte Reload
	movaps	-336(%rbp), %xmm5               # 16-byte Reload
	movaps	-320(%rbp), %xmm6               # 16-byte Reload
	movaps	-304(%rbp), %xmm7               # 16-byte Reload
	movaps	%xmm7, -192(%rbp)
	movaps	%xmm6, -176(%rbp)
	movaps	%xmm5, -160(%rbp)
	movaps	%xmm4, -144(%rbp)
	movaps	%xmm3, -128(%rbp)
	movaps	%xmm2, -112(%rbp)
	movaps	%xmm1, -96(%rbp)
	movaps	%xmm0, -80(%rbp)
.LBB0_13:
	movq	-248(%rbp), %rax                # 8-byte Reload
	movq	-256(%rbp), %rcx                # 8-byte Reload
	movq	-264(%rbp), %rdx                # 8-byte Reload
	movq	-272(%rbp), %rsi                # 8-byte Reload
	movq	-280(%rbp), %rdi                # 8-byte Reload
	movq	-288(%rbp), %r8                 # 8-byte Reload
	movq	%r8, -200(%rbp)
	movq	%rdi, -208(%rbp)
	movq	%rsi, -216(%rbp)
	movq	%rdx, -224(%rbp)
	movq	%rcx, -232(%rbp)
	movq	%rax, -16(%rbp)
	movl	$0, -52(%rbp)
	movl	$0, -56(%rbp)
	cmpq	$0, -16(%rbp)
	jne	.LBB0_2
# %bb.1:
	movl	$-1, -4(%rbp)
	jmp	.LBB0_11
.LBB0_2:
	leaq	-48(%rbp), %rax
	leaq	-240(%rbp), %rcx
	movq	%rcx, 16(%rax)
	leaq	16(%rbp), %rcx
	movq	%rcx, 8(%rax)
	movl	$48, 4(%rax)
	movl	$8, (%rax)
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	movq	-16(%rbp), %rax
	movslq	-56(%rbp), %rcx
	cmpb	$0, (%rax,%rcx)
	je	.LBB0_10
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-16(%rbp), %rax
	movslq	-56(%rbp), %rcx
	movsbl	(%rax,%rcx), %eax
	cmpl	$37, %eax
	jne	.LBB0_8
# %bb.5:                                #   in Loop: Header=BB0_3 Depth=1
	movl	-56(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -56(%rbp)
	movq	-16(%rbp), %rax
	movslq	-56(%rbp), %rcx
	movsbl	(%rax,%rcx), %eax
	cmpl	$0, %eax
	jne	.LBB0_7
# %bb.6:
	movl	$-1, -4(%rbp)
	jmp	.LBB0_11
.LBB0_7:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-16(%rbp), %rax
	movslq	-56(%rbp), %rcx
	movb	(%rax,%rcx), %al
	leaq	-48(%rbp), %rsi
	movsbl	%al, %edi
	callq	ft_check
	addl	-52(%rbp), %eax
	movl	%eax, -52(%rbp)
	jmp	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-16(%rbp), %rax
	movslq	-56(%rbp), %rcx
	movsbl	(%rax,%rcx), %edi
	callq	ft_putchar
	addl	-52(%rbp), %eax
	movl	%eax, -52(%rbp)
.LBB0_9:                                #   in Loop: Header=BB0_3 Depth=1
	movl	-56(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -56(%rbp)
	jmp	.LBB0_3
.LBB0_10:
	leaq	-48(%rbp), %rax
	movl	-52(%rbp), %eax
	movl	%eax, -4(%rbp)
.LBB0_11:
	movl	-4(%rbp), %eax
	addq	$416, %rsp                      # imm = 0x1A0
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end0:
	.size	ft_printf, .Lfunc_end0-ft_printf
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function ft_check
	.type	ft_check,@function
ft_check:                               # @ft_check
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$160, %rsp
	movb	%dil, %al
	movb	%al, -1(%rbp)
	movq	%rsi, -16(%rbp)
	movl	$0, -20(%rbp)
	movsbl	-1(%rbp), %eax
	cmpl	$99, %eax
	jne	.LBB1_5
# %bb.1:
	movq	-16(%rbp), %rax
	movq	%rax, -32(%rbp)                 # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -24(%rbp)                 # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_3
# %bb.2:
	movq	-32(%rbp), %rcx                 # 8-byte Reload
	movl	-24(%rbp), %edx                 # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -40(%rbp)                 # 8-byte Spill
	jmp	.LBB1_4
.LBB1_3:
	movq	-32(%rbp), %rcx                 # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -40(%rbp)                 # 8-byte Spill
.LBB1_4:
	movq	-40(%rbp), %rax                 # 8-byte Reload
	movl	(%rax), %eax
                                        # kill: def $al killed $al killed $eax
	movsbl	%al, %edi
	callq	ft_putchar
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
	jmp	.LBB1_40
.LBB1_5:
	movsbl	-1(%rbp), %eax
	cmpl	$115, %eax
	jne	.LBB1_10
# %bb.6:
	movq	-16(%rbp), %rax
	movq	%rax, -56(%rbp)                 # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -44(%rbp)                 # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_8
# %bb.7:
	movq	-56(%rbp), %rcx                 # 8-byte Reload
	movl	-44(%rbp), %edx                 # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -64(%rbp)                 # 8-byte Spill
	jmp	.LBB1_9
.LBB1_8:
	movq	-56(%rbp), %rcx                 # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -64(%rbp)                 # 8-byte Spill
.LBB1_9:
	movq	-64(%rbp), %rax                 # 8-byte Reload
	movq	(%rax), %rdi
	callq	ft_putstr
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
	jmp	.LBB1_39
.LBB1_10:
	movsbl	-1(%rbp), %eax
	cmpl	$100, %eax
	je	.LBB1_12
# %bb.11:
	movsbl	-1(%rbp), %eax
	cmpl	$105, %eax
	jne	.LBB1_16
.LBB1_12:
	movq	-16(%rbp), %rax
	movq	%rax, -80(%rbp)                 # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -68(%rbp)                 # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_14
# %bb.13:
	movq	-80(%rbp), %rcx                 # 8-byte Reload
	movl	-68(%rbp), %edx                 # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -88(%rbp)                 # 8-byte Spill
	jmp	.LBB1_15
.LBB1_14:
	movq	-80(%rbp), %rcx                 # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -88(%rbp)                 # 8-byte Spill
.LBB1_15:
	movq	-88(%rbp), %rax                 # 8-byte Reload
	movl	(%rax), %edi
	callq	ft_putnbr
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
	jmp	.LBB1_38
.LBB1_16:
	movsbl	-1(%rbp), %eax
	cmpl	$117, %eax
	jne	.LBB1_21
# %bb.17:
	movq	-16(%rbp), %rax
	movq	%rax, -104(%rbp)                # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -92(%rbp)                 # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_19
# %bb.18:
	movq	-104(%rbp), %rcx                # 8-byte Reload
	movl	-92(%rbp), %edx                 # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -112(%rbp)                # 8-byte Spill
	jmp	.LBB1_20
.LBB1_19:
	movq	-104(%rbp), %rcx                # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -112(%rbp)                # 8-byte Spill
.LBB1_20:
	movq	-112(%rbp), %rax                # 8-byte Reload
	movl	(%rax), %edi
	callq	ft_put_unsigned
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
	jmp	.LBB1_37
.LBB1_21:
	movsbl	-1(%rbp), %eax
	cmpl	$112, %eax
	jne	.LBB1_26
# %bb.22:
	movq	-16(%rbp), %rax
	movq	%rax, -128(%rbp)                # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -116(%rbp)                # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_24
# %bb.23:
	movq	-128(%rbp), %rcx                # 8-byte Reload
	movl	-116(%rbp), %edx                # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -136(%rbp)                # 8-byte Spill
	jmp	.LBB1_25
.LBB1_24:
	movq	-128(%rbp), %rcx                # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -136(%rbp)                # 8-byte Spill
.LBB1_25:
	movq	-136(%rbp), %rax                # 8-byte Reload
	movq	(%rax), %rdi
	callq	ft_put_ptr
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
	jmp	.LBB1_36
.LBB1_26:
	movsbl	-1(%rbp), %eax
	cmpl	$120, %eax
	je	.LBB1_28
# %bb.27:
	movsbl	-1(%rbp), %eax
	cmpl	$88, %eax
	jne	.LBB1_32
.LBB1_28:
	movq	-16(%rbp), %rax
	movq	%rax, -152(%rbp)                # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -140(%rbp)                # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_30
# %bb.29:
	movq	-152(%rbp), %rcx                # 8-byte Reload
	movl	-140(%rbp), %edx                # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -160(%rbp)                # 8-byte Spill
	jmp	.LBB1_31
.LBB1_30:
	movq	-152(%rbp), %rcx                # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -160(%rbp)                # 8-byte Spill
.LBB1_31:
	movq	-160(%rbp), %rax                # 8-byte Reload
	movl	(%rax), %edi
	movsbl	-1(%rbp), %esi
	callq	ft_put_hex
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
	jmp	.LBB1_35
.LBB1_32:
	movsbl	-1(%rbp), %eax
	cmpl	$37, %eax
	jne	.LBB1_34
# %bb.33:
	movl	$37, %edi
	callq	ft_putchar
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
.LBB1_34:
	jmp	.LBB1_35
.LBB1_35:
	jmp	.LBB1_36
.LBB1_36:
	jmp	.LBB1_37
.LBB1_37:
	jmp	.LBB1_38
.LBB1_38:
	jmp	.LBB1_39
.LBB1_39:
	jmp	.LBB1_40
.LBB1_40:
	movl	-20(%rbp), %eax
	addq	$160, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	ft_check, .Lfunc_end1-ft_check
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 12.0.1-19ubuntu3"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym ft_check
	.addrsig_sym ft_putchar
	.addrsig_sym ft_putstr
	.addrsig_sym ft_putnbr
	.addrsig_sym ft_put_unsigned
	.addrsig_sym ft_put_ptr
	.addrsig_sym ft_put_hex
