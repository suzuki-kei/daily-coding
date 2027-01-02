(import
    (scheme base)
    (gauche test)
    (cartesian-product))

(define main
    (lambda ()
        (test-start "cartesian-product")
        (test-cartesian-product)
        (test-end)))

(define test-cartesian-product
    (lambda ()
        (test-section "cartesian-product")

        ; (= (length xss) 0) の場合
        (test* "#1"
            '(())
            (cartesian-product '()))

        ; (= (length xss) 1) の場合
        (test* "#2"
            '((a))
            (cartesian-product '((a))))
        (test* "#3"
            '((a) (b))
            (cartesian-product '((a b))))
        (test* "#4"
            '((a) (b) (c))
            (cartesian-product '((a b c))))

        ; (= (length xss) 2) の場合
        (test* "#5"
            '((a b) (a c) (a d))
            (cartesian-product '((a) (b c d))))
        (test* "#6"
            '((a c) (a d)
              (b c) (b d))
            (cartesian-product '((a b) (c d))))
        (test* "#7"
            '((a d) (b d) (c d))
            (cartesian-product '((a b c) (d))))

        ; (= (length xss) 3) の場合
        (test* "#8"
            '((a b d) (a b e) (a b f)
              (a c d) (a c e) (a c f))
            (cartesian-product '((a) (b c) (d e f))))
        (test* "#9"
            '((a b e) (a b f)
              (a c e) (a c f)
              (a d e) (a d f))
            (cartesian-product '((a) (b c d) (e f))))
        (test* "#10"
            '((a c d) (a c e) (a c f)
              (b c d) (b c e) (b c f))
            (cartesian-product '((a b) (c) (d e f))))
        (test* "#11"
            '((a c f) (a d f) (a e f)
              (b c f) (b d f) (b e f))
            (cartesian-product '((a b) (c d e) (f))))
        (test* "#12"
            '((a d e) (a d f)
              (b d e) (b d f)
              (c d e) (c d f))
            (cartesian-product '((a b c) (d) (e f))))
        (test* "#13"
            '((a d f) (a e f)
              (b d f) (b e f)
              (c d f) (c e f))
            (cartesian-product '((a b c) (d e) (f))))))

(main)

