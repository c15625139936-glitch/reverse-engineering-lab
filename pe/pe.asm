
lab_demo_pe.exe:	file format coff-x86-64

Disassembly of section .text:

0000000140001000 <__mingw_invalidParameterHandler>:
140001000:     	retq
140001001:     	nopl	(%rax)
140001005:     	nopw	%cs:(%rax,%rax)

0000000140001010 <safe_flush>:
140001010:     	xorl	%ecx, %ecx
140001012:     	jmp	0x140002bc0 <fflush>
140001017:     	nopw	(%rax,%rax)

0000000140001020 <__tmainCRTStartup>:
140001020:     	pushq	%r15
140001022:     	pushq	%r14
140001024:     	pushq	%r13
140001026:     	pushq	%r12
140001028:     	pushq	%rbp
140001029:     	pushq	%rdi
14000102a:     	pushq	%rsi
14000102b:     	pushq	%rbx
14000102c:     	subq	$0x58, %rsp
140001030:     	movq	%gs:0x30, %rax
140001039:     	movq	0x8(%rax), %rsi
14000103d:     	movq	0x349c(%rip), %rbx      # 0x1400044e0 <.refptr.__native_startup_lock>
140001044:     	movq	0x726d(%rip), %rdi      # 0x1400082b8 <__imp_Sleep>
14000104b:     	jmp	0x140001060 <__tmainCRTStartup+0x40>
14000104d:     	nopl	(%rax)
140001050:     	cmpq	%rax, %rsi
140001053:     	je	0x140001108 <__tmainCRTStartup+0xe8>
140001059:     	movl	$0x3e8, %ecx            # imm = 0x3E8
14000105e:     	callq	*%rdi
140001060:     	xorl	%eax, %eax
140001062:     	lock
140001063:     	cmpxchgq	%rsi, (%rbx)
140001067:     	jne	0x140001050 <__tmainCRTStartup+0x30>
140001069:     	xorl	%r14d, %r14d
14000106c:     	movq	0x347d(%rip), %r12      # 0x1400044f0 <.refptr.__native_startup_state>
140001073:     	cmpl	$0x1, (%r12)
140001078:     	je	0x14000140d <__tmainCRTStartup+0x3ed>
14000107e:     	movl	(%r12), %r11d
140001082:     	testl	%r11d, %r11d
140001085:     	je	0x140001140 <__tmainCRTStartup+0x120>
14000108b:     	movl	$0x1, 0x5f6f(%rip)      # 0x140007004 <has_cctor>
140001095:     	testl	%r14d, %r14d
140001098:     	je	0x140001130 <__tmainCRTStartup+0x110>
14000109e:     	movq	0x33bb(%rip), %rax      # 0x140004460 <.refptr.__dyn_tls_init_callback>
1400010a5:     	movq	(%rax), %rax
1400010a8:     	testq	%rax, %rax
1400010ab:     	je	0x1400010b9 <__tmainCRTStartup+0x99>
1400010ad:     	xorl	%r8d, %r8d
1400010b0:     	movl	$0x2, %edx
1400010b5:     	xorl	%ecx, %ecx
1400010b7:     	callq	*%rax
1400010b9:     	callq	0x140002af0 <__p___initenv>
1400010be:     	movq	0x5f4b(%rip), %r8       # 0x140007010 <envp>
1400010c5:     	movl	0x5f55(%rip), %ecx      # 0x140007020 <argc>
1400010cb:     	movq	%r8, (%rax)
1400010ce:     	movq	0x5f43(%rip), %rdx      # 0x140007018 <argv>
1400010d5:     	callq	0x14000163d <main>
1400010da:     	movl	0x5f28(%rip), %ecx      # 0x140007008 <managedapp>
1400010e0:     	testl	%ecx, %ecx
1400010e2:     	je	0x140001406 <__tmainCRTStartup+0x3e6>
1400010e8:     	movl	0x5f16(%rip), %edx      # 0x140007004 <has_cctor>
1400010ee:     	testl	%edx, %edx
1400010f0:     	je	0x140001118 <__tmainCRTStartup+0xf8>
1400010f2:     	addq	$0x58, %rsp
1400010f6:     	popq	%rbx
1400010f7:     	popq	%rsi
1400010f8:     	popq	%rdi
1400010f9:     	popq	%rbp
1400010fa:     	popq	%r12
1400010fc:     	popq	%r13
1400010fe:     	popq	%r14
140001100:     	popq	%r15
140001102:     	retq
140001103:     	nopl	(%rax,%rax)
140001108:     	movl	$0x1, %r14d
14000110e:     	jmp	0x14000106c <__tmainCRTStartup+0x4c>
140001113:     	nopl	(%rax,%rax)
140001118:     	movl	%eax, 0x3c(%rsp)
14000111c:     	callq	0x140002bf0 <_cexit>
140001121:     	movl	0x3c(%rsp), %eax
140001125:     	jmp	0x1400010f2 <__tmainCRTStartup+0xd2>
140001127:     	nopw	(%rax,%rax)
140001130:     	xorl	%eax, %eax
140001132:     	xchgq	%rax, (%rbx)
140001135:     	jmp	0x14000109e <__tmainCRTStartup+0x7e>
14000113a:     	nopw	(%rax,%rax)
140001140:     	movl	$0x2, %ecx
140001145:     	movl	$0x1, (%r12)
14000114d:     	callq	0x140002ba0 <__acrt_iob_func>
140001152:     	xorl	%r9d, %r9d
140001155:     	movl	$0x4, %r8d
14000115b:     	xorl	%edx, %edx
14000115d:     	movq	%rax, %rcx
140001160:     	callq	0x140002bd0 <setvbuf>
140001165:     	leaq	-0x15c(%rip), %rcx      # 0x140001010 <safe_flush>
14000116c:     	callq	0x140002c00 <_crt_atexit>
140001171:     	movl	%eax, %esi
140001173:     	testl	%eax, %eax
140001175:     	jne	0x1400013f7 <__tmainCRTStartup+0x3d7>
14000117b:     	callq	0x140001be0 <_pei386_runtime_relocator>
140001180:     	leaq	0xfe9(%rip), %rcx       # 0x140002170 <_gnu_exception_handler>
140001187:     	callq	*0x7123(%rip)           # 0x1400082b0 <__imp_SetUnhandledExceptionFilter>
14000118d:     	movq	0x333c(%rip), %rdx      # 0x1400044d0 <.refptr.__mingw_oldexcpt_handler>
140001194:     	leaq	-0x19b(%rip), %rcx      # 0x140001000 <__mingw_invalidParameterHandler>
14000119b:     	movq	%rax, (%rdx)
14000119e:     	callq	0x140002c30 <_set_invalid_parameter_handler>
1400011a3:     	callq	0x1400025e0 <fpreset>
1400011a8:     	movq	0x32f1(%rip), %rax      # 0x1400044a0 <.refptr.__mingw_initltsdrot_force>
1400011af:     	movl	$0x1, (%rax)
1400011b5:     	movq	0x32f4(%rip), %rax      # 0x1400044b0 <.refptr.__mingw_initltsdyn_force>
1400011bc:     	movl	$0x1, (%rax)
1400011c2:     	movq	0x32f7(%rip), %rax      # 0x1400044c0 <.refptr.__mingw_initltssuo_force>
1400011c9:     	movl	$0x1, (%rax)
1400011cf:     	movq	0x325a(%rip), %rax      # 0x140004430 <.refptr.__ImageBase>
1400011d6:     	cmpw	$0x5a4d, (%rax)         # imm = 0x5A4D
1400011db:     	jne	0x140001220 <__tmainCRTStartup+0x200>
1400011dd:     	movslq	0x3c(%rax), %rdx
1400011e1:     	addq	%rdx, %rax
1400011e4:     	cmpl	$0x4550, (%rax)         # imm = 0x4550
1400011ea:     	jne	0x140001220 <__tmainCRTStartup+0x200>
1400011ec:     	movzwl	0x18(%rax), %edx
1400011f0:     	cmpw	$0x10b, %dx             # imm = 0x10B
1400011f5:     	je	0x1400013d8 <__tmainCRTStartup+0x3b8>
1400011fb:     	cmpw	$0x20b, %dx             # imm = 0x20B
140001200:     	jne	0x140001220 <__tmainCRTStartup+0x200>
140001202:     	cmpl	$0xe, 0x84(%rax)
140001209:     	jbe	0x140001220 <__tmainCRTStartup+0x200>
14000120b:     	movl	0xf8(%rax), %r9d
140001212:     	xorl	%esi, %esi
140001214:     	testl	%r9d, %r9d
140001217:     	setne	%sil
14000121b:     	nopl	(%rax,%rax)
140001220:     	movq	0x3269(%rip), %rax      # 0x140004490 <.refptr.__mingw_app_type>
140001227:     	movl	%esi, 0x5ddb(%rip)      # 0x140007008 <managedapp>
14000122d:     	movl	(%rax), %r8d
140001230:     	testl	%r8d, %r8d
140001233:     	jne	0x140001368 <__tmainCRTStartup+0x348>
140001239:     	movl	$0x1, %ecx
14000123e:     	callq	0x140002c28 <__set_app_type>
140001243:     	callq	0x140002bb0 <__p__fmode>
140001248:     	movq	0x3311(%rip), %rdx      # 0x140004560 <.refptr._fmode>
14000124f:     	movl	(%rdx), %edx
140001251:     	movl	%edx, (%rax)
140001253:     	callq	0x140002ba8 <__p__commode>
140001258:     	movq	0x32e1(%rip), %rdx      # 0x140004540 <.refptr._commode>
14000125f:     	movl	(%rdx), %edx
140001261:     	movl	%edx, (%rax)
140001263:     	callq	0x140001850 <_setargv>
140001268:     	testl	%eax, %eax
14000126a:     	js	0x140001359 <__tmainCRTStartup+0x339>
140001270:     	movq	0x3199(%rip), %rax      # 0x140004410 <.refptr._MINGW_INSTALL_DEBUG_MATHERR>
140001277:     	cmpl	$0x1, (%rax)
14000127a:     	je	0x1400013c7 <__tmainCRTStartup+0x3a7>
140001280:     	movq	0x31e9(%rip), %rax      # 0x140004470 <.refptr.__globallocalestatus>
140001287:     	cmpl	$-0x1, (%rax)
14000128a:     	je	0x1400013b8 <__tmainCRTStartup+0x398>
140001290:     	movq	0x3299(%rip), %rdx      # 0x140004530 <.refptr.__xi_z>
140001297:     	movq	0x3282(%rip), %rcx      # 0x140004520 <.refptr.__xi_a>
14000129e:     	callq	0x140002c20 <_initterm_e>
1400012a3:     	testl	%eax, %eax
1400012a5:     	jne	0x1400013fc <__tmainCRTStartup+0x3dc>
1400012ab:     	movq	0x32de(%rip), %rax      # 0x140004590 <.refptr._newmode>
1400012b2:     	leaq	0x5d57(%rip), %r8       # 0x140007010 <envp>
1400012b9:     	leaq	0x5d58(%rip), %rdx      # 0x140007018 <argv>
1400012c0:     	leaq	0x5d59(%rip), %rcx      # 0x140007020 <argc>
1400012c7:     	movl	(%rax), %eax
1400012c9:     	movl	%eax, 0x4c(%rsp)
1400012cd:     	movq	0x327c(%rip), %rax      # 0x140004550 <.refptr._dowildcard>
1400012d4:     	movl	(%rax), %r9d
1400012d7:     	leaq	0x4c(%rsp), %rax
1400012dc:     	movq	%rax, 0x20(%rsp)
1400012e1:     	callq	0x140002b30 <__getmainargs>
1400012e6:     	testl	%eax, %eax
1400012e8:     	js	0x140001359 <__tmainCRTStartup+0x339>
1400012ea:     	movl	0x5d30(%rip), %ebp      # 0x140007020 <argc>
1400012f0:     	leal	0x1(%rbp), %ecx
1400012f3:     	movslq	%ecx, %rcx
1400012f6:     	shlq	$0x3, %rcx
1400012fa:     	callq	0x140002c98 <malloc>
1400012ff:     	movq	%rax, %r13
140001302:     	testq	%rax, %rax
140001305:     	je	0x140001359 <__tmainCRTStartup+0x339>
140001307:     	testl	%ebp, %ebp
140001309:     	jle	0x140001385 <__tmainCRTStartup+0x365>
14000130b:     	movq	0x5d06(%rip), %r15      # 0x140007018 <argv>
140001312:     	movl	$0x1, %esi
140001317:     	jmp	0x140001339 <__tmainCRTStartup+0x319>
140001319:     	nopl	(%rax)
140001320:     	movq	-0x8(%r15,%rsi,8), %rdx
140001325:     	movq	%rdi, %r8
140001328:     	movq	%rax, %rcx
14000132b:     	callq	0x140002c58 <memcpy>
140001330:     	cmpq	%rsi, %rbp
140001333:     	je	0x140001380 <__tmainCRTStartup+0x360>
140001335:     	addq	$0x1, %rsi
140001339:     	movq	-0x8(%r15,%rsi,8), %rcx
14000133e:     	callq	0x140002b90 <strlen>
140001343:     	leaq	0x1(%rax), %rdi
140001347:     	movq	%rdi, %rcx
14000134a:     	callq	0x140002c98 <malloc>
14000134f:     	movq	%rax, -0x8(%r13,%rsi,8)
140001354:     	testq	%rax, %rax
140001357:     	jne	0x140001320 <__tmainCRTStartup+0x300>
140001359:     	movl	$0x8, %ecx
14000135e:     	callq	0x140002b00 <_amsg_exit>
140001363:     	nopl	(%rax,%rax)
140001368:     	movl	$0x2, %ecx
14000136d:     	callq	0x140002c28 <__set_app_type>
140001372:     	jmp	0x140001243 <__tmainCRTStartup+0x223>
140001377:     	nopw	(%rax,%rax)
140001380:     	leaq	(%r13,%rbp,8), %rax
140001385:     	movq	$0x0, (%rax)
14000138c:     	movq	0x317d(%rip), %rdx      # 0x140004510 <.refptr.__xc_z>
140001393:     	movq	0x3166(%rip), %rcx      # 0x140004500 <.refptr.__xc_a>
14000139a:     	movq	%r13, 0x5c77(%rip)      # 0x140007018 <argv>
1400013a1:     	callq	0x140002c18 <_initterm>
1400013a6:     	callq	0x140001830 <__main>
1400013ab:     	movl	$0x2, (%r12)
1400013b3:     	jmp	0x140001095 <__tmainCRTStartup+0x75>
1400013b8:     	movl	$0xffffffff, %ecx       # imm = 0xFFFFFFFF
1400013bd:     	callq	0x140002c70 <_configthreadlocale>
1400013c2:     	jmp	0x140001290 <__tmainCRTStartup+0x270>
1400013c7:     	leaq	0x542(%rip), %rcx       # 0x140001910 <_matherr>
1400013ce:     	callq	0x140001fc0 <__mingw_setusermatherr>
1400013d3:     	jmp	0x140001280 <__tmainCRTStartup+0x260>
1400013d8:     	cmpl	$0xe, 0x74(%rax)
1400013dc:     	jbe	0x140001220 <__tmainCRTStartup+0x200>
1400013e2:     	movl	0xe8(%rax), %r10d
1400013e9:     	xorl	%esi, %esi
1400013eb:     	testl	%r10d, %r10d
1400013ee:     	setne	%sil
1400013f2:     	jmp	0x140001220 <__tmainCRTStartup+0x200>
1400013f7:     	callq	0x140002c38 <abort>
1400013fc:     	movl	$0xa, %ecx
140001401:     	callq	0x140002b00 <_amsg_exit>
140001406:     	movl	%eax, %ecx
140001408:     	callq	0x140002c40 <exit>
14000140d:     	movl	$0x1f, %ecx
140001412:     	callq	0x140002b00 <_amsg_exit>
140001417:     	nop
140001418:     	nopl	(%rax,%rax)

