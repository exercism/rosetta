require "test_helper"

# Rosetta renames a name that the solution defines, even if Elm imports the
# name into every module. One case shows this for a function and one for a
# type, and this test checks every such name.
class ElmBuiltInNamesTest < RosettaTest
  track "elm"

  FUNCTIONS = %w[toFloat round floor ceiling truncate max min compare not xor modBy remainderBy
                 negate abs clamp sqrt logBase e pi cos sin tan acos asin atan atan2
                 degrees radians turns toPolar fromPolar isNaN isInfinite identity always never
                 number comparable appendable compappend].freeze

  TYPES = %w[Int Float Order GT EQ LT Bool True False Never List Maybe Just Result Ok
             Err String Char Tuple Debug Program Cmd Sub].freeze

  FUNCTIONS.each do |name|
    define_method("test_a_function_called_#{name}_is_renamed") do
      assert_same_representation "#{name} count =\n    count", "renamed count =\n    count"
    end
  end

  TYPES.each do |name|
    define_method("test_a_type_called_#{name}_is_renamed") do
      assert_same_representation "type #{name} = Round", "type Renamed = Round"
    end
  end
end
