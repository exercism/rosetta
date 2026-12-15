require "test_helper"

class EmacsLispRepresentationNamesTest < RosettaTest
  track "emacs-lisp"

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

  def test_keeps_quoted_symbols_that_the_solution_does_not_define
    assert_names(
      <<~SOLUTION,
        (defun run () (make-instance 'shape))
      SOLUTION
      placeholders: %w[run],
      unchanged: %w[make-instance shape]
    )
  end

  def test_keeps_symbols_that_are_only_assigned
    assert_names(
      <<~SOLUTION,
        (defun run () (setq total nil))
      SOLUTION
      placeholders: %w[run],
      unchanged: %w[setq total]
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

  def test_renames_cl_defun_parameters
    assert_names(
      <<~SOLUTION,
        (cl-defun greet (name) name)
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[cl-defun]
    )
  end

  def test_renames_cl_flet_functions
    assert_names(
      <<~SOLUTION,
        (cl-flet ((helper (count) count)) (helper 1))
      SOLUTION
      placeholders: %w[helper count],
      unchanged: %w[cl-flet]
    )
  end

  def test_renames_cl_labels_functions
    assert_names(
      <<~SOLUTION,
        (cl-labels ((countdown (count) (countdown count))) (countdown 1))
      SOLUTION
      placeholders: %w[countdown count],
      unchanged: %w[cl-labels]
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

  def test_renames_condition_case_variables
    assert_names(
      <<~SOLUTION,
        (condition-case problem (parse) (error problem))
      SOLUTION
      placeholders: %w[problem],
      unchanged: %w[condition-case error]
    )
  end

  def test_renames_defalias
    assert_names(
      <<~SOLUTION,
        (defalias 'shorter 'longer)
      SOLUTION
      placeholders: %w[shorter],
      unchanged: %w[defalias]
    )
  end

  def test_renames_defconst
    assert_names(
      <<~SOLUTION,
        (defconst limit 3)
      SOLUTION
      placeholders: %w[limit],
      unchanged: %w[defconst]
    )
  end

  def test_renames_defcustom
    assert_names(
      <<~SOLUTION,
        (defcustom limit 3 "How many.")
      SOLUTION
      placeholders: %w[limit],
      unchanged: %w[defcustom]
    )
  end

  def test_renames_define_error
    assert_names(
      <<~SOLUTION,
        (define-error 'bad-input "Bad input")
      SOLUTION
      placeholders: %w[bad-input],
      unchanged: %w[define-error]
    )
  end

  def test_renames_defsubst
    assert_names(
      <<~SOLUTION,
        (defsubst add-one () 1)
      SOLUTION
      placeholders: %w[add-one],
      unchanged: %w[defsubst]
    )
  end

  def test_renames_defvar
    assert_names(
      <<~SOLUTION,
        (defvar count 0)
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[defvar]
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

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        (defun add-one (count) (+ count 1))
      SOLUTION
      placeholders: %w[add-one count],
      unchanged: %w[+]
    )
  end

  def test_renames_generic_functions
    assert_names(
      <<~SOLUTION,
        (cl-defgeneric area (shape))
      SOLUTION
      placeholders: %w[area shape],
      unchanged: %w[cl-defgeneric]
    )
  end

  def test_renames_if_let_variables
    assert_names(
      <<~SOLUTION,
        (if-let (count (find)) count)
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[if-let]
    )
  end

  def test_renames_keyword_arguments_with_other_keywords
    assert_names(
      <<~SOLUTION,
        (cl-defun greet (&key ((:who name) "you")) name)
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[&key]
    )
  end

  def test_renames_keyword_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        (cl-defun greet (&key (name "you")) name)
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[&key]
    )
  end

  def test_renames_keyword_parameters
    assert_names(
      <<~SOLUTION,
        (cl-defun greet (&key name) name)
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[&key]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        (mapcar (lambda (item) item) items)
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[mapcar]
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

  def test_renames_let_variables_without_values
    assert_names(
      <<~SOLUTION,
        (let (count) count)
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[let]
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

  def test_renames_loop_destructuring_variables
    assert_names(
      <<~SOLUTION,
        (cl-loop for (name . price) in pairs collect name)
      SOLUTION
      placeholders: %w[name price],
      unchanged: %w[cl-loop]
    )
  end

  def test_renames_loop_into_variables
    assert_names(
      <<~SOLUTION,
        (cl-loop for item in items collect item into found finally return found)
      SOLUTION
      placeholders: %w[item found],
      unchanged: %w[cl-loop]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        (cl-loop for item in items collect item)
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[cl-loop collect]
    )
  end

  def test_renames_loop_with_variables
    assert_names(
      <<~SOLUTION,
        (cl-loop with total = 0 for item in items do (setq total (+ total item)))
      SOLUTION
      placeholders: %w[total item],
      unchanged: %w[setq]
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
        (cl-defmethod area ((shape square)) shape)
      SOLUTION
      placeholders: %w[area shape],
      unchanged: %w[cl-defmethod]
    )
  end

  def test_renames_methods_with_qualifiers
    assert_names(
      <<~SOLUTION,
        (cl-defmethod area :before ((shape square)) shape)
      SOLUTION
      placeholders: %w[area shape],
      unchanged: %w[cl-defmethod]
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

  def test_renames_quoted_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        (defun two-fer () 1)
        (provide 'two-fer)
      SOLUTION
      placeholders: %w[two-fer],
      unchanged: %w[provide]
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

  def test_renames_seq_let_variables
    assert_names(
      <<~SOLUTION,
        (seq-let (name price) pair name)
      SOLUTION
      placeholders: %w[name price],
      unchanged: %w[seq-let]
    )
  end

  def test_renames_structs_and_slots
    assert_names(
      <<~SOLUTION,
        (cl-defstruct point x (y 0))
      SOLUTION
      placeholders: %w[point x y],
      unchanged: %w[cl-defstruct]
    )
  end

  def test_renames_supplied_flags
    assert_names(
      <<~SOLUTION,
        (cl-defun greet (&key (name "you" name-given)) name-given)
      SOLUTION
      placeholders: %w[greet name name-given],
      unchanged: %w[&key]
    )
  end

  def test_renames_when_let_star_variables
    assert_names(
      <<~SOLUTION,
        (when-let* ((count (find))) count)
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[when-let*]
    )
  end
end
