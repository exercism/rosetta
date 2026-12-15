require "test_helper"

class VBNetSnippetRulesTest < RosettaTest
  track "vbnet"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Module Maths
          Function One() As Integer
              Return 1
          End Function



          Function Two() As Integer
              Return 2
          End Function
      End Module
    SOLUTION
      Module Maths
          Function One() As Integer
              Return 1
          End Function

          Function Two() As Integer
              Return 2
          End Function
      End Module
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Module Greeter
          Function Greet() As String
              Return "Calm down, I know what I'm doing!"
          End Function
      End Module
    SOLUTION
      Module Greeter
          Function Greet() As String
              Return "Calm down, I know what I'm doing!"
          End Function
      End Module
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Module Maths
          Function Add(left As Integer, right As Integer) As Integer
              Return left + right ' The sum
          End Function
      End Module
    SOLUTION
      Module Maths
          Function Add(left As Integer, right As Integer) As Integer
              Return left + right
          End Function
      End Module
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Module Maths
          ' Adds two numbers
          Function Add(left As Integer, right As Integer) As Integer
              Return left + right
          End Function
      End Module
    SOLUTION
      Module Maths
          Function Add(left As Integer, right As Integer) As Integer
              Return left + right
          End Function
      End Module
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Module Maths
          ''' <summary>Adds two numbers</summary>
          ''' <param name="left">The first number</param>
          Function Add(left As Integer, right As Integer) As Integer
              Return left + right
          End Function
      End Module
    SOLUTION
      Module Maths
          Function Add(left As Integer, right As Integer) As Integer
              Return left + right
          End Function
      End Module
    SNIPPET
  end

  def test_removes_rem_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Module Maths
          REM Adds two numbers
          Function Add(left As Integer, right As Integer) As Integer
              Return left + right
          End Function
      End Module
    SOLUTION
      Module Maths
          Function Add(left As Integer, right As Integer) As Integer
              Return left + right
          End Function
      End Module
    SNIPPET
  end

  def test_skips_imports_after_a_byte_order_mark
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ﻿Imports System

      Module Maths
          Function Double(count As Integer) As Integer
              Return count * 2
          End Function
      End Module
    SOLUTION
      Module Maths
          Function Double(count As Integer) As Integer
              Return count * 2
          End Function
      End Module
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Imports System
      Imports System.Linq

      Module Maths
          Function Double(count As Integer) As Integer
              Return count * 2
          End Function
      End Module
    SOLUTION
      Module Maths
          Function Double(count As Integer) As Integer
              Return count * 2
          End Function
      End Module
    SNIPPET
  end

  def test_leap_year
    assert_snippet <<~SOLUTION, <<~SNIPPET


      Imports System
      Imports System.Linq

      ''' <summary>Says whether a year is a leap year.</summary>
      Public Module Leap
          Public Function IsLeapYear(year As Integer) As Boolean
              Dim divisible = year Mod 4 = 0 ' helper
              REM the full rule
              Return divisible AndAlso (year Mod 100 <> 0 OrElse year Mod 400 = 0)
          End Function



          ' Not used yet
          Public Function DaysInYear(year As Integer) As Integer
              Return If(IsLeapYear(year), 366, 365)
          End Function
      End Module

    SOLUTION
      Public Module Leap
          Public Function IsLeapYear(year As Integer) As Boolean
              Dim divisible = year Mod 4 = 0
              Return divisible AndAlso (year Mod 100 <> 0 OrElse year Mod 400 = 0)
          End Function

          Public Function DaysInYear(year As Integer) As Integer
              Return If(IsLeapYear(year), 366, 365)
          End Function
      End Module
    SNIPPET
  end

  def test_bank_account
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ' A bank account
      Imports System

      Public Class Account
          Private balance As Integer ' start empty

          ''' <summary>Adds money to the account.</summary>
          Public Sub Deposit(amount As Integer)
              ' only positive amounts
              If amount > 0 Then balance += amount
          End Sub

          Public Function Note() As String
              Return "' not a comment"
          End Function
      End Class
    SOLUTION
      Public Class Account
          Private balance As Integer

          Public Sub Deposit(amount As Integer)
              If amount > 0 Then balance += amount
          End Sub

          Public Function Note() As String
              Return "' not a comment"
          End Function
      End Class
    SNIPPET
  end

  def test_reverse_a_list
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Imports System.Linq

      ''' <summary>Reverses a list.</summary>
      Module Lists
          Function Reverse(items As List(Of Integer)) As List(Of Integer)
              Dim result = New List(Of Integer)
              For Each item In items
                  result.Insert(0, item) ' at the front
              Next


              Return result
          End Function
      End Module
    SOLUTION
      Module Lists
          Function Reverse(items As List(Of Integer)) As List(Of Integer)
              Dim result = New List(Of Integer)
              For Each item In items
                  result.Insert(0, item)
              Next

              Return result
          End Function
      End Module
    SNIPPET
  end
end
