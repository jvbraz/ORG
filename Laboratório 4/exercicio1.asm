.data
	x:		.double 67.00
	n:		.word	0
	result:		.double 0.00
	one:		.double 1.00
	two:		.double 2.00
	msgN:		.asciiz "Qual é o valor do n? "
	msgRes:		.asciiz "O valor da raíz aproximada é de: "
	msgSqrt:	.asciiz "\nO valor correto é de: "

.text
	# printo a mensagem de recebimento do n
	li	$v0, 4
	la	$a0, msgN
	syscall
	
	# recebo valor de n
	li	$v0, 5
	syscall
	sw	$v0, n
	
	# armazeno o valor de x e n nos registradores de argumento
	ldc1	$f12, x		# valor de x no registrador de argumento $f12
	move	$a0, $v0	# valor de n no registrador de argumento $a0
	
	# chamo a função e armazeno o valor em result após retorno da função
	jal	raiz_quadrada
	s.d	$f0, result	# salvo resultado na label result
	
#-----------------------------------------------------------------------------------#
	
	# printo a mensagem de valor aproximado
	li	$v0, 4
	la	$a0, msgRes
	syscall
	
	# printo o valor de result
	ldc1	$f12, result	# carrego o valor de result no registrador $f12 para uso no print
	li	$v0, 3
	syscall
	
#-----------------------------------------------------------------------------------#
	
	# encontro o valor da raiz quadrada de x de acordo com a função própria do mips
	ldc1	$f4, x		# carrego o valor de x no registrador $f4
	sqrt.d	$f12, $f4	# calculo o da raiz quadrada de x e carrego no registrador $f12 para uso no print
	mov.d	$f16, $f12	# carrego $f16 com o valor de sqrt(x)
	
	# printo a mensagem de sqrt
	li	$v0, 4
	la	$a0, msgSqrt
	syscall
	
	# printo o valor de sqrt.d de x
	li	$v0, 3
	syscall
	
#-----------------------------------------------------------------------------------#
			
	# encerro programa
	li	$v0, 10
	syscall
	
	
raiz_quadrada:
	# aloco memória na heap
	addi	$sp, $sp, -4
	sw	$ra, 0($sp)
	
	# carrego o registrador de retorno com o valor 1.00 para a estimativa base e verifico se n == 0
	ldc1	$f0, one
	beq	$a0, $zero, raiz_done
	
	# decremento n e e chamo a função recursivamente
	addi	$a0, $a0, -1
	jal	raiz_quadrada
	
	# carrego o registrador com 2.00 para usar nos cálculos
	ldc1	$f22, two
	
	# realizo os cálculos
	div.d	$f20, $f12, $f0
	add.d	$f20, $f20, $f0
	div.d	$f0, $f20, $f22
	
raiz_done:
	# desaloco a memória da heap e retorno para o endereço do chamador
	lw	$ra, 0($sp)
	addi	$sp, $sp, 4
	jr	$ra
