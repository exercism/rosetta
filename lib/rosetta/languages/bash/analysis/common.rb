# docs/analysis.md defines the helpers in this file.
module Rosetta::Languages::Bash::Analysis
  class Common < Rosetta::Engine::ExerciseAnalysis
    ### Guards ###

    # Each guard turns on one of the checks below for the exercise. The
    # checks run before the exercise's `call`.
    class << self
      # Every stub starts with comments that end with this line, and asks the
      # student to remove them.
      def guard_leftover_boilerplate! = guards << [:check_for_leftover_boilerplate!]

      # A comment if the solution runs one of the commands, with any
      # arguments or redirects (see commands_run_by). A function of the same
      # name, defined in the solution, runs in place of the command, so
      # calling it doesn't count.
      #   guard_avoids_commands! "rev", comment: "bash.reverse-string.uses_rev"
      def guard_avoids_commands!(*names, comment:) = guards << [:check_avoids_commands!, names, comment]
    end

    BOILERPLATE = "# *** PLEASE REMOVE THESE COMMENTS BEFORE SUBMITTING YOUR SOLUTION ***".freeze

    # Each of these runs the command named by its first argument that
    # isn't an option or an assignment.
    #   xargs -n1 rev
    #   env LC_ALL=C rev
    WRAPPERS = ["command", "exec", "xargs", "env", "nohup"].freeze

    private
    ### Checks ###

    def check_for_leftover_boilerplate!
      actionable!("bash.general.boilerplate_comment") if code_comments.any? { |comment| comment.strip == BOILERPLATE }
    end

    def check_avoids_commands!(names, key)
      actionable!(key) if commands.any? { |command| names.intersect?(commands_run_by(command)) }
    end

    ### Questions ###

    def commands
      found = []
      tree.each_descendant { |node| found << node if node.type == "command" }
      found
    end

    def function_names
      found = []
      tree.each_descendant { |node| found << node[:name].text if node.type == "function_definition" }
      found
    end

    # The names of the commands that the command runs. A command named by a
    # path, or run by one of the WRAPPERS, never runs a function.
    #   rev                  ->  "rev", unless the solution defines `rev`
    #   $cmd, after cmd=rev  ->  "rev", unless the solution defines `rev`
    #   /usr/bin/rev         ->  "rev"
    #   command rev          ->  "command" and "rev"
    def commands_run_by(command)
      named = words(command[:name]) - function_names
      wrapped = WRAPPERS.include?(command[:name]&.text) ? words(wrapped_argument(command)) : []
      (named + wrapped).map { |name| File.basename(name) }
    end

    def wrapped_argument(command)
      arguments = command.children.select { |child| child.field == "argument" }
      arguments.find { |argument| !argument.text&.start_with?("-") && !argument.text&.include?("=") }
    end

    # The words that a command's name or argument can stand for. A variable
    # stands for each word assigned to it.
    #   rev, "rev" or 'rev'     ->  "rev"
    #   $cmd, ${cmd} or "$cmd"  ->  each word assigned to cmd, such as "rev" after cmd=rev
    def words(node)
      return [] unless node
      return [node.text] if node.text
      return assigned_words.fetch(node.children.first.text, []) if variable?(node)

      node.children.one? ? words(node.children.first) : []
    end

    def variable?(node)
      ["simple_expansion", "expansion"].include?(node.type) && node.children.one? && node.children.first.type == "variable_name"
    end

    memoize
    def assigned_words
      found = Hash.new { |hash, name| hash[name] = [] }
      tree.each_descendant do |node|
        found[node[:name].text] << node[:value].text if node.type == "variable_assignment" && node[:value]&.text
      end
      found
    end
  end
end
