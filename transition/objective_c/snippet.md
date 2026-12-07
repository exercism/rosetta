# How Rosetta differs from the original snippet extractor for Objective-C

These are the Objective-C-specific changes:

- **The snippet skips the `#import`, `@import` and `#include` lines at the top of the file.** These lines only load headers and modules, so the snippet now uses its lines for the solution's own code. For example, the snippet for this file used to start at `#import "Leap.h"`, and now starts at `@implementation Leap`:
  ```objective-c
  #import "Leap.h"

  @implementation Leap
  - (BOOL)isLeapYear { return YES; }
  @end
  ```

## Global changes

Additionally, there are global changes that apply (see the [transition README](../README.md#snippet) for full details):

- Every comment is removed, wherever it is.
- Tracks without their own rules lose their comments too.
