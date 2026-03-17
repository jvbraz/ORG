.data
	tamanho_dos_arrays: .asciiz "tamanho dos arrays: "
	valores_a: .asciiz "informe os valores que irão compor o array A(observação: digite apenas um valor em ponto flutuante por linha): "
	valores_b: .asciiz "informe os valores que irão compor o array B(observação: digite apenas um valor em ponto flutuante por linha):  "
	media_A: .asciiz "Media de A: "  
	media_B: .asciiz "Media de B: "
	quebra_de_linha: .asciiz "\n"

.text
	li 	$v0, 4		# comando para imprimir texto no console
	la 	$a0, tamanho_dos_arrays  # texto a ser imprimido no console
	syscall             	# chamada de sistema

	li 	$v0, 5		# comando para leitura de inteiro do teclado
	syscall             	# chamada de sistema
	move 	$t0, $v0       	# registrador temporário $t0 recebe o valor lido do teclado que é o tamanho dos arrays
	
	# determinação do tamanho das arrays (em bytes)
	mul 	$t1, $t0, 4     # registrador temporario $t1 = multiplicacao do tamanho em palavras pelo tamanho de uma palavra (4 bytes) para obter o tamanho total em bytes
	
	# alocação da memória de array A
	li 	$v0, 9		# comando para alocação de memória
	move 	$a0, $t1       	# registrador de argumento $a0 recebe o tamanho total que está em $t1
	syscall             	# chamada de sistema
	move 	$s0, $v0       	# movendo o endereço base do vetor A no registrador salvo $s0
	
	# alocação da memória de array B
	li 	$v0, 9 		# comando para alocação de memória
	move 	$a0, $t1     	# assim como na linha 23, aqui o registrador argumento $a0 recebe o tamanho total
	syscall             	# chamada de sistema
	move 	$s1, $v0       	# movendo o endereço base do vetor B no registrador salvo $s1
	
	addi 	$t4, $t0, 0	# movendo o valor de N que ta no regstrador temporário $t0 para o registrador temporário $t4
	move 	$t2, $s0       	# aqui registrador temporário $t2 está recebendo o endereço atual de A
	
	li 	$v0, 4		# comando para imprimir texto no console
	la 	$a0, valores_a	# mensagem que pede para usuario digitar valores que irao fazer parte de A
	syscall             	# chamada de sistema
	
	ler_elementos_A:
		li 	$v0, 6		# comando para ler ponto flutuante do array A
		syscall             	# chamada de sistema
		s.s 	$f0, 0($t2)	# armazenar o valor lido no endereço atual de A
		addi 	$t2, $t2, 4    	# avançar para o próximo elemento de A
		sub 	$t0, $t0, 1	# decrementar o contador N
		bnez	$t0, ler_elementos_A	# verifico se o contador se iguala a 0, caso não, volto para o início do loop
		
	addi 	$t0, $t4, 0	# restauraando o valor de N
	move 	$t3, $s1       	# registrador temporário $t2 recebe o endereço atual de B
	
	li 	$v0, 4		# comando para imprimir texto no console
	la 	$a0, valores_b	# mensagem que pede para usuario digitar valores que irao fazer parte de B
	syscall             	# chamada de sistema
	
	ler_elementos_B:
    		li 	$v0, 6		# comando para ler número em ponto flutuante
    		syscall			# chamada de sistema
    		s.s 	$f0, 0($t3)	# armazenando o valor lido no endereço atual de B
    		addi 	$t3, $t3, 4    	# avançando para o seguinte elemento de B
    		sub 	$t0, $t0, 1	# decrementar o contador N em 1
    		bnez	$t0, ler_elementos_B	# verifico se o contador se iguala a 0, caso não, volto para o início do loop
    	
    			
    	addi	$a1, $t4, 0	# carrego o valor de N no registrador de argumento
    	addi	$a2, $s0, 0	# carrego o endereço de início da array A no registrador de argumento
    	jal	average		# chamo o procedimento
    
    	mov.s	$f12, $f0	# caregando o valor da média de A retornada pelo procedimento no registrador flutante $f12
    	
    	li 	$v0, 4		# comando para imprimir texto no console
    	la 	$a0, media_A
    	syscall             	# chamada de sistema
    	
    	li 	$v0, 2		# comando para imprimir ponto flutuante
    	syscall			# chamada de sistema

    	li 	$v0, 4		# comando para imprimir texto no console
    	la 	$a0, quebra_de_linha
    	syscall			# chamada de sistema
    	
    	
    	addi	$a1, $t4, 0	# carrego o valor de N no registrador de argumento
    	addi	$a2, $s1, 0	# carrego o endereço de início da array A no registrador de argumento
    	jal	average		# chamo o procedimento
    
    	mov.s	$f12, $f0	# caregando o valor da média de A no registrador flutante $f12
    	
    	li 	$v0, 4		# comando para imprimir texto no console
    	la 	$a0, media_B
    	syscall             	# chamada de sistema
    	
    	li 	$v0, 2		# comando para imprimir ponto flutuante
    	syscall			# chamada de sistema

    	li 	$v0, 4		# comando para imprimir texto no console
    	la 	$a0, quebra_de_linha
    	syscall			# chamada de sistema
    	
    	li	$v0, 10		# comando para encerramento do programa
    	syscall    		# chamada de sistema
    	
average:	
	mtc1 	$a1, $f8       	# carregando N em $f8 (N em ponto flutuante)
	cvt.s.w $f8, $f8   	# cnvertendo inteiro para ponto flutuante
	li	$t5, 0
	mtc1	$t5, $f2
	
	sum:
		l.s 	$f4, 0($a2)	# carregar o elemento atual da array em $f4
    		add.s 	$f2, $f2, $f4	# adicionar o elemento atual ao total
    		addi 	$a2, $a2, 4	# avançar para o próximo elemento de A
    		addi 	$a1, $a1, -1	# incrementando o contador em 1
    		bnez	$a1, sum

	div.s 	$f0, $f2, $f8	# calculando a média de A
	
	jr	$ra		# retorno para o endereço do chamador
	
