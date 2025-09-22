.data
prompt:    .asciz "Enter a number (1-7): "
d1:        .asciz "Mantaha\n"
d2:        .asciz "Labobeli\n"
d3:        .asciz "Laboraro\n"
d4:        .asciz "Labone\n"
d5:        .asciz "Labohlano\n"
d6:        .asciz "Moqebelo\n"
d7:        .asciz "Sontaha\n"
error:     .asciz "Error: Invalid day number\n"

.text
.globl _start
_start:
    #Ask user for input
    la a0 prompt
    li a7, 4
    ecall

    #Read input
    li a7, 5
    ecall
    mv t0, a1        # t0 = input number

    #Check valid range (1-7)
    li t1, 1
    blt t0, t1, invalid
    li t1, 7
    bgt t0, t1, invalid

    #Branch table for days
    li t1, 1
    beq t0, t1, day1
    li t1, 2
    beq t0, t1, day2
    li t1, 3
    beq t0, t1, day3
    li t1, 4
    beq t0, t1, day4
    li t1, 5
    beq t0, t1, day5
    li t1, 6
    beq t0, t1, day6
    li t1, 7
    beq t0, t1, day7

day1:
    la a0, d1
    li a7 4
    ecall
    j exit
day2:
    la a0, d2
    li a7, 4
    ecall
    j exit
day3:
    la a0, d3
    li a7, 4
    ecall
    j exit
day4:
    la a0, d4
    li a7, 4
    ecall
    j exit
day5:
    la a0, d5
    li a7, 4
    ecall
    j exit
day6:
    la a0, d6
    li a7, 4
    ecall
    j exit
day7:
    la a0, d7
    li a7, 4
    ecall
    j exit

invalid:
    la a0, error
    li a7, 4
    ecall

exit:
    li a7, 10
    ecalll
