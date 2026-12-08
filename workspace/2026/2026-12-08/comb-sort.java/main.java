
void main()
{
    Range valueRange = new Range(10, 100);
    int[] array = generateRandomValues(20, valueRange);
    printArray(array);
    combSort(array);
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

private void combSort(int[] array)
{
    int gap = array.length;
    boolean swapped = false;

    do
    {
        gap = toNextGap(gap);
        swapped = false;

        for (int i = 0; i + gap < array.length; i++)
        {
            if (array[i] > array[i + gap])
            {
                swap(array, i, i + gap);
                swapped = true;
            }
        }
    }
    while (1 < gap || swapped);
}

private int toNextGap(int gap)
{
    if (gap <= 2)
        return 1;

    if (13 <= gap && gap <= 15)
        return 11;

    return gap * 10 / 13;
}

private void swap(int[] array, int index1, int index2)
{
    int temporary = array[index1];
    array[index1] = array[index2];
    array[index2] = temporary;
}

