.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, %function

lab1:
  push {r4, r5, r6, lr} // Збереження регістрів

  mov  r0, #11 // a=11
  mov  r1, #16 // b=16
  mov  r2, #4 // c=4

  add  r3, r0, r1 // r3=a+b
  lsrs r3, r3, #1 // r3=(a+b)/2

  mov  r4, #1 // r4=1 (c!)
  mov  r5, r2 // r5=c

fact_loop:
  cmp  r5, #1 // Умова завершення
  blt  fact_done
  mul  r4, r4, r5 // r4*=r5
  subs r5, r5, #1 // r5--
  b    fact_loop

fact_done:
  add  r0, r3, r4 // r0=(a+b)/2 + c!

  pop  {r4, r5, r6, lr} // Відновлення регістрів
  bx   lr
