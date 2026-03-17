.data
	matrizA:	.float	0.0:32
	matrizB:	.float	0.0:16
	max:		.word	8
	block_size:	.word	1
	matA:		.asciiz "Matriz A:\n"
	matB:		.asciiz "Matriz B:\n"
	matSoma:	.asciiz "Matriz soma de A com B transposta:\n"
	newL:		.asciiz	"\n"
	space:		.asciiz " "

.text
	lw	$s0, max	# $s0 = max
	lw	$s1, block_size	# $s1 = block_size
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
		
#-------------------------------------------------------------------------------------------------------------#
	# calculo a matriz soma de A com B transposta

	li	$t0, 0		# $t0 = i
	
	loop_i:
		bge	$t0, $s0, exit	# verifico se i <= max
		li	$t1, 0		# $t1 = j
		
		loop_j:
			bge	$t1, $s0, fim_loop_j	# verifico se j <= max
			move	$t2, $t0		# $t2 = ii
			
			loop_ii:
				add	$s2, $t0, $s1		# $s2 = i + block_size
				bge	$t2, $s2, fim_loop_ii	# verifico se ii <= i + block_size
				move	$t3, $t1		# $t3 = jj
				
				loop_jj:
					add	$s3, $t1, $s1		# $s3 = j + block_size
					bge	$t3, $s3, fim_loop_jj	# verifico se jj <= j + block_size
					
					# calculo o offset da matriz A
					mul	$t6, $t2, $s0		# ii * max
					add	$t6, $t6, $t3		# + jj
					sll	$t6, $t6, 2		# x4
					l.s	$f0, matrizA($t6)	# carrego o valor do elemento atual da matriz A
					
					# calculo o offset da transposta da matriz B
					mul	$t7, $t3, $s0		# jj * max
					add	$t7, $t7, $t2		# + ii
					sll	$t7, $t7, 2		# x4
					l.s	$f2, matrizB($t7)	# carrego o valor do elemento atual da matriz B
					
					add.s	$f4, $f0, $f2		# $f4 = A[ii,jj] + B[jj,ii]
					s.s	$f4, matrizA($t6)	# salvo a soma na matriz A novamente

					
					addi	$t3, $t3, 1		# jj++
					j	loop_jj			# retorno para o início do loop de jj
					
				fim_loop_jj:
					addi	$t2, $t2, 1		# ii++
					j	loop_ii			# retorno para o início do loop de ii
				
			fim_loop_ii:
				add	$t1, $t1, $s1	# j += block_size
				j	loop_j		# retorno para o início do loop de j
			
		fim_loop_j:
			add	$t0, $t0, $s1	# i += block_size
			j	loop_i		# retorno para o início do loop de i
	
	exit:
		# encerro a soma de A e B transposta encerro o programa
		li	$v0, 10
		syscall
