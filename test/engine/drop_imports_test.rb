require_relative "toy_language"

# A toy representation whose imports can appear only at the top level and
# in a module's body.
class ToyLanguage::Representation::ImportsInModules < ToyLanguage::Representation::Spec
  imports_appear_in "module {{_}}\n{{...}}\nend",
                    :body_statement
end

class DropImportsTest < Minitest::Test
  def test_drops_the_code_that_matches_an_import
    tree = Rosetta::Engine::Grammar["ruby"].parse("require 'set'\nrequire name\nx = 1")
    Rosetta::Engine::DropImports.(tree, ToyLanguage::Representation::Spec)
    assert_equal "(program\n  (call require\n    (argument_list name))\n  (assignment x = 1))",
      Rosetta::Engine::Serialize.(tree)
  end

  def test_drops_imports_everywhere_if_the_language_lists_no_forms_that_hold_imports
    assert_equal "(program\n  (method def f\n    (body_statement 1) end))",
      drop_imports("def f\n  require 'set'\n  1\nend", ToyLanguage::Representation::Spec)
  end

  def test_drops_imports_only_at_the_top_level_and_inside_the_forms_that_hold_imports
    source = "require 'a'\nmodule M\n  require 'b'\n  def f\n    require 'c'\n  end\nend\ndef g\n  require 'd'\nend"
    representation = drop_imports(source, ToyLanguage::Representation::ImportsInModules)
    refute_match(/ [ab] /, representation)
    assert_match(/ c /, representation)
    assert_match(/ d /, representation)
  end

  private
  def drop_imports(source, representation)
    tree = Rosetta::Engine::Grammar["ruby"].parse(source)
    Rosetta::Engine::Serialize.(Rosetta::Engine::DropImports.(tree, representation))
  end
end
