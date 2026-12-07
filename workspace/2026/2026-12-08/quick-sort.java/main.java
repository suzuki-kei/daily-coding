
void main()
{
    demonstrate("partition 2-way", this::partition2Way);
    demonstrate("partition 3-way", this::partition3Way);
}

private record Range(int begin, int end)
{
}

@FunctionalInterface
private interface Partition
{
    public Range apply(int[] array, Range range);
}

private void demonstrate(String label, Partition partition)
{
    System.out.printf("==== %s\n", label);

    Range valueRange = new Range(10, 100);
    int[] array = generateRandomValues(20, valueRange);
    printArray(array);
    quickSort(array, partition);
    printArray(array);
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

private void quickSort(int[] array, Partition partition)
{
    quickSortRange(array, new Range(0, array.length), partition);
}

private void quickSortRange(int[] array, Range range, Partition partition)
{
    while (range.begin() < range.end() - 1)
    {
        Range middle = partition.apply(array, range);
        int nLeft = middle.begin() - range.begin();
        int nRight = range.end() - middle.end();

        if (nLeft < nRight)
        {
            quickSortRange(array, new Range(range.begin(), middle.begin()), partition);
            range = new Range(middle.end(), range.end());
        }
        else
        {
            quickSortRange(array, new Range(middle.end(), range.end()), partition);
            range = new Range(range.begin(), middle.begin());
        }
    }
}

private Range partition2Way(int[] array, Range range)
{
    int increasingIndex = range.begin();
    int decreasingIndex = range.end() - 1;
    int pivot = array[randomRange(range)];

    while (increasingIndex <= decreasingIndex)
    {
        while (array[increasingIndex] < pivot)
            increasingIndex++;

        while (array[decreasingIndex] > pivot)
            decreasingIndex--;

        if (increasingIndex <= decreasingIndex)
            swap(array, increasingIndex++, decreasingIndex--);
    }

    return new Range(decreasingIndex + 1, increasingIndex);
}

private Range partition3Way(int[] array, Range range)
{
    int i = range.begin();
    int lessEnd = range.begin();
    int greaterBegin = range.end();
    int pivot = array[randomRange(range)];

    while (i < greaterBegin)
    {
        if (array[i] < pivot)
            swap(array, lessEnd++, i++);
        else if (array[i] > pivot)
            swap(array, i, --greaterBegin);
        else
            i++;
    }

    return new Range(lessEnd, greaterBegin);
}

private void swap(int[] array, int index1, int index2)
{
    int temporary = array[index1];
    array[index1] = array[index2];
    array[index2] = temporary;
}

