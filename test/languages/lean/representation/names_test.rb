require "test_helper"

class LeanRepresentationNamesTest < RosettaTest
  track "lean"

  def test_renames_definitions_and_parameters
    assert_names(
      <<~SOLUTION,
        def add (left right : Nat) : Nat := left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[Nat]
    )
  end

  def test_renames_implicit_binders
    assert_names(
      <<~SOLUTION,
        def first {item : Type} (items : List item) : Option item := items.head?
      SOLUTION
      placeholders: %w[first item items],
      unchanged: %w[Type List Option]
    )
  end

  def test_renames_instance_binders
    assert_names(
      <<~SOLUTION,
        def same {item : Type} [inst : BEq item] (left right : item) : Bool := left == right
      SOLUTION
      placeholders: %w[same item inst left right],
      unchanged: %w[BEq Bool]
    )
  end

  def test_renames_let_variables
    assert_names(
      <<~SOLUTION,
        def total : Nat :=
          let count := 1
          count + 1
      SOLUTION
      placeholders: %w[total count],
      unchanged: %w[Nat]
    )
  end

  def test_renames_local_functions_in_let
    assert_names(
      <<~SOLUTION,
        def total : Nat :=
          let double n := n + n
          double 2
      SOLUTION
      placeholders: %w[total double n],
      unchanged: %w[Nat]
    )
  end

  def test_renames_local_functions
    assert_names(
      <<~SOLUTION,
        def total (limit : Nat) : Nat := go limit
        where
          go (count : Nat) : Nat := count
      SOLUTION
      placeholders: %w[total limit go count],
      unchanged: %w[Nat]
    )
  end

  def test_renames_match_variables
    assert_names(
      <<~SOLUTION,
        def head (items : List Nat) : Nat :=
          match items with
          | first :: rest => first
          | [] => 0
      SOLUTION
      placeholders: %w[head items first rest],
      unchanged: %w[List Nat]
    )
  end

  def test_renames_patterns_in_parameters
    assert_names(
      <<~SOLUTION,
        def pred : Nat -> Nat
          | 0 => 0
          | count + 1 => count
      SOLUTION
      placeholders: %w[pred count],
      unchanged: %w[Nat]
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        def copy (items : List Nat) : List Nat :=
          match items with
          | whole@(first :: rest) => whole
          | [] => []
      SOLUTION
      placeholders: %w[copy items whole first rest],
      unchanged: %w[List Nat]
    )
  end

  def test_renames_names_in_for
    assert_names(
      <<~SOLUTION,
        def total (items : List Nat) : Nat := Id.run do
          let mut sum := 0
          for item in items do
            sum := sum + item
          return sum
      SOLUTION
      placeholders: %w[total items sum item],
      unchanged: %w[run List Nat]
    )
  end

  def test_renames_names_in_fun
    assert_names(
      <<~SOLUTION,
        def double : Nat -> Nat := fun count => count + count
      SOLUTION
      placeholders: %w[double count],
      unchanged: %w[Nat]
    )
  end

  def test_renames_names_in_have
    assert_names(
      <<~SOLUTION,
        theorem positive (count : Nat) : count + 1 > 0 :=
          have fact : count + 1 > 0 := Nat.succ_pos count
          fact
      SOLUTION
      placeholders: %w[positive count fact],
      unchanged: %w[Nat]
    )
  end

  def test_renames_names_in_subtypes
    assert_names(
      <<~SOLUTION,
        def Small := { count : Nat // count < 10 }
      SOLUTION
      placeholders: %w[Small count],
      unchanged: %w[Nat]
    )
  end

  def test_renames_proof_names
    assert_names(
      <<~SOLUTION,
        theorem positive (count : Nat) (h : count > 0) : count > 0 := h
      SOLUTION
      placeholders: %w[positive count h],
      unchanged: %w[Nat]
    )
  end

  def test_renames_names_inside_tactics
    assert_names(
      <<~SOLUTION,
        def helper (count : Nat) : Nat := count + 1
        theorem helper_one : helper 1 = 2 := by simp [helper]
      SOLUTION
      placeholders: %w[helper count helper_one],
      unchanged: %w[simp]
    )
  end

  def test_renames_variables_in_quotation_patterns
    assert_names(
      <<~SOLUTION,
        syntax "double " term : term
        macro_rules
          | `(double $x) => `($x + $x)
      SOLUTION
      placeholders: %w[x],
      unchanged: %w[double]
    )
  end

  def test_renames_inductive_types_and_constructors
    assert_names(
      <<~SOLUTION,
        inductive Color where
          | red
          | green
      SOLUTION
      placeholders: %w[Color red green],
      unchanged: []
    )
  end

  def test_renames_names_with_a_leading_dot
    assert_names(
      <<~SOLUTION,
        inductive Color
          | red
        def paint : Color := .red
      SOLUTION
      placeholders: %w[Color red paint],
      unchanged: []
    )
  end

  def test_renames_structures_and_fields
    assert_names(
      <<~SOLUTION,
        structure Clock where
          hours : Nat
          minutes : Nat
      SOLUTION
      placeholders: %w[Clock hours minutes],
      unchanged: %w[Nat]
    )
  end

  def test_renames_structure_constructors
    assert_names(
      <<~SOLUTION,
        structure Clock where
          make ::
          hours : Nat
      SOLUTION
      placeholders: %w[Clock make hours],
      unchanged: %w[Nat]
    )
  end

  def test_renames_the_namespaces_of_definitions
    assert_names(
      <<~SOLUTION,
        structure Clock where
          hours : Nat
        def Clock.add (clock : Clock) : Nat := clock.hours
      SOLUTION
      placeholders: %w[Clock hours add clock],
      unchanged: %w[Nat]
    )
  end

  def test_renames_instances
    assert_names(
      <<~SOLUTION,
        instance instClock : Inhabited Nat := ⟨0⟩
      SOLUTION
      placeholders: %w[instClock],
      unchanged: %w[Inhabited Nat]
    )
  end

  def test_renames_library_methods_that_an_instance_implements
    assert_names(
      <<~SOLUTION,
        instance : ToString Clock where
          toString clock := toString clock.hours
      SOLUTION
      placeholders: %w[toString clock],
      unchanged: %w[ToString]
    )
  end

  def test_renames_namespaces
    assert_names(
      <<~SOLUTION,
        namespace Leap
        def count : Nat := 1
        end Leap
        def total : Nat := Leap.count
      SOLUTION
      placeholders: %w[Leap count total],
      unchanged: %w[Nat]
    )
  end

  def test_renames_sections
    assert_names(
      <<~SOLUTION,
        section Helpers
        def count : Nat := 1
        end Helpers
      SOLUTION
      placeholders: %w[Helpers count],
      unchanged: %w[Nat]
    )
  end

  def test_renames_universes
    assert_names(
      <<~SOLUTION,
        universe u
        def first {item : Type u} (items : List item) : Option item := items.head?
      SOLUTION
      placeholders: %w[u first item items],
      unchanged: %w[Type]
    )
  end

  def test_renames_the_parts_of_dotted_names
    assert_names(
      <<~SOLUTION,
        def total (items : List Nat) : Nat := items.length
      SOLUTION
      placeholders: %w[total items],
      unchanged: %w[length]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        def shout (text : String) : String := text.toUpper
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[String toUpper]
    )
  end

  def test_keeps_library_names_inside_tactics
    assert_names(
      <<~SOLUTION,
        theorem sum : 1 + 1 = 2 := by simp [Nat.add]
      SOLUTION
      placeholders: %w[sum],
      unchanged: %w[Nat add]
    )
  end

  def test_keeps_constructors_in_patterns
    assert_names(
      <<~SOLUTION,
        def value : Option Nat -> Nat
          | some count => count
          | none => 0
      SOLUTION
      placeholders: %w[value count],
      unchanged: %w[some none]
    )
  end

  def test_keeps_none_in_patterns
    assert_names(
      <<~SOLUTION,
        def present : Option Nat -> Bool
          | none => false
          | _ => true
      SOLUTION
      placeholders: %w[present],
      unchanged: %w[none]
    )
  end
end
