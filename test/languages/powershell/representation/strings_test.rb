require "test_helper"

class PowershellRepresentationStringsTest < RosettaTest
  track "powershell"

  def test_ignores_bare_words
    assert_same_representation <<~SOLUTION, <<~SAME
      Write-Host hello
    SOLUTION
      Write-Host 'hello'
    SAME
  end

  def test_ignores_doubled_double_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      $message = "say ""hi"""
    SOLUTION
      $message = 'say "hi"'
    SAME
  end

  def test_ignores_doubled_single_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      $message = 'it''s'
    SOLUTION
      $message = "it's"
    SAME
  end

  def test_ignores_escaped_characters
    assert_same_representation <<~SOLUTION, <<~SAME
      $message = "cost: `$5"
    SOLUTION
      $message = 'cost: $5'
    SAME
  end

  def test_ignores_expandable_here_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      $message = @"
      hi $name
      "@
    SOLUTION
      $message = "hi $name"
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      $message = 'hello'
    SOLUTION
      $message = "hello"
    SAME
  end

  def test_ignores_quotes_around_hash_keys
    assert_same_representation <<~SOLUTION, <<~SAME
      $person = @{ name = 1 }
    SOLUTION
      $person = @{ 'name' = 1 }
    SAME
  end

  def test_ignores_single_quoted_here_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      $message = @'
      hello
      '@
    SOLUTION
      $message = 'hello'
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~SOLUTION, <<~SAME
      $message = "a`tb"
    SOLUTION
      $message = "a	b"
    SAME
  end

  def test_keeps_case_of_bare_words
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Write-Host Hello
    SOLUTION
      Write-Host hello
    DIFFERENT
  end

  def test_keeps_case_of_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Write-Host "Hello"
    SOLUTION
      Write-Host "hello"
    DIFFERENT
  end

  def test_keeps_expandable_strings_apart_from_literal_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $message = '$name'
    SOLUTION
      $message = "$name"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $message = 'hello'
    SOLUTION
      $message = 'goodbye'
    DIFFERENT
  end

  def test_keeps_subexpressions_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $message = "hello $($name.Length)"
    SOLUTION
      $message = "hello $($name.Count)"
    DIFFERENT
  end

  def test_keeps_variables_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $message = "hello $name"
    SOLUTION
      $message = "hello name"
    DIFFERENT
  end
end
