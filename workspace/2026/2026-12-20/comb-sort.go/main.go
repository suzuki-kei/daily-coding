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
    valueRange := Range { Begin: 10, End: 100 }
    xs := generateRandomValues(20, valueRange)
    printSlice(xs)
    combSort(xs)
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

func combSort(xs []int) {
    gap := len(xs)

    for {
        gap = computeNextGap(gap)
        swapped := false

        for i := 0; i + gap < len(xs); i++ {
            if xs[i] > xs[i + gap] {
                swap(&xs[i], &xs[i + gap])
                swapped = true
            }
        }

        if gap == 1 && !swapped {
            break
        }
    }
}

func computeNextGap(gap int) int {
    if gap <= 2 {
        return 1
    }
    if 13 <= gap && gap <= 15 {
        return 11
    }
    return gap * 10 / 13
}

func swap[T any](x1 *T, x2 *T) {
    *x1, *x2 = *x2, *x1
}