0000000140001420 <WinMainCRTStartup>:
140001420:     	subq	$0x28, %rsp

0000000140001424 <.l_startw>:
140001424:     	movq	0x3065(%rip), %rax      # 0x140004490 <.refptr.__mingw_app_type>
14000142b:     	movl	$0x1, (%rax)
140001431:     	callq	0x140001020 <__tmainCRTStartup>
140001436:     	nop

0000000140001437 <.l_endw>:
140001437:     	nop
140001438:     	addq	$0x28, %rsp
14000143c:     	retq
14000143d:     	nopl	(%rax)

0000000140001440 <mainCRTStartup>:
140001440:     	subq	$0x28, %rsp

0000000140001444 <.l_start>:
140001444:     	movq	0x3045(%rip), %rax      # 0x140004490 <.refptr.__mingw_app_type>
14000144b:     	movl	$0x0, (%rax)
140001451:     	callq	0x140001020 <__tmainCRTStartup>
140001456:     	nop

0000000140001457 <.l_end>:
140001457:     	nop
140001458:     	addq	$0x28, %rsp
14000145c:     	retq
14000145d:     	nopl	(%rax)

0000000140001460 <atexit>:
140001460:     	jmp	0x140002c00 <_crt_atexit>
140001465:     	nop
140001466:     	nop
140001467:     	nop
140001468:     	nop
140001469:     	nop
14000146a:     	nop
14000146b:     	nop
14000146c:     	nop
14000146d:     	nop
14000146e:     	nop
14000146f:     	nop

0000000140001470 <__gcc_register_frame>:
140001470:     	leaq	0x9(%rip), %rcx         # 0x140001480 <__gcc_deregister_frame>
140001477:     	jmp	0x140001460 <atexit>
14000147c:     	nopl	(%rax)

0000000140001480 <__gcc_deregister_frame>:
140001480:     	retq
140001481:     	nop
140001482:     	nop
140001483:     	nop
140001484:     	nop
140001485:     	nop
140001486:     	nop
140001487:     	nop
140001488:     	nop
140001489:     	nop
14000148a:     	nop
14000148b:     	nop
14000148c:     	nop
14000148d:     	nop
14000148e:     	nop
14000148f:     	nop

0000000140001490 <max_of>:
140001490:     	pushq	%rbp
140001491:     	movq	%rsp, %rbp
140001494:     	movl	%ecx, 0x10(%rbp)
140001497:     	movl	%edx, 0x18(%rbp)
14000149a:     	movl	0x10(%rbp), %eax
14000149d:     	cmpl	0x18(%rbp), %eax
1400014a0:     	jl	0x1400014a7 <max_of+0x17>
1400014a2:     	movl	0x10(%rbp), %eax
1400014a5:     	jmp	0x1400014aa <max_of+0x1a>
1400014a7:     	movl	0x18(%rbp), %eax
1400014aa:     	popq	%rbp
1400014ab:     	retq

00000001400014ac <factorial>:
1400014ac:     	pushq	%rbp
1400014ad:     	movq	%rsp, %rbp
1400014b0:     	subq	$0x10, %rsp
1400014b4:     	movl	%ecx, 0x10(%rbp)
1400014b7:     	cmpl	$0x0, 0x10(%rbp)
1400014bb:     	jns	0x1400014c4 <factorial+0x18>
1400014bd:     	movl	$0xffffffff, %eax       # imm = 0xFFFFFFFF
1400014c2:     	jmp	0x1400014ed <factorial+0x41>
1400014c4:     	movl	$0x1, -0x4(%rbp)
1400014cb:     	movl	$0x2, -0x8(%rbp)
1400014d2:     	jmp	0x1400014e2 <factorial+0x36>
1400014d4:     	movl	-0x4(%rbp), %eax
1400014d7:     	imull	-0x8(%rbp), %eax
1400014db:     	movl	%eax, -0x4(%rbp)
1400014de:     	addl	$0x1, -0x8(%rbp)
1400014e2:     	movl	-0x8(%rbp), %eax
1400014e5:     	cmpl	0x10(%rbp), %eax
1400014e8:     	jle	0x1400014d4 <factorial+0x28>
1400014ea:     	movl	-0x4(%rbp), %eax
1400014ed:     	addq	$0x10, %rsp
1400014f1:     	popq	%rbp
1400014f2:     	retq

00000001400014f3 <gcd>:
1400014f3:     	pushq	%rbp
1400014f4:     	movq	%rsp, %rbp
1400014f7:     	subq	$0x10, %rsp
1400014fb:     	movl	%ecx, 0x10(%rbp)
1400014fe:     	movl	%edx, 0x18(%rbp)
140001501:     	jmp	0x140001519 <gcd+0x26>
140001503:     	movl	0x10(%rbp), %eax
140001506:     	cltd
140001507:     	idivl	0x18(%rbp)
14000150a:     	movl	%edx, -0x4(%rbp)
14000150d:     	movl	0x18(%rbp), %eax
140001510:     	movl	%eax, 0x10(%rbp)
140001513:     	movl	-0x4(%rbp), %eax
140001516:     	movl	%eax, 0x18(%rbp)
140001519:     	cmpl	$0x0, 0x18(%rbp)
14000151d:     	jne	0x140001503 <gcd+0x10>
14000151f:     	movl	0x10(%rbp), %eax
140001522:     	addq	$0x10, %rsp
140001526:     	popq	%rbp
140001527:     	retq

0000000140001528 <count_vowels>:
140001528:     	pushq	%rbp
140001529:     	movq	%rsp, %rbp
14000152c:     	subq	$0x10, %rsp
140001530:     	movq	%rcx, 0x10(%rbp)
140001534:     	movl	$0x0, -0x4(%rbp)
14000153b:     	movl	$0x0, -0x8(%rbp)
140001542:     	jmp	0x14000159b <count_vowels+0x73>
140001544:     	movl	-0x8(%rbp), %eax
140001547:     	movslq	%eax, %rdx
14000154a:     	movq	0x10(%rbp), %rax
14000154e:     	addq	%rdx, %rax
140001551:     	movzbl	(%rax), %eax
140001554:     	movb	%al, -0x9(%rbp)
140001557:     	cmpb	$0x61, -0x9(%rbp)
14000155b:     	je	0x140001593 <count_vowels+0x6b>
14000155d:     	cmpb	$0x65, -0x9(%rbp)
140001561:     	je	0x140001593 <count_vowels+0x6b>
140001563:     	cmpb	$0x69, -0x9(%rbp)
140001567:     	je	0x140001593 <count_vowels+0x6b>
140001569:     	cmpb	$0x6f, -0x9(%rbp)
14000156d:     	je	0x140001593 <count_vowels+0x6b>
14000156f:     	cmpb	$0x75, -0x9(%rbp)
140001573:     	je	0x140001593 <count_vowels+0x6b>
140001575:     	cmpb	$0x41, -0x9(%rbp)
140001579:     	je	0x140001593 <count_vowels+0x6b>
14000157b:     	cmpb	$0x45, -0x9(%rbp)
14000157f:     	je	0x140001593 <count_vowels+0x6b>
140001581:     	cmpb	$0x49, -0x9(%rbp)
140001585:     	je	0x140001593 <count_vowels+0x6b>
140001587:     	cmpb	$0x4f, -0x9(%rbp)
14000158b:     	je	0x140001593 <count_vowels+0x6b>
14000158d:     	cmpb	$0x55, -0x9(%rbp)
140001591:     	jne	0x140001597 <count_vowels+0x6f>
140001593:     	addl	$0x1, -0x4(%rbp)
140001597:     	addl	$0x1, -0x8(%rbp)
14000159b:     	movl	-0x8(%rbp), %eax
14000159e:     	movslq	%eax, %rdx
1400015a1:     	movq	0x10(%rbp), %rax
1400015a5:     	addq	%rdx, %rax
1400015a8:     	movzbl	(%rax), %eax
1400015ab:     	testb	%al, %al
1400015ad:     	jne	0x140001544 <count_vowels+0x1c>
1400015af:     	movl	-0x4(%rbp), %eax
1400015b2:     	addq	$0x10, %rsp
1400015b6:     	popq	%rbp
1400015b7:     	retq

00000001400015b8 <is_palindrome>:
1400015b8:     	pushq	%rbp
1400015b9:     	movq	%rsp, %rbp
1400015bc:     	subq	$0x10, %rsp
1400015c0:     	movq	%rcx, 0x10(%rbp)
1400015c4:     	movl	$0x0, -0x4(%rbp)
1400015cb:     	jmp	0x1400015d1 <is_palindrome+0x19>
1400015cd:     	addl	$0x1, -0x4(%rbp)
1400015d1:     	movl	-0x4(%rbp), %eax
1400015d4:     	movslq	%eax, %rdx
1400015d7:     	movq	0x10(%rbp), %rax
1400015db:     	addq	%rdx, %rax
1400015de:     	movzbl	(%rax), %eax
1400015e1:     	testb	%al, %al
1400015e3:     	jne	0x1400015cd <is_palindrome+0x15>
1400015e5:     	movl	$0x0, -0x8(%rbp)
1400015ec:     	movl	-0x4(%rbp), %eax
1400015ef:     	subl	$0x1, %eax
1400015f2:     	movl	%eax, -0xc(%rbp)
1400015f5:     	jmp	0x14000162a <is_palindrome+0x72>
1400015f7:     	movl	-0x8(%rbp), %eax
1400015fa:     	movslq	%eax, %rdx
1400015fd:     	movq	0x10(%rbp), %rax
140001601:     	addq	%rdx, %rax
140001604:     	movzbl	(%rax), %edx
140001607:     	movl	-0xc(%rbp), %eax
14000160a:     	movslq	%eax, %rcx
14000160d:     	movq	0x10(%rbp), %rax
140001611:     	addq	%rcx, %rax
140001614:     	movzbl	(%rax), %eax
140001617:     	cmpb	%al, %dl
140001619:     	je	0x140001622 <is_palindrome+0x6a>
14000161b:     	movl	$0x0, %eax
140001620:     	jmp	0x140001637 <is_palindrome+0x7f>
140001622:     	addl	$0x1, -0x8(%rbp)
140001626:     	subl	$0x1, -0xc(%rbp)
14000162a:     	movl	-0x8(%rbp), %eax
14000162d:     	cmpl	-0xc(%rbp), %eax
140001630:     	jl	0x1400015f7 <is_palindrome+0x3f>
140001632:     	movl	$0x1, %eax
140001637:     	addq	$0x10, %rsp
14000163b:     	popq	%rbp
14000163c:     	retq

000000014000163d <main>:
14000163d:     	pushq	%rbp
14000163e:     	pushq	%r12
140001640:     	pushq	%rdi
140001641:     	pushq	%rsi
140001642:     	pushq	%rbx
140001643:     	subq	$0x60, %rsp
140001647:     	leaq	0x60(%rsp), %rbp
14000164c:     	movl	%ecx, 0x30(%rbp)
14000164f:     	movq	%rdx, 0x38(%rbp)
140001653:     	callq	0x140001830 <__main>
140001658:     	cmpl	$0x1, 0x30(%rbp)
14000165c:     	jg	0x140001677 <main+0x3a>
14000165e:     	leaq	0x299b(%rip), %rax      # 0x140004000 <.rdata>
140001665:     	movq	%rax, %rcx
140001668:     	callq	0x140002bc8 <puts>
14000166d:     	movl	$0x0, %eax
140001672:     	jmp	0x14000174d <main+0x110>
140001677:     	movq	0x38(%rbp), %rax
14000167b:     	movq	0x8(%rax), %rax
14000167f:     	movq	%rax, -0x10(%rbp)
140001683:     	cmpl	$0x2, 0x30(%rbp)
140001687:     	jle	0x1400016a1 <main+0x64>
140001689:     	movq	0x38(%rbp), %rax
14000168d:     	addq	$0x10, %rax
140001691:     	movq	(%rax), %rax
140001694:     	movq	%rax, %rcx
140001697:     	callq	0x140002cb0 <atoi>
14000169c:     	movl	%eax, -0x4(%rbp)
14000169f:     	jmp	0x1400016a8 <main+0x6b>
1400016a1:     	movl	$0x5, -0x4(%rbp)
1400016a8:     	movq	-0x10(%rbp), %rax
1400016ac:     	movq	%rax, %rcx
1400016af:     	callq	0x1400015b8 <is_palindrome>
1400016b4:     	movl	%eax, %ebx
1400016b6:     	movq	-0x10(%rbp), %rax
1400016ba:     	movq	%rax, %rcx
1400016bd:     	callq	0x140001528 <count_vowels>
1400016c2:     	movl	%eax, %edx
1400016c4:     	movq	-0x10(%rbp), %rax
1400016c8:     	leaq	0x2951(%rip), %rcx      # 0x140004020 <.rdata+0x20>
1400016cf:     	movl	%ebx, %r9d
1400016d2:     	movl	%edx, %r8d
1400016d5:     	movq	%rax, %rdx
1400016d8:     	callq	0x140002a30 <printf>
1400016dd:     	movl	-0x4(%rbp), %eax
1400016e0:     	leal	0x7(%rax), %edx
1400016e3:     	movl	-0x4(%rbp), %eax
1400016e6:     	movl	%eax, %ecx
1400016e8:     	callq	0x140001490 <max_of>
1400016ed:     	movl	%eax, %esi
1400016ef:     	movl	-0x4(%rbp), %eax
1400016f2:     	leal	0x7(%rax), %r12d
1400016f6:     	movl	-0x4(%rbp), %eax
1400016f9:     	leal	0x7(%rax), %edx
1400016fc:     	movl	-0x4(%rbp), %eax
1400016ff:     	movl	%eax, %ecx
140001701:     	callq	0x1400014f3 <gcd>
140001706:     	movl	%eax, %ebx
140001708:     	movl	-0x4(%rbp), %eax
14000170b:     	leal	0x7(%rax), %edi
14000170e:     	movl	-0x4(%rbp), %eax
140001711:     	movl	%eax, %ecx
140001713:     	callq	0x1400014ac <factorial>
140001718:     	movl	%eax, %r8d
14000171b:     	movl	-0x4(%rbp), %r9d
14000171f:     	movl	-0x4(%rbp), %eax
140001722:     	leaq	0x291f(%rip), %rcx      # 0x140004048 <.rdata+0x48>
140001729:     	movl	%esi, 0x40(%rsp)
14000172d:     	movl	%r12d, 0x38(%rsp)
140001732:     	movl	-0x4(%rbp), %edx
140001735:     	movl	%edx, 0x30(%rsp)
140001739:     	movl	%ebx, 0x28(%rsp)
14000173d:     	movl	%edi, 0x20(%rsp)
140001741:     	movl	%eax, %edx
140001743:     	callq	0x140002a30 <printf>
140001748:     	movl	$0x0, %eax
14000174d:     	addq	$0x60, %rsp
140001751:     	popq	%rbx
140001752:     	popq	%rsi
140001753:     	popq	%rdi
140001754:     	popq	%r12
140001756:     	popq	%rbp
140001757:     	retq
140001758:     	nop
140001759:     	nop
14000175a:     	nop
14000175b:     	nop
14000175c:     	nop
14000175d:     	nop
14000175e:     	nop
14000175f:     	nop

0000000140001760 <__do_global_dtors>:
140001760:     	subq	$0x28, %rsp
140001764:     	movq	0x1895(%rip), %rax      # 0x140003000 <p.0>
14000176b:     	movq	(%rax), %rax
14000176e:     	testq	%rax, %rax
140001771:     	je	0x14000179d <__do_global_dtors+0x3d>
140001773:     	nop
140001775:     	nopw	%cs:(%rax,%rax)
140001780:     	callq	*%rax
140001782:     	movq	0x1877(%rip), %rax      # 0x140003000 <p.0>
140001789:     	leaq	0x8(%rax), %rdx
14000178d:     	movq	0x8(%rax), %rax
140001791:     	movq	%rdx, 0x1868(%rip)      # 0x140003000 <p.0>
140001798:     	testq	%rax, %rax
14000179b:     	jne	0x140001780 <__do_global_dtors+0x20>
14000179d:     	addq	$0x28, %rsp
1400017a1:     	retq
1400017a2:     	nopl	(%rax)
1400017a5:     	nopw	%cs:(%rax,%rax)

