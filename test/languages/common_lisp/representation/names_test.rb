require "test_helper"

class CommonLispRepresentationNamesTest < RosettaTest
  track "common-lisp"

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        (defun add-one (count) (car count))
      SOLUTION
      placeholders: %w[add-one count],
      unchanged: %w[car]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        (defun run (count) (increase count))
      SOLUTION
      placeholders: %w[run count],
      unchanged: %w[increase]
    )
  end

  def test_keeps_struct_accessor_names
    assert_names(
      <<~SOLUTION,
        (defstruct point x y)
        (point-x origin)
      SOLUTION
      placeholders: %w[point x y],
      unchanged: %w[point-x]
    )
  end

  def test_renames_accessors
    assert_names(
      <<~SOLUTION,
        (defclass shape () ((side :accessor side)))
      SOLUTION
      placeholders: %w[shape side],
      unchanged: %w[defclass]
    )
  end

  def test_renames_aux_variables
    assert_names(
      <<~SOLUTION,
        (defun area (side &aux (square (* side side))) square)
      SOLUTION
      placeholders: %w[area side square],
      unchanged: %w[*]
    )
  end

  def test_renames_classes_and_slots
    assert_names(
      <<~SOLUTION,
        (defclass shape () ((side :initarg :side)))
      SOLUTION
      placeholders: %w[shape side],
      unchanged: %w[defclass]
    )
  end

  def test_renames_defparameter_and_defconstant
    assert_names(
      <<~SOLUTION,
        (defparameter *limit* 3)
        (defconstant +size+ 4)
      SOLUTION
      placeholders: %w[*limit* +size+],
      unchanged: %w[defparameter defconstant]
    )
  end

  def test_renames_destructuring_bind_variables
    assert_names(
      <<~SOLUTION,
        (destructuring-bind (name price) pair name)
      SOLUTION
      placeholders: %w[name price],
      unchanged: %w[destructuring-bind]
    )
  end

  def test_renames_dolist_variables
    assert_names(
      <<~SOLUTION,
        (dolist (item items) (print item))
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[print]
    )
  end

  def test_renames_dotimes_variables
    assert_names(
      <<~SOLUTION,
        (dotimes (index 3) (print index))
      SOLUTION
      placeholders: %w[index],
      unchanged: %w[print]
    )
  end

  def test_renames_flet_functions
    assert_names(
      <<~SOLUTION,
        (flet ((helper (count) count)) (helper 1))
      SOLUTION
      placeholders: %w[helper count],
      unchanged: %w[flet]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        (defun add-one (count) (+ count 1))
      SOLUTION
      placeholders: %w[add-one count],
      unchanged: %w[+]
    )
  end

  def test_renames_global_variables
    assert_names(
      <<~SOLUTION,
        (defvar *count* 0)
        (incf *count*)
      SOLUTION
      placeholders: %w[*count*],
      unchanged: %w[incf]
    )
  end

  def test_renames_handler_case_variables
    assert_names(
      <<~SOLUTION,
        (handler-case (parse) (error (problem) problem))
      SOLUTION
      placeholders: %w[problem],
      unchanged: %w[error]
    )
  end

  def test_renames_keyword_parameters_with_other_keywords
    assert_names(
      <<~SOLUTION,
        (defun greet (&key ((:who name) "you")) name)
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[&key]
    )
  end

  def test_renames_keyword_parameters
    assert_names(
      <<~SOLUTION,
        (defun greet (&key name) name)
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[&key]
    )
  end

  def test_renames_keywords_with_the_same_name_as_symbols
    assert_names(
      <<~SOLUTION,
        (defun twofer () (list :twofer (quote twofer)))
      SOLUTION
      placeholders: %w[twofer],
      unchanged: %w[list]
    )
  end

  def test_renames_labels_functions
    assert_names(
      <<~SOLUTION,
        (labels ((countdown (count) (countdown count))) (countdown 1))
      SOLUTION
      placeholders: %w[countdown count],
      unchanged: %w[labels]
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

  def test_renames_let_variables
    assert_names(
      <<~SOLUTION,
        (let ((count 1) (limit 2)) (+ count limit))
      SOLUTION
      placeholders: %w[count limit],
      unchanged: %w[+]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        (loop for item in items collect item)
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[loop collect]
    )
  end

  def test_renames_loop_with_variables
    assert_names(
      <<~SOLUTION,
        (loop with total = 0 for item in items do (incf total item))
      SOLUTION
      placeholders: %w[total item],
      unchanged: %w[incf]
    )
  end

  def test_renames_macros_and_parameters
    assert_names(
      <<~SOLUTION,
        (defmacro twice (form) `(progn ,form ,form))
      SOLUTION
      placeholders: %w[twice form],
      unchanged: %w[progn]
    )
  end

  def test_renames_methods_and_specialised_parameters
    assert_names(
      <<~SOLUTION,
        (defmethod area ((shape square)) shape)
      SOLUTION
      placeholders: %w[area shape],
      unchanged: %w[square]
    )
  end

  def test_renames_multiple_value_bind_variables
    assert_names(
      <<~SOLUTION,
        (multiple-value-bind (quotient remainder) (floor 7 2) quotient)
      SOLUTION
      placeholders: %w[quotient remainder],
      unchanged: %w[floor]
    )
  end

  def test_renames_optional_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        (defun greet (&optional (name "you")) name)
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[&optional]
    )
  end

  def test_renames_optional_parameters
    assert_names(
      <<~SOLUTION,
        (defun greet (&optional name) name)
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[&optional]
    )
  end

  def test_renames_package_names
    assert_names(
      <<~SOLUTION,
        (defpackage :two-fer)
        (in-package :two-fer)
      SOLUTION
      placeholders: %w[two-fer],
      unchanged: %w[in-package]
    )
  end

  def test_renames_readers_and_writers
    assert_names(
      <<~SOLUTION,
        (defclass shape () ((side :reader side :writer set-side)))
      SOLUTION
      placeholders: %w[shape side set-side],
      unchanged: %w[defclass]
    )
  end

  def test_renames_rest_parameters
    assert_names(
      <<~SOLUTION,
        (defun total (&rest numbers) (apply (function +) numbers))
      SOLUTION
      placeholders: %w[total numbers],
      unchanged: %w[apply]
    )
  end

  def test_renames_setf_functions
    assert_names(
      <<~SOLUTION,
        (defun (setf width) (value box) (setf (car box) value))
      SOLUTION
      placeholders: %w[width value box],
      unchanged: %w[setf car]
    )
  end

  def test_renames_struct_slots
    assert_names(
      <<~SOLUTION,
        (defstruct point x (y 0))
      SOLUTION
      placeholders: %w[point x y],
      unchanged: %w[defstruct]
    )
  end

  def test_renames_structs
    assert_names(
      <<~SOLUTION,
        (defstruct point x (y 0))
      SOLUTION
      placeholders: %w[point x y],
      unchanged: %w[defstruct]
    )
  end

  def test_renames_supplied_flags
    assert_names(
      <<~SOLUTION,
        (defun greet (&optional (name "you" name-given)) name-given)
      SOLUTION
      placeholders: %w[greet name name-given],
      unchanged: %w[&optional]
    )
  end
end
