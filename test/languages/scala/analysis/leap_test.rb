require "test_helper"

class ScalaLeapAnalysisTest < RosettaTest
  track "scala"
  exercise "leap"

  def test_allows_a_helper_function
    assert_comments [], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean =
          def divisibleBy(divisor: Int) = year % divisor == 0
          divisibleBy(4) && (divisibleBy(400) || !divisibleBy(100))
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean = year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
    SOLUTION
  end

  def test_has_main_function
    assert_comments ["scala.general.has_main_function (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean = year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
        def main(args: Array[String]): Unit = ()
    SOLUTION
  end

  def test_no_return_type
    assert_comments ["scala.general.no_return_type (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int) = year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
    SOLUTION
  end

  def test_prints_with_println
    assert_comments ["scala.general.do_not_write_to_console (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean =
          println(year)
          year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
    SOLUTION
  end

  def test_uses_for
    assert_comments ["scala.leap.no_loops (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean = (for divisor <- List(4) yield year % divisor == 0).head
    SOLUTION
  end

  def test_uses_gregorian_calendar
    assert_comments ["scala.leap.no_date_api_call (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean = GregorianCalendar().isLeapYear(year)
    SOLUTION
  end

  def test_uses_if
    assert_comments ["scala.leap.no_conditionals (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean = if year % 100 == 0 then year % 400 == 0 else year % 4 == 0
    SOLUTION
  end

  def test_uses_local_date
    assert_comments ["scala.leap.no_date_api_call (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean = LocalDate.of(year, 1, 1).isLeapYear
    SOLUTION
  end

  def test_uses_match
    assert_comments ["scala.leap.no_conditionals (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean = year % 4 match
          case 0 => year % 100 != 0 || year % 400 == 0
          case _ => false
    SOLUTION
  end

  def test_uses_return
    assert_comments ["scala.general.unnecessary_return (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean = return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
    SOLUTION
  end

  def test_uses_while
    assert_comments ["scala.leap.no_loops (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean =
          var divisible = false
          while !divisible do divisible = year % 4 == 0
          divisible
    SOLUTION
  end

  def test_uses_year
    assert_comments ["scala.leap.no_date_api_call (actionable)"], <<~SOLUTION
      object Leap:
        def leapYear(year: Int): Boolean = java.time.Year.isLeap(year)
    SOLUTION
  end
end
