require "test_helper"

class PharoSmalltalkRepresentationNamesTest < RosettaTest
  track "pharo-smalltalk"

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        Class {
        	#name : #Greeter,
        	#superclass : #Object
        }
      SOLUTION
      placeholders: %w[Greeter],
      unchanged: %w[Object]
    )
  end

  def test_renames_traits
    assert_names(
      <<~SOLUTION,
        Trait {
        	#name : #TGreeter
        }
      SOLUTION
      placeholders: %w[TGreeter],
      unchanged: []
    )
  end

  def test_renames_instance_variables
    assert_names(
      <<~SOLUTION,
        Class {
        	#name : #Counter,
        	#superclass : #Object,
        	#instVars : [ 'count' ]
        }
      SOLUTION
      placeholders: %w[Counter count],
      unchanged: %w[Object]
    )
  end

  def test_renames_class_variables
    assert_names(
      <<~SOLUTION,
        Class {
        	#name : #Counter,
        	#superclass : #Object,
        	#classVars : [ 'Limit' ]
        }
      SOLUTION
      placeholders: %w[Counter Limit],
      unchanged: %w[Object]
    )
  end

  def test_renames_class_side_instance_variables
    assert_names(
      <<~SOLUTION,
        Class {
        	#name : #Counter,
        	#superclass : #Object,
        	#classInstVars : [ 'instance' ]
        }
      SOLUTION
      placeholders: %w[Counter instance],
      unchanged: %w[Object]
    )
  end

  def test_renames_superclasses_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        Class {
        	#name : #Animal,
        	#superclass : #Object
        }

        Class {
        	#name : #Dog,
        	#superclass : #Animal
        }
      SOLUTION
      placeholders: %w[Animal Dog],
      unchanged: %w[Object]
    )
  end

  def test_renames_unary_methods
    assert_names(
      <<~SOLUTION,
        Greeter >> greet [
        	^ 'Hello'
        ]
      SOLUTION
      placeholders: %w[greet],
      unchanged: []
    )
  end

  def test_renames_class_methods
    assert_names(
      <<~SOLUTION,
        Greeter class >> create [
        	^ self new
        ]
      SOLUTION
      placeholders: %w[create],
      unchanged: %w[new]
    )
  end

  def test_renames_keyword_methods_by_their_whole_selector
    assert_names(
      <<~SOLUTION,
        Grid >> at: row put: value [
        	^ value
        ]
      SOLUTION
      placeholders: %w[at:put: row value],
      unchanged: []
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        Greeter >> greet: name [
        	^ name
        ]
      SOLUTION
      placeholders: %w[greet: name],
      unchanged: []
    )
  end

  def test_renames_temporaries
    assert_names(
      <<~SOLUTION,
        Counter >> total [
        	| sum |
        	sum := 0.
        	^ sum
        ]
      SOLUTION
      placeholders: %w[total sum],
      unchanged: []
    )
  end

  def test_renames_block_parameters
    assert_names(
      <<~SOLUTION,
        Counter >> doubled [
        	^ items collect: [ :item | item * 2 ]
        ]
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[collect:]
    )
  end

  def test_renames_symbols_of_defined_classes
    assert_names(
      <<~SOLUTION,
        Class {
        	#name : #Robot,
        	#superclass : #Object
        }

        Robot >> kind [
        	^ #Robot
        ]
      SOLUTION
      placeholders: %w[Robot kind],
      unchanged: %w[Object]
    )
  end

  def test_renames_symbols_of_defined_methods
    assert_names(
      <<~SOLUTION,
        Robot >> move [
        	^ self perform: #move
        ]
      SOLUTION
      placeholders: %w[move],
      unchanged: %w[perform:]
    )
  end

  def test_keeps_library_selectors
    assert_names(
      <<~SOLUTION,
        Greeter >> shout: text [
        	^ text asUppercase
        ]
      SOLUTION
      placeholders: %w[shout: text],
      unchanged: %w[asUppercase]
    )
  end

  def test_keeps_library_keyword_selectors
    assert_names(
      <<~SOLUTION,
        Counter >> total [
        	^ items inject: 0 into: [ :sum :item | sum + item ]
        ]
      SOLUTION
      placeholders: %w[total sum item],
      unchanged: %w[inject:into:]
    )
  end

  def test_keeps_library_superclasses
    assert_names(
      <<~SOLUTION,
        Class {
        	#name : #Greeter,
        	#superclass : #Dictionary
        }
      SOLUTION
      placeholders: %w[Greeter],
      unchanged: %w[Dictionary]
    )
  end

  def test_keeps_symbols_that_name_library_methods
    assert_names(
      <<~SOLUTION,
        Robot >> move [
        	^ items collect: #size
        ]
      SOLUTION
      placeholders: %w[move],
      unchanged: %w[size]
    )
  end

  def test_keeps_binary_methods_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        Money >> + other [
        	^ self
        ]
      SOLUTION
      placeholders: %w[other],
      unchanged: %w[+]
    )
  end

  def test_keeps_the_class_of_an_extension
    assert_names(
      <<~SOLUTION,
        Extension { #name : #Collection }

        Collection >> total [
        	^ 0
        ]
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[Collection]
    )
  end
end
