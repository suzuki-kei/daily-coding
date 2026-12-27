
function main()
{
    demonstrate("partition 2-way", partition2Way)
    demonstrate("partition 3-way", partition3Way)
}

function demonstrate(label, partition)
{
    console.log(`==== ${label}`)

    const valueRange = { begin: 10, end: 100 }
    const array = generateRandomValues(20, valueRange)
    printArray(array)
    quickSort(array, partition)
    printArray(array)
}

function generateRandomValues(n, range)
{
    return Array.from({ length: n }, () => randomRange(range))
}

function randomRange({ begin, end })
{
    return Math.floor(Math.random() * (end - begin)) + begin
}

function printArray(array)
{
    if (isSorted(array))
        console.log(`${array.join(" ")} (sorted)`)
    else
        console.log(`${array.join(" ")} (not sorted)`)
}

function isSorted(array)
{
    for (let i = 0; i + 1 < array.length; i++)
        if (array[i] > array[i + 1])
            return false

    return true
}

function quickSort(array, partition, range = { begin: 0, end: array.length })
{
    while (range.begin < range.end - 1)
    {
        const middle = partition(array, range)
        const nLeft = middle.begin - range.begin
        const nRight = range.end - middle.end

        if (nLeft < nRight)
        {
            const left = { begin: range.begin, end: middle.begin }
            quickSort(array, partition, left)
            range.begin = middle.end
        }
        else
        {
            const right = { begin: middle.end, end: range.end }
            quickSort(array, partition, right)
            range.end = middle.begin
        }
    }
}

function partition2Way(array, range)
{
    let increasingIndex = range.begin
    let decreasingIndex = range.end - 1
    const pivot = array[randomRange(range)]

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

function partition3Way(array, range)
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

function swap(array, index1, index2)
{
    [array[index1], array[index2]] = [array[index2], array[index1]]
}

main()

