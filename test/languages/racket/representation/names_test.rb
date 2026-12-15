require "test_helper"

class RacketRepresentationNamesTest < RosettaTest
  track "racket"

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        (define (shout text) (string-upcase text))
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[string-upcase]
    )
  end

  def test_keeps_names_in_quoted_patterns
    assert_names(
      <<~SOLUTION,
        (match pair ['(first second) #t])
      SOLUTION
      placeholders: %w[],
      unchanged: %w[first second]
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

  def test_keeps_parent_structs
    assert_names(
      <<~SOLUTION,
        (struct point3 point (z))
      SOLUTION
      placeholders: %w[point3 z],
      unchanged: %w[point]
    )
  end

  def test_keeps_the_names_of_patterns
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (match items [(list name _) name])
    SOLUTION
      (match items [(cons name _) name])
    DIFFERENT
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
        (define add (case-lambda [(count) count] [(left right) (+ left right)]))
      SOLUTION
      placeholders: %w[add count left right],
      unchanged: %w[case-lambda +]
    )
  end

  def test_renames_class_fields
    assert_names(
      <<~SOLUTION,
        (define shape (class object% (init-field side [name "shape"]) (super-new)))
      SOLUTION
      placeholders: %w[shape side name],
      unchanged: %w[class]
    )
  end

  def test_renames_class_methods
    assert_names(
      <<~SOLUTION,
        (class object% (define/public (area) 1))
      SOLUTION
      placeholders: %w[area],
      unchanged: %w[define/public]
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

  def test_renames_define_values_variables
    assert_names(
      <<~SOLUTION,
        (define-values (quotient remainder) (quotient/remainder 7 2))
      SOLUTION
      placeholders: %w[quotient remainder],
      unchanged: %w[quotient/remainder]
    )
  end

  def test_renames_do_variables
    assert_names(
      <<~SOLUTION,
        (do ([index 0 (+ index 1)]) ((= index 3)) (displayln index))
      SOLUTION
      placeholders: %w[index],
      unchanged: %w[displayln]
    )
  end

  def test_renames_escape_continuations
    assert_names(
      <<~SOLUTION,
        (let/ec return (return 1))
      SOLUTION
      placeholders: %w[return],
      unchanged: %w[let/ec]
    )
  end

  def test_renames_for_fold_variables
    assert_names(
      <<~SOLUTION,
        (for/fold ([total 0]) ([item items]) (+ total item))
      SOLUTION
      placeholders: %w[total item],
      unchanged: %w[for/fold]
    )
  end

  def test_renames_for_variables_after_keywords
    assert_names(
      <<~SOLUTION,
        (for/list ([item items] #:when (odd? item)) item)
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[for/list odd?]
    )
  end

  def test_renames_for_variables_that_hold_pairs
    assert_names(
      <<~SOLUTION,
        (for ([(key value) table]) key)
      SOLUTION
      placeholders: %w[key value],
      unchanged: %w[for]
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

  def test_renames_greek_lambda_parameters
    assert_names(
      <<~SOLUTION,
        (map (λ (item) item) items)
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[map]
    )
  end

  def test_renames_keyword_parameters
    assert_names(
      <<~SOLUTION,
        (define (greet name #:by [greeting "Hello"]) (list greeting name))
      SOLUTION
      placeholders: %w[greet name greeting],
      unchanged: %w[list]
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
        (let* ([count 1] [limit count]) limit)
      SOLUTION
      placeholders: %w[count limit],
      unchanged: %w[let*]
    )
  end

  def test_renames_let_values_variables
    assert_names(
      <<~SOLUTION,
        (let-values ([(quotient remainder) (quotient/remainder 7 2)]) quotient)
      SOLUTION
      placeholders: %w[quotient remainder],
      unchanged: %w[quotient/remainder]
    )
  end

  def test_renames_let_variables
    assert_names(
      <<~SOLUTION,
        (let ([count 1] [limit 2]) (+ count limit))
      SOLUTION
      placeholders: %w[count limit],
      unchanged: %w[+]
    )
  end

  def test_renames_letrec_variables
    assert_names(
      <<~SOLUTION,
        (letrec ([countdown (lambda (count) (countdown count))]) (countdown 1))
      SOLUTION
      placeholders: %w[countdown count],
      unchanged: %w[letrec]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        (for ([item items]) (displayln item))
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[displayln]
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        (define-syntax-rule (swap! left right) (list right left))
      SOLUTION
      placeholders: %w[swap! left right],
      unchanged: %w[list]
    )
  end

  def test_renames_match_define_variables
    assert_names(
      <<~SOLUTION,
        (match-define (cons name price) pair)
      SOLUTION
      placeholders: %w[name price],
      unchanged: %w[match-define cons]
    )
  end

  def test_renames_match_lambda_variables
    assert_names(
      <<~SOLUTION,
        (match-lambda [(cons name price) name])
      SOLUTION
      placeholders: %w[name price],
      unchanged: %w[match-lambda cons]
    )
  end

  def test_renames_match_let_variables
    assert_names(
      <<~SOLUTION,
        (match-let ([(cons name price) pair]) name)
      SOLUTION
      placeholders: %w[name price],
      unchanged: %w[match-let cons]
    )
  end

  def test_renames_match_variables_in_nested_patterns
    assert_names(
      <<~SOLUTION,
        (match items [(list name (? number? price)) name])
      SOLUTION
      placeholders: %w[name price],
      unchanged: %w[match number?]
    )
  end

  def test_renames_match_variables
    assert_names(
      <<~SOLUTION,
        (match pair [(cons name price) name])
      SOLUTION
      placeholders: %w[name price],
      unchanged: %w[match cons]
    )
  end

  def test_renames_named_let_variables
    assert_names(
      <<~SOLUTION,
        (let loop ([index 0]) (if (< index 3) (loop (+ index 1)) index))
      SOLUTION
      placeholders: %w[loop index],
      unchanged: %w[<]
    )
  end

  def test_renames_optional_parameters
    assert_names(
      <<~SOLUTION,
        (define (greet name [greeting "Hello"]) (list greeting name))
      SOLUTION
      placeholders: %w[greet name greeting],
      unchanged: %w[list]
    )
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

  def test_renames_struct_fields
    assert_names(
      <<~SOLUTION,
        (struct point (x [y #:mutable]))
      SOLUTION
      placeholders: %w[point x y],
      unchanged: %w[struct]
    )
  end

  def test_renames_structs
    assert_names(
      <<~SOLUTION,
        (struct point (x))
      SOLUTION
      placeholders: %w[point x],
      unchanged: %w[struct]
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
