# docs/writing-generate-ast.md defines the helpers in this file.
# This stage runs only on the analysis's tree. A student can import a
# module's functions under another name, or expose them so they need no
# module name, and the tests can't tell. So this stage writes each call
# to an imported function with the module's own name, and each check can
# then find it with one pattern, such as `Set.diff`.
module Rosetta::Languages::Elm::Analysis
  class Normalise < Rosetta::Engine::Normalise
    def call
      super.tap do |root|
        write_each_imported_function_with_its_module_name!(root)
        write_basics_functions_without_their_module_name!(root)
      end
    end

    private
    # Write a function from an aliased module, or a function that an import
    # exposes, with the module's name. Keep the imports as they are. A name
    # bound by the solution itself, such as its own `diff` or an argument
    # called `size`, keeps its name.
    # import Set as S  ->  S.diff a b  ->  Set.diff a b
    # import Set exposing (diff)  ->  diff a b  ->  Set.diff a b
    # import Set exposing (..)  ->  diff a b  ->  Set.diff a b
    def write_each_imported_function_with_its_module_name!(root)
      imports = root.children.select { |node| node.type == "import_clause" }
      aliases = imports.to_h { |import| [import[:asClause]&.[](:name)&.text, import[:moduleName]] }.except(nil)
      exposed = imports.flat_map { |import| exposed_values(import).map { |name| [name, import[:moduleName]] } }.to_h
      exposed = exposed.except(*BoundNames.(root))

      each_node(root) do |node, _|
        next unless node.type == "value_qid"

        module_name = node.children.one? ? exposed[node.children.first.text] : aliases[node.children.first.text]
        node.children = [*qualifier(module_name), *node.children.last(1)] if module_name
      end
    end

    # Write a function from Basics, which every module imports, with no
    # module name.
    # Basics.max a b  ->  max a b
    def write_basics_functions_without_their_module_name!(root)
      each_node(root) do |node, _|
        if node.type == "value_qid" && node.children.size == 3 && node.children.first.text == "Basics"
          node.children = node.children.last(1)
        end
      end
    end

    # The checks only ask about functions from these modules of elm/core,
    # so an import that exposes everything with `exposing (..)` needs only
    # their functions.
    EXPORTS = {
      "Dict" => ["empty", "singleton", "insert", "update", "remove", "isEmpty", "member", "get", "size", "keys", "values",
                 "toList", "fromList", "map", "foldl", "foldr", "filter", "partition", "union", "intersect", "diff", "merge"],
      "List" => ["singleton", "repeat", "range", "map", "indexedMap", "foldl", "foldr", "filter", "filterMap", "length",
                 "reverse", "member", "all", "any", "maximum", "minimum", "sum", "product", "append", "concat", "concatMap",
                 "intersperse", "map2", "map3", "map4", "map5", "sort", "sortBy", "sortWith", "isEmpty", "head", "tail",
                 "take", "drop", "partition", "unzip"],
      "Maybe" => ["andThen", "map", "map2", "map3", "map4", "map5", "withDefault"],
      "Set" => ["empty", "singleton", "insert", "remove", "isEmpty", "member", "size", "union", "intersect", "diff",
                "toList", "fromList", "map", "foldl", "foldr", "filter", "partition"],
      "Tuple" => ["pair", "first", "second", "mapFirst", "mapSecond", "mapBoth"]
    }.freeze

    def exposed_values(import)
      items = Array(import[:exposing]&.children)
      module_name = import[:moduleName].children.filter_map(&:text).join(".")
      return EXPORTS.fetch(module_name, []) if items.any? { |item| item.type == "double_dot" }

      items.select { |item| item.type == "exposed_value" }.map { |value| value.children.first.text }
    end

    # The module's name and a dot, to put in front of a function's name.
    # List.Extra  ->  List . Extra .
    def qualifier(module_name)
      module_name.children.flat_map do |part|
        part.type == "upper_case_identifier" ? [leaf(:upper_case_identifier, part.text)] : [copy(part)]
      end + [build(:dot, token("."))]
    end
  end
end
