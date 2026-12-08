module Rosetta::Engine
  # Finds the statements at the top of a file that a snippet's skip_at_top
  # skips, and returns their byte ranges in the source.
  #
  # It looks at the file's top-level statements in order. It skips each one
  # whose source starts with one of the words, and each node that `remove`
  # removes. It stops at the first other statement, so the same words
  # further down stay. Punctuation between the statements (such as Raku's
  # `;`) goes too, even where the tree leaves it out (such as R's `;`), but
  # a keyword token (such as Zig's `pub`) is code.
  #
  # For a container (see Snippet.containers), it skips only the header line,
  # and goes on with the statements inside. With containers: false, it stops
  # at a container instead.
  class FindSkippedStatements
    include Mandate

    initialize_with :rules, :tree, :source, containers: true

    def call = skip(tree.children, tree)

    private
    def skip(nodes, parent)
      skipped = []
      nodes.each_with_index do |node, index|
        next skipped << node.span if rules.removes?(node, parent) || punctuation?(node)
        return skipped unless rules.starts_with_skipped_word?(source.byteslice(node.span))
        return skipped if rules.container?(node) && !containers

        body = rules.container?(node) && first_on_a_later_line(node)
        next skipped << with_separator(node.span, nodes[index + 1]) unless body

        first, holder = body
        return skipped + [node.span.begin...start_of(first)] + closing(holder, first) +
               skip(statements_inside(node, first, holder), holder)
      end
      skipped
    end

    # Where the container's header ends: at the first statement inside it.
    # If the snippet removes the lines' shared indentation (see
    # Snippet.unindent), the header ends at the start of that statement's
    # line, so the statement keeps the same indentation as the lines after it.
    def start_of(first)
      return first.span.begin unless rules.unindent?

      before = source.byteslice(0, first.span.begin)
      before.bytesize - before[/[ \t]*\z/].bytesize
    end

    # The statements inside the container, from the first one. If the
    # container names a body node (as Julia's `module_definition: :block`
    # does), they are that node's statements.
    def statements_inside(container, first, holder)
      rest = holder.children.drop_while { |child| !child.equal?(first) }
      rules.container_body?(container, first) ? first.children + rest.drop(1) : rest
    end

    # The span, with the punctuation straight after it that the tree leaves
    # out, such as the `;` in R's `library(a); library(b)`.
    def with_separator(span, following)
      gap_end = following ? following.span.begin : source.bytesize
      after = source.byteslice(span.end, gap_end - span.end)[/\A[ \t]*[^\w\s]+/]
      after ? span.begin...(span.end + after.bytesize) : span
    end

    # The container's closing bracket (such as the `}` of `namespace x {`)
    # or closing line (see Snippet.container_ends), which goes with its
    # header, so it doesn't dangle at the end.
    def closing(holder, first)
      last = holder.children.last
      last && (!last.named? || rules.container_end?(last)) && !last.equal?(first) ? [last.span] : []
    end

    def punctuation?(node) = rules.container_end?(node) || (!node.named? && !node.type.match?(/\w/))

    # The first node inside the container that starts on a later line than
    # the container, with its parent. It looks inside a last child that
    # starts on the first line, such as the braces of `namespace App {`.
    def first_on_a_later_line(node)
      line_end = source.index("\n", source.byteslice(0, node.span.begin).length)
      return nil unless line_end

      line_end = source[0, line_end].bytesize
      parent = node
      loop do
        child = parent.children.find { |candidate| candidate.span.begin > line_end }
        return [child, parent] if child

        parent = parent.children.last
        return nil unless parent && parent.span.end > line_end
      end
    end
  end
end
