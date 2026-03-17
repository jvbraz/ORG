.data
	x:		.double 8.37
	signal:		.double 1.00
	signal2:	.double -1.00
	counter:	.word	20
	exp:		.word 	1
	result:		.double 0.00
	msgRes:		.asciiz "O resultado é: "
	
.text
main:
	# carrego os registradores com os valores necessários
	ldc1	$f12, x
	ldc1	$f14, signal
	lw	$a0, counter
	lw	$a1, exp
	
	# chamo o procedimento e salvo em result
	jal	sin
	s.d	$f0, result
	
	# printo a mensagem do resultado
	li	$v0, 4
	la	$a0, msgRes
	syscall
	
	# printo o valor do resultado
	ldc1	$f12, result
	li	$v0, 3
	syscall
	
	# encerro o programa
	li	$v0, 10
	syscall
	
#----------------------------------------------------------------------#
		
sin:
	# aloco memória na heap
	addi	$sp, $sp, -4
	sw	$ra, 0($sp)
	
	# verifico se já cheguei no termo 20 da série
	mov.d	$f0, $f12
	beq	$a0, $zero, sinDone
	
	# carrego o sinal negativo
	ldc1	$f16, signal2
	# multiplico o sinal por -1, decremento o termo e chamo o procedimento de novo
	mul.d	$f14, $f14, $f16
	addi	$a0, $a0, -1
	jal	sin
	
	# calculo o fatorial
	mul	$s0, $a0, 2
	addi	$a0, $s0, 1
	jal	factorial
	move	$t1, $v0
	mtc1	$t1, $f20
	cvt.d.w $f20, $f20
	
	# calculo a potência
	jal	power
	mov.d	$f22, $f0
	
	# calculo o valor do termo
	div.d	$f24, $f22, $f20
	add.d	$f24, $f24, $f24
	mul.d	$f0, $f24, $f14
	
sinDone:
	#desaloco heap
	lw	$ra, 0($sp)
	addi	$sp, $sp, 4
	jr	$ra

#----------------------------------------------------------------------#

power:
	# aloco memória na heap
	addi 	$sp, $sp, -4
	sw 	$ra, 0($sp)
    
	# carrego a base no registrador de retorno
	mov.d 	$f0, $f12
    
	# carrego o result com 1
	li 	$t0, 1
    
	# converto 1 para double
	mtc1 	$t0, $f2
	cvt.d.w $f2, $f2
    
	loop:
	# verifico se o exponente é igual a 1
	beq	$a1, 1, powerDone
        
	# multiplico o resultado pela base
	mul.d 	$f0, $f0, $f12
        
	# decremento expoente
	addi 	$a1, $a1, -1
        
	# chamo o loop de novo
	j loop
    
powerDone:
	# desaloco heap
	lw 	$ra, 0($sp)
	addi 	$sp, $sp, 4
    
	# retorna para o chamador
	jr 	$ra
	
#----------------------------------------------------------------------#
	
factorial:
	# aloco memória na heap
	addi	$sp, $sp, -8
	sw	$ra, 0($sp)
	sw	$s0, 4($sp)
	
	# verifico se já chegou no fim do fatorial
	li	$v0, 1
	beq	$a0, 0, factorialDone
	
	# adiciono o valor já calculado, decremento o valor e chamo o procedimento novamente
	move	$s0, $a0
	addi	$a0, $a0, -1
	jal	factorial
	
	# cálculo fatorial
	mul	$v0, $s0, $v0
	
factorialDone:
	# desaloco memória na heap
	lw	$ra, 0($sp)
	lw	$s0, 4($sp)
	addi	$sp, $sp, 8
	jr	$ra