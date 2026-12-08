module Rosetta::Languages::DyalogApl::Common
  class Spec < Rosetta::Engine::Language
    tracks "dyalog-apl"
    grammar "apl"
    extensions ".aplf", ".apln"

    # Treat these as comments.
    comments_are :comment # x←1 «⍝ The answer»

    # Write each comment and each of a dfn's own names as one leaf, because
    # the grammar leaves their text out of its tree.
    text_nodes :comment,         # «⍝ The answer»
               :dfn_identifier,  # {«⍵»+1}
               :dop_identifier,  # {«∇∇» ⍵}
               :dop1_identifier, # {«⍺⍺» ⍵}
               :dop2_identifier  # {⍺⍺ «⍵⍵» ⍵}

    # Keep the text between the items in brackets, because a line break
    # there turns the brackets into array notation, and the grammar leaves
    # line breaks out of its tree.
    text_between_children :parenthesis,
                          :dfn_parenthesis,
                          :dop1_parenthesis,
                          :dop2_parenthesis
  end
end
