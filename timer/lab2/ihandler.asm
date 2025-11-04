.equ LEDS, 0x2000 ; timer address
.equ UART, 0x2010 ; timer address
.equ TIMER, 0x2020 ; timer address
.equ BUTTONS, 0x2030 ; timer address


_start:
br main ; jump to the main function
interrupt_handler:
; save the registers to the stack
addi sp, sp, -4
stw t0, 0(sp)
addi sp, sp, -4
stw t1, 0(sp)
addi sp, sp, -4
stw t2, 0(sp)
addi sp, sp, -4
stw t3, 0(sp)

; read the ipending register to identify the source
test_first_condition:
rdctl t0, ctl4
rdctl t2, ctl3
andi t1, t0, 4
andi t3, t2, 4
and t1, t1, t3
bne t1, zero, counter_1
test_second_condition:
rdctl t0, ctl4
rdctl t2, ctl3
andi t1, t0, 1
andi t3, t2, 1
and t1, t1, t3
bne t1, zero, counter_2
br end_interrupt_handler
; call the corresponding routine


counter_1:


ldw t1, BUTTONS+4(zero)
addi t2, zero, 1
beq t1, t2, button0_pressed
addi t2, zero, 2
beq t1, t2, button1_pressed
end_counter_1:
stw zero, BUTTONS+4(zero)
br test_second_condition

button0_pressed:
ldw t0, LEDS(zero)
addi t0, t0, -1
stw t0, LEDS(zero)
br end_counter_1

button1_pressed:
ldw t0, LEDS(zero)
addi t0, t0, 1
stw t0, LEDS(zero)
br end_counter_1

counter_2:
ldw t1, LEDS+4(zero)
addi t1, t1, 1
stw t1, LEDS+4(zero)
stw zero, TIMER+12(zero)
br end_interrupt_handler


end_interrupt_handler:
; restore the registers from the stack
addi sp, sp, 4
ldw t3, 0(sp)
addi sp, sp, 4
ldw t2, 0(sp)
addi sp, sp, 4
ldw t1, 0(sp)
addi sp, sp, 4
ldw t0, 0(sp)

addi ea, ea, -4 ; correct the exception return address
eret ; return from exception

main:
addi sp, zero, 0x2000
addi t0, zero, 1000
stw t0, TIMER+4(zero)

addi t0, zero, 1
wrctl ctl0, t0
addi t0, zero, 5
wrctl ctl3, t0

stw zero, LEDS(zero)
stw zero, LEDS+4(zero)
stw zero, LEDS+8(zero)
addi t0, zero, 11
stw t0, TIMER+8(zero)

main_loop:
ldw t0, LEDS+8(zero)
addi t0, t0, 1
stw t0, LEDS+8(zero)
br main_loop

; main procedure here

; START COUNTER_1

; END COUNTER_1









