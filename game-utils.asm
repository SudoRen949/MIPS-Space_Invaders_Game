
# ----------------------------------------------------------

.macro ClearScreen ( %color )

	li $t0, 0x10008000
	li $t1, 4096 # 63 + 64 * 63 ( y + WIDTH * x )
	li $t2, %color
	
	ClearLoop:
	
		sw $t2, 0($t0)
		
		addi $t0, $t0, 4
		subi $t1, $t1, 1
		
		bgtz $t1, ClearLoop

.end_macro

.macro DrawPixel ( %x, %y, %color )

	blt %x, 0, DontDraw
	blt %y, 0, DontDraw
	bgt %x, 63, DontDraw
	bgt %y, 63, DontDraw

	li $t0, 0x10008000
	li $t2, 64		# WIDTH
	mul $t1, %y, $t2	# pixel = y * WIDTH
	add $t1, $t1, %x	# pixel = y * WIDTH + x
	sll $t1, $t1, 2		# pixel << 2 ( pixel / 4 )
	add $t0, $t0, $t1	# add pixel info to framebuffer
	sw %color, 0($t0)
	
	DontDraw:
	
.end_macro

.macro DrawRectangle ( %x, %y, %w, %h, %color )

	la $s0, (%x)
	la $s1, (%y)
	li $s2, %w
	li $s3, %h
	la $s5, (%color)
	
	move $s6, $s0
	
	LoopHeight:
	
		LoopWidth:
		
			DrawPixel ($s0, $s1, $s5)
			
			addi $s0, $s0, 1
			
			blt $s0, $s2, LoopWidth
		
		la $s0, ($s6)
		
		addi $s1, $s1, 1
		
		blt $s1, $s3, LoopHeight

.end_macro

.macro Delay ( %delay )

	li $a0, %delay
	li $v0, 32
	syscall
	
.end_macro

.macro wDelay ( %delay )

	lw $a0, %delay
	li $v0, 32
	syscall
	
.end_macro

.macro Exit ()

	li $v0, 10
	syscall

.end_macro

.macro Increment ( %target, %step )

	lw $a0, %target
	
	addi $a0, $a0, %step
	
	sw $a0, %target

.end_macro

.macro Decrement ( %target, %step )

	lw $a0, %target
	
	subi $a0, $a0, %step
	
	sw $a0, %target

.end_macro

.macro InitKeyPress ( %jumpLabel )

	li $t0, 0xffff0000
	lw $t1, 0($t0)
	andi $t1, $t1, 1
	
	beq $t1, $zero, %jumpLabel
	
	lw $t2, 4($t0)

.end_macro

.macro CheckKeyPress ( %key, %jumpLabel )

	li $t3, %key
	beq $t2, $t3, %jumpLabel

.end_macro

.macro NoKeyPress ( %jumpLabel )

	bne $t2, $t3 %jumpLabel

.end_macro

.macro GotoIfGreaterThan ( %target, %value, %jumpLabel )

	lw $a0, %target
	
	bgt $a0, %value, %jumpLabel
	
.end_macro

.macro wGotoIfGreaterThan ( %target, %value, %jumpLabel )

	lw $a0, %target
	lw $a1, %value
	
	bgt $a0, $a1, %jumpLabel

.end_macro

.macro GotoIfLessThan ( %target, %value, %jumpLabel )

	lw $a0, %target
	
	blt $a0, %value, %jumpLabel

.end_macro

.macro GotoIfLessThanOrEqual ( %target, %value, %jumpLabel )

	lw $a0, %target
	
	ble $a0, %value, %jumpLabel

.end_macro

.macro GotoIfEqual ( %target, %value, %jumpLabel )

	lw $a0, %target
	
	beq $a0, %value, %jumpLabel

.end_macro

.macro wGotoIfEqual ( %target, %value, %jumpLabel )

	lw $a0, %target
	lw $a1, %value
	
	beq $a0, $a1, %jumpLabel

.end_macro

.macro GotoIfNotEqual ( %target, %value, %jumpLabel )

	lw $a0, %target
	
	bne $a0, %value, %jumpLabel

.end_macro

