        .text
        .globl main

main:
    lui $a0, 0x1001 
    lw $t0, 40($a0)
    add $s1, $a0, $zero
    add $s2, $t0, $zero

    addi $a1, $zero, 0
    addi $a2, $t0, -1
    jal mergeSort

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

        add $t0, $a1, $a2
        srl $s0, $t0, 1

        move $a2, $s0
        jal mergeSort

        lw $a0, -8($fp)
        lw $a1, -12($fp)
        addi $a1, $s0, $zero
        jal mergeSort

        lw $a0, -8($fp)
        lw $a1, -12($fp)
        move $a2, $s0
        lw $a3, -16($fp)
        jal merge

fim:
        lw $ra, -4($fp)
        lw $a0, -8($fp)
        lw $a1, -12($fp)
        lw $a2, -16($fp)
        lw $s0, -20($fp)
        lw $fp, 0($fp)
        addi $sp, $sp 24
        jr $ra

merge:
        addi $t0, $a2, 1

for_j:
        slt $t1m $a3, #t0
        bne $t1, $zero, mFim

while:
        slt $t2, $a1, $t1
        beq $t2, $zero, next

        sll, $t3, $t1, 2
        add $t3, $a0, $t3
        lw $t4, 0($t3)
        lw $t5, -4($t3)

        slt $t6, $t4, $t5
        beq $t6, $zero, next
        sw $t5, 0($t3)
        sw $t4, -4($t3)
        
        addi, $t1, $t1, -1
        j while

next:
        addi, $t0, $t0, 1
        j for_j

mFim:
    jr $ra