00000001400017b0 <__do_global_ctors>:
1400017b0:     	pushq	%rsi
1400017b1:     	pushq	%rbx
1400017b2:     	subq	$0x28, %rsp
1400017b6:     	movq	0x2c63(%rip), %rdx      # 0x140004420 <.refptr.__CTOR_LIST__>
1400017bd:     	movq	(%rdx), %rax
1400017c0:     	movl	%eax, %ecx
1400017c2:     	cmpl	$-0x1, %eax
1400017c5:     	je	0x140001800 <__do_global_ctors+0x50>
1400017c7:     	testl	%ecx, %ecx
1400017c9:     	je	0x1400017eb <__do_global_ctors+0x3b>
1400017cb:     	movl	%ecx, %eax
1400017cd:     	subl	$0x1, %ecx
1400017d0:     	leaq	(%rdx,%rax,8), %rbx
1400017d4:     	subq	%rcx, %rax
1400017d7:     	leaq	-0x8(%rdx,%rax,8), %rsi
1400017dc:     	nopl	(%rax)
1400017e0:     	callq	*(%rbx)
1400017e2:     	subq	$0x8, %rbx
1400017e6:     	cmpq	%rsi, %rbx
1400017e9:     	jne	0x1400017e0 <__do_global_ctors+0x30>
1400017eb:     	leaq	-0x92(%rip), %rcx       # 0x140001760 <__do_global_dtors>
1400017f2:     	addq	$0x28, %rsp
1400017f6:     	popq	%rbx
1400017f7:     	popq	%rsi
1400017f8:     	jmp	0x140001460 <atexit>
1400017fd:     	nopl	(%rax)
140001800:     	xorl	%eax, %eax
140001802:     	nopl	(%rax)
140001805:     	nopw	%cs:(%rax,%rax)
140001810:     	leal	0x1(%rax), %r8d
140001814:     	movl	%eax, %ecx
140001816:     	movq	%r8, %rax
140001819:     	cmpq	$0x0, (%rdx,%r8,8)
14000181e:     	jne	0x140001810 <__do_global_ctors+0x60>
140001820:     	jmp	0x1400017c7 <__do_global_ctors+0x17>
140001822:     	nopl	(%rax)
140001825:     	nopw	%cs:(%rax,%rax)

0000000140001830 <__main>:
140001830:     	movl	0x57fa(%rip), %eax      # 0x140007030 <initialized>
140001836:     	testl	%eax, %eax
140001838:     	je	0x140001840 <__main+0x10>
14000183a:     	retq
14000183b:     	nopl	(%rax,%rax)
140001840:     	movl	$0x1, 0x57e6(%rip)      # 0x140007030 <initialized>
14000184a:     	jmp	0x1400017b0 <__do_global_ctors>
14000184f:     	nop

0000000140001850 <_setargv>:
140001850:     	xorl	%eax, %eax
140001852:     	retq
140001853:     	nop
140001854:     	nop
140001855:     	nop
140001856:     	nop
140001857:     	nop
140001858:     	nop
140001859:     	nop
14000185a:     	nop
14000185b:     	nop
14000185c:     	nop
14000185d:     	nop
14000185e:     	nop
14000185f:     	nop

0000000140001860 <__dyn_tls_dtor>:
140001860:     	cmpl	$0x3, %edx
140001863:     	je	0x140001870 <__dyn_tls_dtor+0x10>
140001865:     	testl	%edx, %edx
140001867:     	je	0x140001870 <__dyn_tls_dtor+0x10>
140001869:     	retq
14000186a:     	nopw	(%rax,%rax)
140001870:     	jmp	0x1400024d0 <__mingw_TLScallback>
140001875:     	nopw	%cs:(%rax,%rax)

0000000140001880 <__dyn_tls_init>:
140001880:     	pushq	%rsi
140001881:     	pushq	%rbx
140001882:     	subq	$0x28, %rsp
140001886:     	movq	0x2b73(%rip), %rax      # 0x140004400 <.refptr._CRT_MT>
14000188d:     	cmpl	$0x2, (%rax)
140001890:     	je	0x140001898 <__dyn_tls_init+0x18>
140001892:     	movl	$0x2, (%rax)
140001898:     	cmpl	$0x2, %edx
14000189b:     	je	0x1400018b0 <__dyn_tls_init+0x30>
14000189d:     	cmpl	$0x1, %edx
1400018a0:     	je	0x1400018f0 <__dyn_tls_init+0x70>
1400018a2:     	addq	$0x28, %rsp
1400018a6:     	popq	%rbx
1400018a7:     	popq	%rsi
1400018a8:     	retq
1400018a9:     	nopl	(%rax)
1400018b0:     	leaq	0x3199(%rip), %rbx      # 0x140004a50 <__xd_z>
1400018b7:     	leaq	0x3192(%rip), %rsi      # 0x140004a50 <__xd_z>
1400018be:     	cmpq	%rsi, %rbx
1400018c1:     	je	0x1400018a2 <__dyn_tls_init+0x22>
1400018c3:     	nop
1400018c5:     	nopw	%cs:(%rax,%rax)
1400018d0:     	movq	(%rbx), %rax
1400018d3:     	testq	%rax, %rax
1400018d6:     	je	0x1400018da <__dyn_tls_init+0x5a>
1400018d8:     	callq	*%rax
1400018da:     	addq	$0x8, %rbx
1400018de:     	cmpq	%rsi, %rbx
1400018e1:     	jne	0x1400018d0 <__dyn_tls_init+0x50>
1400018e3:     	addq	$0x28, %rsp
1400018e7:     	popq	%rbx
1400018e8:     	popq	%rsi
1400018e9:     	retq
1400018ea:     	nopw	(%rax,%rax)
1400018f0:     	addq	$0x28, %rsp
1400018f4:     	popq	%rbx
1400018f5:     	popq	%rsi
1400018f6:     	jmp	0x1400024d0 <__mingw_TLScallback>
1400018fb:     	nopl	(%rax,%rax)

0000000140001900 <__tlregdtor>:
140001900:     	xorl	%eax, %eax
140001902:     	retq
140001903:     	nop
140001904:     	nop
140001905:     	nop
140001906:     	nop
140001907:     	nop
140001908:     	nop
140001909:     	nop
14000190a:     	nop
14000190b:     	nop
14000190c:     	nop
14000190d:     	nop
14000190e:     	nop
14000190f:     	nop

0000000140001910 <_matherr>:
140001910:     	pushq	%rsi
140001911:     	pushq	%rbx
140001912:     	subq	$0x78, %rsp
140001916:     	movaps	%xmm6, 0x40(%rsp)
14000191b:     	movaps	%xmm7, 0x50(%rsp)
140001920:     	movaps	%xmm8, 0x60(%rsp)
140001926:     	cmpl	$0x6, (%rcx)
140001929:     	ja	0x1400019fc <_matherr+0xec>
14000192f:     	movl	(%rcx), %eax
140001931:     	leaq	0x28cc(%rip), %rdx      # 0x140004204 <.rdata+0x124>
140001938:     	movslq	(%rdx,%rax,4), %rax
14000193c:     	addq	%rdx, %rax
14000193f:     	jmpq	*%rax
140001941:     	nopl	(%rax)
140001948:     	leaq	0x27b0(%rip), %rbx      # 0x1400040ff <.rdata+0x1f>
14000194f:     	movsd	0x20(%rcx), %xmm8
140001955:     	movsd	0x18(%rcx), %xmm7
14000195a:     	movsd	0x10(%rcx), %xmm6
14000195f:     	movq	0x8(%rcx), %rsi
140001963:     	movl	$0x2, %ecx
140001968:     	callq	0x140002ba0 <__acrt_iob_func>
14000196d:     	movsd	%xmm8, 0x30(%rsp)
140001974:     	movq	%rbx, %r8
140001977:     	leaq	0x285a(%rip), %rdx      # 0x1400041d8 <.rdata+0xf8>
14000197e:     	movsd	%xmm7, 0x28(%rsp)
140001984:     	movq	%rsi, %r9
140001987:     	movq	%rax, %rcx
14000198a:     	movsd	%xmm6, 0x20(%rsp)
140001990:     	callq	0x140002a90 <fprintf>
140001995:     	nop
140001996:     	movaps	0x40(%rsp), %xmm6
14000199b:     	movaps	0x50(%rsp), %xmm7
1400019a0:     	xorl	%eax, %eax
1400019a2:     	movaps	0x60(%rsp), %xmm8
1400019a8:     	addq	$0x78, %rsp
1400019ac:     	popq	%rbx
1400019ad:     	popq	%rsi
1400019ae:     	retq
1400019af:     	nop
1400019b0:     	leaq	0x2729(%rip), %rbx      # 0x1400040e0 <.rdata>
1400019b7:     	jmp	0x14000194f <_matherr+0x3f>
1400019b9:     	nopl	(%rax)
1400019c0:     	leaq	0x2779(%rip), %rbx      # 0x140004140 <.rdata+0x60>
1400019c7:     	jmp	0x14000194f <_matherr+0x3f>
1400019c9:     	nopl	(%rax)
1400019d0:     	leaq	0x2749(%rip), %rbx      # 0x140004120 <.rdata+0x40>
1400019d7:     	jmp	0x14000194f <_matherr+0x3f>
1400019dc:     	nopl	(%rax)
1400019e0:     	leaq	0x27a9(%rip), %rbx      # 0x140004190 <.rdata+0xb0>
1400019e7:     	jmp	0x14000194f <_matherr+0x3f>
1400019ec:     	nopl	(%rax)
1400019f0:     	leaq	0x2771(%rip), %rbx      # 0x140004168 <.rdata+0x88>
1400019f7:     	jmp	0x14000194f <_matherr+0x3f>
1400019fc:     	leaq	0x27c3(%rip), %rbx      # 0x1400041c6 <.rdata+0xe6>
140001a03:     	jmp	0x14000194f <_matherr+0x3f>
140001a08:     	nop
140001a09:     	nop
140001a0a:     	nop
140001a0b:     	nop
140001a0c:     	nop
140001a0d:     	nop
140001a0e:     	nop
140001a0f:     	nop

0000000140001a10 <__report_error>:
140001a10:     	pushq	%rsi
140001a11:     	pushq	%rbx
140001a12:     	subq	$0x38, %rsp
140001a16:     	movq	%rcx, %rbx
140001a19:     	leaq	0x58(%rsp), %rax
140001a1e:     	movl	$0x2, %ecx
140001a23:     	movq	%r8, 0x60(%rsp)
140001a28:     	movq	%r9, 0x68(%rsp)
140001a2d:     	movq	%rdx, 0x58(%rsp)
140001a32:     	movq	%rax, 0x28(%rsp)
140001a37:     	callq	0x140002ba0 <__acrt_iob_func>
140001a3c:     	leaq	0x27dd(%rip), %rdx      # 0x140004220 <.rdata>
140001a43:     	movq	%rax, %rcx
140001a46:     	callq	0x140002a90 <fprintf>
140001a4b:     	movq	0x28(%rsp), %rsi
140001a50:     	movl	$0x2, %ecx
140001a55:     	callq	0x140002ba0 <__acrt_iob_func>
140001a5a:     	movq	%rbx, %rdx
140001a5d:     	movq	%rsi, %r8
140001a60:     	movq	%rax, %rcx
140001a63:     	callq	0x1400029f0 <vfprintf>
140001a68:     	callq	0x140002c38 <abort>
140001a6d:     	nop
140001a6e:     	nop

0000000140001a70 <mark_section_writable>:
140001a70:     	pushq	%rdi
140001a71:     	pushq	%rsi
140001a72:     	pushq	%rbx
140001a73:     	subq	$0x50, %rsp
140001a77:     	movl	0x5627(%rip), %esi      # 0x1400070a4 <maxSections>
140001a7d:     	movq	%rcx, %rbx
140001a80:     	testl	%esi, %esi
140001a82:     	jle	0x140001ba0 <mark_section_writable+0x130>
140001a88:     	movq	0x5619(%rip), %rax      # 0x1400070a8 <the_secs>
140001a8f:     	xorl	%r9d, %r9d
140001a92:     	addq	$0x18, %rax
140001a96:     	nopw	%cs:(%rax,%rax)
140001aa0:     	movq	(%rax), %r8
140001aa3:     	cmpq	%r8, %rbx
140001aa6:     	jb	0x140001abb <mark_section_writable+0x4b>
140001aa8:     	movq	0x8(%rax), %rdx
140001aac:     	movl	0x8(%rdx), %edx
140001aaf:     	addq	%rdx, %r8
140001ab2:     	cmpq	%r8, %rbx
140001ab5:     	jb	0x140001b45 <mark_section_writable+0xd5>
140001abb:     	addl	$0x1, %r9d
140001abf:     	addq	$0x28, %rax
140001ac3:     	cmpl	%esi, %r9d
140001ac6:     	jne	0x140001aa0 <mark_section_writable+0x30>
140001ac8:     	movq	%rbx, %rcx
140001acb:     	callq	0x140002710 <__mingw_GetSectionForAddress>
140001ad0:     	movq	%rax, %rdi
140001ad3:     	testq	%rax, %rax
140001ad6:     	je	0x140001bc2 <mark_section_writable+0x152>
140001adc:     	movq	0x55c5(%rip), %rax      # 0x1400070a8 <the_secs>
140001ae3:     	leaq	(%rsi,%rsi,4), %rbx
140001ae7:     	shlq	$0x3, %rbx
140001aeb:     	addq	%rbx, %rax
140001aee:     	movq	%rdi, 0x20(%rax)
140001af2:     	movl	$0x0, (%rax)
140001af8:     	callq	0x140002830 <_GetPEImageBase>
140001afd:     	movl	0xc(%rdi), %edx
140001b00:     	movl	$0x30, %r8d
140001b06:     	leaq	(%rax,%rdx), %rcx
140001b0a:     	movq	0x5597(%rip), %rax      # 0x1400070a8 <the_secs>
140001b11:     	leaq	0x20(%rsp), %rdx
140001b16:     	movq	%rcx, 0x18(%rax,%rbx)
140001b1b:     	callq	*0x67af(%rip)           # 0x1400082d0 <__imp_VirtualQuery>
140001b21:     	testq	%rax, %rax
140001b24:     	je	0x140001ba7 <mark_section_writable+0x137>
140001b2a:     	movl	0x44(%rsp), %eax
140001b2e:     	leal	-0x4(%rax), %edx
140001b31:     	andl	$-0x5, %edx
140001b34:     	je	0x140001b3e <mark_section_writable+0xce>
140001b36:     	leal	-0x40(%rax), %edx
140001b39:     	andl	$-0x41, %edx
140001b3c:     	jne	0x140001b50 <mark_section_writable+0xe0>
140001b3e:     	addl	$0x1, 0x555f(%rip)      # 0x1400070a4 <maxSections>
140001b45:     	addq	$0x50, %rsp
140001b49:     	popq	%rbx
140001b4a:     	popq	%rsi
140001b4b:     	popq	%rdi
140001b4c:     	retq
140001b4d:     	nopl	(%rax)
140001b50:     	cmpl	$0x2, %eax
140001b53:     	movq	0x20(%rsp), %rcx
140001b58:     	movq	0x38(%rsp), %rdx
140001b5d:     	movl	$0x40, %r8d
140001b63:     	movl	$0x4, %eax
140001b68:     	cmovel	%eax, %r8d
140001b6c:     	addq	0x5535(%rip), %rbx      # 0x1400070a8 <the_secs>
140001b73:     	movq	%rcx, 0x8(%rbx)
140001b77:     	movq	%rbx, %r9
140001b7a:     	movq	%rdx, 0x10(%rbx)
140001b7e:     	callq	*0x6744(%rip)           # 0x1400082c8 <__imp_VirtualProtect>
140001b84:     	testl	%eax, %eax
140001b86:     	jne	0x140001b3e <mark_section_writable+0xce>
140001b88:     	callq	*0x670a(%rip)           # 0x140008298 <__imp_GetLastError>
140001b8e:     	leaq	0x2703(%rip), %rcx      # 0x140004298 <.rdata+0x78>
140001b95:     	movl	%eax, %edx
140001b97:     	callq	0x140001a10 <__report_error>
140001b9c:     	nopl	(%rax)
140001ba0:     	xorl	%esi, %esi
140001ba2:     	jmp	0x140001ac8 <mark_section_writable+0x58>
140001ba7:     	movq	0x54fa(%rip), %rax      # 0x1400070a8 <the_secs>
140001bae:     	movl	0x8(%rdi), %edx
140001bb1:     	leaq	0x26a8(%rip), %rcx      # 0x140004260 <.rdata+0x40>
140001bb8:     	movq	0x18(%rax,%rbx), %r8
140001bbd:     	callq	0x140001a10 <__report_error>
140001bc2:     	movq	%rbx, %rdx
140001bc5:     	leaq	0x2674(%rip), %rcx      # 0x140004240 <.rdata+0x20>
140001bcc:     	callq	0x140001a10 <__report_error>
140001bd1:     	nop
140001bd2:     	nopl	(%rax)
140001bd5:     	nopw	%cs:(%rax,%rax)

