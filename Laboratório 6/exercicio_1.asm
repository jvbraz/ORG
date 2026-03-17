.data

tamanho_dos_arrays: .asciiz "tamanho dos arrays: "
valores_a: .asciiz "informe os valores que irão compor o array A(observação: digite apenas um valor em ponto flutuante por linha): "
valores_b: .asciiz "informe os valores que irão compor o array B(observação: digite apenas um valor em ponto flutuante por linha):  "
media_A: .asciiz "Media de A: "  
media_B: .asciiz "Media de B: "
quebra_de_linha: .asciiz "\n"

.text
    li $v0, 4           # comando para imprimir texto no console
    la $a0, tamanho_dos_arrays  # texto a ser imprimido no console
    syscall             # chamada de sistema

    li $v0, 5           # comando para leitura de inteiro do teclado
    syscall             # chamada de sistema
    move $t0, $v0       # registrador temporário $t0 recebe o valor lido do teclado que é o tamanho dos arrays
    
    mul $t1, $t0, 4     # registrador temporario $t1 = multiplicacao do tamanho em palavras pelo tamanho de uma palavra (4 bytes) para obter o tamanho total em bytes
    li $v0, 9           # comando para alocação de memória
    move $a0, $t1       # registrador de argumento $a0 recebe o tamanho total que está em $t1
    syscall             # chamada de sistema
    move $s0, $v0       # movendo o endereço base do vetor A no registrador salvo $s0

    li $v0, 9           # comando para alocação de memória
    move $a0, $t1       # assim como na linha 21, aqui o registrador argumento $a0 recebe o tamanho total
    syscall             # chamada de sistema
    move $s1, $v0       # movendo o endereço base do vetor B no registrador salvo $s1

    li $v0, 4           # comando para imprimir texto no console
    la $a0, valores_a   # mensagem que pede para usuario digitar valores que irao fazer parte de A
    syscall             # chamada de sistema

    move $t2, $s0       # aqui registrador temporário $t2 está recebendo o endereço atual de A
    move $t4, $t0       # movendo o valor de N que ta no regstrador temporário $t0 para o registrador temporário $t4

ler_elementos_A:
    beqz $t0, imprimir_ler_elementos_B   # caso N seja igual a zero, executar a label ler_elementos_B
    li $v0, 6           # comando para ler ponto flutuante do array A
    syscall             # chamada de sistema
    s.s $f0, 0($t2)     # armazenar o valor lido no endereço atual de A
    addi $t2, $t2, 4    # avançar para o próximo elemento de A
    sub $t0, $t0, 1     # decrementar o contador N
    j ler_elementos_A  # executar a label ler_elementos_a para poder ler o prximo valor poonto flutuante

imprimir_ler_elementos_B:
    li $v0, 4           # comando para mostrar texto no console
    la $a0, valores_b
    syscall             # chamada de sistema 

    move $t0, $t4       # restauraando o valor de N
    move $t2, $s1       # registrador temporário $t2 recebe o endereço atual de B

read_B_loop:
    beqz $t0, inicia_soma_A  # caso N seja igual a zero, executar a label ler_el
    li $v0, 6           # comando para ler número em ponto flutuante
    syscall             # chamada de sistema
    s.s $f0, 0($t2)     # armazenando o valor lido no endereço atual de B
    addi $t2, $t2, 4    # avançando para o seguinte elemento de B
    sub $t0, $t0, 1     # decrementar o contador N em 1
    j read_B_loop       # ler proximo elemento de B

inicia_soma_A:
    move $t0, $t4       # restaurarando o valor de N
    move $t2, $s0       # registrador temporário $t2 contem endereço atual de A
    li $t3, 0     
    li $t7, 0
    mtc1 $t7, $f2       # inicializ/ando soma dos elementos A em 0.0
    cvt.s.w $f2, $f2   # convertendo inteiro para ponto flutuante

sum_A_loop:
    beq $t3, $t4, calc_media_A   # se o contador for igual a N, calcular a média de B
    l.s $f4, 0($t2)     # carregar o elemento atual de A em $f4
    add.s $f2, $f2, $f4    # adicionar o elemento atual ao total
    addi $t2, $t2, 4    # avançar para o próximo elemento de A
    addi $t3, $t3, 1    # incrementando o contador em 1
    j sum_A_loop        # saltar de volta para somar o próximo elemento de A

calc_media_A:
    mtc1 $t4, $f8       # carregando N em $f8 (N em ponto flutuante)
    cvt.s.w $f8, $f8   # cnvertendo inteiro para ponto flutuante
    div.s $f6, $f2, $f8     # calculando a média de A
    li $v0, 4           # comando para imprimir texto no console
    la $a0, media_A
    syscall             # chamada de sistema

    li $v0, 2           # comando para imprimir ponto flutuante
    mov.s $f12, $f6     # caregando o valor da média de A no registrador flutante $f12
    syscall             # chamada de sistema

    li $v0, 4           # comando para imprimir texto no console
    la $a0, quebra_de_linha
    syscall             # chamada de sistema

    move $t0, $t4       # restaurano o valor de N
    move $t2, $s1       # $t2 = endereço atual de B
    li $t3, 0   
    li $t7, 0
    mtc1 $t7, $f2       # $f2 = 0.0 (somatório dos elementos de B inicializado em 0)
    cvt.s.w $f2, $f2   # convertenodo o inteiro para ponto flutuante

sum_B_loop:
    beq $t3, $t4, calc_media_B  #contador == N? -> print_media_B
    l.s $f4, 0($t2)     # carregando o elemento atual de B em $f4
    add.s $f2, $f2, $f4    # adicionar o elemento atual a soma total do array
    addi $t2, $t2, 4    # ir para o próximo elemento de B
    addi $t3, $t3, 1    # incrementar o contador em 1
    j sum_B_loop        # somar o proximo elemento do vetor B

calc_media_B:
    mtc1 $t4, $f8       # carregando N no registrador flutuante $f8
    cvt.s.w $f8, $f8   # aqui estou convertendo inteiro para ponto flutuante
    div.s $f6, $f2, $f8     # aqui esta sendo calculado a media de B
    li $v0, 4           # comando para imprimir texto no console
    la $a0, media_B
    syscall             # chamada de sistema

    li $v0, 2           # comando para impressão de número em ponto flutuante
    mov.s $f12, $f6     # carregando o valor da média de B no registrador flutuante $f12
    
    syscall             # chamada de sistema

    li $v0, 10          # 10 = sair do programa
    syscall             # chamada de sistema
