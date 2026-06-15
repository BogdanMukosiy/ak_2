.global lab1
.syntax unified
.thumb

.type lab1, %function
// Визначення вхідних значень через препроцесор C
#define A #12
#define B #10
#define C #4

lab1:
    // Зберігаємо адресу повернення (Link Register) у стек
    push {lr}

    // 1. Обчислення (a & b)
    mov r0, A
    mov r1, B
    and r2, r0, r1

    // Логічний зсув вправо на 1 біт (>> 1)
    lsr r2, r2, #1

    // 2. Обчислення факторіалу c!
    mov r3, C       // Лічильник циклу (від C до 1)
    mov r4, #1       // Регістр для накопичення результату факторіалу

factorial_loop:
    cmp r3, #1
    beq factorial_done   // Якщо r3 == 1, виходимо з циклу

    mul r4, r4, r3       // r4 = r4 * r3
    sub r3, r3, #1       // r3 = r3 - 1
    b factorial_loop

factorial_done:
    // 3. Фінальне додавання результатів: r5 = ((a & b) >> 1) + c!
    add r5, r2, r4

    // Повернення з функції через відновлення PC зі стеку
    pop {pc}
    
.size lab1, .-lab1
