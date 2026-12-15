require "test_helper"

class WasmSnippetRulesTest < RosettaTest
  track "wasm"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1))

        ;; the end

      )
    SOLUTION
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1))

      )
    SNIPPET
  end

  def test_keeps_block_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (data (i32.const 0) "a(;b;)")
    SOLUTION
      (data (i32.const 0) "a(;b;)")
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (data (i32.const 0) "a;;b")
    SOLUTION
      (data (i32.const 0) "a;;b")
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (; Adds one ;)
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)))
    SOLUTION
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)))
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)) ;; the next number
      )
    SOLUTION
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1))
      )
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;; Adds one
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)))
    SOLUTION
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)))
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET

      (func $increment (result i32)
        (i32.const 1))

    SOLUTION
      (func $increment (result i32)
        (i32.const 1))
    SNIPPET
  end

  def test_combines_line_and_block_comments_blank_lines_and_trimming
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;; Leap year check.
      ;; The year is the only parameter.
      (module
        (func $leap (export "leap") (param $year i32) (result i32)
          ;; divisible by 4?
          (if (i32.rem_u (local.get $year) (i32.const 4))
            (then (return (i32.const 0))))

          (; century years need 400 ;)
          (i32.eqz (i32.rem_u (local.get $year) (i32.const 100)))
        )
      )

    SOLUTION
      (module
        (func $leap (export "leap") (param $year i32) (result i32)
          (if (i32.rem_u (local.get $year) (i32.const 4))
            (then (return (i32.const 0))))

          (i32.eqz (i32.rem_u (local.get $year) (i32.const 100)))
        )
      )
    SNIPPET
  end

  def test_keeps_comment_markers_in_data_and_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (module
        (memory (export "mem") 1)
        (data (i32.const 0) "a;; b (; c ;)")   ;; the text



        ;; read one byte
        (func $byte (export "byte") (param $at i32) (result i32)
          (i32.load8_u (local.get $at))   (; the byte ;)
        )
      )
    SOLUTION
      (module
        (memory (export "mem") 1)
        (data (i32.const 0) "a;; b (; c ;)")

        (func $byte (export "byte") (param $at i32) (result i32)
          (i32.load8_u (local.get $at))
        )
      )
    SNIPPET
  end

  def test_removes_comments_inside_expressions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (module
        (global $count (mut i32) (i32.const 0))   ;; the counter

        (func $bump (export "bump") (result i32)
          (global.set $count   ;; add one
            (i32.add (global.get $count) (i32.const 1)))

          ;; and return it
          (global.get $count)))
    SOLUTION
      (module
        (global $count (mut i32) (i32.const 0))

        (func $bump (export "bump") (result i32)
          (global.set $count
            (i32.add (global.get $count) (i32.const 1)))

          (global.get $count)))
    SNIPPET
  end
end
