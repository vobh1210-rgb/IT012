.data
usage_arr: .word 95, 110, 140, 165, 205, 240
           .word 255, 230, 185, 150, 120, 100

.text
.globl main
main:
    la $a0, usage_arr
    li $a1, 12
    jal sum_rec

    add $a0, $v0, $zero
    li $v0, 1
    syscall

    li $v0, 10
    syscall

sum_rec:
    beq $a1, $zero, Base

    addi $sp, $sp, -8
    sw $ra, 4($sp)
    lw $t0, 0($a0)
    sw $t0, 0($sp)

    addi $a0, $a0, 4
    addi $a1, $a1, -1
    jal sum_rec

    lw $t0, 0($sp)
    add $v0, $v0, $t0

    lw $ra, 4($sp)
    addi $sp, $sp, 8
    jr $ra

Base:
    li $v0, 0
    jr $ra