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
        (test* "#1"
            '(())
            (cartesian-product '()))
        (test* "#2"
            '((a))
            (cartesian-product '((a))))
        (test* "#3"
            '((a) (b))
            (cartesian-product '((a b))))
        (test* "#4"
            '((a) (b) (c))
            (cartesian-product '((a b c))))
        (test* "#5"
            '((a c) (a d) (b c) (b d))
            (cartesian-product '((a b) (c d))))
        (test* "#6"
            '((a c d) (a c e) (a c f) (b c d) (b c e) (b c f))
            (cartesian-product '((a b) (c) (d e f))))))

(main)

