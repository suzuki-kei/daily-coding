(import
    (scheme base)
    (scheme process-context)
    (scheme write)
    (srfi 1)
    (srfi 8)
    (srfi 13)
    (srfi 27)
    (srfi 28))

(define main
    (lambda ()
        (initialize)
        (demonstrate)
        0))

(define initialize
    (lambda ()
        (random-source-randomize! default-random-source)))

(define demonstrate
    (lambda ()
        (let ((xs (generate-random-values 20 10 100)))
            (print-xs xs)
            (print-xs (merge-sort xs)))))

(define generate-random-values
    (lambda (n value-begin value-end)
        (map
            (lambda (_)
                (random-range value-begin value-end))
            (iota n))))

(define random-range
    (lambda (begin end)
        (+
            (random-integer
                (- end begin))
            begin)))

(define print-xs
    (lambda (xs)
        (display
            (format
                "~a (~a)~%"
                (xs->string " " xs)
                (xs->sorted-label xs)))))

(define xs->string
    (lambda (separator xs)
        (string-join
            (map number->string xs)
            separator)))

(define xs->sorted-label
    (lambda (xs)
        (cond
            ((sorted? xs)
                "sorted")
            (else
                "not sorted"))))

(define sorted?
    (lambda (xs)
        (cond
            ((null? xs)
                #t)
            ((null? (cdr xs))
                #t)
            ((> (car xs) (cadr xs))
                #f)
            (else
                (sorted? (cdr xs))))))

(define merge-sort
    (lambda (xs)
        (cond
            ((null? xs)
                '())
            ((null? (cdr xs))
                (list (car xs)))
            (else
                (receive
                    (left-xs right-xs)
                    (split xs)
                    (merge
                        (merge-sort left-xs)
                        (merge-sort right-xs)))))))

(define split
    (lambda (xs)
        (define accumulate
            (lambda (slow fast xs)
                (cond
                    ((null? fast)
                        (values
                            (reverse xs)
                            slow))
                    ((null? (cdr fast))
                        (accumulate
                            (cdr slow)
                            (cdr fast)
                            (cons (car slow) xs)))
                    (else
                        (accumulate
                            (cdr slow)
                            (cddr fast)
                            (cons (car slow) xs))))))
        (accumulate xs xs '())))

(define merge
    (lambda (xs ys)
        (define accumulate
            (lambda (xs ys merged)
                (cond
                    ((or (null? xs) (null? ys))
                        (append
                            (reverse merged)
                            xs
                            ys))
                    ((<= (car xs) (car ys))
                        (accumulate
                            (cdr xs)
                            ys
                            (cons (car xs) merged)))
                    (else
                        (accumulate
                            xs
                            (cdr ys)
                            (cons (car ys) merged))))))
        (accumulate xs ys '())))

(exit
    (main))

