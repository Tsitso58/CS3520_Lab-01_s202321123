.data
prompt:     .asciz "Enter number of cattle: "
msg_bohali: .asciz "Not enough for bohali\n"
msg_small:  .asciz "Small herd\n"
msg_wealth: .asciz "Wealthy cattle owner\n"

.text
.globl _start
_start:
    #Ask user for input
    la a0, prompt
    li a7, 4           # syscall: print string
    ecall

    #Read integer input
    li a7, 5           # syscall: read int
    ecall
    mv t0, a0          # store input in t0

    #Check conditions
    li t1, 8
    blt t0, t1, not_enough   # if cattle < 8 => Not enough for bohali

    li t1, 30
    blt t0, t1, small_herd   # if cattle < 30 => Small herd

    # else => Wealthy cattle owner
    la a0, msg_wealth
    li a7, 4
    ecall
    j exit

not_enough:
    la a0, msg_bohali
    li a7, 4
    ecall
    j exit

small_herd:
    la a0, msg_small
    li a7, 4
    ecall

exit:
    li a7, 10         # syscall: exit
    ecall
