module Rosetta::Engine
  # Finds the node that wraps the whole solution (see Snippet.wrapped_in),
  # such as the class in a Java file, and returns the byte ranges of its
  # header and its closing bracket, so that the snippet shows the code inside.
  #
  # If the file has any other statement that the snippet shows, such as a
  # second class, it returns no ranges, because without the headers the
  # reader couldn't tell which class each method belongs to.
  class FindWrapper
    include Mandate

    initialize_with :rules, :tree, :source

    def call
      return [] unless statements.one? && body

      opening, closing = body.children.values_at(0, -1)
      [wrapper.span.begin...with_spaces_after(opening), closing.span, *punctuation.map(&:span)]
    end

    private
    memoize
    def statements = shown.select(&:named?)

    memoize
    def punctuation = shown.reject(&:named?)

    memoize
    def shown
      tree.children.reject do |node|
        rules.removes?(node, tree) || rules.starts_with_skipped_word?(source.byteslice(node.span))
      end
    end

    def wrapper = statements.first

    memoize
    def body = wrapper.children.find { |child| rules.wrapper_body?(wrapper, child) }

    # The end of the bracket and any spaces after it, so that code on the
    # same line as the bracket starts at the left.
    def with_spaces_after(bracket)
      bracket.span.end + source.byteslice(bracket.span.end..)[/\A[ \t]*/].bytesize
    end
  end
end
