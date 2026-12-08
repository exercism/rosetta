module Rosetta::Languages::DyalogApl::Representation
  class Spec < Rosetta::Engine::Representation
    version 2

    # Rename names. A primitive is a symbol and a system name starts with
    # `⎕`, so neither is ever one.
    names_are :identifier # «total»←0

    # Rename the names that assignments, the headers of traditional
    # functions, `:For` loops, labels, namespaces and classes define.
    names_are_defined_by :assign_left,                         # «total»←0
                         :tradfn,                              # «r»←«a» «Add» «b»;«sum»
                         :tradop1,                             # «r»←(«f» «Twice») «x»
                         :tradop2,                             # «r»←(«f» «Then» «g») «x»
                         :for_var_names,                       # :For «item» :In items
                         :label,                               # «again»: →again
                         member: :member_name,                 # («name»: 'Ada')
                         namespace_statement: :namespace_name, # :Namespace «Leap»
                         class_statement: :class_name,         # :Class «Clock»
                         field_statement: :field_name,         # :Field «hours»
                         property_statement: :property_name,   # :Property «Minutes»
                         interface_statement: :interface_name  # :Interface «Shape»
  end
end
