
type NumberRange = {
    begin: number
    end: number
}

type Partition = (
    array: number[],
    range: NumberRange,
) => NumberRange

function main(): void
{
    demonstrate("partition 2-way", partition2Way)
    demonstrate("partition 3-way", partition3Way)
}

function demonstrate(label: string, partition: Partition): void
{
    console.log(`==== ${label}`)

    const valueRange = { begin: 10, end: 100 }
    const array = generateRandomValues(20, valueRange)
    printArray(array)
    quickSort(array, partition)
    printArray(array)
}

function generateRandomValues(n: number, range: NumberRange): number[]
{
    return Array.from({ length: n }, () => randomRange(range))
}

function randomRange({ begin, end }: NumberRange): number
{
    return Math.floor(Math.random() * (end - begin)) + begin
}

function printArray(array: readonly number[]): void
{
    if (isSorted(array))
        console.log(`${array.join(" ")} (sorted)`)
    else
        console.log(`${array.join(" ")} (not sorted)`)
}

function isSorted(array: readonly number[]): boolean
{
    for (let i = 0; i + 1 < array.length; i++)
        if (array[i] > array[i + 1])
            return false

    return true
}

function quickSort(
    array: number[],
    partition: Partition,
    { begin, end }: NumberRange = { begin: 0, end: array.length },
): void
{
    while (begin < end - 1)
    {
        const middle = partition(array, { begin, end })
        const nLeft = middle.begin - begin
        const nRight = end - middle.end

        if (nLeft < nRight)
        {
            quickSort(array, partition, { begin, end: middle.begin })
            begin = middle.end
        }
        else
        {
            quickSort(array, partition, { begin: middle.end, end })
            end = middle.begin
        }
    }
}

function partition2Way(array: number[], { begin, end }: NumberRange): NumberRange
{
    let increasingIndex = begin
    let decreasingIndex = end - 1
    const pivot = array[randomRange({ begin, end })]

    while (increasingIndex <= decreasingIndex)
    {
        while (array[increasingIndex] < pivot)
            increasingIndex++

        while (array[decreasingIndex] > pivot)
            decreasingIndex--

        if (increasingIndex <= decreasingIndex)
            swap(array, increasingIndex++, decreasingIndex--)
    }

    return {
        begin: decreasingIndex + 1,
        end: increasingIndex,
    }
}

function partition3Way(array: number[], range: NumberRange): NumberRange
{
    let i = range.begin
    let middle = { ...range }
    const pivot = array[randomRange(range)]

    while (i < middle.end)
    {
        if (array[i] < pivot)
            swap(array, i++, middle.begin++)
        else if (array[i] > pivot)
            swap(array, i, --middle.end)
        else
            i++
    }

    return middle
}

function swap<T>(array: T[], index1: number, index2: number): void
{
    [array[index1], array[index2]] = [array[index2], array[index1]]
}

main()

