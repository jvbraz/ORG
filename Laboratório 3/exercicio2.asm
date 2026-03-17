.data
	# declaro a array, o tamanho dela para uso na recursão e a variável que irá receber o resultado
	array:	.word 9, 7, 22, 4, 30, -12, 1
	N:	.word 7
	result:	.word 0
	
.text
	# carrego o ponteiro das variáveis
	la	$a0, array	# carrego o array diretamente no registrador que será usado no procedimento
	la	$s1, N		# carrego o tamanho do array
	la	$s2, result	# carrego o result
	
	# carrego o tamanho do array em um registrador temporário
	lw	$t1, 0($s1)
	
	# decremento o tamnho do array para fazer a parte recursiva
	addi	$t1, $t1, -1
	
	# coloco o valor atualizado no registrador que será utilizado no procedimento
	move	$a1, $t1
	
	# carrego o valor da variável result, que será utilizado para armazenar a soma
	lw	$t2, 0($s2)
	
	# chamo o procedimento
	jal	array_adder
	
	# armazeno o valor da soma no registrador do result
	move	$t2, $v0
	
	# printo o valor no console
	li	$v0, 1
	move	$a0, $t2
	syscall
	
	# sair do programa
	li	$v0, 10
	syscall
		
array_adder:
	addi	$sp, $sp, -4	# aloco o tamanho da pilha
	sw	$ra, 0($sp)	# endereço de retorno do controle
	
	# armazeno o valor de N em um registrador temporário
	move	$t0, $a1
	
	# verifico se o valor de N é zero
	beqz	$t0, size_zero
	
	# decremento o valor de N para fazer a recursão
	addi	$a1, $a1, -1
	
	# chamo novamente o procedimento, com o valor de N decrementado
	jal	array_adder
	
	# carrego o elemento da array
	lw	$t2, 0($a0)
	# incremento o valor do offset para pegar o próximo elemento
	addi	$a0, $a0, 4
	# coloco o valor do elemento na saída do procedimento
	add	$v0, $t2, $v0
	
	# retorno o controle ao ponto de origem
	lw	$ra, 0($sp)
	addi	$sp, $sp, 4 	# desaloco a memória
	jr	$ra	
	
size_zero:
	# retorno o controle ao ponto de origem e retorno para o chamador o valor 0
	move	$v0, $zero
	jr	$ra