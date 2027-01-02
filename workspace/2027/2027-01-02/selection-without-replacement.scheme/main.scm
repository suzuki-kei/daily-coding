(import
    (scheme base)
    (scheme process-context)
    (scheme write)
    (srfi 13)
    (srfi 27))

(define main
    (lambda ()
        (initialize!)
        (demonstrate 20 0 10)
        (demonstrate 20 10 100)
        (exit 0)))

(define initialize!
    (lambda ()
        (random-source-randomize! default-random-source)))

(define demonstrate
    (lambda (n value-begin value-end)
        (print-xs
            (selection-without-replacement n value-begin value-end))))

(define print-xs
    (lambda (xs)
        (display
            (string-join
                (map number->string xs)
                " "))
        (newline)))

(define selection-without-replacement
    (lambda (n value-begin value-end)
        (define accumulate
            (lambda (x xs n-selected)
                (define end?
                    (lambda ()
                        (or
                            (= n n-selected)
                            (= x value-end))))
                (define selection-probability
                    (lambda ()
                        (let ((n-remaining (- n n-selected))
                              (n-candidates-remaining (- value-end x)))
                            (/ n-remaining n-candidates-remaining))))
                (define should-select?
                    (lambda ()
                        (<=
                            (random-real)
                            (selection-probability))))
                (cond
                    ((end?)
                        (reverse xs))
                    ((should-select?)
                        (accumulate
                            (+ x 1)
                            (cons x xs)
                            (+ n-selected 1)))
                    (else
                        (accumulate
                            (+ x 1)
                            xs
                            n-selected)))))
        (accumulate value-begin '() 0)))

(main)

