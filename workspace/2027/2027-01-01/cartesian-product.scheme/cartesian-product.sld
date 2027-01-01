(define-library (cartesian-product)

    (export
        cartesian-product
    )

    (import
        (scheme base)
    )

    (begin

        (define cartesian-product
            (lambda (xss)
                (define flatten
                    (lambda (xss)
                        (apply append xss)))
                (define prepend-all
                    (lambda (x yss)
                        (map
                            (lambda (ys)
                                (cons x ys))
                            yss)))
                (define combine
                    (lambda (xs yss)
                        (flatten
                            (map
                                (lambda (x)
                                    (prepend-all x yss))
                                xs))))
                (cond
                    ((null? xss)
                        '(()))
                (else
                    (combine
                        (car xss)
                        (cartesian-product (cdr xss)))))))

    )
)

