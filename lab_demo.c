#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int max_of(int a, int b) {
    if (a >= b) return a;
    return b;
}

int factorial(int n) {
    if (n < 0) return -1;
    int result = 1;
    for (int i = 2; i <= n; i++) {
        result *= i;
    }
    return result;
}

int gcd(int a, int b) {
    while (b != 0) {
        int r = a % b;
        a = b;
        b = r;
    }
    return a;
}

int count_vowels(const char *s) {
    int count = 0;
    for (int i = 0; s[i] != '\0'; i++) {
        char c = s[i];
        if (c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u' ||
            c == 'A' || c == 'E' || c == 'I' || c == 'O' || c == 'U') {
            count++;
        }
    }
    return count;
}

int is_palindrome(const char *s) {
    int len = 0;
    while (s[len] != '\0') len++;
    int i = 0, j = len - 1;
    while (i < j) {
        if (s[i] != s[j]) return 0;
        i++;
        j--;
    }
    return 1;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        printf("usage: lab_demo <word> [n]\n");
        return 0;
    }

    const char *word = argv[1];
    int n = argc >= 3 ? atoi(argv[2]) : 5;

    printf("word=%s vowels=%d palindrome=%d\n",
           word, count_vowels(word), is_palindrome(word));
    printf("factorial(%d)=%d  gcd(%d,%d)=%d  max(%d,%d)=%d\n",
           n, factorial(n), n, n + 7, gcd(n, n + 7), n, n + 7, max_of(n, n + 7));
    return 0;
}