0000000140001be0 <_pei386_runtime_relocator>:
140001be0:     	pushq	%rbp
140001be1:     	pushq	%r14
140001be3:     	pushq	%r13
140001be5:     	pushq	%r12
140001be7:     	pushq	%rdi
140001be8:     	pushq	%rsi
140001be9:     	pushq	%rbx
140001bea:     	subq	$0x40, %rsp
140001bee:     	leaq	0x40(%rsp), %rbp
140001bf3:     	movl	0x54a7(%rip), %esi      # 0x1400070a0 <was_init.0>
140001bf9:     	testl	%esi, %esi
140001bfb:     	je	0x140001c10 <_pei386_runtime_relocator+0x30>
140001bfd:     	movq	%rbp, %rsp
140001c00:     	popq	%rbx
140001c01:     	popq	%rsi
140001c02:     	popq	%rdi
140001c03:     	popq	%r12
140001c05:     	popq	%r13
140001c07:     	popq	%r14
140001c09:     	popq	%rbp
140001c0a:     	retq
140001c0b:     	nopl	(%rax,%rax)
140001c10:     	movl	$0x1, 0x5486(%rip)      # 0x1400070a0 <was_init.0>
140001c1a:     	callq	0x140002790 <__mingw_GetSectionCount>
140001c1f:     	cltq
140001c21:     	leaq	(%rax,%rax,4), %rax
140001c25:     	leaq	0xf(,%rax,8), %rax
140001c2d:     	andq	$-0x10, %rax
140001c31:     	callq	0x1400029b0 <___chkstk_ms>
140001c36:     	movq	0x2803(%rip), %r13      # 0x140004440 <.refptr.__RUNTIME_PSEUDO_RELOC_LIST_END__>
140001c3d:     	movq	0x280c(%rip), %rbx      # 0x140004450 <.refptr.__RUNTIME_PSEUDO_RELOC_LIST__>
140001c44:     	subq	%rax, %rsp
140001c47:     	movl	$0x0, 0x5453(%rip)      # 0x1400070a4 <maxSections>
140001c51:     	leaq	0x30(%rsp), %rax
140001c56:     	movq	%rax, 0x544b(%rip)      # 0x1400070a8 <the_secs>
140001c5d:     	movq	%r13, %rax
140001c60:     	subq	%rbx, %rax
140001c63:     	cmpq	$0x7, %rax
140001c67:     	jle	0x140001bfd <_pei386_runtime_relocator+0x1d>
140001c69:     	cmpq	$0xb, %rax
140001c6d:     	jg	0x140001de0 <_pei386_runtime_relocator+0x200>
140001c73:     	movl	(%rbx), %edx
140001c75:     	testl	%edx, %edx
140001c77:     	jne	0x140001df5 <_pei386_runtime_relocator+0x215>
140001c7d:     	movl	0x4(%rbx), %eax
140001c80:     	testl	%eax, %eax
140001c82:     	jne	0x140001df5 <_pei386_runtime_relocator+0x215>
140001c88:     	movl	0x8(%rbx), %edx
140001c8b:     	cmpl	$0x1, %edx
140001c8e:     	jne	0x140001f73 <_pei386_runtime_relocator+0x393>
140001c94:     	addq	$0xc, %rbx
140001c98:     	movq	0x2791(%rip), %rdi      # 0x140004430 <.refptr.__ImageBase>
140001c9f:     	cmpq	%r13, %rbx
140001ca2:     	jb	0x140001d1d <_pei386_runtime_relocator+0x13d>
140001ca4:     	jmp	0x140001bfd <_pei386_runtime_relocator+0x1d>
140001ca9:     	nopl	(%rax)
140001cb0:     	cmpl	$0x8, %edx
140001cb3:     	je	0x140001e48 <_pei386_runtime_relocator+0x268>
140001cb9:     	cmpl	$0x10, %edx
140001cbc:     	jne	0x140001f5f <_pei386_runtime_relocator+0x37f>
140001cc2:     	movzwl	(%r14), %eax
140001cc6:     	testw	%ax, %ax
140001cc9:     	jns	0x140001f00 <_pei386_runtime_relocator+0x320>
140001ccf:     	orq	$-0x10000, %rax         # imm = 0xFFFF0000
140001cd5:     	subq	%rcx, %rax
140001cd8:     	addq	%r9, %rax
140001cdb:     	movq	%rax, -0x8(%rbp)
140001cdf:     	cmpq	$-0x8000, %rax          # imm = 0x8000
140001ce5:     	jl	0x140001f16 <_pei386_runtime_relocator+0x336>
140001ceb:     	cmpq	$0xffff, %rax           # imm = 0xFFFF
140001cf1:     	jg	0x140001f16 <_pei386_runtime_relocator+0x336>
140001cf7:     	movq	%r14, %rcx
140001cfa:     	leaq	-0x8(%rbp), %r12
140001cfe:     	callq	0x140001a70 <mark_section_writable>
140001d03:     	movl	$0x2, %r8d
140001d09:     	movq	%r12, %rdx
140001d0c:     	movq	%r14, %rcx
140001d0f:     	callq	0x140002c58 <memcpy>
140001d14:     	addq	$0xc, %rbx
140001d18:     	cmpq	%r13, %rbx
140001d1b:     	jae	0x140001d80 <_pei386_runtime_relocator+0x1a0>
140001d1d:     	movl	(%rbx), %ecx
140001d1f:     	movl	0x4(%rbx), %r14d
140001d23:     	movzbl	0x8(%rbx), %edx
140001d27:     	addq	%rdi, %rcx
140001d2a:     	addq	%rdi, %r14
140001d2d:     	movq	(%rcx), %r9
140001d30:     	cmpl	$0x20, %edx
140001d33:     	je	0x140001ea0 <_pei386_runtime_relocator+0x2c0>
140001d39:     	jbe	0x140001cb0 <_pei386_runtime_relocator+0xd0>
140001d3f:     	cmpl	$0x40, %edx
140001d42:     	jne	0x140001f5f <_pei386_runtime_relocator+0x37f>
140001d48:     	movq	(%r14), %rax
140001d4b:     	leaq	-0x8(%rbp), %r12
140001d4f:     	addq	$0xc, %rbx
140001d53:     	subq	%rcx, %rax
140001d56:     	movq	%r14, %rcx
140001d59:     	addq	%r9, %rax
140001d5c:     	movq	%rax, -0x8(%rbp)
140001d60:     	callq	0x140001a70 <mark_section_writable>
140001d65:     	movl	$0x8, %r8d
140001d6b:     	movq	%r12, %rdx
140001d6e:     	movq	%r14, %rcx
140001d71:     	callq	0x140002c58 <memcpy>
140001d76:     	cmpq	%r13, %rbx
140001d79:     	jb	0x140001d1d <_pei386_runtime_relocator+0x13d>
140001d7b:     	nopl	(%rax,%rax)
140001d80:     	movl	0x531e(%rip), %eax      # 0x1400070a4 <maxSections>
140001d86:     	testl	%eax, %eax
140001d88:     	jle	0x140001bfd <_pei386_runtime_relocator+0x1d>
140001d8e:     	movq	0x6533(%rip), %rdi      # 0x1400082c8 <__imp_VirtualProtect>
140001d95:     	xorl	%ebx, %ebx
140001d97:     	nopw	(%rax,%rax)
140001da0:     	movq	0x5301(%rip), %rax      # 0x1400070a8 <the_secs>
140001da7:     	addq	%rbx, %rax
140001daa:     	movl	(%rax), %r8d
140001dad:     	testl	%r8d, %r8d
140001db0:     	je	0x140001dbf <_pei386_runtime_relocator+0x1df>
140001db2:     	movq	0x10(%rax), %rdx
140001db6:     	movq	0x8(%rax), %rcx
140001dba:     	movq	%r12, %r9
140001dbd:     	callq	*%rdi
140001dbf:     	addl	$0x1, %esi
140001dc2:     	addq	$0x28, %rbx
140001dc6:     	cmpl	0x52d8(%rip), %esi      # 0x1400070a4 <maxSections>
140001dcc:     	jl	0x140001da0 <_pei386_runtime_relocator+0x1c0>
140001dce:     	movq	%rbp, %rsp
140001dd1:     	popq	%rbx
140001dd2:     	popq	%rsi
140001dd3:     	popq	%rdi
140001dd4:     	popq	%r12
140001dd6:     	popq	%r13
140001dd8:     	popq	%r14
140001dda:     	popq	%rbp
140001ddb:     	retq
140001ddc:     	nopl	(%rax)
140001de0:     	movl	(%rbx), %r9d
140001de3:     	testl	%r9d, %r9d
140001de6:     	jne	0x140001df5 <_pei386_runtime_relocator+0x215>
140001de8:     	movl	0x4(%rbx), %r8d
140001dec:     	testl	%r8d, %r8d
140001def:     	je	0x140001f4b <_pei386_runtime_relocator+0x36b>
140001df5:     	cmpq	%r13, %rbx
140001df8:     	jae	0x140001bfd <_pei386_runtime_relocator+0x1d>
140001dfe:     	movq	0x262b(%rip), %r14      # 0x140004430 <.refptr.__ImageBase>
140001e05:     	leaq	-0x8(%rbp), %r12
140001e09:     	nopl	(%rax)
140001e10:     	movl	0x4(%rbx), %edi
140001e13:     	movl	(%rbx), %eax
140001e15:     	addq	$0x8, %rbx
140001e19:     	addl	(%r14,%rdi), %eax
140001e1d:     	leaq	(%rdi,%r14), %rcx
140001e21:     	movl	%eax, -0x8(%rbp)
140001e24:     	callq	0x140001a70 <mark_section_writable>
140001e29:     	movl	$0x4, %r8d
140001e2f:     	movq	%r12, %rdx
140001e32:     	leaq	(%rdi,%r14), %rcx
140001e36:     	callq	0x140002c58 <memcpy>
140001e3b:     	cmpq	%r13, %rbx
140001e3e:     	jb	0x140001e10 <_pei386_runtime_relocator+0x230>
140001e40:     	jmp	0x140001d80 <_pei386_runtime_relocator+0x1a0>
140001e45:     	nopl	(%rax)
140001e48:     	movzbl	(%r14), %eax
140001e4c:     	testb	%al, %al
140001e4e:     	jns	0x140001f40 <_pei386_runtime_relocator+0x360>
140001e54:     	orq	$-0x100, %rax
140001e5a:     	subq	%rcx, %rax
140001e5d:     	addq	%r9, %rax
140001e60:     	movq	%rax, -0x8(%rbp)
140001e64:     	cmpq	$-0x80, %rax
140001e68:     	jl	0x140001f16 <_pei386_runtime_relocator+0x336>
140001e6e:     	cmpq	$0xff, %rax
140001e74:     	jg	0x140001f16 <_pei386_runtime_relocator+0x336>
140001e7a:     	movq	%r14, %rcx
140001e7d:     	leaq	-0x8(%rbp), %r12
140001e81:     	callq	0x140001a70 <mark_section_writable>
140001e86:     	movl	$0x1, %r8d
140001e8c:     	movq	%r12, %rdx
140001e8f:     	movq	%r14, %rcx
140001e92:     	callq	0x140002c58 <memcpy>
140001e97:     	jmp	0x140001d14 <_pei386_runtime_relocator+0x134>
140001e9c:     	nopl	(%rax)
140001ea0:     	movl	(%r14), %eax
140001ea3:     	testl	%eax, %eax
140001ea5:     	jns	0x140001f30 <_pei386_runtime_relocator+0x350>
140001eab:     	movabsq	$-0x100000000, %r10     # imm = 0xFFFFFFFF00000000
140001eb5:     	orq	%r10, %rax
140001eb8:     	subq	%rcx, %rax
140001ebb:     	addq	%r9, %rax
140001ebe:     	movl	$0xffffffff, %ecx       # imm = 0xFFFFFFFF
140001ec3:     	movq	%rax, -0x8(%rbp)
140001ec7:     	cmpq	%rcx, %rax
140001eca:     	jg	0x140001f16 <_pei386_runtime_relocator+0x336>
140001ecc:     	cmpq	$-0x80000000, %rax      # imm = 0x80000000
140001ed2:     	jl	0x140001f16 <_pei386_runtime_relocator+0x336>
140001ed4:     	movq	%r14, %rcx
140001ed7:     	leaq	-0x8(%rbp), %r12
140001edb:     	callq	0x140001a70 <mark_section_writable>
140001ee0:     	movl	$0x4, %r8d
140001ee6:     	movq	%r12, %rdx
140001ee9:     	movq	%r14, %rcx
140001eec:     	callq	0x140002c58 <memcpy>
140001ef1:     	jmp	0x140001d14 <_pei386_runtime_relocator+0x134>
140001ef6:     	nopw	%cs:(%rax,%rax)
140001f00:     	subq	%rcx, %rax
140001f03:     	addq	%r9, %rax
140001f06:     	movq	%rax, -0x8(%rbp)
140001f0a:     	cmpq	$-0x8000, %rax          # imm = 0x8000
140001f10:     	jge	0x140001ceb <_pei386_runtime_relocator+0x10b>
140001f16:     	movq	%rax, 0x20(%rsp)
140001f1b:     	movq	%r14, %r8
140001f1e:     	leaq	0x2403(%rip), %rcx      # 0x140004328 <.rdata+0x108>
140001f25:     	callq	0x140001a10 <__report_error>
140001f2a:     	nopw	(%rax,%rax)
140001f30:     	subq	%rcx, %rax
140001f33:     	addq	%r9, %rax
140001f36:     	jmp	0x140001ebe <_pei386_runtime_relocator+0x2de>
140001f38:     	nopl	(%rax,%rax)
140001f40:     	subq	%rcx, %rax
140001f43:     	addq	%r9, %rax
140001f46:     	jmp	0x140001e60 <_pei386_runtime_relocator+0x280>
140001f4b:     	movl	0x8(%rbx), %ecx
140001f4e:     	testl	%ecx, %ecx
140001f50:     	jne	0x140001c88 <_pei386_runtime_relocator+0xa8>
140001f56:     	addq	$0xc, %rbx
140001f5a:     	jmp	0x140001c73 <_pei386_runtime_relocator+0x93>
140001f5f:     	leaq	0x2392(%rip), %rcx      # 0x1400042f8 <.rdata+0xd8>
140001f66:     	movq	$0x0, -0x8(%rbp)
140001f6e:     	callq	0x140001a10 <__report_error>
140001f73:     	leaq	0x2346(%rip), %rcx      # 0x1400042c0 <.rdata+0xa0>
140001f7a:     	callq	0x140001a10 <__report_error>
140001f7f:     	nop

