# Ho ten: Nguyen Le Thanh Hao
# MSSV: 25520507
# Muc dich: Nhap dien nang tieu thu (kWh) va xac dinh bac gia dien tu 1 den 4

.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"
 
.text
.globl main
main:
  li  $v0, 4
  la  $a0, prompt
  syscall
  li  $v0, 5            # doc kWh, ket qua o $v0
  syscall
  add $s0, $v0, $zero   # $s0 = dien nang (kWh)

  # Xac dinh bac (1..4) theo Bang 6, dat vao $s1
  slti $t0, $s0, 101    # neu $s0 < 101 (tuc <= 100) thi $t0 = 1
  bne  $t0, $zero, Bac1

  slti $t0, $s0, 151    # neu $s0 < 151 (tuc <= 150) thi $t0 = 1
  bne  $t0, $zero, Bac2

  slti $t0, $s0, 201    # neu $s0 < 201 (tuc <= 200) thi $t0 = 1
  bne  $t0, $zero, Bac3

  # Nguoc lai (>= 201) -> Bac 4
  addi $s1, $zero, 4
  j    InKetQua

Bac1:
  addi $s1, $zero, 1
  j    InKetQua

Bac2:
  addi $s1, $zero, 2
  j    InKetQua

Bac3:
  addi $s1, $zero, 3

InKetQua:
  # In "Bac: ", roi $s1, roi xuong dong
  li  $v0, 4
  la  $a0, msg
  syscall

  li  $v0, 1
  add $a0, $s1, $zero
  syscall

  li  $v0, 4
  la  $a0, nl
  syscall

  li  $v0, 10
  syscall
