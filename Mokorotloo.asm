.data
prompt:   .asciz "Enter height of Mokorotlo: "
star:     .asciz "*"
space:    .asciz " "
newline:  .asciz "\n"

.text
.globl _start
_start:
    #Print prompt
    la a0, prompt
    li a7, 4
    ecall

    #Read input (height n)
    li a7, 5           # syscall: read integer
    ecall
    mv t0, a0          # t0 = n (height)

    #Outer loop counter
    li t1, 1           # i = 1

outer_loop:
    bgt t1, t0, exit   # if i > n => exit

    #Print spaces: (n - i)
    sub t2, t0, t1     # t2 = n - i
space_loop:
    beqz t2, star_loop_start
    la a0, space
    li a7, 4
    ecall
    addi t2, t2, -1
    j space_loop

star_loop_start:
    #Print stars: (2*i - 1)
    slli t3, t1, 1     # t3 = i * 2
    addi t3, t3, -1    # t3 = 2*i - 1
star_loop:
    beqz t3, end_line
    la a0, star
    li a7, 4
    ecall
    addi t3, t3, -1
    j star_loop

end_line:
    la a0, newline     # print newline
    li a7, 4
    ecall

    addi t1, t1, 1     # i++
    j outer_loop

exit:
    li a7, 10          # syscall: exit
    ecall
