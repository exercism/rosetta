require "test_helper"

class RubyTwoFerAnalysisTest < RosettaTest
  track "ruby"
  exercise "two-fer"

  def test_allows_string_inside_other_code
    assert_comments [], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = "you")
          puts("One for #{name}, one for me.")
        end
      end
    SOLUTION
  end

  def test_checks_nil_against_the_name
    assert_comments ["ruby.two-fer.incorrect_default_param (actionable)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          if nil == name
            "One for you, one for me."
          else
            "One for #{name}, one for me."
          end
        end
      end
    SOLUTION
  end

  def test_checks_something_other_than_the_name
    assert_comments ["ruby.two-fer.unexpected_conditional (essential)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          name = "you" if rand > 0.5
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_checks_the_name_against_nil
    assert_comments ["ruby.two-fer.incorrect_default_param (actionable)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          if name == nil
            "One for you, one for me."
          else
            "One for #{name}, one for me."
          end
        end
      end
    SOLUTION
  end

  def test_checks_the_name_for_empty
    assert_comments ["ruby.two-fer.incorrect_default_param (actionable)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = "")
          unless name.empty?
            "One for #{name}, one for me."
          else
            "One for you, one for me."
          end
        end
      end
    SOLUTION
  end

  def test_checks_the_name_for_nil
    assert_comments ["ruby.two-fer.incorrect_default_param (actionable)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          if name.nil?
            "One for you, one for me."
          else
            "One for #{name}, one for me."
          end
        end
      end
    SOLUTION
  end

  def test_checks_the_name_in_a_ternary
    assert_comments ["ruby.two-fer.incorrect_default_param (actionable)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          name ? "One for #{name}, one for me." : "One for you, one for me."
        end
      end
    SOLUTION
  end

  def test_checks_the_name_with_an_elsif
    assert_comments ["ruby.two-fer.incorrect_default_param (actionable)"], <<~SOLUTION
      module TwoFer
        def self.two_fer(name = "")
          if name == "Alice"
            "One for Alice, one for me."
          elsif name == "Bob"
            "One for Bob, one for me."
          end
        end
      end
    SOLUTION
  end

  def test_checks_the_name_with_not
    assert_comments ["ruby.two-fer.incorrect_default_param (actionable)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          if !name
            "One for you, one for me."
          else
            "One for #{name}, one for me."
          end
        end
      end
    SOLUTION
  end

  def test_checks_the_name
    assert_comments ["ruby.two-fer.incorrect_default_param (actionable)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          if name
            "One for #{name}, one for me."
          else
            "One for you, one for me."
          end
        end
      end
    SOLUTION
  end

  def test_defines_method_in_class_self_with_other_code
    assert_comments [["ruby.two-fer.string_interpolation (informative)", { name_variable: "name" }]], <<~'SOLUTION'
      module TwoFer
        class << self
          attr_reader :greeting

          def two_fer(name = "you")
            "One for #{name}, one for me."
          end
        end
      end
    SOLUTION
  end

  def test_defines_method_in_class_self
    assert_comments [["ruby.two-fer.string_interpolation (informative)", { name_variable: "name" }]], <<~'SOLUTION'
      module TwoFer
        class << self
          def two_fer(name = "you")
            "One for #{name}, one for me."
          end
        end
      end
    SOLUTION
  end

  def test_defines_method_on_another_module
    assert_comments ["ruby.general.no_target_method (essential)"], <<~'SOLUTION'
      module TwoFer
        def Other.two_fer(name = "you")
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_defines_method_on_the_module_name
    assert_comments [["ruby.two-fer.string_interpolation (informative)", { name_variable: "name" }]], <<~'SOLUTION'
      module TwoFer
        def TwoFer.two_fer(name = "you")
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_defines_method_with_module_function_call
    assert_comments [["ruby.two-fer.string_interpolation (informative)", { name_variable: "name" }]], <<~'SOLUTION'
      module TwoFer
        def two_fer(name = "you")
          "One for #{name}, one for me."
        end
        module_function :two_fer
      end
    SOLUTION
  end

  def test_defines_method_with_module_function
    assert_comments [["ruby.two-fer.string_interpolation (informative)", { name_variable: "name" }]], <<~'SOLUTION'
      module TwoFer
        module_function

        def two_fer(name = "you")
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [["ruby.two-fer.string_interpolation (informative)", { name_variable: "name" }]], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = "you")
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_has_parameter_after_splat
    assert_comments ["ruby.two-fer.missing_default_param (essential)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(*names, name)
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_has_two_conditionals
    assert_comments ["ruby.two-fer.unexpected_conditional (essential)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          name = "you" if name.nil?
          name = "you" if name.empty?
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_indents_with_tabs
    expected = [
      "ruby.general.incorrect_indentation (actionable)",
      ["ruby.two-fer.string_interpolation (informative)", { name_variable: "name" }]
    ]
    assert_comments expected, <<~'SOLUTION'
      module TwoFer
      	def self.two_fer(name = "you")
      		"One for #{name}, one for me."
      	end
      end
    SOLUTION
  end

  def test_indents_with_three_spaces
    expected = [
      "ruby.general.incorrect_indentation (actionable)",
      ["ruby.two-fer.string_interpolation (informative)", { name_variable: "name" }]
    ]
    assert_comments expected, <<~'SOLUTION'
      module TwoFer
         def self.two_fer(name = "you")
            "One for #{name}, one for me."
         end
      end
    SOLUTION
  end

  def test_no_default_argument
    assert_comments ["ruby.two-fer.missing_default_param (essential)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name)
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_no_method
    assert_comments ["ruby.general.no_target_method (essential)"], <<~'SOLUTION'
      module TwoFer
        def two_fer(name = "you")
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_no_module
    assert_comments ["ruby.general.no_target_module (essential)"], <<~'SOLUTION'
      module Greeting
        def self.two_fer(name = "you")
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_reassigns_the_name
    assert_comments ["ruby.two-fer.reassigning_param (actionable)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          name ||= "you"
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_reassigns_two_variables
    assert_comments ["ruby.two-fer.unexpected_reassignment (essential)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          name ||= "you"
          greeting ||= "One for"
          "#{greeting} #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_reassigns_with_something_other_than_you
    assert_comments ["ruby.two-fer.unexpected_reassignment (essential)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          name ||= "me"
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_uses_a_class_in_place_of_a_module
    assert_comments [["ruby.two-fer.string_interpolation (informative)", { name_variable: "name" }]], <<~'SOLUTION'
      class TwoFer
        def self.two_fer(name = "you")
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_uses_explicit_return_in_each_branch
    assert_comments ["ruby.general.explicit_return (actionable)", "ruby.two-fer.incorrect_default_param (actionable)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          if name
            return "One for #{name}, one for me."
          else
            return "One for you, one for me."
          end
        end
      end
    SOLUTION
  end

  def test_uses_explicit_return
    expected = [
      "ruby.general.explicit_return (actionable)",
      ["ruby.two-fer.string_interpolation (informative)", { name_variable: "name" }]
    ]
    assert_comments expected, <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = "you")
          return "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_uses_extra_parameter
    assert_comments ["ruby.two-fer.missing_default_param (essential)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = "you", other = 1)
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_uses_kernel_format
    assert_comments [["ruby.two-fer.kernel_format (informative)", { name_variable: "name" }]], <<~SOLUTION
      module TwoFer
        def self.two_fer(name = "you")
          format("One for %s, one for me.", name)
        end
      end
    SOLUTION
  end

  def test_uses_splat_parameter
    expected = [
      ["ruby.two-fer.splat_args (actionable)", { name_variable: "names" }],
      "ruby.two-fer.missing_default_param (essential)"
    ]
    assert_comments expected, <<~'SOLUTION'
      module TwoFer
        def self.two_fer(*names)
          "One for #{names.first}, one for me."
        end
      end
    SOLUTION
  end

  def test_uses_string_concatenation_over_two_lines
    assert_comments [["ruby.two-fer.string_concatenation (actionable)", { name_variable: "name" }]], <<~SOLUTION
      module TwoFer
        def self.two_fer(name = "you")
          "One for " + name +
            ", one for me."
        end
      end
    SOLUTION
  end

  def test_uses_string_concatenation
    assert_comments [["ruby.two-fer.string_concatenation (actionable)", { name_variable: "name" }]], <<~SOLUTION
      module TwoFer
        def self.two_fer(name = "you")
          "One for " + name + ", one for me."
        end
      end
    SOLUTION
  end

  def test_uses_string_format
    assert_comments [["ruby.two-fer.string_format (informative)", { name_variable: "name" }]], <<~SOLUTION
      module TwoFer
        def self.two_fer(name = "you")
          "One for %s, one for me." % name
        end
      end
    SOLUTION
  end
end