0000000140001f80 <__mingw_raise_matherr>:
140001f80:     	subq	$0x58, %rsp
140001f84:     	movq	0x5125(%rip), %rax      # 0x1400070b0 <stUserMathErr>
140001f8b:     	testq	%rax, %rax
140001f8e:     	je	0x140001fb9 <__mingw_raise_matherr+0x39>
140001f90:     	movsd	0x80(%rsp), %xmm0
140001f99:     	unpcklpd	%xmm3, %xmm2            # xmm2 = xmm2[0],xmm3[0]
140001f9d:     	movl	%ecx, 0x20(%rsp)
140001fa1:     	leaq	0x20(%rsp), %rcx
140001fa6:     	movq	%rdx, 0x28(%rsp)
140001fab:     	movaps	%xmm2, 0x30(%rsp)
140001fb0:     	movsd	%xmm0, 0x40(%rsp)
140001fb6:     	callq	*%rax
140001fb8:     	nop
140001fb9:     	addq	$0x58, %rsp
140001fbd:     	retq
140001fbe:     	nop

0000000140001fc0 <__mingw_setusermatherr>:
140001fc0:     	movq	%rcx, 0x50e9(%rip)      # 0x1400070b0 <stUserMathErr>
140001fc7:     	jmp	0x140002c60 <__setusermatherr>
140001fcc:     	nop
140001fcd:     	nop
140001fce:     	nop
140001fcf:     	nop

0000000140001fd0 <__mingw_SEH_error_handler>:
140001fd0:     	subq	$0x28, %rsp
140001fd4:     	testb	$0x2, 0x4(%rcx)
140001fd8:     	jne	0x140002040 <__mingw_SEH_error_handler+0x70>
140001fda:     	movabsq	$0x120ffffff, %rax      # imm = 0x120FFFFFF
140001fe4:     	andq	(%rcx), %rax
140001fe7:     	cmpq	$0x20474343, %rax       # imm = 0x20474343
140001fed:     	je	0x140002072 <__mingw_SEH_error_handler+0xa2>
140001ff3:     	movl	(%rcx), %eax
140001ff5:     	cmpl	$0xc0000096, %eax       # imm = 0xC0000096
140001ffa:     	ja	0x140002040 <__mingw_SEH_error_handler+0x70>
140001ffc:     	cmpl	$0xc000008b, %eax       # imm = 0xC000008B
140002001:     	jbe	0x140002020 <__mingw_SEH_error_handler+0x50>
140002003:     	addl	$0x3fffff74, %eax       # imm = 0x3FFFFF74
140002008:     	cmpl	$0xa, %eax
14000200b:     	ja	0x140002040 <__mingw_SEH_error_handler+0x70>
14000200d:     	leaq	0x236c(%rip), %rdx      # 0x140004380 <.rdata>
140002014:     	movslq	(%rdx,%rax,4), %rax
140002018:     	addq	%rdx, %rax
14000201b:     	jmpq	*%rax
14000201d:     	nopl	(%rax)
140002020:     	cmpl	$0xc0000005, %eax       # imm = 0xC0000005
140002025:     	je	0x140002080 <__mingw_SEH_error_handler+0xb0>
140002027:     	jbe	0x140002100 <__mingw_SEH_error_handler+0x130>
14000202d:     	cmpl	$0xc0000008, %eax       # imm = 0xC0000008
140002032:     	je	0x140002072 <__mingw_SEH_error_handler+0xa2>
140002034:     	cmpl	$0xc000001d, %eax       # imm = 0xC000001D
140002039:     	je	0x1400020d0 <__mingw_SEH_error_handler+0x100>
14000203f:     	nop
140002040:     	movl	$0x1, %eax
140002045:     	addq	$0x28, %rsp
140002049:     	retq
14000204a:     	nopw	(%rax,%rax)
140002050:     	xorl	%edx, %edx
140002052:     	movl	$0x8, %ecx
140002057:     	callq	0x140002c48 <signal>
14000205c:     	cmpq	$0x1, %rax
140002060:     	je	0x140002150 <__mingw_SEH_error_handler+0x180>
140002066:     	testq	%rax, %rax
140002069:     	je	0x140002040 <__mingw_SEH_error_handler+0x70>
14000206b:     	movl	$0x8, %ecx
140002070:     	callq	*%rax
140002072:     	xorl	%eax, %eax
140002074:     	addq	$0x28, %rsp
140002078:     	retq
140002079:     	nopl	(%rax)
140002080:     	xorl	%edx, %edx
140002082:     	movl	$0xb, %ecx
140002087:     	callq	0x140002c48 <signal>
14000208c:     	cmpq	$0x1, %rax
140002090:     	je	0x140002110 <__mingw_SEH_error_handler+0x140>
140002092:     	testq	%rax, %rax
140002095:     	je	0x140002040 <__mingw_SEH_error_handler+0x70>
140002097:     	movl	$0xb, %ecx
14000209c:     	callq	*%rax
14000209e:     	xorl	%eax, %eax
1400020a0:     	jmp	0x140002074 <__mingw_SEH_error_handler+0xa4>
1400020a2:     	nopw	(%rax,%rax)
1400020a8:     	xorl	%edx, %edx
1400020aa:     	movl	$0x8, %ecx
1400020af:     	callq	0x140002c48 <signal>
1400020b4:     	cmpq	$0x1, %rax
1400020b8:     	jne	0x140002066 <__mingw_SEH_error_handler+0x96>
1400020ba:     	movl	$0x1, %edx
1400020bf:     	movl	$0x8, %ecx
1400020c4:     	callq	0x140002c48 <signal>
1400020c9:     	xorl	%eax, %eax
1400020cb:     	jmp	0x140002074 <__mingw_SEH_error_handler+0xa4>
1400020cd:     	nopl	(%rax)
1400020d0:     	xorl	%edx, %edx
1400020d2:     	movl	$0x4, %ecx
1400020d7:     	callq	0x140002c48 <signal>
1400020dc:     	cmpq	$0x1, %rax
1400020e0:     	je	0x140002130 <__mingw_SEH_error_handler+0x160>
1400020e2:     	testq	%rax, %rax
1400020e5:     	je	0x140002040 <__mingw_SEH_error_handler+0x70>
1400020eb:     	movl	$0x4, %ecx
1400020f0:     	callq	*%rax
1400020f2:     	xorl	%eax, %eax
1400020f4:     	jmp	0x140002074 <__mingw_SEH_error_handler+0xa4>
1400020f9:     	nopl	(%rax)
140002100:     	cmpl	$0x80000002, %eax       # imm = 0x80000002
140002105:     	setne	%al
140002108:     	movzbl	%al, %eax
14000210b:     	jmp	0x140002045 <__mingw_SEH_error_handler+0x75>
140002110:     	movl	$0x1, %edx
140002115:     	movl	$0xb, %ecx
14000211a:     	callq	0x140002c48 <signal>
14000211f:     	xorl	%eax, %eax
140002121:     	jmp	0x140002074 <__mingw_SEH_error_handler+0xa4>
140002126:     	nopw	%cs:(%rax,%rax)
140002130:     	movl	$0x1, %edx
140002135:     	movl	$0x4, %ecx
14000213a:     	callq	0x140002c48 <signal>
14000213f:     	xorl	%eax, %eax
140002141:     	jmp	0x140002074 <__mingw_SEH_error_handler+0xa4>
140002146:     	nopw	%cs:(%rax,%rax)
140002150:     	movl	$0x1, %edx
140002155:     	movl	$0x8, %ecx
14000215a:     	callq	0x140002c48 <signal>
14000215f:     	callq	0x1400025e0 <fpreset>
140002164:     	xorl	%eax, %eax
140002166:     	jmp	0x140002074 <__mingw_SEH_error_handler+0xa4>
14000216b:     	nopl	(%rax,%rax)

0000000140002170 <_gnu_exception_handler>:
140002170:     	pushq	%rbx
140002171:     	subq	$0x20, %rsp
140002175:     	movq	(%rcx), %rdx
140002178:     	movl	(%rdx), %eax
14000217a:     	movq	%rcx, %rbx
14000217d:     	movl	%eax, %ecx
14000217f:     	andl	$0x20ffffff, %ecx       # imm = 0x20FFFFFF
140002185:     	cmpl	$0x20474343, %ecx       # imm = 0x20474343
14000218b:     	je	0x1400021b8 <_gnu_exception_handler+0x48>
14000218d:     	cmpl	$0xc0000096, %eax       # imm = 0xC0000096
140002192:     	ja	0x1400021be <_gnu_exception_handler+0x4e>
140002194:     	cmpl	$0xc000008b, %eax       # imm = 0xC000008B
140002199:     	jbe	0x1400021d8 <_gnu_exception_handler+0x68>
14000219b:     	addl	$0x3fffff74, %eax       # imm = 0x3FFFFF74
1400021a0:     	cmpl	$0xa, %eax
1400021a3:     	ja	0x1400021be <_gnu_exception_handler+0x4e>
1400021a5:     	leaq	0x2200(%rip), %rdx      # 0x1400043ac <.rdata+0x2c>
1400021ac:     	movslq	(%rdx,%rax,4), %rax
1400021b0:     	addq	%rdx, %rax
1400021b3:     	jmpq	*%rax
1400021b5:     	nopl	(%rax)
1400021b8:     	testb	$0x1, 0x4(%rdx)
1400021bc:     	je	0x140002219 <_gnu_exception_handler+0xa9>
1400021be:     	movq	0x4f0b(%rip), %rax      # 0x1400070d0 <__mingw_oldexcpt_handler>
1400021c5:     	testq	%rax, %rax
1400021c8:     	je	0x140002228 <_gnu_exception_handler+0xb8>
1400021ca:     	movq	%rbx, %rcx
1400021cd:     	addq	$0x20, %rsp
1400021d1:     	popq	%rbx
1400021d2:     	jmpq	*%rax
1400021d5:     	nopl	(%rax)
1400021d8:     	cmpl	$0xc0000005, %eax       # imm = 0xC0000005
1400021dd:     	je	0x140002280 <_gnu_exception_handler+0x110>
1400021e3:     	jbe	0x1400022b0 <_gnu_exception_handler+0x140>
1400021e9:     	cmpl	$0xc0000008, %eax       # imm = 0xC0000008
1400021ee:     	je	0x140002219 <_gnu_exception_handler+0xa9>
1400021f0:     	cmpl	$0xc000001d, %eax       # imm = 0xC000001D
1400021f5:     	jne	0x1400021be <_gnu_exception_handler+0x4e>
1400021f7:     	xorl	%edx, %edx
1400021f9:     	movl	$0x4, %ecx
1400021fe:     	callq	0x140002c48 <signal>
140002203:     	cmpq	$0x1, %rax
140002207:     	je	0x1400022ed <_gnu_exception_handler+0x17d>
14000220d:     	testq	%rax, %rax
140002210:     	je	0x1400021be <_gnu_exception_handler+0x4e>
140002212:     	movl	$0x4, %ecx
140002217:     	callq	*%rax
140002219:     	movl	$0xffffffff, %eax       # imm = 0xFFFFFFFF
14000221e:     	addq	$0x20, %rsp
140002222:     	popq	%rbx
140002223:     	retq
140002224:     	nopl	(%rax)
140002228:     	xorl	%eax, %eax
14000222a:     	addq	$0x20, %rsp
14000222e:     	popq	%rbx
14000222f:     	retq
140002230:     	xorl	%edx, %edx
140002232:     	movl	$0x8, %ecx
140002237:     	callq	0x140002c48 <signal>
14000223c:     	cmpq	$0x1, %rax
140002240:     	je	0x1400022c0 <_gnu_exception_handler+0x150>
140002242:     	testq	%rax, %rax
140002245:     	je	0x1400021be <_gnu_exception_handler+0x4e>
14000224b:     	movl	$0x8, %ecx
140002250:     	callq	*%rax
140002252:     	jmp	0x140002219 <_gnu_exception_handler+0xa9>
140002254:     	nopl	(%rax)
140002258:     	xorl	%edx, %edx
14000225a:     	movl	$0x8, %ecx
14000225f:     	callq	0x140002c48 <signal>
140002264:     	cmpq	$0x1, %rax
140002268:     	jne	0x140002242 <_gnu_exception_handler+0xd2>
14000226a:     	movl	$0x1, %edx
14000226f:     	movl	$0x8, %ecx
140002274:     	callq	0x140002c48 <signal>
140002279:     	jmp	0x140002219 <_gnu_exception_handler+0xa9>
14000227b:     	nopl	(%rax,%rax)
140002280:     	xorl	%edx, %edx
140002282:     	movl	$0xb, %ecx
140002287:     	callq	0x140002c48 <signal>
14000228c:     	cmpq	$0x1, %rax
140002290:     	je	0x1400022d9 <_gnu_exception_handler+0x169>
140002292:     	testq	%rax, %rax
140002295:     	je	0x1400021be <_gnu_exception_handler+0x4e>
14000229b:     	movl	$0xb, %ecx
1400022a0:     	callq	*%rax
1400022a2:     	jmp	0x140002219 <_gnu_exception_handler+0xa9>
1400022a7:     	nopw	(%rax,%rax)
1400022b0:     	cmpl	$0x80000002, %eax       # imm = 0x80000002
1400022b5:     	je	0x140002219 <_gnu_exception_handler+0xa9>
1400022bb:     	jmp	0x1400021be <_gnu_exception_handler+0x4e>
1400022c0:     	movl	$0x1, %edx
1400022c5:     	movl	$0x8, %ecx
1400022ca:     	callq	0x140002c48 <signal>
1400022cf:     	callq	0x1400025e0 <fpreset>
1400022d4:     	jmp	0x140002219 <_gnu_exception_handler+0xa9>
1400022d9:     	movl	$0x1, %edx
1400022de:     	movl	$0xb, %ecx
1400022e3:     	callq	0x140002c48 <signal>
1400022e8:     	jmp	0x140002219 <_gnu_exception_handler+0xa9>
1400022ed:     	movl	$0x1, %edx
1400022f2:     	movl	$0x4, %ecx
1400022f7:     	callq	0x140002c48 <signal>
1400022fc:     	jmp	0x140002219 <_gnu_exception_handler+0xa9>
140002301:     	nop
140002302:     	nop
140002303:     	nop
140002304:     	nop
140002305:     	nop
140002306:     	nop
140002307:     	nop
140002308:     	nop
140002309:     	nop
14000230a:     	nop
14000230b:     	nop
14000230c:     	nop
14000230d:     	nop
14000230e:     	nop
14000230f:     	nop
140002310:     	nopw	%cs:(%rax,%rax)
14000231a:     	nopw	(%rax,%rax)

0000000140002320 <__mingwthr_run_key_dtors.part.0>:
140002320:     	pushq	%rbp
140002321:     	pushq	%rdi
140002322:     	pushq	%rsi
140002323:     	pushq	%rbx
140002324:     	subq	$0x28, %rsp
140002328:     	leaq	0x4dd1(%rip), %rcx      # 0x140007100 <__mingwthr_cs>
14000232f:     	callq	*0x5f5b(%rip)           # 0x140008290 <__imp_EnterCriticalSection>
140002335:     	movq	0x4da4(%rip), %rbx      # 0x1400070e0 <key_dtor_list>
14000233c:     	testq	%rbx, %rbx
14000233f:     	je	0x140002371 <__mingwthr_run_key_dtors.part.0+0x51>
140002341:     	movq	0x5f78(%rip), %rbp      # 0x1400082c0 <__imp_TlsGetValue>
140002348:     	movq	0x5f49(%rip), %rdi      # 0x140008298 <__imp_GetLastError>
14000234f:     	nop
140002350:     	movl	(%rbx), %ecx
140002352:     	callq	*%rbp
140002354:     	movq	%rax, %rsi
140002357:     	callq	*%rdi
140002359:     	testq	%rsi, %rsi
14000235c:     	je	0x140002368 <__mingwthr_run_key_dtors.part.0+0x48>
14000235e:     	testl	%eax, %eax
140002360:     	jne	0x140002368 <__mingwthr_run_key_dtors.part.0+0x48>
140002362:     	movq	%rsi, %rcx
140002365:     	callq	*0x8(%rbx)
140002368:     	movq	0x10(%rbx), %rbx
14000236c:     	testq	%rbx, %rbx
14000236f:     	jne	0x140002350 <__mingwthr_run_key_dtors.part.0+0x30>
140002371:     	leaq	0x4d88(%rip), %rcx      # 0x140007100 <__mingwthr_cs>
140002378:     	addq	$0x28, %rsp
14000237c:     	popq	%rbx
14000237d:     	popq	%rsi
14000237e:     	popq	%rdi
14000237f:     	popq	%rbp
140002380:     	jmpq	*0x5f21(%rip)           # 0x1400082a8 <__imp_LeaveCriticalSection>
140002387:     	nopw	(%rax,%rax)

