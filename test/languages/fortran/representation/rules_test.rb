require "test_helper"

class FortranRepresentationRulesTest < RosettaTest
  track "fortran"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      module shapes
        total = (
      end module
    SOLUTION
  end

  def test_drops_comments_after_code
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        count = count + 1 ! Adds one
      end program
    SOLUTION
      program main
        count = count + 1
      end program
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        ! Adds one
        count = count + 1
      end program
    SOLUTION
      program main
        count = count + 1
      end program
    SAME
  end

  def test_drops_use_intrinsic_with_only
    assert_same_representation <<~SOLUTION, <<~SAME
      module shapes
        use, intrinsic :: iso_fortran_env, only: int64
        implicit none
      end module
    SOLUTION
      module shapes
        implicit none
      end module
    SAME
  end

  def test_drops_use_intrinsic
    assert_same_representation <<~SOLUTION, <<~SAME
      module shapes
        use, intrinsic :: iso_fortran_env
        implicit none
      end module
    SOLUTION
      module shapes
        implicit none
      end module
    SAME
  end

  def test_drops_use_non_intrinsic_with_only
    assert_same_representation <<~SOLUTION, <<~SAME
      module shapes
        use, non_intrinsic :: circles, only: area
        implicit none
      end module
    SOLUTION
      module shapes
        implicit none
      end module
    SAME
  end

  def test_drops_use_non_intrinsic
    assert_same_representation <<~SOLUTION, <<~SAME
      module shapes
        use, non_intrinsic :: circles
        implicit none
      end module
    SOLUTION
      module shapes
        implicit none
      end module
    SAME
  end

  def test_drops_use_with_only_and_renames
    assert_same_representation <<~SOLUTION, <<~SAME
      module shapes
        use iso_fortran_env, only: i8 => int8
        implicit none
      end module
    SOLUTION
      module shapes
        implicit none
      end module
    SAME
  end

  def test_drops_use_with_only
    assert_same_representation <<~SOLUTION, <<~SAME
      module shapes
        use iso_fortran_env, only: int64
        implicit none
      end module
    SOLUTION
      module shapes
        implicit none
      end module
    SAME
  end

  def test_drops_use_with_renames
    assert_same_representation <<~SOLUTION, <<~SAME
      module shapes
        use iso_fortran_env, i8 => int8, i16 => int16
        implicit none
      end module
    SOLUTION
      module shapes
        implicit none
      end module
    SAME
  end

  def test_drops_use
    assert_same_representation <<~SOLUTION, <<~SAME
      module shapes
        use iso_fortran_env
        implicit none
      end module
    SOLUTION
      module shapes
        implicit none
      end module
    SAME
  end

  def test_ignores_a_missing_digit_before_a_kind
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        total = 2._dp
      end program
    SOLUTION
      program main
        total = 2.0_dp
      end program
    SAME
  end

  def test_ignores_array_constructor_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        items = (/ 1, 2 /)
      end program
    SOLUTION
      program main
        items = [1, 2]
      end program
    SAME
  end

  def test_ignores_brackets_around_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        total = abs((count))
      end program
    SOLUTION
      program main
        total = abs(count)
      end program
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        total = (left * right) / count
      end program
    SOLUTION
      program main
        total = left * right / count
      end program
    SAME
  end

  def test_ignores_case_of_double_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        total = 1.5D0
      end program
    SOLUTION
      program main
        total = 1.5d0
      end program
    SAME
  end

  def test_ignores_case_of_keywords
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        IF (count > 1) THEN
          count = 1
        END IF
      end program
    SOLUTION
      program main
        if (count > 1) then
          count = 1
        end if
      end program
    SAME
  end

  def test_ignores_case_of_library_names
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        count = MOD(count, 4)
      end program
    SOLUTION
      program main
        count = mod(count, 4)
      end program
    SAME
  end

  def test_ignores_case_of_names
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        integer :: Count
        COUNT = Count + 1
      end program
    SOLUTION
      program main
        integer :: count
        count = count + 1
      end program
    SAME
  end

  def test_ignores_case_of_relational_words
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        same = left .GE. right
      end program
    SOLUTION
      program main
        same = left >= right
      end program
    SAME
  end

  def test_ignores_double_colons_in_declarations
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        integer :: count
      end program
    SOLUTION
      program main
        integer count
      end program
    SAME
  end

  def test_ignores_doubled_double_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        print *, "say ""hi"""
      end program
    SOLUTION
      program main
        print *, 'say "hi"'
      end program
    SAME
  end

  def test_ignores_doubled_single_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        print *, 'it''s'
      end program
    SOLUTION
      program main
        print *, "it's"
      end program
    SAME
  end

  def test_ignores_eq_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        same = left .eq. right
      end program
    SOLUTION
      program main
        same = left == right
      end program
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        total = 1e3
      end program
    SOLUTION
      program main
        total = 1000.0
      end program
    SAME
  end

  def test_ignores_ge_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        same = left .ge. right
      end program
    SOLUTION
      program main
        same = left >= right
      end program
    SAME
  end

  def test_ignores_gt_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        same = left .gt. right
      end program
    SOLUTION
      program main
        same = left > right
      end program
    SAME
  end

  def test_ignores_le_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        same = left .le. right
      end program
    SOLUTION
      program main
        same = left <= right
      end program
    SAME
  end

  def test_ignores_label_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        go to 20
      10 print *, "a"
      20 print *, "b"
      end program
    SOLUTION
      program main
        go to 200
      100 print *, "a"
      200 print *, "b"
      end program
    SAME
  end

  def test_ignores_leading_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        count = 007
      end program
    SOLUTION
      program main
        count = 7
      end program
    SAME
  end

  def test_ignores_line_continuations
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        total = left + &
                right
      end program
    SOLUTION
      program main
        total = left + right
      end program
    SAME
  end

  def test_ignores_lt_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        same = left .lt. right
      end program
    SOLUTION
      program main
        same = left < right
      end program
    SAME
  end

  def test_ignores_ne_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        same = left .ne. right
      end program
    SOLUTION
      program main
        same = left /= right
      end program
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        print *, 'hello'
      end program
    SOLUTION
      program main
        print *, "hello"
      end program
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        left = 1; right = 2
      end program
    SOLUTION
      program main
        left = 1
        right = 2
      end program
    SAME
  end

  def test_ignores_the_name_after_end
    assert_same_representation <<~SOLUTION, <<~SAME
      module shapes
      contains
        function area(width)
          area = width
        end function area
      end module shapes
    SOLUTION
      module shapes
      contains
        function area(width)
          area = width
        end function
      end module
    SAME
  end

  def test_ignores_the_space_in_double_precision
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        double precision :: total
      end program
    SOLUTION
      program main
        doubleprecision :: total
      end program
    SAME
  end

  def test_ignores_the_space_in_else_if
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        if (a) then
          count = 1
        else if (b) then
          count = 2
        end if
      end program
    SOLUTION
      program main
        if (a) then
          count = 1
        elseif (b) then
          count = 2
        end if
      end program
    SAME
  end

  def test_ignores_the_space_in_end_do
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        do i = 1, 3
          count = i
        end do
      end program
    SOLUTION
      program main
        do i = 1, 3
          count = i
        enddo
      end program
    SAME
  end

  def test_ignores_the_space_in_end_if
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        if (count > 1) then
          count = 1
        end if
      end program
    SOLUTION
      program main
        if (count > 1) then
          count = 1
        endif
      end program
    SAME
  end

  def test_ignores_the_space_in_intent_in_out
    assert_same_representation <<~SOLUTION, <<~SAME
      subroutine reset(count)
        integer, intent(in out) :: count
      end subroutine
    SOLUTION
      subroutine reset(count)
        integer, intent(inout) :: count
      end subroutine
    SAME
  end

  def test_ignores_the_unit_after_end
    assert_same_representation <<~SOLUTION, <<~SAME
      module shapes
      contains
        function area(width)
          area = width
        end function
      end module
    SOLUTION
      module shapes
      contains
        function area(width)
          area = width
        end
      end
    SAME
  end

  def test_ignores_trailing_zeros_in_double_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        total = 1.50d0
      end program
    SOLUTION
      program main
        total = 1.5d0
      end program
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      program main
        total = 1.50
      end program
    SOLUTION
      program main
        total = 1.5
      end program
    SAME
  end

  def test_keeps_a_one_line_if_apart_from_an_if_block
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        if (ready) count = 1
      end program
    SOLUTION
      program main
        if (ready) then
          count = 1
        end if
      end program
    DIFFERENT
  end

  def test_keeps_adding_apart_from_subtracting
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        total = 1 + 2
      end program
    SOLUTION
      program main
        total = 1 - 2
      end program
    DIFFERENT
  end

  def test_keeps_and_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        same = left .and. right
      end program
    SOLUTION
      program main
        same = left .or. right
      end program
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        total = left - (middle - right)
      end program
    SOLUTION
      program main
        total = left - middle - right
      end program
    DIFFERENT
  end

  def test_keeps_case_of_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        print *, 'a'
      end program
    SOLUTION
      program main
        print *, 'A'
      end program
    DIFFERENT
  end

  def test_keeps_character_lengths_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        character :: name*3
      end program
    SOLUTION
      program main
        character :: name*5
      end program
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        print *, 'Hello!'
      end program
    SOLUTION
      program main
        print *, 'Hello'
      end program
    DIFFERENT
  end

  def test_keeps_exit_apart_from_cycle
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        do i = 1, 3
          exit
        end do
      end program
    SOLUTION
      program main
        do i = 1, 3
          cycle
        end do
      end program
    DIFFERENT
  end

  def test_keeps_intent_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      subroutine reset(count)
        integer, intent(in) :: count
      end subroutine
    SOLUTION
      subroutine reset(count)
        integer, intent(out) :: count
      end subroutine
    DIFFERENT
  end

  def test_keeps_jumps_to_different_labels_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        go to 10
      10 print *, "a"
      20 print *, "b"
      end program
    SOLUTION
      program main
        go to 20
      10 print *, "a"
      20 print *, "b"
      end program
    DIFFERENT
  end

  def test_keeps_less_than_apart_from_less_or_equal
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        same = left < right
      end program
    SOLUTION
      program main
        same = left <= right
      end program
    DIFFERENT
  end

  def test_keeps_library_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        print *, len('a')
      end program
    SOLUTION
      program main
        print *, len_trim('a')
      end program
    DIFFERENT
  end

  def test_keeps_number_kinds_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        total = 2.0_dp
      end program
    SOLUTION
      program main
        total = 2.0_sp
      end program
    DIFFERENT
  end

  def test_keeps_reals_apart_from_double_precision
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        total = 1.0
      end program
    SOLUTION
      program main
        total = 1.0d0
      end program
    DIFFERENT
  end

  def test_keeps_reals_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        total = 1
      end program
    SOLUTION
      program main
        total = 1.0
      end program
    DIFFERENT
  end

  def test_keeps_slice_ends_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        items = values(1:)
      end program
    SOLUTION
      program main
        items = values(:1)
      end program
    DIFFERENT
  end

  def test_keeps_strings_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        print *, 'a'
      end program
    SOLUTION
      program main
        print *, a
      end program
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      program main
        print *, 'a'
      end program
    SOLUTION
      program main
        print *, 'b'
      end program
    DIFFERENT
  end
end
