# Delphi and Free Pascal are dialects of Object Pascal, and both tracks use
# the same grammar. So Delphi reads its files the way Free Pascal does, and
# its stages build on Free Pascal's.
module Rosetta::Languages::Delphi::Common
  class Spec < Rosetta::Engine::Language
    tracks "delphi"
    grammar "pascal"
    extensions ".pas"

    # Treat these as comments. A solution that passes its tests already
    # compiles with its compiler directives, so they go too.
    comments_are :comment, # x := 1; «// The answer»
                 :pp       # «{$R *.res}»

    # Keep the whole text of each string. The grammar leaves the digits of a
    # character code such as `#10` out of its tree.
    text_nodes :literalString # «'a'#10'b'»
  end
end