0000000140002390 <___w64_mingwthr_add_key_dtor>:
140002390:     	subq	$0x38, %rsp
140002394:     	movl	0x4d4e(%rip), %eax      # 0x1400070e8 <__mingwthr_cs_init>
14000239a:     	movl	%ecx, %r9d
14000239d:     	testl	%eax, %eax
14000239f:     	jne	0x1400023b0 <___w64_mingwthr_add_key_dtor+0x20>
1400023a1:     	addq	$0x38, %rsp
1400023a5:     	retq
1400023a6:     	nopw	%cs:(%rax,%rax)
1400023b0:     	movq	%rdx, 0x48(%rsp)
1400023b5:     	movl	$0x1, %ecx
1400023ba:     	movl	$0x18, %edx
1400023bf:     	movl	%r9d, 0x40(%rsp)
1400023c4:     	callq	0x140002c88 <calloc>
1400023c9:     	testq	%rax, %rax
1400023cc:     	je	0x14000241c <___w64_mingwthr_add_key_dtor+0x8c>
1400023ce:     	movl	0x40(%rsp), %r9d
1400023d3:     	movq	0x48(%rsp), %r8
1400023d8:     	movq	%rax, 0x28(%rsp)
1400023dd:     	leaq	0x4d1c(%rip), %rcx      # 0x140007100 <__mingwthr_cs>
1400023e4:     	movl	%r9d, (%rax)
1400023e7:     	movq	%r8, 0x8(%rax)
1400023eb:     	callq	*0x5e9f(%rip)           # 0x140008290 <__imp_EnterCriticalSection>
1400023f1:     	movq	0x28(%rsp), %rax
1400023f6:     	movq	0x4ce3(%rip), %rdx      # 0x1400070e0 <key_dtor_list>
1400023fd:     	leaq	0x4cfc(%rip), %rcx      # 0x140007100 <__mingwthr_cs>
140002404:     	movq	%rdx, 0x10(%rax)
140002408:     	movq	%rax, 0x4cd1(%rip)      # 0x1400070e0 <key_dtor_list>
14000240f:     	callq	*0x5e93(%rip)           # 0x1400082a8 <__imp_LeaveCriticalSection>
140002415:     	xorl	%eax, %eax
140002417:     	addq	$0x38, %rsp
14000241b:     	retq
14000241c:     	movl	$0xffffffff, %eax       # imm = 0xFFFFFFFF
140002421:     	jmp	0x1400023a1 <___w64_mingwthr_add_key_dtor+0x11>
140002426:     	nopw	%cs:(%rax,%rax)

0000000140002430 <___w64_mingwthr_remove_key_dtor>:
140002430:     	subq	$0x28, %rsp
140002434:     	movl	0x4cae(%rip), %eax      # 0x1400070e8 <__mingwthr_cs_init>
14000243a:     	testl	%eax, %eax
14000243c:     	jne	0x140002448 <___w64_mingwthr_remove_key_dtor+0x18>
14000243e:     	xorl	%eax, %eax
140002440:     	addq	$0x28, %rsp
140002444:     	retq
140002445:     	nopl	(%rax)
140002448:     	movl	%ecx, 0x30(%rsp)
14000244c:     	leaq	0x4cad(%rip), %rcx      # 0x140007100 <__mingwthr_cs>
140002453:     	callq	*0x5e37(%rip)           # 0x140008290 <__imp_EnterCriticalSection>
140002459:     	movq	0x4c80(%rip), %rcx      # 0x1400070e0 <key_dtor_list>
140002460:     	testq	%rcx, %rcx
140002463:     	je	0x1400024a1 <___w64_mingwthr_remove_key_dtor+0x71>
140002465:     	movl	0x30(%rsp), %edx
140002469:     	xorl	%r8d, %r8d
14000246c:     	jmp	0x14000248b <___w64_mingwthr_remove_key_dtor+0x5b>
14000246e:     	nopl	(%rax)
140002475:     	nopw	%cs:(%rax,%rax)
140002480:     	movq	%rcx, %r8
140002483:     	testq	%rax, %rax
140002486:     	je	0x1400024a1 <___w64_mingwthr_remove_key_dtor+0x71>
140002488:     	movq	%rax, %rcx
14000248b:     	cmpl	%edx, (%rcx)
14000248d:     	movq	0x10(%rcx), %rax
140002491:     	jne	0x140002480 <___w64_mingwthr_remove_key_dtor+0x50>
140002493:     	testq	%r8, %r8
140002496:     	je	0x1400024b8 <___w64_mingwthr_remove_key_dtor+0x88>
140002498:     	movq	%rax, 0x10(%r8)
14000249c:     	callq	0x140002c90 <free>
1400024a1:     	leaq	0x4c58(%rip), %rcx      # 0x140007100 <__mingwthr_cs>
1400024a8:     	callq	*0x5dfa(%rip)           # 0x1400082a8 <__imp_LeaveCriticalSection>
1400024ae:     	xorl	%eax, %eax
1400024b0:     	addq	$0x28, %rsp
1400024b4:     	retq
1400024b5:     	nopl	(%rax)
1400024b8:     	movq	%rax, 0x4c21(%rip)      # 0x1400070e0 <key_dtor_list>
1400024bf:     	jmp	0x14000249c <___w64_mingwthr_remove_key_dtor+0x6c>
1400024c1:     	nopl	(%rax)
1400024c5:     	nopw	%cs:(%rax,%rax)

00000001400024d0 <__mingw_TLScallback>:
1400024d0:     	subq	$0x38, %rsp
1400024d4:     	cmpl	$0x2, %edx
1400024d7:     	je	0x140002588 <__mingw_TLScallback+0xb8>
1400024dd:     	ja	0x140002508 <__mingw_TLScallback+0x38>
1400024df:     	testl	%edx, %edx
1400024e1:     	je	0x140002520 <__mingw_TLScallback+0x50>
1400024e3:     	movl	0x4bff(%rip), %ecx      # 0x1400070e8 <__mingwthr_cs_init>
1400024e9:     	testl	%ecx, %ecx
1400024eb:     	je	0x1400025b0 <__mingw_TLScallback+0xe0>
1400024f1:     	movl	$0x1, 0x4bed(%rip)      # 0x1400070e8 <__mingwthr_cs_init>
1400024fb:     	movl	$0x1, %eax
140002500:     	addq	$0x38, %rsp
140002504:     	retq
140002505:     	nopl	(%rax)
140002508:     	cmpl	$0x3, %edx
14000250b:     	jne	0x1400024fb <__mingw_TLScallback+0x2b>
14000250d:     	movl	0x4bd5(%rip), %eax      # 0x1400070e8 <__mingwthr_cs_init>
140002513:     	testl	%eax, %eax
140002515:     	je	0x1400024fb <__mingw_TLScallback+0x2b>
140002517:     	callq	0x140002320 <__mingwthr_run_key_dtors.part.0>
14000251c:     	jmp	0x1400024fb <__mingw_TLScallback+0x2b>
14000251e:     	nop
140002520:     	movl	0x4bc2(%rip), %edx      # 0x1400070e8 <__mingwthr_cs_init>
140002526:     	testl	%edx, %edx
140002528:     	jne	0x1400025a0 <__mingw_TLScallback+0xd0>
14000252a:     	cmpl	$0x1, 0x4bb7(%rip)      # 0x1400070e8 <__mingwthr_cs_init>
140002531:     	jne	0x1400024fb <__mingw_TLScallback+0x2b>
140002533:     	movq	0x4ba6(%rip), %rax      # 0x1400070e0 <key_dtor_list>
14000253a:     	testq	%rax, %rax
14000253d:     	je	0x14000255b <__mingw_TLScallback+0x8b>
14000253f:     	nop
140002540:     	movq	%rax, %rcx
140002543:     	movq	0x10(%rax), %rax
140002547:     	movq	%rax, 0x28(%rsp)
14000254c:     	callq	0x140002c90 <free>
140002551:     	movq	0x28(%rsp), %rax
140002556:     	testq	%rax, %rax
140002559:     	jne	0x140002540 <__mingw_TLScallback+0x70>
14000255b:     	leaq	0x4b9e(%rip), %rcx      # 0x140007100 <__mingwthr_cs>
140002562:     	movq	$0x0, 0x4b73(%rip)      # 0x1400070e0 <key_dtor_list>
14000256d:     	movl	$0x0, 0x4b71(%rip)      # 0x1400070e8 <__mingwthr_cs_init>
140002577:     	callq	*0x5d0b(%rip)           # 0x140008288 <fthunk>
14000257d:     	jmp	0x1400024fb <__mingw_TLScallback+0x2b>
140002582:     	nopw	(%rax,%rax)
140002588:     	callq	0x1400025e0 <fpreset>
14000258d:     	movl	$0x1, %eax
140002592:     	addq	$0x38, %rsp
140002596:     	retq
140002597:     	nopw	(%rax,%rax)
1400025a0:     	callq	0x140002320 <__mingwthr_run_key_dtors.part.0>
1400025a5:     	jmp	0x14000252a <__mingw_TLScallback+0x5a>
1400025a7:     	nopw	(%rax,%rax)
1400025b0:     	leaq	0x4b49(%rip), %rcx      # 0x140007100 <__mingwthr_cs>
1400025b7:     	callq	*0x5ce3(%rip)           # 0x1400082a0 <__imp_InitializeCriticalSection>
1400025bd:     	jmp	0x1400024f1 <__mingw_TLScallback+0x21>
1400025c2:     	nop
1400025c3:     	nop
1400025c4:     	nop
1400025c5:     	nop
1400025c6:     	nop
1400025c7:     	nop
1400025c8:     	nop
1400025c9:     	nop
1400025ca:     	nop
1400025cb:     	nop
1400025cc:     	nop
1400025cd:     	nop
1400025ce:     	nop
1400025cf:     	nop
1400025d0:     	nop
1400025d1:     	nop
1400025d2:     	nop
1400025d3:     	nop
1400025d4:     	nop
1400025d5:     	nop
1400025d6:     	nop
1400025d7:     	nop
1400025d8:     	nop
1400025d9:     	nop
1400025da:     	nop
1400025db:     	nop
1400025dc:     	nop
1400025dd:     	nop
1400025de:     	nop
1400025df:     	nop

00000001400025e0 <fpreset>:
1400025e0:     	fninit
1400025e2:     	retq
1400025e3:     	nop
1400025e4:     	nop
1400025e5:     	nop
1400025e6:     	nop
1400025e7:     	nop
1400025e8:     	nop
1400025e9:     	nop
1400025ea:     	nop
1400025eb:     	nop
1400025ec:     	nop
1400025ed:     	nop
1400025ee:     	nop
1400025ef:     	nop

00000001400025f0 <_ValidateImageBase>:
1400025f0:     	cmpw	$0x5a4d, (%rcx)         # imm = 0x5A4D
1400025f5:     	jne	0x140002606 <_ValidateImageBase+0x16>
1400025f7:     	movslq	0x3c(%rcx), %rax
1400025fb:     	addq	%rax, %rcx
1400025fe:     	cmpl	$0x4550, (%rcx)         # imm = 0x4550
140002604:     	je	0x140002610 <_ValidateImageBase+0x20>
140002606:     	xorl	%eax, %eax
140002608:     	retq
140002609:     	nopl	(%rax)
140002610:     	xorl	%eax, %eax
140002612:     	cmpw	$0x20b, 0x18(%rcx)      # imm = 0x20B
140002618:     	sete	%al
14000261b:     	retq
14000261c:     	nopl	(%rax)

0000000140002620 <_FindPESection>:
140002620:     	movslq	0x3c(%rcx), %rax
140002624:     	addq	%rcx, %rax
140002627:     	movzwl	0x6(%rax), %ecx
14000262b:     	testw	%cx, %cx
14000262e:     	je	0x14000266d <_FindPESection+0x4d>
140002630:     	movzwl	0x14(%rax), %r8d
140002635:     	subl	$0x1, %ecx
140002638:     	leaq	(%rcx,%rcx,4), %rcx
14000263c:     	leaq	0x18(%rax,%r8), %rax
140002641:     	leaq	0x28(%rax,%rcx,8), %r9
140002646:     	nopw	%cs:(%rax,%rax)
140002650:     	movl	0xc(%rax), %r8d
140002654:     	movq	%r8, %rcx
140002657:     	cmpq	%r8, %rdx
14000265a:     	jb	0x140002664 <_FindPESection+0x44>
14000265c:     	addl	0x8(%rax), %ecx
14000265f:     	cmpq	%rcx, %rdx
140002662:     	jb	0x14000266f <_FindPESection+0x4f>
140002664:     	addq	$0x28, %rax
140002668:     	cmpq	%r9, %rax
14000266b:     	jne	0x140002650 <_FindPESection+0x30>
14000266d:     	xorl	%eax, %eax
14000266f:     	retq

0000000140002670 <_FindPESectionByName>:
140002670:     	pushq	%rbp
140002671:     	pushq	%rdi
140002672:     	pushq	%rsi
140002673:     	pushq	%rbx
140002674:     	subq	$0x28, %rsp
140002678:     	movq	%rcx, %rdi
14000267b:     	callq	0x140002b90 <strlen>
140002680:     	cmpq	$0x8, %rax
140002684:     	ja	0x140002694 <_FindPESectionByName+0x24>
140002686:     	movq	0x1da3(%rip), %rax      # 0x140004430 <.refptr.__ImageBase>
14000268d:     	cmpw	$0x5a4d, (%rax)         # imm = 0x5A4D
140002692:     	je	0x1400026a8 <_FindPESectionByName+0x38>
140002694:     	xorl	%ebx, %ebx
140002696:     	movq	%rbx, %rax
140002699:     	addq	$0x28, %rsp
14000269d:     	popq	%rbx
14000269e:     	popq	%rsi
14000269f:     	popq	%rdi
1400026a0:     	popq	%rbp
1400026a1:     	retq
1400026a2:     	nopw	(%rax,%rax)
1400026a8:     	movslq	0x3c(%rax), %rbp
1400026ac:     	addq	%rax, %rbp
1400026af:     	cmpl	$0x4550, (%rbp)         # imm = 0x4550
1400026b6:     	jne	0x140002694 <_FindPESectionByName+0x24>
1400026b8:     	cmpw	$0x20b, 0x18(%rbp)      # imm = 0x20B
1400026be:     	jne	0x140002694 <_FindPESectionByName+0x24>
1400026c0:     	cmpw	$0x0, 0x6(%rbp)
1400026c5:     	je	0x140002694 <_FindPESectionByName+0x24>
1400026c7:     	movzwl	0x14(%rbp), %eax
1400026cb:     	xorl	%esi, %esi
1400026cd:     	leaq	0x18(%rbp,%rax), %rbx
1400026d2:     	nopl	(%rax)
1400026d5:     	nopw	%cs:(%rax,%rax)
1400026e0:     	movl	$0x8, %r8d
1400026e6:     	movq	%rdi, %rdx
1400026e9:     	movq	%rbx, %rcx
1400026ec:     	callq	0x140002b98 <strncmp>
1400026f1:     	testl	%eax, %eax
1400026f3:     	je	0x140002696 <_FindPESectionByName+0x26>
1400026f5:     	movzwl	0x6(%rbp), %eax
1400026f9:     	addl	$0x1, %esi
1400026fc:     	addq	$0x28, %rbx
140002700:     	cmpl	%eax, %esi
140002702:     	jb	0x1400026e0 <_FindPESectionByName+0x70>
140002704:     	jmp	0x140002694 <_FindPESectionByName+0x24>
140002706:     	nopw	%cs:(%rax,%rax)

