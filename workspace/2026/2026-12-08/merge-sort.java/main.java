
void main()
{
    Range valueRange = new Range(10, 100);
    int[] array = generateRandomValues(20, valueRange);
    printArray(array);
    mergeSort(array);
    printArray(array);
}

private record Range(int begin, int end)
{
}

private int[] generateRandomValues(int n, Range valueRange)
{
    return IntStream.range(0, n)
                    .map(_ -> randomRange(valueRange))
                    .toArray();
}

private int randomRange(Range valueRange)
{
    return (int) (Math.random() * (valueRange.end() - valueRange.begin())) + valueRange.begin();
}

private void printArray(int[] array)
{
    String formatted = Arrays.stream(array)
                             .mapToObj(String::valueOf)
                             .collect(Collectors.joining(" "));

    if (isSorted(array))
        System.out.printf("%s (sorted)\n", formatted);
    else
        System.out.printf("%s (not sorted)\n", formatted);
}

private boolean isSorted(int[] array)
{
    for (int i = 0; i + 1 < array.length; i++)
        if (array[i] > array[i + 1])
            return false;

    return true;
}

private void mergeSort(int[] array)
{
    int[] buffer = new int[array.length];
    int[] input = array;
    int[] output = buffer;

    for (int chunkSize = 1; chunkSize < array.length; chunkSize *= 2)
    {
        for (int i = 0; i < array.length; i += chunkSize * 2)
            merge(
                output,
                i,
                input,
                i,
                Math.min(array.length, i + chunkSize),
                Math.min(array.length, i + chunkSize),
                Math.min(array.length, i + chunkSize * 2));

        int[] temporary = input;
        input = output;
        output = temporary;
    }

    if (array == output)
        for (int i = 0; i < array.length; i++)
            array[i] = buffer[i];
}

private void merge(int[] output, int outputIndex, int[] input, int begin1, int end1, int begin2, int end2)
{
    while (begin1 < end1 && begin2 < end2)
        if (input[begin1] <= input[begin2])
            output[outputIndex++] = input[begin1++];
        else
            output[outputIndex++] = input[begin2++];

    while (begin1 < end1)
        output[outputIndex++] = input[begin1++];

    while (begin2 < end2)
        output[outputIndex++] = input[begin2++];
}

