require "test_helper"

class FortranSnippetRulesTest < RosettaTest
  track "fortran"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module leap



      contains
      end module
    SOLUTION
      module leap

      contains
      end module
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      program main
        print *, 'Hello!'
      end program
    SOLUTION
      program main
        print *, 'Hello!'
      end program
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      program main
        count = count + 1 ! Adds one
      end program
    SOLUTION
      program main
        count = count + 1
      end program
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      program main
        ! Adds one
        count = count + 1
      end program
    SOLUTION
      program main
        count = count + 1
      end program
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET

      program main
        count = 1
      end program

    SOLUTION
      program main
        count = 1
      end program
    SNIPPET
  end

  def test_leap_with_comments_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ! Leap years

      module leap
        implicit none
      contains
        ! Says if a year is a leap year.
        logical function is_leap(year)
          integer, intent(in) :: year



          is_leap = mod(year, 4) == 0 .and. (mod(year, 100) /= 0 .or. mod(year, 400) == 0) ! the rule
        end function is_leap
      end module leap
    SOLUTION
      module leap
        implicit none
      contains
        logical function is_leap(year)
          integer, intent(in) :: year

          is_leap = mod(year, 4) == 0 .and. (mod(year, 100) /= 0 .or. mod(year, 400) == 0)
        end function is_leap
      end module leap
    SNIPPET
  end

  def test_greeting_with_comments_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET

      program greeting
        implicit none
        character(len=20) :: name ! who to greet
        ! Ask for the name
        name = 'Alice ! Bob'


        ! Say hello
        print *, 'Hello, ' // trim(name) // '!' ! done
      end program greeting

    SOLUTION
      program greeting
        implicit none
        character(len=20) :: name
        name = 'Alice ! Bob'

        print *, 'Hello, ' // trim(name) // '!'
      end program greeting
    SNIPPET
  end
end