0000000140002710 <__mingw_GetSectionForAddress>:
140002710:     	movq	0x1d19(%rip), %rax      # 0x140004430 <.refptr.__ImageBase>
140002717:     	cmpw	$0x5a4d, (%rax)         # imm = 0x5A4D
14000271c:     	jne	0x14000272d <__mingw_GetSectionForAddress+0x1d>
14000271e:     	movslq	0x3c(%rax), %rdx
140002722:     	addq	%rax, %rdx
140002725:     	cmpl	$0x4550, (%rdx)         # imm = 0x4550
14000272b:     	je	0x140002730 <__mingw_GetSectionForAddress+0x20>
14000272d:     	xorl	%eax, %eax
14000272f:     	retq
140002730:     	cmpw	$0x20b, 0x18(%rdx)      # imm = 0x20B
140002736:     	jne	0x14000272d <__mingw_GetSectionForAddress+0x1d>
140002738:     	movzwl	0x6(%rdx), %r8d
14000273d:     	testw	%r8w, %r8w
140002741:     	je	0x14000272d <__mingw_GetSectionForAddress+0x1d>
140002743:     	subq	%rax, %rcx
140002746:     	movzwl	0x14(%rdx), %eax
14000274a:     	leaq	0x18(%rdx,%rax), %rax
14000274f:     	leal	-0x1(%r8), %edx
140002753:     	leaq	(%rdx,%rdx,4), %rdx
140002757:     	leaq	0x28(%rax,%rdx,8), %r9
14000275c:     	nopl	(%rax)
140002760:     	movl	0xc(%rax), %r8d
140002764:     	movq	%r8, %rdx
140002767:     	cmpq	%r8, %rcx
14000276a:     	jb	0x140002774 <__mingw_GetSectionForAddress+0x64>
14000276c:     	addl	0x8(%rax), %edx
14000276f:     	cmpq	%rdx, %rcx
140002772:     	jb	0x14000272f <__mingw_GetSectionForAddress+0x1f>
140002774:     	addq	$0x28, %rax
140002778:     	cmpq	%r9, %rax
14000277b:     	jne	0x140002760 <__mingw_GetSectionForAddress+0x50>
14000277d:     	xorl	%eax, %eax
14000277f:     	jmp	0x14000272f <__mingw_GetSectionForAddress+0x1f>
140002781:     	nopl	(%rax)
140002785:     	nopw	%cs:(%rax,%rax)

0000000140002790 <__mingw_GetSectionCount>:
140002790:     	movq	0x1c99(%rip), %rax      # 0x140004430 <.refptr.__ImageBase>
140002797:     	cmpw	$0x5a4d, (%rax)         # imm = 0x5A4D
14000279c:     	jne	0x1400027ad <__mingw_GetSectionCount+0x1d>
14000279e:     	movslq	0x3c(%rax), %rdx
1400027a2:     	addq	%rdx, %rax
1400027a5:     	cmpl	$0x4550, (%rax)         # imm = 0x4550
1400027ab:     	je	0x1400027b0 <__mingw_GetSectionCount+0x20>
1400027ad:     	xorl	%eax, %eax
1400027af:     	retq
1400027b0:     	cmpw	$0x20b, 0x18(%rax)      # imm = 0x20B
1400027b6:     	jne	0x1400027ad <__mingw_GetSectionCount+0x1d>
1400027b8:     	movzwl	0x6(%rax), %eax
1400027bc:     	retq
1400027bd:     	nopl	(%rax)

00000001400027c0 <_FindPESectionExec>:
1400027c0:     	movq	0x1c69(%rip), %rdx      # 0x140004430 <.refptr.__ImageBase>
1400027c7:     	cmpw	$0x5a4d, (%rdx)         # imm = 0x5A4D
1400027cc:     	jne	0x1400027dd <_FindPESectionExec+0x1d>
1400027ce:     	movslq	0x3c(%rdx), %rax
1400027d2:     	addq	%rdx, %rax
1400027d5:     	cmpl	$0x4550, (%rax)         # imm = 0x4550
1400027db:     	je	0x1400027e0 <_FindPESectionExec+0x20>
1400027dd:     	xorl	%eax, %eax
1400027df:     	retq
1400027e0:     	cmpw	$0x20b, 0x18(%rax)      # imm = 0x20B
1400027e6:     	jne	0x1400027dd <_FindPESectionExec+0x1d>
1400027e8:     	movzwl	0x6(%rax), %edx
1400027ec:     	testw	%dx, %dx
1400027ef:     	je	0x1400027dd <_FindPESectionExec+0x1d>
1400027f1:     	movzwl	0x14(%rax), %r8d
1400027f6:     	subl	$0x1, %edx
1400027f9:     	leaq	(%rdx,%rdx,4), %rdx
1400027fd:     	leaq	0x18(%rax,%r8), %rax
140002802:     	leaq	0x28(%rax,%rdx,8), %rdx
140002807:     	nopw	(%rax,%rax)
140002810:     	testb	$0x20, 0x27(%rax)
140002814:     	je	0x14000281f <_FindPESectionExec+0x5f>
140002816:     	testq	%rcx, %rcx
140002819:     	je	0x1400027df <_FindPESectionExec+0x1f>
14000281b:     	subq	$0x1, %rcx
14000281f:     	addq	$0x28, %rax
140002823:     	cmpq	%rax, %rdx
140002826:     	jne	0x140002810 <_FindPESectionExec+0x50>
140002828:     	xorl	%eax, %eax
14000282a:     	jmp	0x1400027df <_FindPESectionExec+0x1f>
14000282c:     	nopl	(%rax)

0000000140002830 <_GetPEImageBase>:
140002830:     	movq	0x1bf9(%rip), %rax      # 0x140004430 <.refptr.__ImageBase>
140002837:     	cmpw	$0x5a4d, (%rax)         # imm = 0x5A4D
14000283c:     	jne	0x14000284d <_GetPEImageBase+0x1d>
14000283e:     	movslq	0x3c(%rax), %rdx
140002842:     	addq	%rax, %rdx
140002845:     	cmpl	$0x4550, (%rdx)         # imm = 0x4550
14000284b:     	je	0x140002850 <_GetPEImageBase+0x20>
14000284d:     	xorl	%eax, %eax
14000284f:     	retq
140002850:     	cmpw	$0x20b, 0x18(%rdx)      # imm = 0x20B
140002856:     	movl	$0x0, %edx
14000285b:     	cmovneq	%rdx, %rax
14000285f:     	retq

0000000140002860 <_IsNonwritableInCurrentImage>:
140002860:     	movq	0x1bc9(%rip), %rax      # 0x140004430 <.refptr.__ImageBase>
140002867:     	cmpw	$0x5a4d, (%rax)         # imm = 0x5A4D
14000286c:     	jne	0x14000287d <_IsNonwritableInCurrentImage+0x1d>
14000286e:     	movslq	0x3c(%rax), %rdx
140002872:     	addq	%rax, %rdx
140002875:     	cmpl	$0x4550, (%rdx)         # imm = 0x4550
14000287b:     	je	0x140002880 <_IsNonwritableInCurrentImage+0x20>
14000287d:     	xorl	%eax, %eax
14000287f:     	retq
140002880:     	cmpw	$0x20b, 0x18(%rdx)      # imm = 0x20B
140002886:     	jne	0x14000287d <_IsNonwritableInCurrentImage+0x1d>
140002888:     	movzwl	0x6(%rdx), %r8d
14000288d:     	testw	%r8w, %r8w
140002891:     	je	0x14000287d <_IsNonwritableInCurrentImage+0x1d>
140002893:     	subq	%rax, %rcx
140002896:     	movzwl	0x14(%rdx), %eax
14000289a:     	leaq	0x18(%rdx,%rax), %rax
14000289f:     	leal	-0x1(%r8), %edx
1400028a3:     	leaq	(%rdx,%rdx,4), %rdx
1400028a7:     	leaq	0x28(%rax,%rdx,8), %r9
1400028ac:     	nopl	(%rax)
1400028b0:     	movl	0xc(%rax), %r8d
1400028b4:     	movq	%r8, %rdx
1400028b7:     	cmpq	%r8, %rcx
1400028ba:     	jb	0x1400028c4 <_IsNonwritableInCurrentImage+0x64>
1400028bc:     	addl	0x8(%rax), %edx
1400028bf:     	cmpq	%rdx, %rcx
1400028c2:     	jb	0x1400028d8 <_IsNonwritableInCurrentImage+0x78>
1400028c4:     	addq	$0x28, %rax
1400028c8:     	cmpq	%rax, %r9
1400028cb:     	jne	0x1400028b0 <_IsNonwritableInCurrentImage+0x50>
1400028cd:     	xorl	%eax, %eax
1400028cf:     	jmp	0x14000287f <_IsNonwritableInCurrentImage+0x1f>
1400028d1:     	nopl	(%rax)
1400028d8:     	movl	0x24(%rax), %eax
1400028db:     	notl	%eax
1400028dd:     	shrl	$0x1f, %eax
1400028e0:     	retq
1400028e1:     	nopl	(%rax)
1400028e5:     	nopw	%cs:(%rax,%rax)

00000001400028f0 <__mingw_enum_import_library_names>:
1400028f0:     	movq	0x1b39(%rip), %rax      # 0x140004430 <.refptr.__ImageBase>
1400028f7:     	movl	%ecx, %r8d
1400028fa:     	cmpw	$0x5a4d, (%rax)         # imm = 0x5A4D
1400028ff:     	jne	0x140002910 <__mingw_enum_import_library_names+0x20>
140002901:     	movslq	0x3c(%rax), %rcx
140002905:     	addq	%rax, %rcx
140002908:     	cmpl	$0x4550, (%rcx)         # imm = 0x4550
14000290e:     	je	0x140002918 <__mingw_enum_import_library_names+0x28>
140002910:     	xorl	%eax, %eax
140002912:     	retq
140002913:     	nopl	(%rax,%rax)
140002918:     	cmpw	$0x20b, 0x18(%rcx)      # imm = 0x20B
14000291e:     	jne	0x140002910 <__mingw_enum_import_library_names+0x20>
140002920:     	movl	0x90(%rcx), %edx
140002926:     	testl	%edx, %edx
140002928:     	je	0x140002910 <__mingw_enum_import_library_names+0x20>
14000292a:     	movzwl	0x6(%rcx), %r9d
14000292f:     	testw	%r9w, %r9w
140002933:     	je	0x140002910 <__mingw_enum_import_library_names+0x20>
140002935:     	movzwl	0x14(%rcx), %r10d
14000293a:     	subl	$0x1, %r9d
14000293e:     	leaq	(%r9,%r9,4), %r9
140002942:     	leaq	0x18(%rcx,%r10), %rcx
140002947:     	leaq	0x28(%rcx,%r9,8), %r11
14000294c:     	nopl	(%rax)
140002950:     	movl	0xc(%rcx), %r10d
140002954:     	movq	%r10, %r9
140002957:     	cmpq	%r10, %rdx
14000295a:     	jb	0x140002965 <__mingw_enum_import_library_names+0x75>
14000295c:     	addl	0x8(%rcx), %r9d
140002960:     	cmpq	%r9, %rdx
140002963:     	jb	0x140002978 <__mingw_enum_import_library_names+0x88>
140002965:     	addq	$0x28, %rcx
140002969:     	cmpq	%rcx, %r11
14000296c:     	jne	0x140002950 <__mingw_enum_import_library_names+0x60>
14000296e:     	xorl	%eax, %eax
140002970:     	jmp	0x140002912 <__mingw_enum_import_library_names+0x22>
140002972:     	nopw	(%rax,%rax)
140002978:     	addq	%rax, %rdx
14000297b:     	jmp	0x140002988 <__mingw_enum_import_library_names+0x98>
14000297d:     	nopl	(%rax)
140002980:     	subl	$0x1, %r8d
140002984:     	addq	$0x14, %rdx
140002988:     	movl	0x4(%rdx), %r9d
14000298c:     	testl	%r9d, %r9d
14000298f:     	jne	0x14000299c <__mingw_enum_import_library_names+0xac>
140002991:     	movl	0xc(%rdx), %ecx
140002994:     	testl	%ecx, %ecx
140002996:     	je	0x140002910 <__mingw_enum_import_library_names+0x20>
14000299c:     	testl	%r8d, %r8d
14000299f:     	jg	0x140002980 <__mingw_enum_import_library_names+0x90>
1400029a1:     	movl	0xc(%rdx), %edx
1400029a4:     	addq	%rdx, %rax
1400029a7:     	retq
1400029a8:     	nop
1400029a9:     	nop
1400029aa:     	nop
1400029ab:     	nop
1400029ac:     	nop
1400029ad:     	nop
1400029ae:     	nop
1400029af:     	nop

00000001400029b0 <___chkstk_ms>:
1400029b0:     	pushq	%rcx
1400029b1:     	pushq	%rax
1400029b2:     	cmpq	$0x1000, %rax           # imm = 0x1000
1400029b8:     	leaq	0x18(%rsp), %rcx
1400029bd:     	jb	0x1400029d8 <___chkstk_ms+0x28>
1400029bf:     	subq	$0x1000, %rcx           # imm = 0x1000
1400029c6:     	orq	$0x0, (%rcx)
1400029ca:     	subq	$0x1000, %rax           # imm = 0x1000
1400029d0:     	cmpq	$0x1000, %rax           # imm = 0x1000
1400029d6:     	ja	0x1400029bf <___chkstk_ms+0xf>
1400029d8:     	subq	%rax, %rcx
1400029db:     	orq	$0x0, (%rcx)
1400029df:     	popq	%rax
1400029e0:     	popq	%rcx
1400029e1:     	retq
1400029e2:     	nop
1400029e3:     	nop
1400029e4:     	nop
1400029e5:     	nop
1400029e6:     	nop
1400029e7:     	nop
1400029e8:     	nop
1400029e9:     	nop
1400029ea:     	nop
1400029eb:     	nop
1400029ec:     	nop
1400029ed:     	nop
1400029ee:     	nop
1400029ef:     	nop

00000001400029f0 <vfprintf>:
1400029f0:     	pushq	%rdi
1400029f1:     	pushq	%rsi
1400029f2:     	pushq	%rbx
1400029f3:     	subq	$0x30, %rsp
1400029f7:     	movq	%rcx, %rbx
1400029fa:     	movq	%rdx, %rsi
1400029fd:     	movq	%r8, %rdi
140002a00:     	callq	0x140002ae0 <__local_stdio_printf_options>
140002a05:     	xorl	%r9d, %r9d
140002a08:     	movq	%rsi, %r8
140002a0b:     	movq	%rbx, %rdx
140002a0e:     	movq	(%rax), %rcx
140002a11:     	movq	%rdi, 0x20(%rsp)
140002a16:     	callq	0x140002bb8 <__stdio_common_vfprintf>
140002a1b:     	addq	$0x30, %rsp
140002a1f:     	popq	%rbx
140002a20:     	popq	%rsi
140002a21:     	popq	%rdi
140002a22:     	retq
140002a23:     	nop
140002a24:     	nop
140002a25:     	nop
140002a26:     	nop
140002a27:     	nop
140002a28:     	nop
140002a29:     	nop
140002a2a:     	nop
140002a2b:     	nop
140002a2c:     	nop
140002a2d:     	nop
140002a2e:     	nop
140002a2f:     	nop

