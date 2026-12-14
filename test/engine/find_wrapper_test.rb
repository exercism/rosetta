require_relative "snippet_rules"

class FindWrapperTest < Minitest::Test
  # A snippet for Java's tree, as Ruby has no brackets to leave out.
  Rules = Rosetta::Languages::Java::Snippet::Spec

  def found(source)
    tree = Rosetta::Engine::Grammar["java"].parse(source, spans: true)
    Rosetta::Engine::FindWrapper.(Rules, tree, source).map { |range| source.byteslice(range) }
  end

  def test_finds_the_header_and_the_closing_bracket
    assert_equal ["final class A {", "}"], found("import b.C;\n\nfinal class A {\n  int x;\n}\n")
  end

  def test_finds_a_header_that_spans_lines
    assert_equal ["class A\n  implements B\n{", "}"], found("class A\n  implements B\n{\n  int x;\n}\n")
  end

  def test_finds_the_spaces_before_code_on_the_same_line
    assert_equal ["class A { ", "}"], found("class A { int x; }\n")
  end

  def test_finds_the_punctuation_after_the_wrapper
    assert_equal ["class A {", "}", ";"], found("class A {\n  int x;\n};\n")
  end

  def test_finds_nothing_if_the_file_has_another_statement
    assert_empty found("class A {\n}\nclass B {\n}\n")
    assert_empty found("class A {\n}\nenum B {\n}\n")
  end

  def test_finds_nothing_for_another_type_of_statement
    assert_empty found("interface A {\n}\n")
  end
end
