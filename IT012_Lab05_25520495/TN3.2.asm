# Ma nguon 5 -- bao cao ca nam (du lieu va main)
.data
reading: .word 950, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"
.text
.globl main
main:
  li   $s0, 111         # hai gia tri dung de kiem tra
  li   $s2, 222
  la   $a0, reading
  li   $a1, 12
  jal  year_report
  add  $t0, $v0, $zero  # tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# Ma nguon 6 -- cac thu tuc (dat sau Ma nguon 5)
# year_report: $a0 = dia chi reading, $a1 = so thang
#   in tung thang, tra ve $v0 = tong dien nang
year_report:
    addi $sp, $sp, -20

    sw $s3, 0($sp)
    sw $s1, 4($sp)
    sw $s2, 8($sp)
    sw $s0, 12($sp)
    sw $ra, 16($sp)

    add $s0, $a0, $zero    # base reading
    add $s1, $a1, $zero    # n = 12
    li  $s2, 0             # i = 0
    li  $s3, 0             # tong = 0
Loop:
    beq $s2, $s1, Done

    sll $t0, $s2, 2
    add $t0, $s0, $t0

    lw $a0, 0($t0)
    lw $a1, 4($t0)
    jal usage

    add $t1, $v0, $zero    # dien nang
    add $s3, $s3, $t1      # tong += dien nang

    add $a0, $t1, $zero
    jal tier
    add $t2, $v0, $zero    # bac

    addi $a0, $s2, 1       # thang
    add  $a1, $t1, $zero   # dien nang
    add  $a2, $t2, $zero   # bac
    jal print_line

    addi $s2, $s2, 1
    j Loop
Done:
    add $v0, $s3, $zero

    lw $s3, 0($sp)
    lw $s1, 4($sp)
    lw $s2, 8($sp)
    lw $s0, 12($sp)
    lw $ra, 16($sp)

    addi $sp, $sp, 20
  jr   $ra
usage:
  sub  $v0, $a1, $a0
  jr   $ra
tier:
    slti $t0, $a0, 101
    bne  $t0, $zero, bac1

    slti $t0, $a0, 151
    bne  $t0, $zero, bac2

    slti $t0, $a0, 201
    bne  $t0, $zero, bac3

    li   $v0, 4
    jr   $ra

bac1:
    li   $v0, 1
    jr   $ra

bac2:
    li   $v0, 2
    jr   $ra

bac3:
    li   $v0, 3

  jr   $ra
# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  li   $v0, 1
  add  $a0, $a2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  jr   $ra
