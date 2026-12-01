#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <errno.h>
#include <math.h>

typedef struct {
    char code[4];
    double rate;
} Currency;

Currency currencies[] = {
    {"EUR", 1.00},
    {"USD", 1.08},
    {"JPY", 161.50},
    {"GBP", 0.84},
    {"CNY", 7.80},
    {"CHF", 0.96},
    {"ETB", 179.452}
};

#define CURRENCY_COUNT 7

void uppercase(char *text) {
    for (int i = 0; text[i] != '\0'; i++) {
        text[i] = (char)toupper((unsigned char)text[i]);
    }
}

int findCurrency(const char *code) {
    for (int i = 0; i < CURRENCY_COUNT; i++) {
        if (strcmp(currencies[i].code, code) == 0) {
            return i;
        }
    }

    return -1;
}

int main(int argc, char *argv[]) {

    if (argc != 4) {
        printf("Usage: currency <amount> <from> <to>\n");
        printf("Example: currency 100 EUR USD\n");
        return 1;
    }

    char *endptr;
    errno = 0;

    double amount = strtod(argv[1], &endptr);

    if (errno != 0 || endptr == argv[1] ||
        *endptr != '\0' || !isfinite(amount) || amount <= 0) {
        fprintf(stderr, "Error: invalid amount.\n");
        return 1;
    }

    char from[4];
    char to[4];

    if (strlen(argv[2]) != 3 || strlen(argv[3]) != 3) {
        fprintf(stderr, "Error: currency codes must have 3 letters.\n");
        return 1;
    }

    strcpy(from, argv[2]);
    strcpy(to, argv[3]);

    uppercase(from);
    uppercase(to);

    int fromIndex = findCurrency(from);
    int toIndex = findCurrency(to);

    if (fromIndex == -1 || toIndex == -1) {
        fprintf(stderr, "Error: unsupported currency.\n");
        return 1;
    }

    double result =
        (amount / currencies[fromIndex].rate) *
        currencies[toIndex].rate;

    printf("%.2f %s = %.2f %s\n",
           amount, from, result, to);

    return 0;
}