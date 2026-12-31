#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define ARRAY_LENGTH(array) \
    (sizeof(array) / sizeof(*array))

typedef struct
{
    int begin;
    int end;
}
range_t;

void initialize(void);
void demonstrate(void);
void set_random_values(int *array, int n, range_t value_range);
int random_range(range_t range);
void print_array(const int *array, int n);
int is_sorted(const int *array, int n);
void shaker_sort(int *array, int n);
void swap(int *value1, int *value2);

int main(void)
{
    initialize();
    demonstrate();
    return 0;
}

void initialize(void)
{
    srand(time(NULL));
}

void demonstrate(void)
{
    int array[20];
    const range_t value_range = { .begin = 10, .end = 100 };
    set_random_values(array, ARRAY_LENGTH(array), value_range);
    print_array(array, ARRAY_LENGTH(array));
    shaker_sort(array, ARRAY_LENGTH(array));
    print_array(array, ARRAY_LENGTH(array));
}

void set_random_values(int *array, int n, range_t value_range)
{
    for (int i = 0; i < n; i++)
        array[i] = random_range(value_range);
}

int random_range(range_t range)
{
    return rand() % (range.end - range.begin) + range.begin;
}

void print_array(const int *array, int n)
{
    const char *separator = "";

    for (int i = 0; i < n; i++)
    {
        printf("%s%d", separator, array[i]);
        separator = " ";
    }

    if (is_sorted(array, n))
        printf(" (sorted)\n");
    else
        printf(" (not sorted)\n");
}

int is_sorted(const int *array, int n)
{
    for (int i = 0; i + 1 < n; i++)
        if (array[i] > array[i + 1])
            return 0;

    return 1;
}

void shaker_sort(int *array, int n)
{
    int first = 0;
    int last = n - 1;

    while (first < last)
    {
        for (int i = first; i + 1 <= last; i++)
            if (array[i] > array[i + 1])
                swap(&array[i], &array[i + 1]);

        last--;

        for (int i = last; i - 1 >= first; i--)
            if (array[i] < array[i - 1])
                swap(&array[i], &array[i - 1]);

        first++;
    }
}

void swap(int *value1, int *value2)
{
    const int temporary = *value1;
    *value1 = *value2;
    *value2 = temporary;
}

