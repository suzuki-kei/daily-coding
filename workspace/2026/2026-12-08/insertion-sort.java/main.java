
void main()
{
    Range valueRange = new Range(10, 100);
    int[] array = generateRandomValues(20, valueRange);
    printArray(array);
    insertionSort(array);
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

private void insertionSort(int[] array)
{
    for (int end = 1; end < array.length; end++)
    {
        int i = end;
        int value = array[end];

        while (1 <= i && value < array[i - 1])
        {
            array[i] = array[i - 1];
            i--;
        }

        array[i] = value;
    }
}

