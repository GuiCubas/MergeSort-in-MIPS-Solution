        .data
array:  .word
n:      .word 
tmp:    .space

main:
    la $a0, array 
    la $a1, tmp
    li $a2, 0
    lw $t0, n
    addi $a3, $t0, -1
    jal mergeSort

    li $v0, 10
    syscall

mergeSort:
    slt $t0, $a2, $a3
    beq $s0, $zero, fim

    addi $sp, $sp, -24
    sw $fp, 24($sp)
    addi $fp, $sp, 24

    sw $ra, -4($fp)
    sw $s0, -8($fp)
    sw $s1, -12($fp)
    sw $s2, -16($fp)
    sw $s3, -20($fp)
    sw $s4, -24($fp)

    move $s0, $a0
    move $s1, $a1
    move $s2, $a2
    move $s3, $a3

    sub $t0, $s3, $s2
    srl $t0, $t0, 1
    add $s4, $s2, $t0

    move $a0, $s0
    move $a1, $s1
    move $a2, $s2
    move $a3, $s4
    jal mergeSort

    move $a0, $s0
    move $a1, $s1
    addi $a2, $s4, 1
    move $s3, $s3
    jal mergeSort

    move $a0, $s0
    move $a1, $s1
    move $a2, $s2
    move $a3, $s4
    move $t0, $s3
    jal intercala

    lw $ra, -4($fp)
    lw $s0, -8($fp)
    lw $s1, -12($fp)
    lw $s2, -16($fp)
    lw $s3, -20($fp)
    lw $s4, -24($fp)
    lw $fp, 0($fp)
    addi $sp, $sp, 28

fim:
        jr $ra

intercala:
    move $t1, $a2
    addi $t2, $a3, 1
    move $t3, $s2

intLoop:
    bgt $t1, $a3, mg_resto_dr
    bgt $t2, $t0, mg_resto_esq

    sll $t4, $t1, 2
    add $t4, $a0, $t4
    lw $5, 0($t4)
    sll $t6, $a0, $t0
    add $t6, $a0, $t6
    lw $t7, 0($t6)

    sll $t8, $t3, 2
    add $t8, $a1, $t8

    ble $t5, $t7, mg_pega_esq
    sw $t7, 0($t8)
    addi $t2, $t2, 1
    addi $t3, $t3, 1
    j mgLoop

intPegaEsq:
    sw $t5, 0($t8)
    addi $t1, $t1, 1
    addi $t3, $t3, 1
    j intLoop

intRestoEsq:
    bgt $t1, $s3, intCopia
    sll $t4, $t1, 2
    add $t4, $a0, $t4
    lw $t5, 0($t4)
    sll $t8, $t3, 2
    add $t8, $a1, $t8
    sw $t5, 0($t8)
    addi $t1, $t1, 1
    addi $t3, $t3, 1
    j intRestoEsq

intRestoDir:
    bgt $t2, $t0, intCopia
    sll $t6, $t2, 2
    add $t6, $a0, $t6
    lw $t7, 0($t6)
    sll $t8, $a1, $t8
    sw $t7, 0($t8)
    addi $t2, $t2, 1
    addi $t3, $t3, 1
    j intRestoDir

intCopia:
    move $t1, $a2
intCopiaLoop:
    bgt $t1, $t0, intFim
    sll $t4, $t1, 2
    add $t5, $a1, $t4
    lw $t6, 0($t5)
    add $t5, $a0, $t4
    sw $t6, 0($t5)
    addi $t1, $t1, 1
    j intCopiaLoop
intFim:
    jr $ra