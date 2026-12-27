
function main()
{
    const valueRange = { begin: 0, end: 10 }
    const array = generateRandomValues(20, valueRange)
    printArray(array)
    countingSort(array, valueRange)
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

function countingSort(array, valueRange)
{
    const counts = Array.from({ length: valueRange.end - valueRange.begin }, () => 0)

    for (let i = 0; i < array.length; i++)
        counts[array[i] - valueRange.begin]++

    let outputIndex = 0

    for (let countsIndex = 0; countsIndex < counts.length; countsIndex++)
        for (let i = 0; i < counts[countsIndex]; i++)
            array[outputIndex++] = countsIndex + valueRange.begin
}

main()

