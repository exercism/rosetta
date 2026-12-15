require "test_helper"

class YAMLScriptSnippetRulesTest < RosettaTest
  track "yamlscript"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      one =: 1

      # The next number

      two =: 2
    SOLUTION
      one =: 1

      two =: 2
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      one =: 1



      two =: 2
    SOLUTION
      one =: 1

      two =: 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      say: "You are # 1"
    SOLUTION
      say: "You are # 1"
    SNIPPET
  end

  def test_keeps_the_count_operator
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defn size(items): items.#
    SOLUTION
      defn size(items): items.#
    SNIPPET
  end

  def test_keeps_the_version_tag
    assert_snippet <<~SOLUTION, <<~SNIPPET
      !YS-v0

      limit =: 10
    SOLUTION
      !YS-v0

      limit =: 10
    SNIPPET
  end

  def test_keeps_uses
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use: clojure.string

      limit =: 10
    SOLUTION
      use: clojure.string

      limit =: 10
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      limit =: 10 # The most items
    SOLUTION
      limit =: 10
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      defn add(left right): left + right
    SOLUTION
      defn add(left right): left + right
    SNIPPET
  end

  def test_lasagna_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      !YS-v0

      # How long the lasagna stays in the oven
      expected-time =: 40



      defn remaining-time(elapsed):
        # Minutes left in the oven
        expected-time - elapsed # the rest

      defn preparation-time(layers):
        layers * 2 # two minutes a layer
    SOLUTION
      !YS-v0

      expected-time =: 40

      defn remaining-time(elapsed):
        expected-time - elapsed

      defn preparation-time(layers):
        layers * 2
    SNIPPET
  end

  def test_shout_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      !yamlscript/v0

      # Shouting at people
      defn shout(text): # loud
        text.uc

      # Quiet again

      defn whisper(text):
        text.lc
    SOLUTION
      !yamlscript/v0

      defn shout(text):
        text.uc

      defn whisper(text):
        text.lc
    SNIPPET
  end

  def test_two_fer_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Building the sentence
      use: clojure.string

      defn two-fer(name):
        # The sentence
        str: "One for " name ", one for me."

      # Try it out

      say: two-fer("Bob")
    SOLUTION
      use: clojure.string

      defn two-fer(name):
        str: "One for " name ", one for me."

      say: two-fer("Bob")
    SNIPPET
  end
end