.macro SetValue ( %target, %value )

	lw $a0, %target
	li $a1, %value
	sw $a1, %target

.end_macro

.macro wSetValue ( %target, %value )

	lw $a0, %target
	lw $a1, %value
	sw $a1, %target

.end_macro

.macro JumpTo ( %target )
	
	j %target
	
.end_macro

.macro SetToRandomRange ( %target, %from, %to )

	li $v0, 42
	li $a0, %from
	li $a1, %to
	syscall
	
	sw $a0, %target

.end_macro

.macro wIntToStr ( %value, %strBuffer )

	lw $a0, %value
	la $a1, %strBuffer
	
	addiu $t0, $a0, '0'
	
	sb $t0, 0($a1)
	sb $zero, 1($a1)

.end_macro

.macro wDisplayMessageWithInt ( %messageStr, %value )

	la $a0, %messageStr
	lw $a1, %value
	li $v0, 56
	syscall

.end_macro

# ----------------------------------------------------------
# ------------------ GAME HELPERS --------------------------
# ----------------------------------------------------------

.macro DrawPlayer ( %x, %y, %color )
	
	lw $a0, %x
	lw $a1, %y
	li $a2, %color
	DrawPixel ($a0, $a1, $a2)
	
	subi $a0, $a0, 1
	addi $a1, $a1, 1
	DrawPixel ($a0, $a1, $a2)
	
	li $t9, 2
	
	Loop00:
		
		addi $a0, $a0, 1
		DrawPixel ($a0, $a1, $a2)
		
		subi $t9, $t9, 1
		
		bgtz $t9, Loop00
		
	subi $a0, $a0, 4
	addi $a1, $a1, 1
	
	li $t9, 5
	
	Loop01:
	
		addi $a0, $a0, 1
		DrawPixel ($a0, $a1, $a2)
		
		subi $t9, $t9, 1
		
		bgtz $t9, Loop01
		
	addi $a1, $a1, 1
	
	subi $a0, $a0, 4
	DrawPixel ($a0, $a1, $a2)
	
	addi $a0, $a0, 4
	DrawPixel ($a0, $a1, $a2)
		
.end_macro

.macro DrawEnemy ( %x, %y, %color )

	lw $a0, %x
	lw $a1, %y
	li $a2, %color
	DrawPixel ($a0, $a1, $a2)
	
	subi $a0, $a0, 1
	subi $a1, $a1, 1
	DrawPixel ($a0, $a1, $a2)
	
	la $t9, 2
	
	Loop10:
	
		addi $a0, $a0, 1
		DrawPixel ($a0, $a1, $a2)
		
		subi $t9, $t9, 1
		
		bgtz $t9, Loop10
		
	subi $a0, $a0, 4
	subi $a1, $a1, 1
	
	li $t9, 5
	
	Loop11:
	
		addi $a0, $a0, 1
		DrawPixel ($a0, $a1, $a2)
		
		subi $t9, $t9, 1
		
		bgtz $t9, Loop11
		
	subi $a1, $a1, 1
	DrawPixel ($a0, $a1, $a2)
	
	subi $a0, $a0, 4
	DrawPixel ($a0, $a1, $a2)

.end_macro

.macro DrawBullet ( %x, %y, %color )

	lw $a0, %x
	lw $a1, %y
	li $a2, %color
	DrawPixel ($a0, $a1, $a2)

.end_macro

.macro CheckCollision ( %x0, %y0, %x1, %y1, %w, %h, %jumpIfCollided, %jumpIfNotCollided )
	
	lw $a0, %x0
	lw $a1, %y0
	lw $a2, %x1
	lw $a3, %y1
	lw $s0, %w
	lw $s1, %h
	
	addi $a0, $a0, 2
	
	bge $a0, $a2, check1
	
	j return
	
	check1:
		
		add $t0, $s0, $a2
		blt $a0, $t0, check2
		
		j return
		
	check2:
	
		bge $a1, $a3, check3
		
		j return
		
	check3:
	
		add $t1, $s1, $a3
		blt $a1, $t1, %jumpIfCollided
		
		j return
	
	return:
	
		j %jumpIfNotCollided
	
.end_macro

