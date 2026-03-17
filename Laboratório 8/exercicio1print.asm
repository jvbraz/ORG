.data
	matrizA:	.float	0.0:12
	matrizB:	.float	0.0:12
	max:		.word	3
	matA:		.asciiz "Matriz A:\n"
	matB:		.asciiz "Matriz B:\n"
	matSoma:	.asciiz "Matriz soma de A com B transposta:\n"
	newL:		.asciiz	"\n"
	space:		.asciiz " "

.text
	lw	$s0, max	# $s0 = max
	li	$t2, 0		# valor da iteração para inicialização das matrizes
	li	$t0, 0		# $t0 = i -> contador de linhas
	
	loop_linha:
		beq	$t0, $s0, fim_loop_linha	# verifico se i == max
		li	$t1, 0				# $t1 = j -> contador de colunas
	
		loop_coluna:
			beq	$t1, $s0, fim_loop_coluna	# verifico se j == max
		
			# calculo o offset atual das matrizes
			mul	$t3, $t1, $s0		# linha atual * quantidade de colunas
			add	$t3, $t3, $t0		# + coluna atual
			sll	$t3, $t3, 2		# x4
		
			# transformo o valor da iteração em float single
			mtc1	$t2, $f12
			cvt.s.w	$f12, $f12
			# armazeno o valor da iteração no elemento atual da matriz
			s.s 	$f12, matrizA($t3)	
			s.s	$f12, matrizB($t3)
			
			addi	$t2, $t2, 1		# incremento o valor que será armazenado
		
			addi	$t1, $t1, 1		# j++
			j	loop_coluna		# retorno para o início do loop da coluna
	
		fim_loop_coluna:
			addi	$t0, $t0, 1		# i++
			j	loop_linha		# retorno para o início do loop da linha
	
	fim_loop_linha:
		# encerro a inicialização das matrizes

#-------------------------------------------------------------------------------------------------------------------#
	# printo a matriz A no console
	li	$v0, 4
	la	$a0, matA
	syscall

print_matrizA:	
	li	$t0, 0		# reseto i
		
	loop_linhaA:
		beq	$t0, $s0, fim_loop_linhaA	# verifico se i == max
		li	$t1, 0		# reseto j
	
		loop_colunaA:
			beq	$t1, $s0, fim_loop_colunaA	# verifico se j == max
		
			# offset matriz A
			mul	$t3, $t1, $s0		# linha atual * max
			add	$t3, $t3, $t0		# + coluna atual
			sll	$t3, $t3, 2		# x4
		
			# carrego o registrador com o elemento atual e printo no console
			l.s	$f12, matrizA($t3)
			li	$v0, 2
			syscall
			
			# printo um espaço
			li	$v0, 4
			la	$a0, space
			syscall
			
			addi	$t1, $t1, 1		# j++
			j	loop_colunaA		# retorno para o início do loop da coluna
	
		fim_loop_colunaA:
			# printo uma nova linha
			li	$v0, 4
			la	$a0, newL
			syscall
			
			addi	$t0, $t0, 1		# i++
			j	loop_linhaA		# retorno para o iníco do loop da linha
	
	fim_loop_linhaA:
		# encerro o print da matriz A
		
#-------------------------------------------------------------------------------------------------------------------#
	
	# printo a matriz B no console
	li	$v0, 4
	la	$a0, matB
	syscall

print_matrizB:	
	li	$t0, 0		# reseto i
		
	loop_linhaB:
		beq	$t0, $s0, fim_loop_linhaB	# verifico se i == max
		li	$t1, 0		# reseto j
	
		loop_colunaB:
			beq	$t1, $s0, fim_loop_colunaB	# verifico se j == max
		
			# offset matriz B
			mul	$t3, $t1, $s0		# linha atual * max
			add	$t3, $t3, $t0		# + coluna atual
			sll	$t3, $t3, 2		# x4
		
			# carrego o registrador com o elemento atual e printo no console
			l.s	$f12, matrizB($t3)
			li	$v0, 2
			syscall
			
			# printo um espaço
			li	$v0, 4
			la	$a0, space
			syscall
			
			addi	$t1, $t1, 1		# j++
			j	loop_colunaB		# retorno para o início do loop da coluna
	
		fim_loop_colunaB:
			# printo uma nova linha
			li	$v0, 4
			la	$a0, newL
			syscall
			
			addi	$t0, $t0, 1		# i++
			j	loop_linhaB		# retorno para o iníco do loop da linha
	
	fim_loop_linhaB:
		# encerro o print da matriz B
		
#-------------------------------------------------------------------------------------------------------------------#
	# calculo e printo a matriz soma no console
	li	$v0, 4
	la	$a0, matSoma
	syscall
	
matrizSoma:
	li	$t0, 0		# reseto i
	
	loop_linhaSoma:
		beq	$t0, $s0, fim_loop_linhaSoma	# verifico se i == max
		li	$t1, 0				# reseto contador de colunas
	
		loop_colunaSoma:
			beq	$t1, $s0, fim_loop_colunaSoma	# verifico se j == max
		
			# calculo offset da matriz A
			mul	$t3, $t0, $s0		# linha atual * max
			add	$t3, $t3, $t1		# + coluna atual
			sll	$t3, $t3, 2		# x4

			# calculo offset da transposta da matriz B
			mul	$t4, $t1, $s0		# coluna atual * max
			add	$t4, $t4, $t0		# + linha atual
			sll	$t4, $t4, 2		# x4
		
			l.s 	$f0, matrizA($t3)	# carrego o valor do elemento atual da matriz A
			l.s	$f2, matrizB($t4)	# carrego o valor do elemento atual da matriz B
			
			add.s	$f12, $f0, $f2		# $f12 = A[i, j] + B[j, i]
			s.s	$f12, matrizA($t3)	# salvo a soma na matriz A novamente
		
			# printo o valor da soma no console
			li	$v0, 2
			syscall
			
			# printo o um espaço
			li	$v0, 4
			la	$a0, space
			syscall
		
			addi	$t1, $t1, 1		# j++
			j	loop_colunaSoma		# retorno para o início do loop da coluna
	
		fim_loop_colunaSoma:
			# printo uma nova linha
			li	$v0, 4
			la	$a0, newL
			syscall
			
			addi	$t0, $t0, 1		# i++
			j	loop_linhaSoma		# retorno para o início do loop da linha
	fim_loop_linhaSoma:
		# encerro a soma e o print da matriz soma de A e B transposta e encerro o programa
		li	$v0, 10
		syscall
