.text
	li	$v0, 5
	syscall
	move	$t1, $v0
	
	li	$t0, 0
	beq	$t0, $t1, Zero
	
	li	$t0, 1
	beq	$t0, $t1, One
	
	li	$t0, 2
	beq	$t0, $t1, Two
	
	li	$t0, 3
	beq	$t0, $t1, Three
	
	li	$t0, 4
	beq	$t0, $t1, Four
	
	li	$t0, 5
	beq	$t0, $t1, Five
	
	li	$t0, 6
	beq	$t0, $t1, Six
	
	li	$t0, 7
	beq	$t0, $t1, Seven
	
	li	$t0, 8
	beq	$t0, $t1, Eight
	
	li	$t0, 9
	beq	$t0, $t1, Nine
	
	Zero:
	li	$t0, 63
	sb	$t0, 0xFFFF0010
	
	One:
	li	$t0, 6
	sb	$t0, 0xFFFF0010
	
	Two:
	li	$t0, 91
	sb	$t0, 0xFFFF0010
	
	Three:
	li	$t0, 79
	sb	$t0, 0xFFFF0010

	Four:
	li	$t0, 102
	sb	$t0, 0xFFFF0010

	Five:
	li	$t0, 109
	sb	$t0, 0xFFFF0010
	
	Six:
	li	$t0, 125
	sb	$t0, 0xFFFF0010
	
	Seven:
	li	$t0, 7
	sb	$t0, 0xFFFF0010
	
	Eight:
	li	$t0, 127
	sb	$t0, 0xFFFF0010
	
	Nine:
	li	$t0, 111
	sb	$t0, 0xFFFF0010
	
	A:
	li	$t0, 119
	sb	$t0, 0xFFFF0010
	
	B:
	li	$t0, 127
	sb	$t0, 0xFFFF0010
	
	C:
	li	$t0, 57
	sb	$t0, 0xFFFF0010
	
	D:
	li	$t0, 63
	sb	$t0, 0xFFFF0010
	
	E:
	li	$t0, 121
	sb	$t0, 0xFFFF0010
	
	F:
	li	$t0, 113
	sb	$t0, 0xFFFF0010