0000000140002a30 <printf>:
140002a30:     	pushq	%rdi
140002a31:     	pushq	%rsi
140002a32:     	pushq	%rbx
140002a33:     	subq	$0x40, %rsp
140002a37:     	movq	%rcx, %rbx
140002a3a:     	leaq	0x68(%rsp), %rsi
140002a3f:     	movl	$0x1, %ecx
140002a44:     	movq	%rdx, 0x68(%rsp)
140002a49:     	movq	%r8, 0x70(%rsp)
140002a4e:     	movq	%r9, 0x78(%rsp)
140002a53:     	movq	%rsi, 0x38(%rsp)
140002a58:     	callq	0x140002ba0 <__acrt_iob_func>
140002a5d:     	movq	%rax, %rdi
140002a60:     	callq	0x140002ae0 <__local_stdio_printf_options>
140002a65:     	xorl	%r9d, %r9d
140002a68:     	movq	%rbx, %r8
140002a6b:     	movq	%rdi, %rdx
140002a6e:     	movq	(%rax), %rcx
140002a71:     	movq	%rsi, 0x20(%rsp)
140002a76:     	callq	0x140002bb8 <__stdio_common_vfprintf>
140002a7b:     	addq	$0x40, %rsp
140002a7f:     	popq	%rbx
140002a80:     	popq	%rsi
140002a81:     	popq	%rdi
140002a82:     	retq
140002a83:     	nop
140002a84:     	nop
140002a85:     	nop
140002a86:     	nop
140002a87:     	nop
140002a88:     	nop
140002a89:     	nop
140002a8a:     	nop
140002a8b:     	nop
140002a8c:     	nop
140002a8d:     	nop
140002a8e:     	nop
140002a8f:     	nop

0000000140002a90 <fprintf>:
140002a90:     	pushq	%rdi
140002a91:     	pushq	%rsi
140002a92:     	pushq	%rbx
140002a93:     	subq	$0x40, %rsp
140002a97:     	leaq	0x70(%rsp), %rdi
140002a9c:     	movq	%rcx, %rbx
140002a9f:     	movq	%rdx, %rsi
140002aa2:     	movq	%r8, 0x70(%rsp)
140002aa7:     	movq	%r9, 0x78(%rsp)
140002aac:     	movq	%rdi, 0x38(%rsp)
140002ab1:     	callq	0x140002ae0 <__local_stdio_printf_options>
140002ab6:     	xorl	%r9d, %r9d
140002ab9:     	movq	%rsi, %r8
140002abc:     	movq	%rbx, %rdx
140002abf:     	movq	(%rax), %rcx
140002ac2:     	movq	%rdi, 0x20(%rsp)
140002ac7:     	callq	0x140002bb8 <__stdio_common_vfprintf>
140002acc:     	addq	$0x40, %rsp
140002ad0:     	popq	%rbx
140002ad1:     	popq	%rsi
140002ad2:     	popq	%rdi
140002ad3:     	retq
140002ad4:     	nop
140002ad5:     	nop
140002ad6:     	nop
140002ad7:     	nop
140002ad8:     	nop
140002ad9:     	nop
140002ada:     	nop
140002adb:     	nop
140002adc:     	nop
140002add:     	nop
140002ade:     	nop
140002adf:     	nop

0000000140002ae0 <__local_stdio_printf_options>:
140002ae0:     	leaq	0x569(%rip), %rax       # 0x140003050 <options>
140002ae7:     	retq
140002ae8:     	nop
140002ae9:     	nop
140002aea:     	nop
140002aeb:     	nop
140002aec:     	nop
140002aed:     	nop
140002aee:     	nop
140002aef:     	nop

0000000140002af0 <__p___initenv>:
140002af0:     	movq	0x1989(%rip), %rax      # 0x140004480 <.refptr.__imp___initenv>
140002af7:     	movq	(%rax), %rax
140002afa:     	retq
140002afb:     	nop
140002afc:     	nop
140002afd:     	nop
140002afe:     	nop
140002aff:     	nop

0000000140002b00 <_amsg_exit>:
140002b00:     	pushq	%rbx
140002b01:     	subq	$0x20, %rsp
140002b05:     	movl	%ecx, %ebx
140002b07:     	movl	$0x2, %ecx
140002b0c:     	callq	0x140002ba0 <__acrt_iob_func>
140002b11:     	movl	%ebx, %r8d
140002b14:     	leaq	0x18c5(%rip), %rdx      # 0x1400043e0 <.rdata>
140002b1b:     	movq	%rax, %rcx
140002b1e:     	callq	0x140002a90 <fprintf>
140002b23:     	movl	$0xff, %ecx
140002b28:     	callq	0x140002c08 <_exit>
140002b2d:     	nop
140002b2e:     	nop
140002b2f:     	nop

0000000140002b30 <__getmainargs>:
140002b30:     	pushq	%rbp
140002b31:     	pushq	%rdi
140002b32:     	pushq	%rsi
140002b33:     	pushq	%rbx
140002b34:     	subq	$0x28, %rsp
140002b38:     	movl	%r9d, %ebp
140002b3b:     	movq	%rdx, %rsi
140002b3e:     	movq	%r8, %rbx
140002b41:     	movq	%rcx, %rdi
140002b44:     	callq	0x140002c10 <_initialize_narrow_environment>
140002b49:     	cmpl	$0x1, %ebp
140002b4c:     	movl	$0x1, %ecx
140002b51:     	sbbl	$-0x1, %ecx
140002b54:     	callq	0x140002bf8 <_configure_narrow_argv>
140002b59:     	callq	0x140002be0 <__p___argc>
140002b5e:     	movl	(%rax), %eax
140002b60:     	movl	%eax, (%rdi)
140002b62:     	callq	0x140002be8 <__p___argv>
140002b67:     	movq	(%rax), %rax
140002b6a:     	movq	%rax, (%rsi)
140002b6d:     	callq	0x140002ca0 <__p__environ>
140002b72:     	movq	(%rax), %rax
140002b75:     	movq	%rax, (%rbx)
140002b78:     	movq	0x70(%rsp), %rax
140002b7d:     	movl	(%rax), %ecx
140002b7f:     	callq	0x140002c80 <_set_new_mode>
140002b84:     	xorl	%eax, %eax
140002b86:     	addq	$0x28, %rsp
140002b8a:     	popq	%rbx
140002b8b:     	popq	%rsi
140002b8c:     	popq	%rdi
140002b8d:     	popq	%rbp
140002b8e:     	retq
140002b8f:     	nop

0000000140002b90 <strlen>:
140002b90:     	jmpq	*0x5882(%rip)           # 0x140008418 <fthunk>
140002b96:     	nop
140002b97:     	nop

0000000140002b98 <strncmp>:
140002b98:     	jmpq	*0x5882(%rip)           # 0x140008420 <__imp_strncmp>
140002b9e:     	nop
140002b9f:     	nop

0000000140002ba0 <__acrt_iob_func>:
140002ba0:     	jmpq	*0x5832(%rip)           # 0x1400083d8 <fthunk>
140002ba6:     	nop
140002ba7:     	nop

0000000140002ba8 <__p__commode>:
140002ba8:     	jmpq	*0x5832(%rip)           # 0x1400083e0 <__imp___p__commode>
140002bae:     	nop
140002baf:     	nop

0000000140002bb0 <__p__fmode>:
140002bb0:     	jmpq	*0x5832(%rip)           # 0x1400083e8 <__imp___p__fmode>
140002bb6:     	nop
140002bb7:     	nop

0000000140002bb8 <__stdio_common_vfprintf>:
140002bb8:     	jmpq	*0x5832(%rip)           # 0x1400083f0 <__imp___stdio_common_vfprintf>
140002bbe:     	nop
140002bbf:     	nop

0000000140002bc0 <fflush>:
140002bc0:     	jmpq	*0x5832(%rip)           # 0x1400083f8 <__imp_fflush>
140002bc6:     	nop
140002bc7:     	nop

0000000140002bc8 <puts>:
140002bc8:     	jmpq	*0x5832(%rip)           # 0x140008400 <__imp_puts>
140002bce:     	nop
140002bcf:     	nop

0000000140002bd0 <setvbuf>:
140002bd0:     	jmpq	*0x5832(%rip)           # 0x140008408 <__imp_setvbuf>
140002bd6:     	nop
140002bd7:     	nop
140002bd8:     	nopl	(%rax,%rax)

0000000140002be0 <__p___argc>:
140002be0:     	jmpq	*0x577a(%rip)           # 0x140008360 <fthunk>
140002be6:     	nop
140002be7:     	nop

0000000140002be8 <__p___argv>:
140002be8:     	jmpq	*0x577a(%rip)           # 0x140008368 <__imp___p___argv>
140002bee:     	nop
140002bef:     	nop

0000000140002bf0 <_cexit>:
140002bf0:     	jmpq	*0x577a(%rip)           # 0x140008370 <__imp__cexit>
140002bf6:     	nop
140002bf7:     	nop

0000000140002bf8 <_configure_narrow_argv>:
140002bf8:     	jmpq	*0x577a(%rip)           # 0x140008378 <__imp__configure_narrow_argv>
140002bfe:     	nop
140002bff:     	nop

0000000140002c00 <_crt_atexit>:
140002c00:     	jmpq	*0x577a(%rip)           # 0x140008380 <__imp__crt_atexit>
140002c06:     	nop
140002c07:     	nop

0000000140002c08 <_exit>:
140002c08:     	jmpq	*0x577a(%rip)           # 0x140008388 <__imp__exit>
140002c0e:     	nop
140002c0f:     	nop

0000000140002c10 <_initialize_narrow_environment>:
140002c10:     	jmpq	*0x577a(%rip)           # 0x140008390 <__imp__initialize_narrow_environment>
140002c16:     	nop
140002c17:     	nop

0000000140002c18 <_initterm>:
140002c18:     	jmpq	*0x577a(%rip)           # 0x140008398 <__imp__initterm>
140002c1e:     	nop
140002c1f:     	nop

0000000140002c20 <_initterm_e>:
140002c20:     	jmpq	*0x577a(%rip)           # 0x1400083a0 <__imp__initterm_e>
140002c26:     	nop
140002c27:     	nop

0000000140002c28 <__set_app_type>:
140002c28:     	jmpq	*0x577a(%rip)           # 0x1400083a8 <__imp___set_app_type>
140002c2e:     	nop
140002c2f:     	nop

0000000140002c30 <_set_invalid_parameter_handler>:
140002c30:     	jmpq	*0x577a(%rip)           # 0x1400083b0 <__imp__set_invalid_parameter_handler>
140002c36:     	nop
140002c37:     	nop

0000000140002c38 <abort>:
140002c38:     	jmpq	*0x577a(%rip)           # 0x1400083b8 <__imp_abort>
140002c3e:     	nop
140002c3f:     	nop

0000000140002c40 <exit>:
140002c40:     	jmpq	*0x577a(%rip)           # 0x1400083c0 <__imp_exit>
140002c46:     	nop
140002c47:     	nop

0000000140002c48 <signal>:
140002c48:     	jmpq	*0x577a(%rip)           # 0x1400083c8 <__imp_signal>
140002c4e:     	nop
140002c4f:     	nop

0000000140002c50 <__C_specific_handler>:
140002c50:     	jmpq	*0x56f2(%rip)           # 0x140008348 <fthunk>
140002c56:     	nop
140002c57:     	nop

0000000140002c58 <memcpy>:
140002c58:     	jmpq	*0x56f2(%rip)           # 0x140008350 <__imp_memcpy>
140002c5e:     	nop
140002c5f:     	nop

0000000140002c60 <__setusermatherr>:
140002c60:     	jmpq	*0x56d2(%rip)           # 0x140008338 <fthunk>
140002c66:     	nop
140002c67:     	nop
140002c68:     	nopl	(%rax,%rax)

0000000140002c70 <_configthreadlocale>:
140002c70:     	jmpq	*0x56b2(%rip)           # 0x140008328 <fthunk>
140002c76:     	nop
140002c77:     	nop
140002c78:     	nopl	(%rax,%rax)

0000000140002c80 <_set_new_mode>:
140002c80:     	jmpq	*0x567a(%rip)           # 0x140008300 <fthunk>
140002c86:     	nop
140002c87:     	nop

0000000140002c88 <calloc>:
140002c88:     	jmpq	*0x567a(%rip)           # 0x140008308 <__imp_calloc>
140002c8e:     	nop
140002c8f:     	nop

0000000140002c90 <free>:
140002c90:     	jmpq	*0x567a(%rip)           # 0x140008310 <__imp_free>
140002c96:     	nop
140002c97:     	nop

0000000140002c98 <malloc>:
140002c98:     	jmpq	*0x567a(%rip)           # 0x140008318 <__imp_malloc>
140002c9e:     	nop
140002c9f:     	nop

0000000140002ca0 <__p__environ>:
140002ca0:     	jmpq	*0x564a(%rip)           # 0x1400082f0 <fthunk>
140002ca6:     	nop
140002ca7:     	nop
140002ca8:     	nopl	(%rax,%rax)

0000000140002cb0 <atoi>:
140002cb0:     	jmpq	*0x562a(%rip)           # 0x1400082e0 <fthunk>
140002cb6:     	nop
140002cb7:     	nop
140002cb8:     	nopl	(%rax,%rax)

0000000140002cc0 <VirtualQuery>:
140002cc0:     	jmpq	*0x560a(%rip)           # 0x1400082d0 <__imp_VirtualQuery>
140002cc6:     	nop
140002cc7:     	nop

0000000140002cc8 <VirtualProtect>:
140002cc8:     	jmpq	*0x55fa(%rip)           # 0x1400082c8 <__imp_VirtualProtect>
140002cce:     	nop
140002ccf:     	nop

0000000140002cd0 <TlsGetValue>:
140002cd0:     	jmpq	*0x55ea(%rip)           # 0x1400082c0 <__imp_TlsGetValue>
140002cd6:     	nop
140002cd7:     	nop

0000000140002cd8 <Sleep>:
140002cd8:     	jmpq	*0x55da(%rip)           # 0x1400082b8 <__imp_Sleep>
140002cde:     	nop
140002cdf:     	nop

0000000140002ce0 <SetUnhandledExceptionFilter>:
140002ce0:     	jmpq	*0x55ca(%rip)           # 0x1400082b0 <__imp_SetUnhandledExceptionFilter>
140002ce6:     	nop
140002ce7:     	nop

0000000140002ce8 <LeaveCriticalSection>:
140002ce8:     	jmpq	*0x55ba(%rip)           # 0x1400082a8 <__imp_LeaveCriticalSection>
140002cee:     	nop
140002cef:     	nop

0000000140002cf0 <InitializeCriticalSection>:
140002cf0:     	jmpq	*0x55aa(%rip)           # 0x1400082a0 <__imp_InitializeCriticalSection>
140002cf6:     	nop
140002cf7:     	nop

0000000140002cf8 <GetLastError>:
140002cf8:     	jmpq	*0x559a(%rip)           # 0x140008298 <__imp_GetLastError>
140002cfe:     	nop
140002cff:     	nop

0000000140002d00 <EnterCriticalSection>:
140002d00:     	jmpq	*0x558a(%rip)           # 0x140008290 <__imp_EnterCriticalSection>
140002d06:     	nop
140002d07:     	nop

0000000140002d08 <DeleteCriticalSection>:
140002d08:     	jmpq	*0x557a(%rip)           # 0x140008288 <fthunk>
140002d0e:     	nop
140002d0f:     	nop

0000000140002d10 <register_frame_ctor>:
140002d10:     	jmp	0x140001470 <__gcc_register_frame>
140002d15:     	nop
140002d16:     	nop
140002d17:     	nop
140002d18:     	nop
140002d19:     	nop
140002d1a:     	nop
140002d1b:     	nop
140002d1c:     	nop
140002d1d:     	nop
140002d1e:     	nop
140002d1f:     	nop
