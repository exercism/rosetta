require "test_helper"

class ObjectiveCRepresentationMessagesTest < RosettaTest
  track "objective-c"

  def test_keeps_selectors_with_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SEL action = @selector(greet:);
    SOLUTION
      SEL action = @selector(greet);
    DIFFERENT
  end

  def test_keeps_the_labels_of_message_parts
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      id run(id list) { return [list insert:1 at:2]; }
    SOLUTION
      id run(id list) { return [list insert:1 position:2]; }
    DIFFERENT
  end

  def test_keeps_unlabelled_message_parts_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      id run(id list) { return [list insert:1 :2]; }
    SOLUTION
      id run(id list) { return [list insert:1 at:2]; }
    DIFFERENT
  end
end
