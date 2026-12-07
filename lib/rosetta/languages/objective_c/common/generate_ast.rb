# docs/common.md and docs/writing-generate-ast.md define the declarations and
# helpers in this file.
# Objective-C is C with classes and messages, and its grammar gives C's tree
# for the code that the two share. So this stage runs C's GenerateAST, and
# only adds what Objective-C writes differently.
module Rosetta::Languages::ObjectiveC::Common
  class GenerateAST < Rosetta::Languages::C::Common::GenerateAST
    # Strip the keywords that sit in a fixed place, because the node types
    # already show them.
    # @interface Leap : NSObject @end  ->  (class_interface Leap : NSObject)
    strip_tokens "@interface", "@implementation", "@protocol", "@end", "@property", "@throw", "@import",
                 "@try", "@catch", "@finally", "@synchronized", "@selector"

    # Strip the `@` of a boxed value, an array, a dictionary and a forward
    # declaration, because the node types already show it.
    # @[@1, @(x)]  ->  (array_literal (at_expression 1) (at_expression x))
    strip_tokens "@", "class", only_in: [:at_expression, :array_literal, :dictionary_literal, :class_declaration]

    # Strip the `^` of a block and the `:` of a method's parameter and a
    # dictionary's entry, because the node types already show them.
    # ^(int x) { }  ->  (block_literal (parameter_list (parameter_declaration int x)) (compound_statement))
    strip_tokens "^", only_in: [:block_literal, :block_pointer_declarator, :abstract_block_pointer_declarator]
    strip_tokens ":", only_in: [:method_parameter, :dictionary_pair]

    # Keep the brackets of a category or a class extension, because they are
    # the only thing that tells `@interface Leap ()` from `@interface Leap`.
    keep_tokens "(", ")", in: [:class_interface, :class_implementation]

    def call
      super.tap do
        write_objective_c_strings_as_their_values!
        mark_the_name_of_each_class_and_protocol!
        mark_the_variable_of_each_for_in_loop!
      end
    end

    private
    ### Values ###

    # Turn each plain `@"..."` string into a boxed value that holds the
    # string's value, so it stays apart from a C string. Join strings
    # written next to each other, as the compiler does. The result is an
    # Objective-C string if any of them is one.
    #
    # @"a\x41"  ->  (at_expression "aA")
    # @"a" @"b"  ->  (at_expression "ab")
    # @"a" "b"  ->  (at_expression "ab")
    def write_objective_c_strings_as_their_values!
      transform(tree, '(string_literal "@") @string') do |match|
        parts = match.node.children.drop(1)
        next nil unless parts.all? { |part| ['"', "string_content", "escape_sequence"].include?(part.type) }

        build(:at_expression, string_value(parts))
      end
      transform(tree, "(concatenated_string) @string") do |match|
        parts = match.node.children
        next nil unless parts.any? { |part| part.type == "at_expression" } && parts.all? { |part| string_value?(part) }

        build(:at_expression, literal(parts.map { |part| text_of(part) }.join))
      end
    end

    def string_value(parts)
      literal(parts.select(&:named?).map { |part| part.type == "escape_sequence" ? decode(part.text) : part.text }.join)
    end

    def string_value?(node)
      return true if node.type == "literal"

      node.type == "at_expression" && node.children.one? && node.children.first.type == "literal"
    end

    ### Declarations ###

    # Mark the name of each class and protocol as its `name`, so that
    # representation/spec.rb can list it as a definition. A category or a
    # class extension adds to a class defined elsewhere, so only the
    # category's name is marked.
    # @interface Leap : NSObject  ->  Leap is the name
    # @interface NSString (Leap)  ->  Leap is the name
    def mark_the_name_of_each_class_and_protocol!
      each_node(tree) do |node, _|
        next unless ["class_interface", "class_implementation", "protocol_declaration"].include?(node.type)

        name = node.children.find { |child| child.field == "category" } ||
               (node.children.none? { |child| child.type == "(" } && node.children.find { |child| child.type == "identifier" })
        name.field = "name" if name
      end
    end

    # Mark the variable of each `for ... in` loop that declares one as its
    # `declarator`, so that representation/spec.rb can list it as a definition.
    # for (id x in xs)  ->  x is the declarator
    def mark_the_variable_of_each_for_in_loop!
      each_node(tree) do |node, _|
        next unless node.type == "for_statement" && node[:type]

        index = node.children.index { |child| child.type == "in" }
        variable = index && node.children[index - 1]
        variable.field = "declarator" if variable&.type == "identifier"
      end
    end
  end
end
