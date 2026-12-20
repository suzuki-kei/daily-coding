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

func main() {
    valueRange := Range { Begin: 10, End: 100 }
    xs := generateRandomValues(20, valueRange)
    printSlice(xs)
    distributionCountingSort(xs, valueRange)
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

func distributionCountingSort(xs []int, valueRange Range) {
    buffer := make([]int, len(xs))
    counts := make([]int, valueRange.End - valueRange.Begin)

    for i := 0; i < len(xs); i++ {
        counts[xs[i] - valueRange.Begin]++
    }

    for i := 1; i < len(counts); i++ {
        counts[i] += counts[i - 1]
    }

    for i := len(xs) - 1; 0 <= i; i-- {
        countsIndex := xs[i] - valueRange.Begin
        buffer[counts[countsIndex] - 1] = xs[i]
        counts[countsIndex]--
    }

    copy(xs, buffer)
}

