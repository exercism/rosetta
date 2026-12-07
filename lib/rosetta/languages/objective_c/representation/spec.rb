# Objective-C's representation starts with every declaration in C's, and
# adds the names that classes, methods and properties define.
module Rosetta::Languages::ObjectiveC::Representation
  class Spec < Rosetta::Languages::C::Representation::Spec
    version 6

    # Rename an instance variable that starts with `_` as the name without
    # the `_`, because a property called `year` stores its value in `_year`.
    names_are :identifier,       # «_year» = year;
              :field_identifier, # self->«_year»
        without_prefix: "_"

    # Rename the names of classes, categories and protocols.
    names_are_defined_by class_interface: :name,       # @interface «Leap» : NSObject
                         class_implementation: :name,  # @implementation «Leap»
                         protocol_declaration: :name   # @protocol «Shape»

    # Rename the parts of each method's name, and its parameters.
    names_are_defined_by :method_declaration,  # - (BOOL)«is»:(int)a «divisibleBy»:(int)b;
                         :method_definition,   # - (BOOL)«isLeapYear» { ... }
                         :method_parameter     # - (BOOL)is:(int)«a»

    # Rename properties, instance variables and the names given by
    # `@synthesize`.
    names_are_defined_by :struct_declarator,       # @property int «count»;, { int «_count»; }
                         :property_implementation  # @synthesize «name» = «_name»;

    # Rename the variables of blocks and of `for ... in` loops.
    names_are_defined_by block_pointer_declarator: :declarator,  # int (^«add»)(int, int)
                         for_statement: :declarator              # for (id «x» in xs)

    # Drop these imports, because a solution that passes its tests has already
    # imported every header and module it needs.
    imports "#import {{...}}",  # «#import <Foundation/Foundation.h>», «#import "Leap.h"»
            "@import {{_}};"    # «@import Foundation;»
  end
end
