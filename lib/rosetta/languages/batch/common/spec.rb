module Rosetta::Languages::Batch::Common
  class Spec < Rosetta::Engine::Language
    tracks "batch"
    grammar "batch"
    extensions ".bat", ".cmd"

    # Treat these as comments.
    comments_are :comment # set x=1 & «rem The answer»

    # Keep the text of a command's arguments, a value, and the items of a
    # loop as one leaf each, because the grammar leaves out the spaces
    # between their words, and GenerateAST splits them the way cmd.exe does.
    text_nodes :argument_list,                 # echo «One for %name%, one for me.»
               :assignment_value,              # set name=«you»
               :quoted_assignment_value,       # set "name=«you»"
               :caret_quoted_assignment_value, # set ^"name=«you»^"
               :for_set,                       # for %%i in («a b c») do echo %%i
               :bracketed_value,               # if «[%1]»==[] exit /b 1
               :paren_expression               # if «(%a%)»==(1) exit /b 1

    # Keep the keywords that the grammar leaves out of its tree, such as
    # the `not` of `if not`, the target of `goto` and the `/b` of `exit`.
    text_between_children :if_stmt,          # «if not defined »name exit /b 1
                          :else_clause,      # ) «else »(
                          :goto_stmt,        # «goto :next»
                          :call_stmt,        # «call :count »%1
                          :exit_stmt,        # «exit /b »0
                          :echo_off,         # @«echo off»
                          :setlocal_stmt,    # «setlocal enabledelayedexpansion»
                          :endlocal_stmt,    # «endlocal»
                          :for_stmt,         # «for »%%i« in (»a b«) do »echo %%i
                          :variable_assignment,
                          :arithmetic_assignment,
                          :prompt_assignment
  end
end
