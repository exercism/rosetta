# Delphi's representation starts with every declaration in Free Pascal's,
# because the two dialects define names and load units in the same way.
module Rosetta::Languages::Delphi::Representation
  class Spec < Rosetta::Languages::FreePascal::Representation::Spec
    version 2

    # Rename the variables declared inside a block, which Delphi allows and
    # Free Pascal doesn't.
    names_are_defined_by :varAssignDef, # var «count» := 0;
                         :varDef        # var «count»: integer;
  end
end
