# Ho ten: Nguyen Le Thanh Hao
# MSSV: 25520507
# Muc dich: Tinh dien nang tung thang va dem so thang theo tung bac gia dien

.data
mbac:    .asciiz "Bac "
m2:      .asciiz ": "
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0

.text
.globl main
main:
  la   $s0, reading
  la   $s1, usage
  addi $s2, $zero, 0
  addi $s3, $zero, 12

CalcUsage:
  beq  $s2, $s3, StartCount
  sll  $t1, $s2, 2
  add  $t2, $s0, $t1
  lw   $t3, 0($t2)
  lw   $t4, 4($t2)
  sub  $t5, $t4, $t3
  add  $t6, $s1, $t1
  sw   $t5, 0($t6)
  addi $s2, $s2, 1
  j    CalcUsage

StartCount:
  la   $s4, cnt
  addi $s2, $zero, 0

CountLoop:
  beq  $s2, $s3, PrintLoopStart
  sll  $t1, $s2, 2
  add  $t2, $s1, $t1
  lw   $t3, 0($t2)

  slti $t0, $t3, 101
  bne  $t0, $zero, Tier1

  slti $t0, $t3, 151
  bne  $t0, $zero, Tier2

  slti $t0, $t3, 201
  bne  $t0, $zero, Tier3

  j    Tier4

Tier1:
  lw   $t5, 0($s4)
  addi $t5, $t5, 1
  sw   $t5, 0($s4)
  j    NextMonth

Tier2:
  lw   $t5, 4($s4)
  addi $t5, $t5, 1
  sw   $t5, 4($s4)
  j    NextMonth

Tier3:
  lw   $t5, 8($s4)
  addi $t5, $t5, 1
  sw   $t5, 8($s4)
  j    NextMonth

Tier4:
  lw   $t5, 12($s4)
  addi $t5, $t5, 1
  sw   $t5, 12($s4)

NextMonth:
  addi $s2, $s2, 1
  j    CountLoop

PrintLoopStart:
  addi $s2, $zero, 0
  addi $s3, $zero, 4

PrintLoop:
  beq  $s2, $s3, Done
  sll  $t1, $s2, 2
  add  $t2, $s4, $t1
  lw   $t3, 0($t2)

  li   $v0, 4
  la   $a0, mbac
  syscall

  li   $v0, 1
  addi $a0, $s2, 1
  syscall

  li   $v0, 4
  la   $a0, m2
  syscall

  li   $v0, 1
  add  $a0, $t3, $zero
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  addi $s2, $s2, 1
  j    PrintLoop

Done:
  li   $v0, 10
  syscall
