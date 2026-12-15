require "test_helper"

class CommonLispRepresentationOrderTest < RosettaTest
  track "common-lisp"

  def test_keeps_the_order_of_forms
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defvar *left* 1)
      (defvar *right* 2)
    SOLUTION
      (defvar *right* 2)
      (defvar *left* 1)
    DIFFERENT
  end

  def test_sorts_defpackage_options
    assert_same_representation <<~SOLUTION, <<~SAME
      (defpackage :shop (:shadow :count) (:nicknames :store))
    SOLUTION
      (defpackage :shop (:nicknames :store) (:shadow :count))
    SAME
  end
end
