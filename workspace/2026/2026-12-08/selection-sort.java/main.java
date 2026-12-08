
void main()
{
    Range valueRange = new Range(10, 100);
    int[] array = generateRandomValues(20, valueRange);
    printArray(array);
    selectionSort(array);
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

private void selectionSort(int[] array)
{
    for (int begin = 0; begin + 1 < array.length; begin++)
    {
        int minimumIndex = begin;

        for (int i = begin + 1; i < array.length; i++)
            if (array[i] < array[minimumIndex])
                minimumIndex = i;

        swap(array, begin, minimumIndex);
    }
}

private void swap(int[] array, int index1, int index2)
{
    int temporary = array[index1];
    array[index1] = array[index2];
    array[index2] = temporary;
}

