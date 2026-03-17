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
	
	# recebo o valor pelo teclado, salvo na variável 'num' e copio para um registrador
	li	$v0, 5
	syscall
	sw	$v0, num
	lw	$a0, num
	
	# chamo o procedimento
	jal	fatorial
	sw	$v0, res	# salvo o resultado em 'res'
	
	# printo a mensagem do resultado
	li	$v0, 4
	la	$a0, msgRes
	syscall
	
	# printo o fatorial do número informado
	li	$v0, 1
	lw	$a0, res
	syscall
	
	# encerro o programa
	li	$v0, 10
	syscall
	
fatorial:
	# salvo o endereço de retorno e a varíavel utilizada no cálculo na stack
	addi	$sp, $sp, -8
	sw	$ra, 0($sp)
	sw	$s0, 4($sp)
	
	# verifico o caso base
	li	$v0, 1
	beq	$a0, 1, end	# caso o valor de num seja 1, pulo para end, que retorna o valor 1
	
	# salvo o valor atual na varíavel para realizar a multiplicação
	move	$s0, $a0
	addi	$a0, $a0, -1	# n - 1
	jal	fatorial	# chamo o procedimento recursivamente
	
	mul	$v0, $s0, $v0	# realizado a multiplicação de n com o resultado de todos os n anteriores
	
end:
	# carrego o registrador de retorno com o endereço salvo na stack
	lw	$ra, 0($sp)
	lw	$s0, 4($sp)
	addi	$sp, $sp, 8
	jr	$ra		# retorno para endereço salvo na stack
