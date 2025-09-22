.data
prompt:      .asciz "Enter quantity of grains in litres: "
makos:       .asciz "Full makopokopo (20L) = "
remain_msg:  .asciz "Remaining litres = "
newline:     .asciz "\n"

.text
.globl _start
_start:
    #Print prompt
    la a0, prompt
    li a7, 4           # syscall: print string
    ecall

    #Read integer input (grain litres)
    li a7, 5           # syscall: read int
    ecall
    mv t0, a0          # store input n (litres) into t0

    #Divide by 20 to get makopokopo 
    li t1, 20
    div t2, t0, t1     # t2 = t0 / 20  (full makopokopo)
    rem t3, t0, t1     # t3 = t0 % 20  (remaining litres)

    #Print makopokopo result
    la a0, makos
    li a7, 4
    ecall

    mv a0, t2
    li a7, 1 #syscall: print int
    ecall

    la a0, newline
    li a7, 4
    ecall

    #Print remainder resul
    la a0, remain_msg
    li a7, 4
    ecall

    mv a0, t3
    li a7, 1 #syscall: print int
    ecall

    la a0, newline
    li a7, 4
    ecall

    #Exit program
    li a7, 10
    ecall
