
void main()
{
    Range valueRange = new Range(10, 100);
    int[] array = generateRandomValues(20, valueRange);
    printArray(array);
    shellSort(array);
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

private void shellSort(int[] array)
{
    for (int gap = toInitialGap(array.length); 1 <= gap; gap /= 3)
    {
        for (int end = gap; end < array.length; end++)
        {
            int i = end;
            int value = array[end];

            while (gap <= i && value < array[i - gap])
            {
                array[i] = array[i - gap];
                i -= gap;
            }

            array[i] = value;
        }
    }
}

private int toInitialGap(int n)
{
    int gap = 1;

    while (gap * 3 + 1 < n)
        gap = gap * 3 + 1;

    return gap;
}

