.data
	# declaro os valores para utilizar no procedimento
	A: 	.word 7
	B:	.word 9
	result:	.word 0
	
.text
	# carrego o ponteiro dos valores nos registradores
	la	$s0, A
	la	$s1, B
	la	$s2, result
	
	# coloco o valor nos registradores que serão usados no procedimento
	lw	$a0, 0($s0)
	lw	$a1, 0($s1)
	
	# carrego o registrador de resultado para utilizar após conclusão do procedimento
	lw	$t2, 0($s2)
		
	# chamo o procedimento
	jal	multiplier
	
	# armazeno o valor da soma no registrador de result
	move	$t2, $v0
	
	# printo o valor no console
	li	$v0, 1
	move	$a0, $t2
	syscall
	
	# sair do programa
	li	$v0, 10
	syscall
	
multiplier:
	addi	$sp, $sp, -12 	# aloco o tamanho da pilha 
	sw	$ra, 0($sp) 	# endereço de retorno do controle
	# valores das variaveis
	sw	$a0, 4($sp) 	# variavel A
	sw	$a1, 8($sp) 	# variavel B
	
	beqz	$a0, value_zero		# verifico se a variável A é igual a 0
	beqz	$a1, value_zero		# verifico se a variável B é igual a 0
	beq	$a0, 1, value_b		# verifico se a variável A é igual a 1
	beq	$a1, 1, value_a		# verifico se a variável B é igual a 1
	
	# decremento o valor de B
	addi	$a1, $a1, -1
	
	# chamo novamente o procedimento, com o valor de B decrementado
	jal	multiplier
	
	# armazeno o valor da soma no registrador temporário
	move	$t5, $v0
	# somo o valor e adiciono no registrador de saída
	add	$v0, $a0, $t5
	
	# retorno o controle ao ponto de origem e retorno para o chamador os registradores armazenados na pilha
	lw	$ra, 0($sp)
	lw	$a0, 4($sp)
	lw	$a1, 8($sp)
	addi	$sp, $sp, 12	# desaloco a memória 
	jr	$ra
			
value_a:
	# retorno o controle ao ponto de origem e retorno para o chamador o valor da variavel A
	lw	$ra, 0($sp)
	lw	$a0, 4($sp)
	move	$v0, $a0
	addi	$sp, $sp, 12
	jr	$ra

value_b:
	# retorno o controle ao ponto de origem e retorno para o chamador o valor da variavel B
	lw	$ra, 0($sp)
	lw	$a1, 8($sp)
	move	$v0, $a1
	addi	$sp, $sp, 12
	jr	$ra

value_zero:
	# retorno o controle ao ponto de origem e retorno para o chamador o valor 0
	move 	$v0, $zero
	addi	$sp, $sp, 12
	jr	$ra