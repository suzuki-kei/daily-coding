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
Range;

void initialize(void);
void demonstrate(void);
void set_random_values(int *array, int n, Range value_range);
int random_range(Range range);
void print_array(const int *array, int n);
int is_sorted(const int *array, int n);
void merge_sort(int *array, int n);
void merge(int *output, const int *begin1, const int *end1, const int *begin2, const int *end2);
int min(int value1, int value2);
void swap_int_pointer(int **value1, int **value2);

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
    const Range value_range = { 10, 100 };
    set_random_values(array, ARRAY_LENGTH(array), value_range);
    print_array(array, ARRAY_LENGTH(array));
    merge_sort(array, ARRAY_LENGTH(array));
    print_array(array, ARRAY_LENGTH(array));
}

void set_random_values(int *array, int n, Range value_range)
{
    for (int i = 0; i < n; i++)
        array[i] = random_range(value_range);
}

int random_range(Range range)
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

void merge_sort(int *array, int n)
{
    int *buffer = NULL;

    if ((buffer = malloc(n * sizeof(*buffer))) == NULL)
    {
        fprintf(stderr, "allocation failed.\n");
        exit(1);
    }

    int *input = array;
    int *output = buffer;

    for (int chunk_size = 1; chunk_size < n; chunk_size *= 2)
    {
        for (int i = 0; i < n; i += chunk_size * 2)
            merge(
                &output[i],
                &input[i],
                &input[min(n, i + chunk_size)],
                &input[min(n, i + chunk_size)],
                &input[min(n, i + chunk_size * 2)]);

        swap_int_pointer(&input, &output);
    }

    if (array == output)
        for (int i = 0; i < n; i++)
            array[i] = buffer[i];

    free(buffer);
}

void merge(int *output, const int *begin1, const int *end1, const int *begin2, const int *end2)
{
    while (begin1 != end1 && begin2 != end2)
        if (*begin1 <= *begin2)
            *output++ = *begin1++;
        else
            *output++ = *begin2++;

    while (begin1 != end1)
        *output++ = *begin1++;

    while (begin2 != end2)
        *output++ = *begin2++;
}

int min(int value1, int value2)
{
    if (value1 < value2)
        return value1;
    else
        return value2;
}

void swap_int_pointer(int **value1, int **value2)
{
    int * const temporary = *value1;
    *value1 = *value2;
    *value2 = temporary;
}

