# The website shows the first lines of each solution on its card. This file
# says what to leave out of a Java solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::Java::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 3

    # Remove every comment, wherever it is.
    remove :comments # int x = 1; «// The answer»

    # Skip the package declaration and imports at the top of the file, up to the first other statement.
    skip_at_top "package", # «package leap;»
                "import"   # «import java.util.List;»

    # Show only the code inside a class that holds the whole solution. A file
    # with several classes, enums, records or interfaces keeps their headers.
    wrapped_in class_declaration: :class_body # «class Leap {» ... «}»

    # Remove the indentation of the code inside a class.
    unindent
  end
end
