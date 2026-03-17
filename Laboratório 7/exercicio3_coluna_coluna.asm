# matriz coluna a coluna 256x256
.data
	matriz:	.word	0:65536	# 256 x 256

.text
	li	$s0, 256	# número de linhas
	li	$s1, 256	# número de colunas
	li	$t0, 0		# inicializo um registrador temporário com 0 para controle da linha
	li	$t1, 0		# inicializo um registrador temporário com 0 para controle da coluna
	li	$t2, 0		# valor da iteração
	
	loop:
		# calculo o offset atual -> offset = 4 (tamanho de palavra) * (linha atual * quantidade de colunas + coluna atual)
		mult	$t0, $s1		# linha atual * quantidade de colunas
		mflo	$t3
		add	$t3, $t3, $t1		# + coluna atual
		sll	$t3, $t3, 2		# x4
		sw	$t2, matriz($t3)	# armazeno o valor da iteração no elemento atual da matriz
		addi	$t2, $t2, 1		# incremento o valor que será armazenado
		
		addi	$t0, $t0, 1		# incremento o contador de linhas
		bne	$t0, $s0, loop		# verifico se já estou no fim da coluna, caso não esteja, retorno para o início do loop
		li	$t0, 0			# reseto o contador de linha
		addi	$t1, $t1, 1		# incremento o contador de coluna
		bne	$t1, $s1, loop		# verifico se estou no final da linha, caso não esteja, retorno para o início do loop
		
	# encerro o programa
	li	$v0, 10
	syscall