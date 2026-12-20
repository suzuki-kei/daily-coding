package main

import (
    "cmp"
    "fmt"
    "math/rand"
    "strings"
)

type Range struct {
    Begin int
    End int
}

type Partition func(xs []int, r Range) Range

func main() {
    demonstrate("partition 2-way", partition2Way)
    demonstrate("partition 3-way", partition3Way)
}

func demonstrate(label string, partition Partition) {
    fmt.Printf("==== %s\n", label)
    valueRange := Range { Begin: 10, End: 100 }
    xs := generateRandomValues(20, valueRange)
    printSlice(xs)
    quickSort(xs, partition)
    printSlice(xs)
}

func generateRandomValues(n int, valueRange Range) []int {
    xs := make([]int, n)

    for i := 0; i < n; i++ {
        xs[i] = randomRange(valueRange)
    }

    return xs
}

func randomRange(r Range) int {
    return rand.Intn(r.End - r.Begin) + r.Begin
}

func printSlice[T cmp.Ordered](xs []T) {
    s := strings.Join(mapSlice(toString, xs), " ")

    if isSorted(xs) {
        fmt.Printf("%s (sorted)\n", s)
    } else {
        fmt.Printf("%s (not sorted)\n", s)
    }
}

func mapSlice[T any, U any](f func(T) U, xs []T) []U {
    ys := make([]U, len(xs))

    for i, x := range xs {
        ys[i] = f(x)
    }

    return ys
}

func toString[T any](x T) string {
    return fmt.Sprintf("%v", x)
}

func isSorted[T cmp.Ordered](xs []T) bool {
    for i := 0; i + 1 < len(xs); i++ {
        if xs[i] > xs[i + 1] {
            return false
        }
    }

    return true
}

func quickSort(xs []int, partition Partition) {
    quickSortRange(xs, Range{Begin: 0, End: len(xs)}, partition)
}

func quickSortRange(xs []int, r Range, partition Partition) {
    for r.Begin < r.End - 1 {
        middle := partition(xs, r)
        nLeft := middle.Begin - r.Begin
        nRight := r.End - middle.End

        if nLeft < nRight {
            quickSortRange(xs, Range{Begin: r.Begin, End: middle.Begin}, partition)
            r.Begin = middle.End
        } else {
            quickSortRange(xs, Range{Begin: middle.End, End: r.End}, partition)
            r.End = middle.Begin
        }
    }
}

func partition2Way[T cmp.Ordered](xs []T, r Range) Range {
    increasingIndex := r.Begin
    decreasingIndex := r.End - 1
    pivot := xs[randomRange(r)]

    for increasingIndex <= decreasingIndex {
        for xs[increasingIndex] < pivot {
            increasingIndex++
        }
        for xs[decreasingIndex] > pivot {
            decreasingIndex--
        }
        if increasingIndex <= decreasingIndex {
            swap(&xs[increasingIndex], &xs[decreasingIndex])
            increasingIndex++
            decreasingIndex--
        }
    }

    return Range{Begin: decreasingIndex + 1, End: increasingIndex}
}

func partition3Way[T cmp.Ordered](xs []T, r Range) Range {
    i := r.Begin
    middle := r
    pivot := xs[randomRange(r)]

    for i < middle.End {
        if xs[i] < pivot {
            swap(&xs[i], &xs[middle.Begin])
            i++
            middle.Begin++
        } else if xs[i] > pivot {
            swap(&xs[i], &xs[middle.End - 1])
            middle.End--
        } else {
            i++
        }
    }

    return middle
}

func swap[T any](x1 *T, x2 *T) {
    *x1, *x2 = *x2, *x1
}

