
function main()
{
    const valueRange = { begin: 0, end: 10 }
    const array = generateRandomValues(20, valueRange)
    printArray(array)
    distributionCountingSort(array, valueRange)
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

function distributionCountingSort(array, valueRange)
{
    const buffer = Array.from(array)
    const counts = Array.from({ length: valueRange.end - valueRange.begin }, () => 0)

    for (let i = 0; i < array.length; i++)
        counts[array[i] - valueRange.begin]++

    for (let i = 1; i < counts.length; i++)
        counts[i] += counts[i - 1]

    for (let i = array.length - 1; 0 <= i; i--)
        buffer[--counts[array[i] - valueRange.begin]] = array[i]

    array.splice(0, array.length, ...buffer)
}

main()

