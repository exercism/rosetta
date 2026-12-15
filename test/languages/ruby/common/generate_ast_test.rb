require "test_helper"
require "golden"
require "parser/ruby33"
require "rubocop-ast"

# Compares Ruby's GenerateAST stage with the tree that Ruby's own parser gives
# (the parser gem, with RuboCop's builder). A fixture case can't do this,
# because it checks one piece of code at a time.
class RubyGenerateASTTest < Minitest::Test
  GenerateAST = Rosetta::Languages::Ruby::Common::GenerateAST

  # Pairs where this stage deliberately gives a different answer from the
  # parser gem, with the reason.
  UNREAD_ESCAPE = "Only the escapes that solutions use are read. Others stay as written, which can only keep strings apart.".freeze

  PARSER_DIFFERENCES = {
    "x = a[1] ||| x = a.[](1)" => "No golden solution calls an operator method by name, so there is no rule for it.",
    "x = a.! ||| x = !a" => "No golden solution calls an operator method by name, so there is no rule for it.",
    "x = a.+(b) ||| x = a + b" => "No golden solution calls an operator method by name, so there is no rule for it.",
    'x = "\\e[0m" ||| x = "\\033[0m"' => UNREAD_ESCAPE,
    'x = "\\x41" ||| x = "A"' => UNREAD_ESCAPE,
    "[[1, 2]].each { |a,| p a } ||| [[1, 2]].each { |a| p a }" =>
      "`|a,|` takes an array's first element and `|a|` the whole array. The parser gem merges them (a bug), and Prism doesn't."
  }.freeze

  # Each pair in parser_pairs.txt gets the same tree in this stage exactly
  # when the parser gem gives the two snippets the same tree.
  def test_pairs_match_the_parser
    mismatches = parser_pairs.filter_map do |line, first, second|
      ours = ast(first) == ast(second)
      parsers = parser_ast(first) == parser_ast(second)
      next if ours == parsers || PARSER_DIFFERENCES.key?(line)

      "#{line} (parser: #{parsers ? 'same' : 'different'}, GenerateAST: #{ours ? 'same' : 'different'})"
    end
    assert_empty mismatches
  end

  # Within each golden exercise, two solutions get the same tree in this
  # stage, with every name written as a placeholder, exactly when the parser
  # gem gives them the same tree with every name written as a placeholder.
  def test_golden_solutions_match_the_parser
    mismatches = Golden.solutions("ruby").group_by(&:exercise).flat_map do |exercise, solutions|
      sources = solutions.to_h { |solution| [solution.name, solution.files.select { |name, _| name.end_with?(".rb") }.values] }
      sources.select! { |_, files| files.size == 1 }
      ours = sources.transform_values { |(source)| ast(source, names: false) }
      parsers = sources.transform_values { |(source)| parser_ast(source, names: false) }
      sources.keys.combination(2).filter_map do |a, b|
        next if (ours[a] == ours[b]) == (parsers[a] == parsers[b])

        "#{exercise}: #{a} and #{b} (parser: #{parsers[a] == parsers[b] ? 'same' : 'different'})"
      end
    end
    assert_empty mismatches
  end

  # The same, over the files in parser_sources/. Several are pairs, such as
  # mapping-class.rb and mapping-class-equivalent.rb, which differ only in
  # their names and layout.
  def test_parser_sources_match_the_parser
    sources = Dir[File.join(__dir__, "parser_sources/*.rb")].sort.to_h { |path| [File.basename(path), File.read(path)] }
    ours = sources.transform_values { |source| ast(source, names: false) }
    parsers = sources.transform_values { |source| parser_ast(source, names: false) }
    mismatches = sources.keys.combination(2).reject { |a, b| (ours[a] == ours[b]) == (parsers[a] == parsers[b]) }
    assert_empty mismatches
  end

  private
  # The stage's tree, written out, with the brackets that only group
  # unwrapped, as the representation sees it (see Engine::PrepareFile).
  # With names: false, every name is written as its type and a number, in
  # order of appearance.
  def ast(source, names: true)
    # tree-sitter-ruby needs a line break after a heredoc's closing name.
    source = "#{source}\n"
    tree = GenerateAST.(Rosetta::Engine::Grammar["ruby"].parse(Rosetta::Engine.clean(source)))
    tree = Rosetta::Languages::Ruby::Common::Spec.unwrap_brackets(tree)
    anonymise_names!(tree) unless names
    Rosetta::Engine::Serialize.(tree)
  end

  # Gives every name leaf a placeholder of its type and a number, for
  # Serialize to write.
  def anonymise_names!(tree)
    numbers = {}
    names = Rosetta::Languages::Ruby::Representation::Spec.names
    tree.each_descendant do |leaf|
      prefix = names[leaf.type] if leaf.named? && leaf.leaf?
      leaf.placeholder = "#{leaf.type}:N#{numbers[leaf.text.delete_prefix(prefix)] ||= numbers.size}" if prefix
    end
  end

  # The parser gem's tree, written out, with two changes that the stage
  # makes on purpose:
  #
  # - A `begin` with one child (brackets that only group) is its child.
  # - A heredoc or a string literal is one string. The parser gem splits a
  #   literal that spans several lines into one string per line.
  #
  # With names: false, every name is written as a placeholder.
  def parser_ast(source, names: true)
    parser = Parser::Ruby33.new(RuboCop::AST::Builder.new)
    parser.diagnostics.all_errors_are_fatal = true
    parser.diagnostics.consumer = ->(_) {}
    tree = parser.parse(Parser::Source::Buffer.new("(pair)", source:))
    write(tree, names ? nil : {})
  end

  NAME = /\A[$@]{0,2}[A-Za-z_][A-Za-z0-9_]*[?!=]?\z/

  def write(node, names)
    return write_atom(node, names) unless node.is_a?(Parser::AST::Node)

    children = node.children
    return write(children.first, names) if node.type == :begin && children.one?
    return write(one_string(node), names) if node.type == :dstr && one_literal?(node.location)

    "(#{node.type} #{children.map { |child| write(child, names) }.join(' ')})"
  end

  def write_atom(atom, names)
    return atom.inspect unless names && atom.is_a?(Symbol) && atom.match?(NAME)

    "N#{names[atom] ||= names.size}"
  end

  def one_literal?(location) = location.is_a?(Parser::Source::Map::Heredoc) || location&.begin

  def one_string(node)
    parts = node.children.chunk_while { |a, b| [a, b].all? { |part| part.type == :str } }.map do |run|
      run.first.type == :str ? Parser::AST::Node.new(:str, [run.sum("") { |part| part.children.first }]) : run.first
    end
    parts.one? && parts.first.type == :str ? parts.first : Parser::AST::Node.new(:dstr, parts)
  end

  def parser_pairs
    File.readlines(File.join(__dir__, "parser_pairs.txt"), chomp: true).filter_map do |line|
      next if line.strip.empty? || line.start_with?("#")

      [line, *line.split(" ||| ").map { |part| part.gsub(/\\\\n|\\n/) { |escape| escape == "\\n" ? "\n" : "\\n" } }]
    end
  end
end
