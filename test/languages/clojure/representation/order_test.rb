require "test_helper"

class ClojureRepresentationOrderTest < RosettaTest
  track "clojure"

  def test_joins_files_in_any_order
    solution = { "src/car.clj" => <<~CAR, "src/shop.clj" => <<~SHOP }
      (ns car)
      (def wheels 4)
    CAR
      (ns shop)
      (defn total [prices]
        (reduce + prices))
    SHOP
    same = { "src/basket.clj" => <<~BASKET, "src/vehicle.clj" => <<~VEHICLE }
      (ns shop)
      (defn total [prices]
        (reduce + prices))
    BASKET
      (ns car)
      (def wheels 4)
    VEHICLE
    assert_same_representation solution, same
  end

  def test_keeps_the_order_of_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn divide [left right]
        (/ left right))
    SOLUTION
      (defn divide [left right]
        (/ right left))
    DIFFERENT
  end

  def test_keeps_the_order_of_arities
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn greet
        ([] (greet "you"))
        ([name] (str "Hello " name)))
    SOLUTION
      (defn greet
        ([name] (str "Hello " name))
        ([] (greet "you")))
    DIFFERENT
  end

  def test_keeps_the_order_of_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn one [] 1)
      (defn greet [name] (str "Hello " name))
    SOLUTION
      (defn greet [name] (str "Hello " name))
      (defn one [] 1)
    DIFFERENT
  end

  def test_keeps_the_order_of_maps_that_hold_code
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn sizes [number]
        {:width number :height 2})
    SOLUTION
      (defn sizes [number]
        {:height 2 :width number})
    DIFFERENT
  end

  def test_keeps_the_order_of_sets_that_hold_code
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      (defn sizes [number]
        #{1 (inc number)})
    SOLUTION
      (defn sizes [number]
        #{(inc number) 1})
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn start []
        (println "Ready")
        (println "Go"))
    SOLUTION
      (defn start []
        (println "Go")
        (println "Ready"))
    DIFFERENT
  end

  def test_keeps_the_order_of_vectors
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (def numbers [1 2])
    SOLUTION
      (def numbers [2 1])
    DIFFERENT
  end

  def test_sorts_maps
    solution = <<~SOLUTION
      (def sizes {:width 1 :height 2})
    SOLUTION
    assert_same_representation solution, <<~SAME
      (def sizes {:height 2 :width 1})
    SAME
    refute_same_representation solution, <<~DIFFERENT
      (def sizes {:width 2 :height 1})
    DIFFERENT
  end

  def test_sorts_sets
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      (def items #{3 "two" :one \A})
    SOLUTION
      (def items #{\A :one "two" 3})
    SAME
  end
end
