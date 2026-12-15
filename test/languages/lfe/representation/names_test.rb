require "test_helper"

class LFERepresentationNamesTest < RosettaTest
  track "lfe"

  def test_keeps_functions_called_inside_catch
    assert_names(
      <<~SOLUTION,
        (defun safe (count) (catch (risky count)))
      SOLUTION
      placeholders: %w[safe count],
      unchanged: %w[risky catch]
    )
  end

  def test_keeps_functions_the_solution_does_not_define
    assert_names(
      <<~SOLUTION,
        (defun total (items) (sum items))
      SOLUTION
      placeholders: %w[total items],
      unchanged: %w[sum]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        (defun biggest (items) (lists:max items))
      SOLUTION
      placeholders: %w[biggest items],
      unchanged: %w[lists max]
    )
  end

  def test_keeps_record_function_names
    assert_names(
      <<~SOLUTION,
        (defrecord robot direction)
        (defun make () (make-robot direction (quote north)))
      SOLUTION
      placeholders: %w[robot direction make],
      unchanged: %w[make-robot]
    )
  end

  def test_renames_atoms_that_are_function_names
    assert_names(
      <<~SOLUTION,
        (defun start () (spawn 'start))
      SOLUTION
      placeholders: %w[start],
      unchanged: %w[spawn]
    )
  end

  def test_renames_comprehension_variables
    assert_names(
      <<~SOLUTION,
        (defun big (pairs) (lc ((<- (tuple name count) pairs) (> count 1)) name))
      SOLUTION
      placeholders: %w[big pairs name count],
      unchanged: %w[lc >]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        (defun safe () (try (run) (catch ((tuple class reason stack) reason))))
      SOLUTION
      placeholders: %w[safe class reason stack],
      unchanged: %w[try catch]
    )
  end

  def test_renames_fletrec_functions
    assert_names(
      <<~SOLUTION,
        (defun count-down (start) (fletrec ((loop (count) (loop (- count 1)))) (loop start)))
      SOLUTION
      placeholders: %w[count-down start loop count],
      unchanged: %w[fletrec -]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        (defun leap-year (year) (rem year 4))
      SOLUTION
      placeholders: %w[leap-year year],
      unchanged: %w[rem]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        (defun doubler () (lambda (count) (* count 2)))
      SOLUTION
      placeholders: %w[doubler count],
      unchanged: %w[lambda]
    )
  end

  def test_renames_letrec_functions
    assert_names(
      <<~SOLUTION,
        (defun run () (letrec-function ((count (lambda (items) items))) (count (list))))
      SOLUTION
      placeholders: %w[run count items],
      unchanged: %w[letrec-function list]
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        (defmacro twice (value) `(* ,value 2))
      SOLUTION
      placeholders: %w[twice value],
      unchanged: %w[*]
    )
  end

  def test_renames_match_lambda_variables
    assert_names(
      <<~SOLUTION,
        (defun adder () (match-lambda (((tuple key value) sum) (+ value sum))))
      SOLUTION
      placeholders: %w[adder key value sum],
      unchanged: %w[match-lambda +]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        (defmodule leap)
      SOLUTION
      placeholders: %w[leap],
      unchanged: %w[]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        (defun add (left right) (+ left right))
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[+]
    )
  end

  def test_renames_records_and_fields
    assert_names(
      <<~SOLUTION,
        (defrecord robot direction (position 0))
      SOLUTION
      placeholders: %w[robot direction position],
      unchanged: %w[defrecord]
    )
  end

  def test_renames_variables_in_binary_patterns
    assert_names(
      <<~SOLUTION,
        (defun split (((binary (head (size 8)) (rest binary))) (list head rest)))
      SOLUTION
      placeholders: %w[split head rest],
      unchanged: %w[binary size]
    )
  end

  def test_renames_variables_in_case_clauses
    assert_names(
      <<~SOLUTION,
        (defun check (result) (case result ((tuple (quote ok) value) value) (_ 0)))
      SOLUTION
      placeholders: %w[check result value],
      unchanged: %w[case]
    )
  end

  def test_renames_variables_in_function_clauses
    assert_names(
      <<~SOLUTION,
        (defun total
          ((() sum) sum)
          (((cons item rest) sum) (total rest (+ item sum))))
      SOLUTION
      placeholders: %w[total sum item rest],
      unchanged: %w[+]
    )
  end

  def test_renames_variables_in_let_bindings
    assert_names(
      <<~SOLUTION,
        (defun double (count) (let ((twice (* count 2))) twice))
      SOLUTION
      placeholders: %w[double count twice],
      unchanged: %w[let]
    )
  end

  def test_renames_variables_in_let_star_bindings
    assert_names(
      <<~SOLUTION,
        (defun double (count) (let* ((twice (* count 2))) twice))
      SOLUTION
      placeholders: %w[double count twice],
      unchanged: %w[let*]
    )
  end

  def test_renames_variables_of_conds
    assert_names(
      <<~SOLUTION,
        (defun first (items) (cond ((?= (cons head _) items) head)))
      SOLUTION
      placeholders: %w[first items head],
      unchanged: %w[cond]
    )
  end

  def test_renames_variables_of_receive_clauses
    assert_names(
      <<~SOLUTION,
        (defun wait () (receive ((tuple from message) message) (after 100 (quote timeout))))
      SOLUTION
      placeholders: %w[wait from message],
      unchanged: %w[receive]
    )
  end
end
