.data
	msgNum:	.asciiz "Informe um número para calcular seu fatorial: "
	msgRes:	.asciiz "O fatorial do valor informado é de: "
	num:	.word 0
	res:	.word 0
	
.text
main:
	# printo a mensagem para informar número
	li	$v0, 4
	la	$a0, msgNum
	syscall
	
	# recebo o valor pelo teclado
	li	$v0, 5
	syscall
	sw	$v0, num	# salvo o valor recebido em 'num'
	move	$s0, $v0	# copio o valor recebido na variável utilizada no cálculo do fatorial
	li	$s1, 1		# inicializo um registrador com o valor de 1 para realizar o cálculo
	
	# calculo o valor do fatorial através de um loop
	loop:
		mul	$s1, $s0, $s1	# realizo a multiplicação de 'num' por 'num - 1'
		addi	$s0, $s0, -1	# decremento o valor que está sendo calculado
		bne	$s0, 1, loop	# verifico se o valor informado é igual a 1, caso não seja, retorno para o início do loop
		
	# salvo o resultado em 'res'
	sw	$s1, res
	
	# printo a mensagem do resultado
	li	$v0, 4
	la	$a0, msgRes
	syscall
	
	# printo o valor do fatorial
	li	$v0, 1
	move	$a0, $s1
	syscall
	
	# encerro o programa
	li	$v0, 10
	syscall
