.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global _hard_reset_

.type vtable, %object
.type _hard_reset_, %function

vtable:
    .word __stack_start
    .word _hard_reset_+1
.size vtable, .-vtable

_hard_reset_:
    // Виклик головної функції лабораторної роботи
    bl lab1

_loop:
    b _loop
.size _hard_reset_, .-_hard_reset_
