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
void merge_sort(int *array, int n);
void merge(int *output, const int *input, range_t chunk1, range_t chunk2);
int min(int value1, int value2);
void swap(int **value1, int **value2);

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
    merge_sort(array, ARRAY_LENGTH(array));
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
        {
            const range_t chunk1 = {
                .begin = i,
                .end = min(n, i + chunk_size),
            };
            const range_t chunk2 = {
                .begin = min(n, i + chunk_size),
                .end = min(n, i + chunk_size * 2),
            };
            merge(&output[i], input, chunk1, chunk2);
        }

        swap(&input, &output);
    }

    if (array == output)
        for (int i = 0; i < n; i++)
            array[i] = buffer[i];

    free(buffer);
}

void merge(int *output, const int *input, range_t chunk1, range_t chunk2)
{
    while (chunk1.begin < chunk1.end && chunk2.begin < chunk2.end)
    {
        if (input[chunk1.begin] <= input[chunk2.begin])
            *output++ = input[chunk1.begin++];
        else
            *output++ = input[chunk2.begin++];
    }

    while (chunk1.begin < chunk1.end)
        *output++ = input[chunk1.begin++];

    while (chunk2.begin < chunk2.end)
        *output++ = input[chunk2.begin++];
}

int min(int value1, int value2)
{
    if (value1 < value2)
        return value1;
    else
        return value2;
}

void swap(int **value1, int **value2)
{
    int * const temporary = *value1;
    *value1 = *value2;
    *value2 = temporary;
}

