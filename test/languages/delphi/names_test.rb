require "test_helper"

# Checks the names that Delphi renames as well as Free Pascal's (see
# delphi/representation/spec.rb), through the engine's renaming.
class DelphiNamesTest < Minitest::Test
  Delphi = Rosetta::Languages::Delphi

  def test_renames_inline_variables
    code = "procedure p; begin var a := 1; var b: integer := 2; var c: string; writeln(a + b) end;"
    assert_equal %w[a b c p u], renamed(code)
  end

  def test_renames_the_variable_of_a_for_loop
    assert_equal %w[i p u], renamed("procedure p; begin for var i := 1 to 3 do writeln(i) end;")
  end

  def test_renames_what_free_pascal_renames
    code = "type tc = class fn: string; end; function f(const a: integer): boolean; var d: integer; begin d := a end;"
    assert_equal %w[a d f fn tc u], renamed(code)
  end

  def test_keeps_names_the_solution_does_not_define
    assert_equal %w[p s u], renamed("procedure p; begin var s := inttostr(length('ab')); writeln(s.tolower) end;")
  end

  private
  def unit(code) = "unit u;\ninterface\nimplementation\n#{code}\nend.\n"

  # The names that the engine renames, sorted.
  def renamed(code)
    tree = Rosetta::Engine::PrepareFile.(Delphi::Common::Spec, unit(code))
    Rosetta::Engine::RenameUserDefinedNodes.([tree], Delphi::Representation::Spec)
    leaves = []
    tree.each_descendant { |node| leaves << node.text if Delphi::Representation::Spec.name?(node) && node.renamed }
    leaves.uniq.sort
  end
end
