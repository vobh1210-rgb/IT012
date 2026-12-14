# Ho ten: Vo Thi Bich Hang
# MSSV: 25520495
# Lab 06 - TN3

# Ma nguon 3 -- bao cao cuoi ngay (du lieu va main)
.data
aqi:    .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
        .word  85,  240,  83,  95, 118, 152, 168, 155, 131, 108,  88,  70
cnt:    .word  0, 0, 0, 0, 0, 0      # so gio cua muc 1..6
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
colon:  .asciiz ": "
hrs:    .asciiz " gio\n"
mbad:   .asciiz "Tu muc Kem tro len: "
m1:     .asciiz "Cao nhat: "
m2:     .asciiz " luc "
        .align 2
names:  .word  n1, n2, n3, n4, n5, n6
.text
.globl main
main:
  li   $s0, 111           # hai gia tri dung de kiem tra
  li   $s1, 222
  la   $a0, aqi
  li   $a1, 24
  la   $a2, cnt
  jal  day_report
  add  $s2, $v0, $zero    # so gio tu muc Kem tro len
  la   $a0, cnt
  jal  print_counts
  li   $v0, 4
  la   $a0, mbad
  syscall
  li   $v0, 1
  add  $a0, $s2, $zero
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  la   $a0, aqi
  li   $a1, 24
  jal  max_hour
  add  $s3, $v0, $zero    # AQI cao nhat
  add  $s4, $v1, $zero    # gio cao nhat
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $s3, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $s4, $zero
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  li   $v0, 10
  syscall

# Ma nguon 4 -- cac thu tuc (dat sau Ma nguon 3)
# day_report: $a0 = dia chi mang aqi, $a1 = so gio,
#   $a2 = dia chi mang cnt; voi moi gio co muc k thi
#   cnt[k-1] tang 1; tra ve $v0 = so gio co muc >= 3
day_report:
  addi $sp, $sp, -24
  
  sw $ra, 20($sp)
  sw $s0, 16($sp)
  sw $s1, 12($sp)
  sw $s2, 8($sp)
  sw $s3, 4($sp)
  sw $s4, 0($sp)
  
  add $s0, $a0, $zero
  add $s1, $a1, $zero
  add $s2, $a2, $zero
  
  li $s3, 0
  li $s4, 0
  
dr_loop:
  beq $s3, $s1, dr_done
  sll $t0, $s3,2
  add $t1, $s0, $t0
  lw $a0, 0($t1)
  jal aqi_level
  addi $t0, $v0, -1
  sll $t0, $t0, 2
  
  add $t1, $s2, $t0
  
  lw $t2, 0($t1)
  addi $t2, $t2, 1
  sw $t2, 0 ($t1)
  
  slti $t3, $v0, 3
  bne $t3, $zero, dr_next
  addi $s4, $s4, 1
  
dr_next:
  addi $s3, $s3, 1
  j dr_loop
  
dr_done:
  add $v0, $s4, $zero
  
  lw $s4, 0($sp)
  lw $s3, 4($sp)
  lw $s2, 8($sp)
  lw $s1, 12($sp)
  lw $s0, 16($sp)
  lw $ra, 20($sp)
  
  addi $sp, $sp, 24
  
  jr   $ra

# >>> chep aqi_level (Buoc 1.1) va max_hour (Buoc 2.2) vao day
# aqi_level: $a0 = chi so AQI (0..500), tra ve $v0 = muc (1..6)
# Thanh ghi su dung: $a0, $v0, $t0

aqi_level:
  li $v0,1
  
  slti $t0, $a0, 51
  bne $t0, $zero, aqi_end
  li $v0, 2
  
  slti $t0, $a0, 101
  bne $t0, $zero, aqi_end 
  li $v0, 3
  
  slti $t0, $a0, 151
  bne $t0, $zero, aqi_end
  li $v0, 4
  
  slti $t0, $a0,201
  bne $t0, $zero, aqi_end
  li $v0, 5
  
  slti $t0, $a0, 301
  bne $t0, $zero, aqi_end
  li $v0, 6 
  
aqi_end:
  jr   $ra

# max_hour: $a0 = dia chi mang, $a1 = so phan tu (>= 1)
#   tra ve $v0 = gia tri lon nhat, $v1 = chi so cua no
#   (neu co nhieu gia tri bang nhau, lay chi so nho nhat)
# Thanh ghi su dung: $a0, $a1, $v0, $t0 - $t4
max_hour:
  # >>> Buoc 2.2
  lw $v0, 0($a0)
  li $v1, 0
  li $t0, 1
 
mh_loop:
  beq $t0, $a1, mh_done
  
  sll $t1, $t0, 2
  add $t2, $a0, $t1
  lw $t3, 0($t2)
  
  slt $t4, $v0, $t3
  beq $t4, $zero, mh_next
  
  add $v0, $t3, $zero
  add $v1, $t0, $zero
 
mh_next: 
  addi $t0, $t0, 1
  j mh_loop

mh_done: 
  jr   $ra


# print_counts (cho san): $a0 = dia chi mang cnt
print_counts:
  add  $t0, $a0, $zero    # con tro vao cnt
  la   $t1, names         # con tro vao bang ten muc
  li   $t2, 6             # so muc con lai
pc_loop:
  beq  $t2, $zero, pc_done
  li   $v0, 4
  lw   $a0, 0($t1)        # ten muc
  syscall
  la   $a0, colon
  syscall
  li   $v0, 1
  lw   $a0, 0($t0)        # so gio cua muc
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  addi $t0, $t0, 4
  addi $t1, $t1, 4
  addi $t2, $t2, -1
  j    pc_loop
pc_done:
  jr   $ra
