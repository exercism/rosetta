require "test_helper"

class Perl5RepresentationNamesTest < RosettaTest
  track "perl5"

  def test_keeps_functions_of_modules
    assert_names(
      <<~SOLUTION,
        my $total = sum(@items);
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[sum]
    )
  end

  def test_keeps_hash_keys
    assert_names(
      <<~SOLUTION,
        my $total = $person{name};
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[name]
    )
  end

  def test_keeps_isa_and_version
    assert_names(
      <<~SOLUTION,
        our @ISA = ('Base');
        our $VERSION = 1;
      SOLUTION
      placeholders: %w[],
      unchanged: %w[ISA VERSION]
    )
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        sub total { return uc $_[0] }
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[uc]
    )
  end

  def test_keeps_names_with_a_package
    assert_names(
      <<~SOLUTION,
        my $total = Leap::count(@items);
        sub count { 1 }
      SOLUTION
      placeholders: %w[total count],
      unchanged: %w[Leap::count]
    )
  end

  def test_keeps_variables_of_perl
    assert_names(
      <<~SOLUTION,
        my $count = $_ + $a + $b;
        print STDERR @ARGV;
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[_ a b ARGV STDERR]
    )
  end

  def test_renames_calls_of_subs
    assert_names(
      <<~SOLUTION,
        sub area { return 1 }
        say area(2);
      SOLUTION
      placeholders: %w[area],
      unchanged: %w[say]
    )
  end

  def test_renames_classes_fields_and_methods
    assert_names(
      <<~SOLUTION,
        class Counter;
        field $count :param = 0;
        method increment { $count++ }
      SOLUTION
      placeholders: %w[Counter count increment],
      unchanged: %w[]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        use constant PI => 3.14;
        use constant { SIDES => 4 };
        say PI;
        say SIDES;
      SOLUTION
      placeholders: %w[PI SIDES],
      unchanged: %w[]
    )
  end

  def test_renames_declared_variables
    assert_names(
      <<~SOLUTION,
        my ($left, @items) = @_;
        our %seen;
        state $count = 0;
      SOLUTION
      placeholders: %w[left items seen count],
      unchanged: %w[]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        OUTER: for (@rows) {
          next OUTER;
        }
      SOLUTION
      placeholders: %w[OUTER],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for my $item (@items) { say $item }
        for my ($key, $value) (%seen) { say $key }
      SOLUTION
      placeholders: %w[item key value],
      unchanged: %w[]
    )
  end

  def test_renames_methods_and_calls
    assert_names(
      <<~SOLUTION,
        package Shape;
        sub new { bless {}, shift }
        sub area { 1 }
        my $shape = Shape->new;
        $shape->area;
      SOLUTION
      placeholders: %w[Shape new area shape],
      unchanged: %w[]
    )
  end

  def test_renames_signature_parameters
    assert_names(
      <<~SOLUTION,
        sub area ($width, $height = 1, @rest) { return $width * $height }
      SOLUTION
      placeholders: %w[area width height rest],
      unchanged: %w[]
    )
  end

  def test_renames_subs_and_packages
    assert_names(
      <<~SOLUTION,
        package Leap;
        sub is_leap { return 1 }
      SOLUTION
      placeholders: %w[Leap is_leap],
      unchanged: %w[]
    )
  end

  def test_shares_a_name_between_sigils
    assert_names(
      <<~SOLUTION,
        my @count = (1);
        my $count = $count[0];
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end
end
