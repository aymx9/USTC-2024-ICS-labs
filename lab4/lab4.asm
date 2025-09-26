.ORIG x3000
; 计算N月后Sakiko的储蓄，用递归函数
; 初始化
LDI R0, INPUT        ; R0装载N的值
LD R1, INITIAL_SAVING; R1装载存款
LD R2, INITIAL_EARN  ; R2装载收入
LD R3, INITIAL_SPEND ; R3装载花销
LD R6, STACK         ; R6为栈指针

; 核心函数
JSR CALCULATE_SAVING ; 计算最终储蓄的递归函数

; 存储结果
STI R1, RESULT       ; R1中储存返回值

HALT


; 递归函数: 计算Sakiko在N个月后的储蓄
CALCULATE_SAVING
ADD R6, R6, #-1
STR R7, R6, #0       ; pushR7

ADD R4, R0, #0       ; 将N的值复制到R4进行判断
BRz DONE             ; 如果N为0，直接返回

; 递归调用: 计算S(N-1)的值
ADD R0, R0, #-1
JSR CALCULATE_SAVING
ADD R0, R0, #1

; 更新存款
ADD R1, R1, R2       ; S(n) = S(n-1) + Earn(n-1)
NOT R5, R3
ADD R5, R5, #1       ; R5 = -Spend(n-1)
ADD R1, R1, R5       ; S(n) = S(n-1) + Earn(n-1) - Spend(n-1)

; 判断支出是否大于等于收入
NOT R5, R2
ADD R5, R5, #1       ; R5 = -Earn(n-1)
ADD R5, R5, R3       ; R5 = -Earn(n-1) + Spend(n-1)
BRzp RESET_SPEND     ; 如果支出大于等于收入，重置支出

; 更新支出
ADD R5, R3, R3
ADD R3, R5, R5       ; 支出变为原来的四倍
BRnzp EARN
; 重置支出
RESET_SPEND
LD R3, INITIAL_SPEND ; 重置支出为2

; 更新收入
EARN
ADD R2, R2, R2       ; 收入翻倍

;结束
DONE
LDR R7, R6, #0       ; popR7
ADD R6, R6, #1
RET

INITIAL_SAVING .FILL #10   ;初始存款
INITIAL_EARN   .FILL #6    ;初始收入
INITIAL_SPEND  .FILL #2    ;初始开销
STACK          .FILL x6000
INPUT          .FILL x3100
RESULT         .FILL x3200
.END


