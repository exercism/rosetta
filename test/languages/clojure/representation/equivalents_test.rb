require "test_helper"

class ClojureRepresentationEquivalentsTest < RosettaTest
  track "clojure"

  def test_treats_and_and_or_with_one_value_as_the_value
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn pair [left right]
        [(and left) (or right)])
    SOLUTION
      (defn pair [left right]
        [left right])
    SAME
  end

  def test_treats_as_threads_as_let
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn change [number]
        (as-> number total
          (inc total)
          (/ 10 total)))
    SOLUTION
      (defn change [number]
        (let [total number
              total (inc total)
              total (/ 10 total)]
          total))
    SAME
  end

  def test_treats_at_signs_as_deref_forms
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn total [counter]
        @counter)
    SOLUTION
      (defn total [counter]
        (deref counter))
    SAME
  end

  def test_treats_comment_forms_inside_code_as_nil
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn start []
        (comment (println "Ready"))
        (println "Go"))
    SOLUTION
      (defn start []
        nil
        (println "Go"))
    SAME
  end

  def test_treats_cond_as_nested_ifs
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn size [number]
        (cond
          (> number 9) "big"
          (> number 1) "small"
          :else "tiny"))
    SOLUTION
      (defn size [number]
        (if (> number 9)
          "big"
          (if (> number 1)
            "small"
            (if :else "tiny" nil))))
    SAME
  end

  def test_treats_defn_as_def_of_a_function
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn double [number]
        (* number 2))
    SOLUTION
      (def double
        (fn [number] (* number 2)))
    SAME
  end

  def test_treats_defn_with_two_arities_as_def_of_a_function
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn greet
        ([] (greet "you"))
        ([name] (str "Hello " name)))
    SOLUTION
      (def greet
        (fn
          ([] (greet "you"))
          ([name] (str "Hello " name))))
    SAME
  end

  def test_treats_empty_and_or_and_cond_as_their_values
    assert_same_representation <<~SOLUTION, <<~SAME
      (def values [(and) (or) (cond)])
    SOLUTION
      (def values [true nil nil])
    SAME
  end

  def test_treats_fn_star_as_fn
    assert_same_representation <<~SOLUTION, <<~SAME
      (map (fn* [number] (inc number)) numbers)
    SOLUTION
      (map (fn [number] (inc number)) numbers)
    SAME
  end

  def test_treats_fn_with_bracketed_parameters_as_fn
    assert_same_representation <<~SOLUTION, <<~SAME
      (map (fn ([number] (inc number))) numbers)
    SOLUTION
      (map (fn [number] (inc number)) numbers)
    SAME
  end

  def test_treats_for_as_map
    assert_same_representation <<~SOLUTION, <<~SAME
      (for [number numbers]
        (inc number))
    SOLUTION
      (map (fn [number] (inc number)) numbers)
    SAME
  end

  def test_treats_for_with_let_and_two_lists_as_mapcat
    assert_same_representation <<~SOLUTION, <<~SAME
      (for [row rows
            :let [double (* row 2)]
            column columns]
        [double column])
    SOLUTION
      (mapcat (fn [row]
                (let [double (* row 2)]
                  (map (fn [column] [double column]) columns)))
              rows)
    SAME
  end

  def test_treats_for_with_let_and_when_as_mapcat
    assert_same_representation <<~SOLUTION, <<~SAME
      (for [number numbers
            :let [square (* number number)]
            :when (odd? square)]
        (inc square))
    SOLUTION
      (mapcat (fn [number]
                (let [square (* number number)]
                  (when (odd? square) [(inc square)])))
              numbers)
    SAME
  end

  def test_treats_for_with_let_as_mapcat
    assert_same_representation <<~SOLUTION, <<~SAME
      (for [number numbers :let [square (* number number)]]
        (inc square))
    SOLUTION
      (mapcat (fn [number]
                (let [square (* number number)]
                  [(inc square)]))
              numbers)
    SAME
  end

  def test_treats_for_with_two_lists_as_mapcat
    assert_same_representation <<~SOLUTION, <<~SAME
      (for [row rows column columns]
        [row column])
    SOLUTION
      (mapcat (fn [row]
                (map (fn [column] [row column]) columns))
              rows)
    SAME
  end

  def test_treats_for_with_when_as_filter
    assert_same_representation <<~SOLUTION, <<~SAME
      (for [number numbers :when (odd? number)]
        (inc number))
    SOLUTION
      (map (fn [number] (inc number))
           (filter (fn [number] (odd? number)) numbers))
    SAME
  end

  def test_treats_for_with_while_as_take_while
    assert_same_representation <<~SOLUTION, <<~SAME
      (for [number numbers :while (odd? number)]
        (inc number))
    SOLUTION
      (map (fn [number] (inc number))
           (take-while (fn [number] (odd? number)) numbers))
    SAME
  end

  def test_treats_if_let_without_an_else_as_nil
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn size [car]
        (if-let [wheels (:wheels car)] wheels))
    SOLUTION
      (defn size [car]
        (if-let [wheels (:wheels car)] wheels nil))
    SAME
  end

  def test_treats_if_not_as_if
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn greet [name]
        (if-not name "you" name))
    SOLUTION
      (defn greet [name]
        (if (not name) "you" name))
    SAME
  end

  def test_treats_if_not_without_an_else_as_if
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn greet [name]
        (if-not name "you"))
    SOLUTION
      (defn greet [name]
        (if (not name) "you" nil))
    SAME
  end

  def test_treats_keys_as_a_map_of_keywords
    assert_same_representation <<~SOLUTION, <<~SAME
      (let [{:keys [width height]} box]
        (* width height))
    SOLUTION
      (let [{width :width height :height} box]
        (* width height))
    SAME
  end

  def test_treats_keys_with_a_namespace_as_a_map_of_keywords
    assert_same_representation <<~SOLUTION, <<~SAME
      (let [{:box/keys [width height]} box]
        (* width height))
    SOLUTION
      (let [{width :box/width height :box/height} box]
        (* width height))
    SAME
  end

  def test_treats_percent_as_percent_one
    assert_same_representation <<~SOLUTION, <<~SAME
      (map #(+ % 1) numbers)
    SOLUTION
      (map #(+ %1 1) numbers)
    SAME
  end

  def test_treats_private_functions_as_public
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn- double [number]
        (* number 2))
    SOLUTION
      (defn double [number]
        (* number 2))
    SAME
  end

  def test_treats_quotes_as_quote_forms
    assert_same_representation <<~SOLUTION, <<~SAME
      (def colors '(red green))
    SOLUTION
      (def colors (quote (red green)))
    SAME
  end

  def test_treats_shorthand_functions_as_fn
    assert_same_representation <<~SOLUTION, <<~SAME
      (map #(* % 2) numbers)
    SOLUTION
      (map (fn [number] (* number 2)) numbers)
    SAME
  end

  def test_treats_shorthand_functions_with_rest_parameters_as_fn
    assert_same_representation <<~SOLUTION, <<~SAME
      (apply #(count %&) names)
    SOLUTION
      (apply (fn [& others] (count others)) names)
    SAME
  end

  def test_treats_strs_as_a_map_of_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      (let [{:strs [width height]} box]
        (* width height))
    SOLUTION
      (let [{width "width" height "height"} box]
        (* width height))
    SAME
  end

  def test_treats_syms_as_a_map_of_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      (let [{:syms [red green]} colors]
        (+ red green))
    SOLUTION
      (let [{red 'red green 'green} colors]
        (+ red green))
    SAME
  end

  def test_treats_thread_first_as_nested_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn change [number]
        (-> number inc (/ 2) str))
    SOLUTION
      (defn change [number]
        (str (/ (inc number) 2)))
    SAME
  end

  def test_treats_thread_first_without_steps_as_its_value
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn change [number]
        (-> number))
    SOLUTION
      (defn change [number]
        number)
    SAME
  end

  def test_treats_thread_last_as_nested_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn change [numbers]
        (->> numbers (map inc) (filter even?)))
    SOLUTION
      (defn change [numbers]
        (filter even? (map inc numbers)))
    SAME
  end

  def test_treats_unquoted_rest_parameters_as_a_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (defmacro show [& names]
        `(println ~names))
      (defn start [left right]
        (show left right))
    SOLUTION
      (defmacro show [& names]
        `(println ~names))
      (defn start [left right]
        (println (list left right)))
    SAME
  end

  def test_treats_var_quotes_as_var_forms
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn total [items]
        (map #'inc items))
    SOLUTION
      (defn total [items]
        (map (var inc) items))
    SAME
  end

  def test_treats_when_as_if
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn greet [name]
        (when name (println name) name))
    SOLUTION
      (defn greet [name]
        (if name (do (println name) name)))
    SAME
  end

  def test_treats_when_not_as_if
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn greet [name]
        (when-not name (println "you") "you"))
    SOLUTION
      (defn greet [name]
        (if name nil (do (println "you") "you")))
    SAME
  end
end
