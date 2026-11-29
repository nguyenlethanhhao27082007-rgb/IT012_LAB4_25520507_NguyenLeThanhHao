# Ho ten: Nguyen Le Thanh Hao
# MSSV: 25520507
# Muc dich: Tinh dien nang tung thang, tong dien nang ca nam va tim thang tieu thu cao nhat

.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1140, 1377, 1569, 1726, 1853, 1960, 2062
         .word 2179, 2326, 2498, 2710, 2957, 3219
usage:   .space 48

.text
.globl main
main:
  la   $s0, reading
  la   $s1, usage
  addi $s2, $zero, 0
  addi $s3, $zero, 12
  addi $s4, $zero, 0
  addi $s5, $zero, 0
  addi $s6, $zero, 1

Loop:
  beq  $s2, $s3, Done

  sll  $t1, $s2, 2
  add  $t2, $s0, $t1
  lw   $t3, 0($t2)
  lw   $t4, 4($t2)
  sub  $t5, $t4, $t3

  add  $t6, $s1, $t1
  sw   $t5, 0($t6)

  add  $s4, $s4, $t5

  slt  $t7, $s5, $t5
  beq  $t7, $zero, SkipMax
  add  $s5, $t5, $zero
  addi $s6, $s2, 1

SkipMax:
  li   $v0, 4
  la   $a0, m1
  syscall

  li   $v0, 1
  addi $a0, $s2, 1
  syscall

  li   $v0, 4
  la   $a0, m2
  syscall

  li   $v0, 1
  add  $a0, $t5, $zero
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  addi $s2, $s2, 1
  j    Loop

Done:
  li   $v0, 4
  la   $a0, mt
  syscall

  li   $v0, 1
  add  $a0, $s4, $zero
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 4
  la   $a0, mm
  syscall

  li   $v0, 1
  add  $a0, $s6, $zero
  syscall

  li   $v0, 4
  la   $a0, lp
  syscall

  li   $v0, 1
  add  $a0, $s5, $zero
  syscall

  li   $v0, 4
  la   $a0, rp
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall
