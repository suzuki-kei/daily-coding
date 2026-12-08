
void main()
{
    Range valueRange = new Range(10, 100);
    int[] array = generateRandomValues(20, valueRange);
    printArray(array);
    heapSort(array);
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

private void heapSort(int[] array)
{
    heapBuild(array);
    heapPopAll(array);
}

private void heapBuild(int[] array)
{
    for (int i = array.length / 2 - 1; 0 <= i; i--)
        heapShiftDown(array, array.length, i);
}

private void heapPopAll(int[] array)
{
    for (int n = array.length; 1 < n; n--)
        heapPop(array, n);
}

private void heapPop(int[] array, int n)
{
    swap(array, n - 1, 0);
    heapShiftDown(array, n - 1, 0);
}

private void heapShiftDown(int[] array, int n, int i)
{
    while (i * 2 + 1 < n)
    {
        int maximumIndex = i;
        int leftIndex = i * 2 + 1;
        int rightIndex = i * 2 + 2;

        if (leftIndex < n && array[leftIndex] > array[maximumIndex])
            maximumIndex = leftIndex;

        if (rightIndex < n && array[rightIndex] > array[maximumIndex])
            maximumIndex = rightIndex;

        if (i == maximumIndex)
            break;

        swap(array, i, maximumIndex);
        i = maximumIndex;
    }
}

private void swap(int[] array, int index1, int index2)
{
    int temporary = array[index1];
    array[index1] = array[index2];
    array[index2] = temporary;
}