.macro DrawString ( %string, %x, %y, %color )

	la $a0, %string
	li $a1, %x
	li $a2, %y
	li $a3, %color
	
	move $s0, $a1
	
	ReadCharacter:
	
		lb $t1, 0($a0)
		
		beq $t1, $zero, ReadCharacterDone
		
		beq $t1, 'A', DrawLetterA
		beq $t1, 'B', DrawLetterB
		beq $t1, 'C', DrawLetterC
		beq $t1, 'D', DrawLetterD
		beq $t1, 'E', DrawLetterE
		beq $t1, 'F', DrawLetterF
		beq $t1, 'G', DrawLetterG
		beq $t1, 'H', DrawLetterH
		beq $t1, 'I', DrawLetterI
		beq $t1, 'J', DrawLetterJ
		beq $t1, 'K', DrawLetterK
		beq $t1, 'L', DrawLetterL
		beq $t1, 'M', DrawLetterM
		beq $t1, 'N', DrawLetterN
		beq $t1, 'O', DrawLetterO
		beq $t1, 'P', DrawLetterP
		beq $t1, 'Q', DrawLetterQ
		beq $t1, 'R', DrawLetterR
		beq $t1, 'S', DrawLetterS
		beq $t1, 'T', DrawLetterT
		beq $t1, 'U', DrawLetterU
		beq $t1, 'V', DrawLetterV
		beq $t1, 'W', DrawLetterW
		beq $t1, 'X', DrawLetterX
		beq $t1, 'Y', DrawLetterY
		beq $t1, 'Z', DrawLetterZ
		
		beq $t1, '\n', NewLine
		
		beq $t1, '1', DrawNum1
		beq $t1, '2', DrawNum2
		beq $t1, '3', DrawNum3
		beq $t1, '4', DrawNum4
		beq $t1, '5', DrawNum5
		beq $t1, '6', DrawNum6
		beq $t1, '7', DrawNum7
		beq $t1, '8', DrawNum8
		beq $t1, '9', DrawNum9
		beq $t1, '0', DrawNum0
		
		j ContinueReading
		
		NewLine:
		
			addi $a2, $a2, 6
			
			move $a1, $s0
			
			subi $a1, $a1, 6
			
			j ContinueReading
		
		DrawLetterA:
		
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
			
			j ContinueReading
		
		DrawLetterB:
		
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 2
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 1
			
			j ContinueReading
		
		DrawLetterC:
			
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 4
			
			j ContinueReading
			
		DrawLetterD:
		
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 3
			
			j ContinueReading
			
		DrawLetterE:
		
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1 #
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1 #
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1 #
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
			
		DrawLetterF:
		
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1 #
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1 #
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1 #
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 1
			subi $a2, $a2, 4
			
			j ContinueReading
			
		DrawLetterG:
		
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 2
			subi $a1, $a1, 3
			
			j ContinueReading
			
		DrawLetterH:
		
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
			
		DrawLetterI:
		
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 2
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			subi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
			
		DrawLetterJ:
		
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 1
			subi $a2, $a2, 3
			
			j ContinueReading

		DrawLetterK:
		
			# Row 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Row 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 2
			addi $a2, $a2, 1

			# Row 3
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			addi $a2, $a2, 1

			# Row 4
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 2
			addi $a2, $a2, 1

			# Row 5
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
			
			j ContinueReading
			
		DrawLetterL:
		
			# Vertical stroke
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)

			# Bottom bar
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading

		DrawLetterM:
		
			# Row 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 3
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 5
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
		
		DrawLetterN:
		
			# Row 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 3
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 5
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
		
		DrawLetterO:
		
			# Top row
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Upper sides
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Middle sides
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Lower sides
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Bottom row
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 3
			subi $a2, $a2, 4
			
			j ContinueReading
		
		DrawLetterP:
		
			# Row 1: top of the bowl
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Row 2: left and right sides
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 3: middle bar of the bowl
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Rows 4 and 5: left stem
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
		
			j ContinueReading
		
		DrawLetterQ:
		
			# Row 1: top of the loop
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Rows 2 and 3: sides of the loop
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Row 4: bottom of loop and start of tail
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1

			# Row 5: tail
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 4
		
			j ContinueReading
		
		DrawLetterR:
		
			# Row 1: top bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Row 2: left stem and upper-right side
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 3: middle bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4: left stem and diagonal
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Row 5: left stem and lower diagonal
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
			
			j ContinueReading

		DrawLetterS:
		
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1 #
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1 #
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			addi $a2, $a2, 1 #
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1 #
			subi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
			
			j ContinueReading
		
		DrawLetterT:
		
			# Top bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)

			# Move to the center column
			subi $a1, $a1, 2
			addi $a2, $a2, 1

			# Vertical stem
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 2
		
			j ContinueReading
			
		DrawLetterU:
		
			# Rows 1–4: vertical sides
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Bottom row
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 3
		
			j ContinueReading
		
		DrawLetterV:
		
			# Row 1: outer points
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2
			# addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			addi $a2, $a2, 1

			# Row 3
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4: bottom point
			addi $a1, $a1, 3
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 2
		
			j ContinueReading
		
		DrawLetterW:
		
			# Row 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			# DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			# DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 3
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 5
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 3
		
			j ContinueReading
		
		DrawLetterX:
		
			# Row 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Row 3
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 2
			addi $a2, $a2, 1

			# Row 4
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Row 5
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 4
		
			j ContinueReading
		
		DrawLetterY:
		
			# Row 1: upper branches
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2: branches meet at the center
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 2
			addi $a2, $a2, 1

			# Rows 3–5: vertical stem
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 2
			
			j ContinueReading
		
		DrawLetterZ:
		
			# Top row
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Diagonal
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			#addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 1
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)

			# Bottom row
			subi $a1, $a1, 1
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a2, $a2, 4
			subi $a1, $a1, 4
		
			j ContinueReading
			
		DrawNum1:
		
			# Row 1: top
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 2
			addi $a2, $a2, 1

			# Row 2: slanted top and stem
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 2
			addi $a2, $a2, 1

			# Rows 3 and 4: stem
			addi $a1, $a1, 2
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1

			# Row 5: base
			subi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 3
			subi $a2, $a2, 4
		
			j ContinueReading
		
		DrawNum2:
		
			# Row 1: full top bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2: upper-right side
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 3: middle bar
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4: lower-left side
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1

			# Row 5: full bottom bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
		
		DrawNum3:
		
			# Row 1: full top bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2: upper-right side
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 3: middle bar
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4: lower-right side
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 5: full bottom bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
			
			j ContinueReading
		
		DrawNum4:
		
			# Rows 1–2: outer vertical strokes
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 3: crossbar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Rows 4–5: right vertical stroke
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
			
			j ContinueReading
		
		DrawNum5:
		
			# Row 1: top bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2: upper-left side
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1

			# Row 3: middle bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4: lower-right side
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 5: bottom bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
		
		DrawNum6:
		
			# Row 1: top bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2: upper-left side
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1

			# Row 3: middle bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4: lower-left and lower-right sides
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 5: bottom bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
		
		DrawNum7:
		
			# Row 1: top bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Rows 2–5: right stem
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
		
		DrawNum8:
		
			# Row 1: top bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2: sides
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 3: middle bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4: sides
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 5: bottom bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
		
		DrawNum9:
		
			# Row 1: top bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 2: sides
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 3: middle bar
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			# Row 4: right side
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			addi $a2, $a2, 1

			# Row 5: lower-right portion
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 4
			subi $a2, $a2, 4
		
			j ContinueReading
		
		DrawNum0:
		
			# Row 1: top bar, columns 1–3
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Rows 2–4: side strokes
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 4
			addi $a2, $a2, 1

			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 4
			DrawPixel ($a1, $a2, $a3)
			subi $a1, $a1, 3
			addi $a2, $a2, 1

			# Row 5: bottom bar, columns 1–3
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			addi $a1, $a1, 1
			DrawPixel ($a1, $a2, $a3)
			
			subi $a1, $a1, 2
			subi $a2, $a2, 4
		
			j ContinueReading
		
		ContinueReading:

			addi $a0, $a0, 1
			
			addi $a1, $a1, 6
			
			j ReadCharacter
		
	ReadCharacterDone:

.end_macro















