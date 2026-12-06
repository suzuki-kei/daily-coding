(import
    (scheme base)
    (scheme process-context)
    (scheme write)
    (srfi 28)
    (srfi 128))

(define main
    (lambda ()
        (define compare
            (lambda (person1 person2)
                (display
                    (format
                        "(=? person-comparator ~a ~a) => ~a~%"
                        (person->name person1)
                        (person->name person2)
                        (=? person-comparator person1 person2)))))
        (let ((taro (make-person "taro" 10))
              (jiro (make-person "jiro" 10))
              (hanako (make-person "hanako" 10)))
            (compare taro taro)
            (compare taro jiro)
            (compare taro hanako))
        0))

(define-record-type <person>
    (make-person name age)
    person?
    (name person->name)
    (age person->age))

(define person->list
    (lambda (person)
        (map
            (lambda (getter)
                (getter person))
            (list
                person->name
                person->age))))

(define person=?
    (lambda (person1 person2)
        (equal?
            (person->list person1)
            (person->list person2))))

(define person-hash
    (lambda (person)
        (default-hash
            (person->list person))))

(define person-comparator
    ;(make-comparator
    ;    type-test
    ;    equality
    ;    ordering
    ;    hash)
    (make-comparator
        person?
        person=?
        #f
        person-hash))

(exit
    (main))

