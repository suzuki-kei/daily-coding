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
void comb_sort(int *array, int n);
int to_next_gap(int gap);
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
    comb_sort(array, ARRAY_LENGTH(array));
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

void comb_sort(int *array, int n)
{
    int gap = n;
    int swapped = 0;

    do
    {
        gap = to_next_gap(gap);
        swapped = 0;

        for (int i = 0; i + gap < n; i++)
        {
            if (array[i] > array[i + gap])
            {
                swap(&array[i], &array[i + gap]);
                swapped = 1;
            }
        }
    }
    while (gap > 1 || swapped);
}

int to_next_gap(int gap)
{
    if (gap <= 2)
        return 1;

    if (13 <= gap && gap <= 15)
        return 11;

    return gap * 10 / 13;
}

void swap(int *value1, int *value2)
{
    const int temporary = *value1;
    *value1 = *value2;
    *value2 = temporary;
}

