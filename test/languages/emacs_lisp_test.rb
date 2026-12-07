require "test_helper"

# Tests Rosetta as a whole on Emacs Lisp solutions. The tests of each stage
# are in test/languages/emacs_lisp/.
class EmacsLispTest < RosettaTest
  track "emacs-lisp"

  def test_imports_are_dropped_at_the_top_level_and_in_forms_that_keep_it
    assert_same_representation "(require 'cl-lib)\n(defun f () 1)", "(defun f () 1)"
    assert_same_representation "(eval-when-compile (require 'cl-lib))\n(defun f () 1)",
      "(eval-when-compile)\n(defun f () 1)"
    assert_same_representation "(progn (require 'subr-x) (defun f () 1))", "(progn (defun f () 1))"
  end

  def test_code_that_looks_like_an_import_is_kept_elsewhere
    refute_same_representation "(defun f () '(require cl-lib))", "(defun f () '(require subr-x))"
    refute_same_representation "(defmacro m (x) `(require ,x))", "(defmacro m (x) `(require ,x ,x))"
    refute_same_representation "(defun f () (require 'cl-lib) 1)", "(defun f () (require 'subr-x) 1)"
  end
end
