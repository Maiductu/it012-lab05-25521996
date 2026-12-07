# Ho ten: Mai Duc Tu
# MSSV: 25521996

.data
msg: .asciiz "Tong ca nam: "
nl:  .asciiz "\n"

.text
.globl main
main:
  li   $s0, 1995
  li   $a0, 95
  jal  triple
  add  $a0, $v0, $zero
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $s0, $zero
  syscall
  li   $v0, 10
  syscall

# triple:
#   Tham so: $a0 = x
#   Gia tri tra ve: $v0 = 3x
#   Thanh ghi su dung: $s0 (bao toan qua ngan xep), $v0, $sp
triple:
  addi $sp, $sp, -4
  sw   $s0, 0($sp)
  add  $s0, $a0, $a0
  add  $v0, $s0, $a0
  lw   $s0, 0($sp)
  addi $sp, $sp, 4
  jr   $ra
