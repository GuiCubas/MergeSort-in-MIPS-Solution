        .text

main:
        lui $a0, 0x0100 

        addi $t0, $zero, 5
        sw $t0, 0($a0)
        addi $t0, $zero, 3
        sw $t0, 4($a0)
        addi $t0, $zero, 9
        sw $t0, 8($a0)
        addi $t0, $zero, 7
        sw $t0, 12($a0)
        addi $t0, $zero, 1
        sw $t0, 16($a0)
        addi $t0, $zero, 6
        sw $t0, 20($a0)
        addi $t0, $zero, 4
        sw $t0, 24($a0)
        addi $t0, $zero, 2
        sw $t0, 28($a0)
        addi $t0, $zero, 8
        sw $t0, 32($a0)
        addi $t0, $zero, 0
        sw $t0, 36($a0)

        addi $a1, $zero, 0
        addi $a2, $zero, 9
        jal mergeSort
        add  $at, $zero, $zero

        addi $v0, $zero, 10
        syscall

mergeSort:
        addi $sp, $sp, -24
        sw $fp, 20($sp)
        addi $fp, $sp, 20

        sw $ra, -4($fp)
        sw $a0, -8($fp)
        sw $a1, -12($fp)
        sw $a2, -16($fp)
        sw $s0, -20($fp)

        slt $t0, $a1, $a2
        beq $t0, $zero, fim
        add  $at, $zero, $zero

        add $t0, $a1, $a2
        srl $s0, $t0, 1

        move $a2, $s0
        jal mergeSort
        add  $at, $zero, $zero

        lw $a0, -8($fp)
        lw $a2, -16($fp)
        addi $a1, $s0, 1        
        jal mergeSort
        add  $at, $zero, $zero

        lw $a0, -8($fp)
        lw $a1, -12($fp)
        move $a2, $s0
        lw $a3, -16($fp)
        jal merge
        add  $at, $zero, $zero

fim:
        lw $ra, -4($fp)
        lw $a0, -8($fp)
        lw $a1, -12($fp)
        lw $a2, -16($fp)
        lw $s0, -20($fp)
        lw $fp, 0($fp)
        addi $sp, $sp, 24
        jr $ra
        add  $at, $zero, $zero

merge:
        addi $t0, $a2, 1

for_j:
        slt $t1, $a3, $t0
        bne $t1, $zero, mFim
        add  $at, $zero, $zero
        move $t1, $t0

while:
        slt $t2, $a1, $t1
        beq $t2, $zero, next
        add  $at, $zero, $zero

        sll $t3, $t1, 2
        add $t3, $a0, $t3
        lw $t4, 0($t3)
        lw $t5, -4($t3)

        slt $t6, $t4, $t5
        beq $t6, $zero, next
        add  $at, $zero, $zero
        sw $t5, 0($t3)
        sw $t4, -4($t3)
        
        addi $t1, $t1, -1
        j while
        add  $at, $zero, $zero
next:
        addi $t0, $t0, 1
        j for_j
        add  $at, $zero, $zero

mFim:
        jr $ra
        add  $at, $zero, $zero
