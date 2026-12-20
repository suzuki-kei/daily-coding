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
    heapSort(xs)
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

func heapSort(xs []int) {
    heapBuild(xs)
    heapPopAll(xs)
}

func heapBuild(xs []int) {
    for i := len(xs) / 2 - 1; 0 <= i; i-- {
        heapShiftDown(xs, len(xs), i)
    }
}

func heapPopAll(xs []int) {
    for n := len(xs); 1 < n; n-- {
        heapPop(xs, n)
    }
}

func heapPop(xs []int, n int) {
    swap(&xs[n - 1], &xs[0])
    heapShiftDown(xs, n - 1, 0)
}

func heapShiftDown(xs []int, n int, i int) {
    for i * 2 + 1 < n {
        maximumIndex := i
        leftIndex := i * 2 + 1
        rightIndex := i * 2 + 2

        if leftIndex < n && xs[leftIndex] > xs[maximumIndex] {
            maximumIndex = leftIndex
        }

        if rightIndex < n && xs[rightIndex] > xs[maximumIndex] {
            maximumIndex = rightIndex
        }

        if i == maximumIndex {
            break
        }

        swap(&xs[i], &xs[maximumIndex])
        i = maximumIndex
    }
}

func swap[T any](x1 *T, x2 *T) {
    *x1, *x2 = *x2, *x1
}

