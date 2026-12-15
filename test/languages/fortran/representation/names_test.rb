require "test_helper"

class FortranRepresentationNamesTest < RosettaTest
  track "fortran"

  def test_renames_arrays
    assert_names(
      <<~SOLUTION,
        program main
          integer :: counts(10)
          counts(1) = 1
        end program
      SOLUTION
      placeholders: %w[main counts],
      unchanged: %w[]
    )
  end

  def test_renames_associations
    assert_names(
      <<~SOLUTION,
        program main
          associate (size => values(1))
            print *, size
          end associate
        end program
      SOLUTION
      placeholders: %w[main size],
      unchanged: %w[]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        program main
          integer, parameter :: limit = 4
          print *, limit
        end program
      SOLUTION
      placeholders: %w[main limit],
      unchanged: %w[]
    )
  end

  def test_renames_function_results
    assert_names(
      <<~SOLUTION,
        module shapes
        contains
          function area(width) result(total)
            integer :: width, total
            total = width * 2
          end function
        end module
      SOLUTION
      placeholders: %w[shapes area width total],
      unchanged: %w[]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        module shapes
        contains
          integer function area(width, height)
            integer :: width, height
            area = width * height
          end function
        end module
      SOLUTION
      placeholders: %w[shapes area width height],
      unchanged: %w[]
    )
  end

  def test_renames_initialised_variables
    assert_names(
      <<~SOLUTION,
        program main
          integer :: total = 0
          total = total + 1
        end program
      SOLUTION
      placeholders: %w[main total],
      unchanged: %w[]
    )
  end

  def test_renames_interfaces
    assert_names(
      <<~SOLUTION,
        module shapes
          interface norm
            module procedure norm2d
          end interface
        end module
      SOLUTION
      placeholders: %w[shapes norm norm2d],
      unchanged: %w[]
    )
  end

  def test_renames_loop_labels
    assert_names(
      <<~SOLUTION,
        program main
          outer: do i = 1, 3
            exit outer
          end do outer
        end program
      SOLUTION
      placeholders: %w[main outer],
      unchanged: %w[]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module shapes
        end module
      SOLUTION
      placeholders: %w[shapes],
      unchanged: %w[]
    )
  end

  def test_renames_pointers
    assert_names(
      <<~SOLUTION,
        program main
          integer, pointer :: link => null()
          link => null()
        end program
      SOLUTION
      placeholders: %w[main link],
      unchanged: %w[]
    )
  end

  def test_renames_programs
    assert_names(
      <<~SOLUTION,
        program main
          print *, 1
        end program
      SOLUTION
      placeholders: %w[main],
      unchanged: %w[]
    )
  end

  def test_renames_statement_labels
    assert_names(
      <<~SOLUTION,
        program main
          do 10 i = 1, 3
            if (i == 2) go to 20
        10 continue
        20 print *, i
        end program
      SOLUTION
      placeholders: %w[main 10 20],
      unchanged: %w[]
    )
  end

  def test_renames_subroutines
    assert_names(
      <<~SOLUTION,
        module shapes
        contains
          subroutine draw(width)
            integer :: width
            print *, width
          end subroutine
        end module
      SOLUTION
      placeholders: %w[shapes draw width],
      unchanged: %w[]
    )
  end

  def test_renames_type_bound_procedures
    assert_names(
      <<~SOLUTION,
        module shapes
          type :: circle
            real :: radius
          contains
            procedure :: area => circle_area
          end type
        contains
          real function circle_area(c)
            class(circle) :: c
            circle_area = c%radius ** 2
          end function
        end module
      SOLUTION
      placeholders: %w[shapes circle radius area circle_area c],
      unchanged: %w[]
    )
  end

  def test_renames_type_components
    assert_names(
      <<~SOLUTION,
        module shapes
          type :: point
            integer :: left
          end type
        contains
          integer function get(p)
            type(point) :: p
            get = p%left
          end function
        end module
      SOLUTION
      placeholders: %w[shapes point left get p],
      unchanged: %w[]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        module shapes
          type :: point
            integer :: x
          end type
        end module
      SOLUTION
      placeholders: %w[shapes point x],
      unchanged: %w[]
    )
  end

  def test_renames_undeclared_variables
    assert_names(
      <<~SOLUTION,
        program main
          total = 1
        end program
      SOLUTION
      placeholders: %w[main total],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        program main
          integer :: count
          count = 1
        end program
      SOLUTION
      placeholders: %w[main count],
      unchanged: %w[]
    )
  end

  def test_keeps_names_from_used_modules
    assert_names(
      <<~SOLUTION,
        module shapes
          use iso_fortran_env, only: int64
        contains
          integer function big()
            big = huge(1_int64)
          end function
        end module
      SOLUTION
      placeholders: %w[shapes big],
      unchanged: %w[huge int64]
    )
  end
end
