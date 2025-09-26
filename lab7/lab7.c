#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define LENGTH 1
#define MAXLEN 100
#define STUDENT_ID_SECRET 0x39 

int16_t lab1(int16_t n) {
    // initialize
    return (n & ~STUDENT_ID_SECRET) | (~n & STUDENT_ID_SECRET);
    // calculation
    
    // return value
}

int16_t lab2(int16_t n) {
    // initialize
    int i;
    int k = 0;
    // calculation
    while (n != 1) {
        if ((n & 1) == 0) { // n 是偶数
            i = 0;
            while (n > 1) {
            n -= 2;
            ++i;
            }
            n = i;
        } else { // n 是奇数
            n = (n + n + n) + 1; // n = 3 * n + 1
        }
        k++;
    }
    // return value
    return k;
}

int16_t lab3(char s1[], int n) {
    // initialize
    int i;
    // calculation
    for (int i = 0; i < n - i - 1 ; ++i) {
        if (s1[i] != s1[n - i - 1]) {
            return 0;
        }
    }
    // return value
    return 1;
}

int calculateSavings(int savings, int earnings, int spending, int N) {
    // 基本情况：当N为0时返回当前存款
    if (N == 0) {
        return savings;
    }

    // 计算新的存款
    savings = savings + earnings - spending;

    // 更新支出
    if (spending >= earnings) {
        spending = 2;  // 重置支出
    } else {
        spending += spending;
        spending += spending;
    }
    // 更新收入
    earnings += earnings;

    // 递归调用，减少一个月
    return calculateSavings(savings, earnings, spending, N - 1);
}

int16_t lab4(int16_t n) {
    return calculateSavings(10, 6, 2, n);
}

int main() {
    FILE *file;
    file = fopen("test.txt", "r");

    if (file == NULL) {
        printf("Could not open file.\n");
        return 1;
    }

    // lab1
    int16_t n = 0;
    printf("===== lab1 =====\n");
    for (int i = 0; i < LENGTH; ++i) {
        fscanf(file, "%hd", &n);
        printf("%hd\n", lab1(n));
    }

    // lab2
    printf("===== lab2 =====\n");
    for (int i = 0; i < LENGTH; ++i) {
        fscanf(file, "%hd", &n);
        printf("%hd\n", lab2(n));
    }

    // lab3
    printf("===== lab3 =====\n");
    char s1[MAXLEN];
    for (int i = 0; i < LENGTH; ++i) {
        fscanf(file, "%s %hd", s1, &n);
        printf("%hd\n", lab3(s1, n));
    }
    
    // lab4
    printf("===== lab4 =====\n");
    for (int i = 0; i < LENGTH; ++i) {
        fscanf(file, "%hd", &n);
        printf("%hd\n", lab4(n));
    }
    
    fclose(file);
    return 0;
}
