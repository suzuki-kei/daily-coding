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
                (cond
                    ((null? xss)
                        '(()))
                (else
                    (let ((yss (cartesian-product (cdr xss))))
                        (apply
                            append
                            (map
                                (lambda (x)
                                    (map
                                        (lambda (ys)
                                            (cons x ys))
                                        yss))
                                (car xss))))))))

    )
)

