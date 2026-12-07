# The website shows the first lines of each solution on its card. This file
# says what to leave out of an Objective-C solution's snippet, so that the
# card shows the student's own code. docs/snippets.md explains each
# declaration.
module Rosetta::Languages::ObjectiveC::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 2

    # Remove every comment, wherever it is.
    remove :comments # int x = 1; «// The answer»

    # Skip the imports and header guards at the top of the file, up to the first other statement.
    skip_at_top "#import",  # «#import <Foundation/Foundation.h>»
                "@import",  # «@import Foundation;»
                "#include", # «#include <stdbool.h>»
                "#ifndef",  # «#ifndef LEAP_H»
                "#pragma"   # «#pragma once»
  end
end
