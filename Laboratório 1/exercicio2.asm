.data
	#declaração das variaveis utilizadas no programa
	A: .word 0
	B: .word 0
	C: .word 0
	D: .word 15
	E: .word 5
	
.text
	#utilizo os registradores como ponteiros para as variaveis
	la	$s0, A
	la	$s1, B
	la	$s2, C
	la	$s3, D
	la	$s4, E
	
	#recebo o valor da variavel B através do console
	li	$v0, 5
	syscall
	move	$t1, $v0	#variavel B
	sw	$v0, 0($s1)	#armazenamento na memoria de dados
	
	#carrego os valores em variaveis temporarias para utilizar nas operacoes
	lw	$t3, 0($s3)	#variavel D
	lw	$t4, 0($s4)	#variavel E
	
	#somo o valor de B com 35 e coloco no registrador $t0
	addi	$t0, $t1, 35	#a = b + 35
	#armazeno o valor da soma na memoria
	sw	$t0, 0($s0)	#variavel A
	
	#subtraio a variavel D com o valor da operacao anterior, equivalente a variavel A
	sub	$t5, $t3, $t0	#$t5 = d - a
	#somo o valor da operacao anterior com a variavel E, e coloco no registrador $t2
	add	$t2, $t5, $t4	#c = $t5 + e
	#armazeno o valor da variavel C na memoria
	sw	$t2, 0($s2)
	
	#armazeno o valor da variavel C no registrador $a0, para colocar no console
	move	$a0, $t2
	
	#apresento o valor final no console
 	li	$v0, 1
	addi	$a0, $a0, 0
	syscall
