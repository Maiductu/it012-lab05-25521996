# Ho ten: Mai Duc Tu
# MSSV: 25521996

.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "

.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall

  li   $v0, 5
  syscall

  add  $a0, $v0, $zero
  jal  tier
  add  $t0, $v0, $zero

  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero
  syscall

  li   $v0, 10
  syscall

# tier:
#   Tham so: $a0 = dien nang (kWh)
#   Gia tri tra ve: $v0 = bac gia (1..4)
#   Thanh ghi su dung: $t0, $v0
tier:
  slti $t0, $a0, 101
  bne  $t0, $zero, tier_1
  slti $t0, $a0, 151
  bne  $t0, $zero, tier_2
  slti $t0, $a0, 201
  bne  $t0, $zero, tier_3
  li   $v0, 4
  jr   $ra
tier_1:
  li   $v0, 1
  jr   $ra
tier_2:
  li   $v0, 2
  jr   $ra
tier_3:
  li   $v0, 3
  jr   $ra
