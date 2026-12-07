# Ho ten: Mai Duc Tu
# MSSV: 25521996

.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
msg:       .asciiz "Tong: "
nl:        .asciiz "\n"

.text
.globl main
main:
  la   $a0, usage_arr
  li   $a1, 12
  jal  sum_rec
  add  $t0, $v0, $zero
  li   $v0, 4
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# sum_rec:
#   Tham so: $a0 = dia chi phan tu dau, $a1 = so phan tu
#   Gia tri tra ve: $v0 = tong cac phan tu
#   Thanh ghi su dung: $ra (bao toan qua ngan xep), $t0, $a0, $a1, $v0, $sp
sum_rec:
  beq  $a1, $zero, sum_base
  addi $sp, $sp, -8
  sw   $ra, 4($sp)
  lw   $t0, 0($a0)
  sw   $t0, 0($sp)
  addi $a0, $a0, 4
  addi $a1, $a1, -1
  jal  sum_rec
  lw   $t0, 0($sp)
  add  $v0, $v0, $t0
  lw   $ra, 4($sp)
  addi $sp, $sp, 8
  jr   $ra
sum_base:
  li   $v0, 0
  jr   $ra
