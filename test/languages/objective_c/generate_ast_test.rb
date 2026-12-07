require_relative "stage_helper"

# Tests Objective-C's GenerateAST stage. Each assert_same pair is code that
# an Objective-C compiler reads the same way, ignoring comments and spacing,
# and each refute_same pair is code that it reads differently. The last test
# lists the pairs where this stage deliberately differs from the compiler.
class ObjectiveCGenerateASTTest < Minitest::Test
  include ObjectiveCStages

  def test_drops_comments_and_layout
    assert_same "// a\n@implementation A\n- (int)f { return 1; } /* b */\n@end\n",
      "@implementation A\n-(int)f{return 1;}\n@end"
  end

  def test_c_numbers_and_strings_are_their_values
    assert_same "int x = 0x1F;", "int x = 31;"
    assert_same 'const char *s = "a" "b";', 'const char *s = "ab";'
  end

  def test_objective_c_strings_are_their_values
    assert_same 'id s = @"a\\x41\\n";', 'id s = @"aA\\012";'
    assert_same 'id s = @"a" @"b";', 'id s = @"ab";'
    assert_same 'id s = @"a" "b";', 'id s = @"ab";'
    refute_same 'id s = @"a";', 'id s = @"b";'
    refute_same 'id s = @"a";', 'id s = "a";'
  end

  def test_boxed_values_arrays_and_dictionaries
    assert_same "id x = @[@1, @(2)];", "id x = @[ @1 , @2 ];"
    refute_same "id x = @[@1];", "id x = @{@1: @1};"
    refute_same "id x = @1;", "id x = 1;"
  end

  def test_selectors_keep_their_names
    refute_same "SEL s = @selector(a:);", "SEL s = @selector(b:);"
    refute_same "SEL s = @selector(a:);", "SEL s = @selector(a);"
  end

  # These keywords and punctuation are the only difference between each pair.
  def test_keeps_the_tokens_that_tell_programs_apart
    refute_same "@implementation A\n- (int)f { return 1; }\n@end\n", "@implementation A\n+ (int)f { return 1; }\n@end\n"
    refute_same "@interface A ()\n@end\n", "@interface A\n@end\n"
    refute_same "@interface A (B)\n@end\n", "@interface A : B\n@end\n"
    refute_same "@implementation A\n@synthesize x;\n@end\n", "@implementation A\n@dynamic x;\n@end\n"
    refute_same "void f(void) { @autoreleasepool { g(); } }", "void f(void) { { g(); } }"
    refute_same "id f(id a) { return [a b:1 :2]; }", "id f(id a) { return [a b:1 c:2]; }"
  end

  private
  def ast(source) = write(generate_ast(source))
  def assert_same(first, second) = assert_equal(ast(first), ast(second))
  def refute_same(first, second) = refute_equal(ast(first), ast(second))
end
