.ORIG x3000
        ; 初始提示
        LEA R0, PROMPT
        PUTS
        LD R2, NOFFSET
        LD R6, STACK
        
; 读取输入序列
READ_INPUT
        GETC
        OUT
        JSR CHECK_Y
        STR R0, R6, 0
        ADD R6, R6, #-1
        BRnzp READ_INPUT

CHECK_Y
        LD R1, Y_CHAR
        NOT R1, R1
        ADD R1, R1, #1
        ADD R1, R0, R1
        BRz SUBMIT
        RET

SUBMIT
        LD  R1, END
        STR R1, R6, #0
        ADD R6, R6, #-1 ; 添加终止符
        STR R1, R6, #0
        ADD R6, R6, #-1 ; 添加终止符
        ; 初始化变量
        AND R1, R1, #0  ; 清除计数器
        LD  R6, STACK  ;  重置输入索引
        
; 计数 1010 序列
COUNT_SEQUENCES
        LDR R0, R6, 0
        ADD R6, R6, #-1
        
        ADD R0, R0, #0 ;判断字符串是否输入结束
        BRz FINISH
        
        ADD R0, R0, R2 ; 找到1
        ADD R0, R0, #-1
        BRnp COUNT_SEQUENCES

        LDR R0, R6, 0
        ADD R6, R6, #-1
        ADD R0, R0, R2; 找到0
        BRnp COUNT_SEQUENCES

        LDR R0, R6, 0
        ADD R6, R6, #-1
        ADD R0, R0, R2; 找到 1
        ADD R0, R0, #-1
        BRnp COUNT_SEQUENCES

        LDR R0, R6, 0
        ADD R6, R6, #-1
        ADD R0, R0, R2; 找到0
        BRnp COUNT_SEQUENCES
        
        ; 找到 1010了
        ADD R1, R1, #1
        ADD R6, R6, #2
        BRnzp COUNT_SEQUENCES

        ; 显示结果
FINISH
        LEA R0, RESULT1
        PUTS
        LD R2, POFFSET
        ADD R0, R1, R2
        OUT
        LEA R0, RESULT2
        PUTS
        HALT

STACK   .FILL x4000         
NOFFSET .FILL x-30
POFFSET .FILL x0030
PROMPT  .STRINGZ "SD is ready! Please input your number: "
RESULT1 .STRINGZ "\nThere are(is) "
RESULT2 .STRINGZ " 1010 in the sequence! "
END     .FILL x0000  ; 空终止符
Y_CHAR  .FILL x0079 ; 'y' 的 ASCII 码
        .END
