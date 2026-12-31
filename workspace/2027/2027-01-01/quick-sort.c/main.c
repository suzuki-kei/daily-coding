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

typedef range_t (*partition_t)(int *array, range_t range);

void initialize(void);
void demonstrate(void);
void demonstrate_step(const char *label, partition_t partition);
void set_random_values(int *array, int n, range_t value_range);
int random_range(range_t range);
void print_array(const int *array, int n);
int is_sorted(const int *array, int n);
void quick_sort(int *array, int n, partition_t partition);
void quick_sort_range(int *array, range_t range, partition_t partition);
range_t partition_2way(int *array, range_t range);
range_t partition_3way(int *array, range_t range);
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
    demonstrate_step("partition 2-way", partition_2way);
    demonstrate_step("partition 3-way", partition_3way);
}

void demonstrate_step(const char *label, partition_t partition)
{
    printf("==== %s\n", label);

    int array[20];
    const range_t value_range = { .begin = 10, .end = 100 };
    set_random_values(array, ARRAY_LENGTH(array), value_range);
    print_array(array, ARRAY_LENGTH(array));
    quick_sort(array, ARRAY_LENGTH(array), partition);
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

void quick_sort(int *array, int n, partition_t partition)
{
    const range_t range = { .begin = 0, .end = n };
    quick_sort_range(array, range, partition);
}

void quick_sort_range(int *array, range_t range, partition_t partition)
{
    while (range.begin < range.end - 1)
    {
        const range_t middle = partition(array, range);
        const int n_left = middle.begin - range.begin;
        const int n_right = range.end - middle.end;

        if (n_left < n_right)
        {
            const range_t left = { .begin = range.begin, .end = middle.begin };
            quick_sort_range(array, left, partition);
            range.begin = middle.end;
        }
        else
        {
            const range_t right = { .begin = middle.end, .end = range.end };
            quick_sort_range(array, right, partition);
            range.end = middle.begin;
        }
    }
}

range_t partition_2way(int *array, range_t range)
{
    int increasing_index = range.begin;
    int decreasing_index = range.end - 1;
    const int pivot = array[random_range(range)];

    while (increasing_index <= decreasing_index)
    {
        while (array[increasing_index] < pivot)
            increasing_index++;

        while (array[decreasing_index] > pivot)
            decreasing_index--;

        if (increasing_index <= decreasing_index)
            swap(&array[increasing_index++], &array[decreasing_index--]);
    }

    return (range_t) {
        .begin = decreasing_index + 1,
        .end = increasing_index,
    };
}

range_t partition_3way(int *array, range_t range)
{
    int i = range.begin;
    range_t middle = range;
    const int pivot = array[random_range(range)];

    while (i < middle.end)
    {
        if (array[i] < pivot)
            swap(&array[i++], &array[middle.begin++]);
        else if (array[i] > pivot)
            swap(&array[i], &array[--middle.end]);
        else
            i++;
    }

    return middle;
}

void swap(int *value1, int *value2)
{
    const int temporary = *value1;
    *value1 = *value2;
    *value2 = temporary;
}

