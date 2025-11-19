.data
A:      .word 2, -4, 6, -8, 10, -12, 14, -16, 18, -20     # array values
msg:    .asciiz "Final sum = "                           # label for output text
newline:.asciiz "\n"                                     # newline char

.text
main:
    # initialize i, sum, and array base address
    li $s0, 0                                            # $s0 = i = 0
    li $s1, 0                                            # $s1 = sum = 0
    la $s3, A                                            # $s3 = base address of A

LOOP:
    # check if i < 10
    bge $s0, 10, DONE                                    # if i >= 10, exit loop

    # compute offset i * 4
    sll $t0, $s0, 2                                      # t0 = i * 4 (byte offset)

    # load A[i]
    add $t1, $s3, $t0                                    # t1 = address of A[i]
    lw  $t1, 0($t1)                                      # t1 = A[i]

    # update sum = (sum + A[i]) * 3
    add $s1, $s1, $t1                                    # sum = sum + A[i]
    mul $s1, $s1, 3                                      # sum = sum * 3

    # increment i
    addi $s0, $s0, 1                                     # i = i + 1

    # jump back to loop
    j LOOP

DONE:
    # print "final sum = "
    li $v0, 4                                            # syscall print string
    la $a0, msg
    syscall

    # print sum
    li $v0, 1                                            # syscall print int
    move $a0, $s1
    syscall

    # print newline
    li $v0, 4                                            # syscall print string
    la $a0, newline
    syscall

    # exit program
    li $v0, 10                                           # syscall exit
    syscall
