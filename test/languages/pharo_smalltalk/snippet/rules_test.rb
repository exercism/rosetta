require "test_helper"

class PharoSmalltalkSnippetRulesTest < RosettaTest
  track "pharo-smalltalk"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Greeter >> greet [
      	^ 'Say "Hello"'
      ]
    SOLUTION
      Greeter >> greet [
      	^ 'Say "Hello"'
      ]
    SNIPPET
  end

  def test_removes_comments_above_class
    assert_snippet <<~SOLUTION, <<~SNIPPET
      "I greet people."
      Class {
      	#name : #Greeter,
      	#superclass : #Object
      }
    SOLUTION
      Class {
      	#name : #Greeter,
      	#superclass : #Object
      }
    SNIPPET
  end

  def test_removes_comments_above_methods
    assert_snippet <<~SOLUTION, <<~SNIPPET
      "Says hello."
      Greeter >> greet [
      	^ 'Hello'
      ]
    SOLUTION
      Greeter >> greet [
      	^ 'Hello'
      ]
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Greeter >> greet [
      	^ 'Hello' "the greeting"
      ]
    SOLUTION
      Greeter >> greet [
      	^ 'Hello'
      ]
    SNIPPET
  end

  def test_removes_comments_inside_methods
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Greeter >> greet [
      	"the greeting"
      	^ 'Hello'
      ]
    SOLUTION
      Greeter >> greet [
      	^ 'Hello'
      ]
    SNIPPET
  end

  def test_removes_comments_with_several_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Greeter >> greet [
      	"the greeting,
      	 spoken aloud"
      	^ 'Hello'
      ]
    SOLUTION
      Greeter >> greet [
      	^ 'Hello'
      ]
    SNIPPET
  end

  def test_counter_with_comments_everywhere
    assert_snippet <<~SOLUTION, <<~SNIPPET
      "A counter that goes up by one."
      Class {
      	#name : #Counter,
      	#superclass : #Object,
      	#instVars : [ 'count' ] "set to 0 at the start"
      }

      "Starts at zero."
      Counter >> initialize [
      	count := 0 "no steps yet"
      ]

      "Goes up by one."
      Counter >> increment [
      	"the only step"
      	count := count + 1.
      	^ count
      ]
    SOLUTION
      Class {
      	#name : #Counter,
      	#superclass : #Object,
      	#instVars : [ 'count' ]
      }

      Counter >> initialize [
      	count := 0
      ]

      Counter >> increment [
      	count := count + 1.
      	^ count
      ]
    SNIPPET
  end

  def test_greeter_with_quotes_in_a_string
    assert_snippet <<~SOLUTION, <<~SNIPPET
      "Greets people."
      Greeter >> greet: name [
      	"Build the greeting."
      	| text |
      	text := 'Hello, "friend" ' , name. "keeps the quotes in the string"
      	^ text
      ]

      "Shouts it."
      Greeter >> shout: name [
      	^ (self greet: name) asUppercase "loud"
      ]
    SOLUTION
      Greeter >> greet: name [
      	| text |
      	text := 'Hello, "friend" ' , name.
      	^ text
      ]

      Greeter >> shout: name [
      	^ (self greet: name) asUppercase
      ]
    SNIPPET
  end

  def test_summer_with_blank_lines_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET


      "Sums a list."
      Summer >> total: numbers [
      	^ numbers
      		inject: 0
      		into: [ :sum :each | sum + each ] "adds them up"
      ]

      "Sums the squares."
      Summer >> squares: numbers [
      	"square first"
      	^ self total: (numbers collect: [ :each | each * each ])
      ]


    SOLUTION
      Summer >> total: numbers [
      	^ numbers
      		inject: 0
      		into: [ :sum :each | sum + each ]
      ]

      Summer >> squares: numbers [
      	^ self total: (numbers collect: [ :each | each * each ])
      ]
    SNIPPET
  end
end
