module Rosetta::Languages::Awk::Common
  class Spec < Rosetta::Engine::Language
    tracks "awk"
    grammar "awk"
    extensions ".awk"

    # Read a solution with no AWK file as Bash, because the basics
    # exercise's solution is a shell script that runs awk (basics.sh).
    other_solutions_are "bash"

    # Treat these as comments.
    comments_are :comment # x = 1 «# The answer»

    # Read each regular expression as one leaf, because AWK's parser keeps
    # a regular expression as its text.
    text_nodes :regexp # «/^[a-z]+$/»
  end
end
