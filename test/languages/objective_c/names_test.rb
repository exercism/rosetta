require_relative "stage_helper"

# Checks Objective-C's declarations of which nodes are names and which nodes
# define them (see objective_c/representation/spec.rb), through the engine's
# renaming.
class ObjectiveCNamesTest < Minitest::Test
  include ObjectiveCStages

  def test_renames_classes_and_protocols
    source = "@protocol P <NSObject>\n@end\n@interface A : NSObject <P>\n@end\n@implementation A\n@end\n"
    assert_equal %w[A P], renamed(source)
  end

  def test_renames_a_category_and_keeps_the_class_it_adds_to
    assert_equal %w[Extra], renamed("@interface NSString (Extra)\n@end\n@implementation NSString (Extra)\n@end\n")
  end

  def test_renames_methods_and_their_parameters
    source = "@interface A : NSObject\n- (BOOL)is:(int)a by:(int)b;\n+ (int)twice:(int)c;\n@end\n"
    assert_equal %w[A a b by c is twice], renamed(source)
  end

  def test_renames_properties_instance_variables_and_synthesized_names
    source = "@interface A : NSObject {\n  int _count;\n}\n@property (nonatomic) NSString *name;\n@property int size;\n@end\n" \
             "@implementation A\n@synthesize name = _name;\n@end\n"
    assert_equal %w[A _count _name name size], renamed(source)
  end

  def test_renames_a_property_and_its_instance_variable_together
    source = "@interface A : NSObject\n@property int year;\n@end\n@implementation A\n- (int)f { return _year; }\n@end\n"
    marks = marks(source)
    assert_equal([["year", true], ["_year", true]], marks.select { |text, _| text.end_with?("year") })
    tree = prepare(source)
    Rosetta::Engine::RenameUserDefinedNodes.([tree], ObjectiveC::Representation::Spec)
    mapping = Rosetta::Engine::NumberPlaceholders.(tree, ObjectiveC::Representation::Spec)
    assert_equal "year", mapping[write(tree)[/_(PLACEHOLDER_\d+)/, 1]]
  end

  def test_renames_the_variables_of_blocks_and_loops
    source = "void f(NSArray *xs) {\n  int (^add)(int, int) = ^int(int a, int b) { return a + b; };\n" \
             "  for (id x in xs) { }\n  for (NSString *s in xs) { }\n}"
    assert_equal %w[a add b f s x xs], renamed(source)
  end

  def test_renames_every_use_of_a_defined_name
    source = "@implementation A\n- (int)total { return [self count] + self.size; }\n- (int)count { return 1; }\n" \
             "- (int)size { return 2; }\n@end\n"
    marks = marks(source)
    assert(marks.select { |text, _| %w[A total count size].include?(text) }.all?(&:last))
  end

  def test_keeps_names_the_solution_does_not_define
    source = "@implementation A\n- (id)f:(NSString *)s { return [[NSMutableArray alloc] initWithObjects:s, nil]; }\n@end\n"
    assert_equal %w[A f s], renamed(source)
  end

  private
  # The names that the engine renames, sorted.
  def renamed(source) = marks(source).select(&:last).map(&:first).uniq.sort

  # Each name leaf's text, and whether the engine renames it, in source order.
  def marks(source)
    tree = prepare(source)
    Rosetta::Engine::RenameUserDefinedNodes.([tree], ObjectiveC::Representation::Spec)
    leaves = []
    tree.each_descendant { |node| leaves << [node.text, node.renamed] if ObjectiveC::Representation::Spec.name?(node) }
    leaves
  end
end
