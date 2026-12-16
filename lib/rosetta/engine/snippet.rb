module Rosetta::Engine
  # The website shows the start of each solution on its card. Each
  # language's snippet is a class called Spec in a module called Snippet,
  # such as Ruby::Snippet::Spec. It subclasses this one, and lists what to
  # leave out of the snippet (docs/snippets.md describes every declaration):
  #
  #   module Rosetta::Languages::Ruby::Snippet
  #     class Spec < Rosetta::Engine::Snippet
  #       remove :comments
  #       skip_at_top "require", "require_relative"
  #     end
  #   end
  #
  # A language keeps its snippet in its folder (`languages/ruby/snippet/
  # spec.rb`), and the engine loads it like a stage. A track with no
  # language of its own gets VerbatimSnippet.
  #
  # The engine runs the snippet on the solution's main file (see
  # FindMainFile), with the tree from the language's grammar, before any
  # stage changes it. FindRemovedNodes, FindSkippedStatements and FindWrapper
  # find the code to leave out. A snippet that declares lines_only removes the
  # comments found in the tree, and SkipLines skips the lines at the top and
  # the bottom. If the file doesn't parse, or the track has no language, the
  # snippet is the code as the student wrote it.
  #
  # Each removal cuts the bytes out of the original source (see CutRanges),
  # so the student's formatting stays. Then TidyLines drops the lines left
  # empty, and the snippet keeps the first MAX_LINES lines and cuts each
  # one after MAX_LINE_LENGTH characters. If the main file is over
  # MAX_SOLUTION_BYTES, the snippet is its first MAX_LINES lines.
  class Snippet
    include Mandate

    MAX_LINES = 15
    MAX_LINE_LENGTH = 200

    REMOVABLE = %i[comments docstrings].freeze

    extend InheritDeclarations
    declarations_in :@version, :@lines_only, :@removed, :@container_types, :@container_bodies, :@container_end_types,
                    :@wrapper_bodies, :@unindent, :@skipped_words, :@skipped_blocks, :@skipped_bottom_words, :@removed_line_words

    initialize_with :source, :tree

    class << self
      # The snippet's version. Bump it whenever the track's snippet of any
      # solution could change, so the website knows to make them again.
      def version(number = nil) = number ? @version = number : @version || 1

      # Things to remove wherever they are: :comments, and :docstrings for a
      # language that declares docstrings_are. The language declares both in
      # its Spec.
      def remove(*things)
        unknown = things - REMOVABLE
        raise ArgumentError, "A snippet can't remove #{unknown.map(&:inspect).join(', ')}" if unknown.any?

        removed.concat(things)
      end

      # Node types that hold the rest of the file after a header line, such
      # as F#'s `module Leap`. If skip_at_top skips one, it skips only the
      # header (and its closing bracket, if it has one), and goes on with
      # the statements inside.
      #
      # If the grammar puts the statements inside the container in a node of
      # their own, name its type too, as in Julia's
      # `containers module_definition: :block`.
      def containers(*types, **bodies)
        container_types.concat((types + bodies.keys).map(&:to_s))
        container_bodies.merge!(bodies.to_h { |type, body| [type.to_s, body.to_s] })
      end

      # Node types that close a container, for a grammar that gives the
      # closing line a node of its own, such as Dyalog APL's `:EndNamespace`.
      # It goes with the container's header, as a closing bracket does.
      def container_ends(*types) = container_end_types.concat(types.map(&:to_s))

      # Node types that wrap a whole solution, each with the type of the node
      # that holds its brackets and the code inside, as in Java's
      # `wrapped_in class_declaration: :class_body`. If one is the only
      # statement left in the file after the skipped ones, the snippet shows
      # the code inside it (see FindWrapper).
      def wrapped_in(**bodies) = wrapper_bodies.merge!(bodies.to_h { |type, body| [type.to_s, body.to_s] })

      # Removes the indentation that every line of the snippet has, for a
      # language that indents the code inside a container, such as Dyalog
      # APL's `:Namespace`.
      def unindent = @unindent = true

      def unindent? = !!@unindent

      # Words that start the statements to skip at the top of the file, such
      # as "require" or "#include". A word is a string, because it is text
      # from the student's code (a symbol names something Rosetta knows, such
      # as :comments). For a snippet that works on lines, a pair
      # skips a block of lines: from a line that starts with the first word to the
      # next line that holds the second (such as ABAP's
      # "CLASS" => "IMPLEMENTATION.").
      def skip_at_top(*words, **blocks)
        raise ArgumentError, "Only lines can be skipped as a block" if blocks.any? && !lines_only?

        skipped_words.concat(strings(:skip_at_top, words))
        skipped_blocks.merge!(strings(:skip_at_top, blocks.keys).zip(strings(:skip_at_top, blocks.values)).to_h)
      end

      # For a snippet that works on lines: words that start lines to skip at
      # the bottom of the file, such as Lean's `end`.
      def skip_at_bottom(*words)
        raise ArgumentError, "Only lines can be skipped at the bottom" unless lines_only?

        skipped_bottom_words.concat(strings(:skip_at_bottom, words))
      end

      # For a snippet that works on lines: words that start lines to remove
      # wherever they are, such as MIPS's `.data`.
      def remove_lines(*words)
        raise ArgumentError, "Only lines can be removed by the words that start them" unless lines_only?

        removed_line_words.concat(strings(:remove_lines, words))
      end

      # Applies the rules to lines, for a grammar with no useful tree for the
      # code at the top of a file. The comments still come from the tree.
      # Call it before the other rules.
      def lines_only = @lines_only = true

      def lines_only? = !!@lines_only

      def strings(option, words)
        symbol = words.find { |word| !word.is_a?(String) }
        return words unless symbol

        raise ArgumentError, "#{option} takes strings (text from the student's code), not #{symbol.inspect}. Write \"#{symbol}\"."
      end

      def removes?(node, parent)
        (removed.include?(:comments) && comment?(node)) || (removed.include?(:docstrings) && docstring?(node, parent))
      end

      # A comment is any node with "comment" in its type, or a type listed
      # in the Spec's comments_are.
      def comment?(node) = node.type.include?("comment") || language.comment_types.include?(node.type)

      # A docstring is code listed in the Spec's docstrings_are. A snippet
      # can define this method itself, for docstrings that a code pattern
      # can't describe (as Python's does). It receives the node and its
      # parent.
      def docstring?(node, _parent) = language.docstring?(node)

      def container?(node) = container_types.include?(node.type)
      def container_body?(container, node) = container_bodies[container.type] == node.type
      def container_end?(node) = container_end_types.include?(node.type)
      def wrapper_body?(wrapper, node) = wrapper_bodies[wrapper.type] == node.type

      # The language whose grammar parses the solution: the Common::Spec
      # beside the snippet. It is nil for VerbatimSnippet.
      def language
        owner = Object.const_get(name.delete_suffix("::Snippet::Spec"))
        Rosetta::Engine.language_module?(owner) ? owner::Common::Spec : nil
      end

      # Matches text that starts with one of the words, in any case (Common
      # Lisp's `(DEFPACKAGE` is `(defpackage`). If a word ends in a letter,
      # digit or underscore, it must end there, so "require" doesn't match
      # `require_relative`. Returns nil if there are no words.
      def starts_with(words)
        return nil if words.empty?

        alternatives = words.map { |word| word.match?(/\w\z/) ? "#{Regexp.escape(word)}(?!\\w)" : Regexp.escape(word) }
        /\A(?:#{alternatives.join('|')})/i
      end

      def starts_with_skipped_word?(text) = (@skip_pattern ||= [starts_with(skipped_words)]).first&.match?(text)

      def removed = @removed ||= []
      def container_types = @container_types ||= []
      def container_bodies = @container_bodies ||= {}
      def container_end_types = @container_end_types ||= []
      def wrapper_bodies = @wrapper_bodies ||= {}
      def skipped_words = @skipped_words ||= []
      def skipped_blocks = @skipped_blocks ||= {}
      def skipped_bottom_words = @skipped_bottom_words ||= []
      def removed_line_words = @removed_line_words ||= []
    end

    def call
      return finish(source.each_line.first(MAX_LINES)) unless tree

      # If skipping leaves nothing, such as a file that only holds an empty
      # namespace, keep the containers and the wrapper. If that leaves
      # nothing too, skip nothing.
      lines = %i[all not_containers none].lazy.map { |skip| TidyLines.(rules.lines_only? ? from_lines(skip) : from_tree(skip)) }
      shown = (lines.find(&:any?) || []).first(MAX_LINES)
      finish(rules.unindent? ? Unindent.(shown) : shown)
    end

    private
    def rules = self.class

    def from_tree(skip)
      skipped = skip == :none ? [] : FindSkippedStatements.(rules, tree, source, containers: skip == :all)
      wrapper = skip == :all ? FindWrapper.(rules, tree, source) : []
      CutRanges.(source, skipped + wrapper + removed)
    end

    def from_lines(skip)
      lines = remove_lines(CutRanges.(source, removed))
      skip == :none ? lines : SkipLines.(rules, lines)
    end

    # The comments and docstrings to remove. A language with comment_text
    # blanks its comments out before parsing, so they aren't in the tree.
    def removed
      found = FindRemovedNodes.(rules, tree)
      comment_text = rules.language.parse_options[:comment_text]
      return found unless comment_text && rules.removed.include?(:comments)

      found + BlankComments.ranges(source, comment_text[:pattern], outside: comment_text[:outside])
    end

    # Removes the lines that start with one of the words given to
    # remove_lines.
    def remove_lines(lines)
      pattern = rules.starts_with(rules.removed_line_words)
      return lines unless pattern

      lines.map { |line| line unless line&.lstrip&.match?(pattern) }
    end

    # Keeps the first lines, and cuts each one after MAX_LINE_LENGTH
    # characters, keeping its line break.
    def finish(lines)
      lines = lines.first(MAX_LINES)
      lines.pop while lines.last&.strip&.empty?
      lines.map do |line|
        text = line.chomp
        text.length > MAX_LINE_LENGTH ? text[0, MAX_LINE_LENGTH] + line[text.length..] : line
      end.join
    end
  end
end
