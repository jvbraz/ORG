.data
	matrizA:	.float	0.0:32
	matrizB:	.float	0.0:32
	max:		.word	8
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
	# calculo e a matriz soma de A com B transposta
	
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
			
			add.s	$f4, $f0, $f2		# $f12 = A[i, j] + B[j, i]
			s.s	$f4, matrizA($t3)	# salvo a soma na matriz A novamente
		
			addi	$t1, $t1, 1		# j++
			j	loop_colunaSoma		# retorno para o início do loop da coluna
	
		fim_loop_colunaSoma:			
			addi	$t0, $t0, 1		# i++
			j	loop_linhaSoma		# retorno para o início do loop da linha

	fim_loop_linhaSoma:
		# encerro a soma de A e B transposta e encerro o programa
		li	$v0, 10
		syscall
