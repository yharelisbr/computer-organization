.data
x: .word 5     # input value for x (change for each test case)
y: .word 5     # input value for y
msgX: .asciiz "X = "          # label for printing x
msgY: .asciiz " Y = "         # label for printing y
msgZ: .asciiz " Z = "         # label for printing z
newline: .asciiz "\n"         # newline character

.text
main:
    # load x and y from memory into saved registers
    lw $s0, x                 # $s0 = x
    lw $s1, y                 # $s1 = y

    # check if (x == y)
    beq $s0, $s1, x_eq_y      # if x == y, jump to x_eq_y

    # check if (x == y + 5)
    addi $t0, $s1, 5          # $t0 = y + 5
    beq $s0, $t0, x_eq_y_plus_5  # if x == y+5, jump to x_eq_y_plus_5

    # else: z = 0
    li $s2, 0                 # $s2 = z = 0
    j print                   # jump to print section

# case 1: x == y → z = x + y
x_eq_y:
    add $s2, $s0, $s1         # z = x + y
    j print                   # jump to print section

# case 2: x == y + 5 → z = x - 7
x_eq_y_plus_5:
    addi $s2, $s0, -7         # z = x - 7

print:
    #### print "x = "
    li $v0, 4                 # syscall: print string
    la $a0, msgX
    syscall

    #### print value of x
    li $v0, 1                 # syscall: print integer
    move $a0, $s0
    syscall

    #### print " y = "
    li $v0, 4
    la $a0, msgY
    syscall

    #### print value of y
    li $v0, 1
    move $a0, $s1
    syscall

    #### print " z = "
    li $v0, 4
    la $a0, msgZ
    syscall

    #### print value of z
    li $v0, 1
    move $a0, $s2
    syscall

    #### print newline
    li $v0, 4
    la $a0, newline
    syscall

    #### exit program
    li $v0, 10
    syscall

