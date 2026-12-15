require "test_helper"

class SchemeRepresentationNamesTest < RosettaTest
  track "scheme"

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        (define (shout text) (string-upcase text))
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[string-upcase]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        (define (run count) (increase count))
      SOLUTION
      placeholders: %w[run count],
      unchanged: %w[increase]
    )
  end

  def test_keeps_which_name_is_used
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (add left right) (* left right))
    SOLUTION
      (define (add left right) (* left left))
    DIFFERENT
  end

  def test_renames_case_lambda_parameters
    assert_names(
      <<~SOLUTION,
        (define add (case-lambda ((count) count) ((left right) (+ left right))))
      SOLUTION
      placeholders: %w[add count left right],
      unchanged: %w[case-lambda +]
    )
  end

  def test_renames_curried_definitions
    assert_names(
      <<~SOLUTION,
        (define ((adder amount) number) (+ amount number))
      SOLUTION
      placeholders: %w[adder amount number],
      unchanged: %w[+]
    )
  end

  def test_renames_define_public
    assert_names(
      <<~SOLUTION,
        (define-public (add-one count) (+ count 1))
      SOLUTION
      placeholders: %w[add-one count],
      unchanged: %w[+]
    )
  end

  def test_renames_define_star_parameters
    assert_names(
      <<~SOLUTION,
        (define* (greet name #:optional (greeting "Hello")) (list greeting name))
      SOLUTION
      placeholders: %w[greet name greeting],
      unchanged: %w[list]
    )
  end

  def test_renames_define_values_variables
    assert_names(
      <<~SOLUTION,
        (define-values (quotient remainder) (floor/ 7 2))
      SOLUTION
      placeholders: %w[quotient remainder],
      unchanged: %w[floor/]
    )
  end

  def test_renames_do_variables
    assert_names(
      <<~SOLUTION,
        (do ((index 0 (+ index 1))) ((= index 3)) (display index))
      SOLUTION
      placeholders: %w[index],
      unchanged: %w[display]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        (define (add-one count) (+ count 1))
      SOLUTION
      placeholders: %w[add-one count],
      unchanged: %w[+]
    )
  end

  def test_renames_guard_variables
    assert_names(
      <<~SOLUTION,
        (guard (problem (#t problem)) (raise 'oops))
      SOLUTION
      placeholders: %w[problem],
      unchanged: %w[raise]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        (map (lambda (item) item) items)
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[map]
    )
  end

  def test_renames_lambda_rest_parameters
    assert_names(
      <<~SOLUTION,
        (define show (lambda args (car args)))
      SOLUTION
      placeholders: %w[show args],
      unchanged: %w[car]
    )
  end

  def test_renames_let_star_variables
    assert_names(
      <<~SOLUTION,
        (let* ((count 1) (limit count)) limit)
      SOLUTION
      placeholders: %w[count limit],
      unchanged: %w[let*]
    )
  end

  def test_renames_let_values_variables
    assert_names(
      <<~SOLUTION,
        (let-values (((quotient remainder) (floor/ 7 2))) quotient)
      SOLUTION
      placeholders: %w[quotient remainder],
      unchanged: %w[floor/]
    )
  end

  def test_renames_let_variables
    assert_names(
      <<~SOLUTION,
        (let ((count 1) (limit 2)) (+ count limit))
      SOLUTION
      placeholders: %w[count limit],
      unchanged: %w[+]
    )
  end

  def test_renames_letrec_variables
    assert_names(
      <<~SOLUTION,
        (letrec ((countdown (lambda (count) (countdown count)))) (countdown 1))
      SOLUTION
      placeholders: %w[countdown count],
      unchanged: %w[letrec]
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        (define-syntax swap! (syntax-rules () ((_ left right) (list right left))))
      SOLUTION
      placeholders: %w[swap! left right],
      unchanged: %w[list]
    )
  end

  def test_renames_named_let_variables
    assert_names(
      <<~SOLUTION,
        (let loop ((index 0)) (if (< index 3) (loop (+ index 1)) index))
      SOLUTION
      placeholders: %w[loop index],
      unchanged: %w[<]
    )
  end

  def test_renames_r6rs_record_accessors
    assert_names(
      <<~SOLUTION,
        (define-record-type point (fields (mutable y point-y point-y-set!)))
      SOLUTION
      placeholders: %w[point y point-y point-y-set!],
      unchanged: %w[mutable]
    )
  end

  def test_renames_r6rs_records
    assert_names(
      <<~SOLUTION,
        (define-record-type point (fields x (mutable y)))
      SOLUTION
      placeholders: %w[point x y],
      unchanged: %w[fields mutable]
    )
  end

  def test_renames_receive_variables
    assert_names(
      <<~SOLUTION,
        (receive (name . others) (values 1 2) name)
      SOLUTION
      placeholders: %w[name others],
      unchanged: %w[values]
    )
  end

  def test_renames_record_accessors
    assert_same_representation <<~SOLUTION, <<~SAME
      (define-record-type <point> (make-point x) point? (x point-x))
    SOLUTION
      (define-record-type <point> (make-point x) point? (x get-x))
    SAME
  end

  def test_renames_record_constructors
    assert_same_representation <<~SOLUTION, <<~SAME
      (define-record-type <point> (make-point x) point? (x point-x))
    SOLUTION
      (define-record-type <point> (new-point x) point? (x point-x))
    SAME
  end

  def test_renames_record_fields
    assert_same_representation <<~SOLUTION, <<~SAME
      (define-record-type <point> (make-point x) point? (x point-x))
    SOLUTION
      (define-record-type <point> (make-point left) point? (left point-x))
    SAME
  end

  def test_renames_record_modifiers
    assert_same_representation <<~SOLUTION, <<~SAME
      (define-record-type <point> (make-point x) point? (x point-x set-point-x!))
    SOLUTION
      (define-record-type <point> (make-point x) point? (x point-x change-x!))
    SAME
  end

  def test_renames_record_predicates
    assert_same_representation <<~SOLUTION, <<~SAME
      (define-record-type <point> (make-point x) point? (x point-x))
    SOLUTION
      (define-record-type <point> (make-point x) is-point? (x point-x))
    SAME
  end

  def test_renames_record_types
    assert_same_representation <<~SOLUTION, <<~SAME
      (define-record-type <point> (make-point x) point? (x point-x))
    SOLUTION
      (define-record-type <location> (make-point x) point? (x point-x))
    SAME
  end

  def test_renames_rest_parameters
    assert_names(
      <<~SOLUTION,
        (define (total head . tail) (apply + head tail))
      SOLUTION
      placeholders: %w[total head tail],
      unchanged: %w[apply]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        (define count 0)
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end
end
