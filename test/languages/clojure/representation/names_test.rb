require "test_helper"

class ClojureRepresentationNamesTest < RosettaTest
  track "clojure"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      (def limit 10)
      (defn add [left right]
        (let [total (+ left right)]
          (min total limit)))
    SOLUTION
      (def most 10)
      (defn sum [a b]
        (let [result (+ a b)]
          (min result most)))
    SAME
  end

  def test_keeps_java_names
    assert_names(
      <<~SOLUTION,
        (defn parse [text]
          [(.toUpperCase text) (Math/abs -1) (Integer. text)])
      SOLUTION
      placeholders: %w[parse text],
      unchanged: %w[toUpperCase Math abs Integer]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        (defn area [shape]
          (* (width shape) height))
      SOLUTION
      placeholders: %w[area shape],
      unchanged: %w[width height]
    )
  end

  def test_renames_core_functions_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        (defn size [count name]
          (+ count (num name)))

        (defn num [name]
          (str name))
      SOLUTION
      placeholders: %w[size count name num],
      unchanged: %w[+ str]
    )
  end

  def test_renames_declared_functions
    assert_names(
      <<~SOLUTION,
        (declare greet wave)
      SOLUTION
      placeholders: %w[greet wave],
      unchanged: %w[declare]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        (try
          (start)
          (catch Exception error
            (println error)))
      SOLUTION
      placeholders: %w[error],
      unchanged: %w[Exception println]
    )
  end

  def test_renames_functions_with_arrows_in_their_names
    assert_names(
      <<~SOLUTION,
        (defn text->number [text]
          (read-string text))
        (text->number "12")
      SOLUTION
      placeholders: %w[text->number text],
      unchanged: %w[read-string]
    )
  end

  def test_renames_let_and_loop_names
    assert_names(
      <<~SOLUTION,
        (let [start 5]
          (loop [number start]
            (recur (dec number))))
      SOLUTION
      placeholders: %w[start number],
      unchanged: %w[dec]
    )
  end

  def test_renames_letfn_functions
    assert_names(
      <<~SOLUTION,
        (letfn [(double [number] (* number 2))
                (triple [number] (* number 3))]
          (double (triple 5)))
      SOLUTION
      placeholders: %w[double number triple],
      unchanged: %w[*]
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        (defmacro twice [code]
          (list 'do code code))
        (twice (println "Hello"))
      SOLUTION
      placeholders: %w[twice code],
      unchanged: %w[list println]
    )
  end

  def test_renames_multimethods
    assert_names(
      <<~SOLUTION,
        (defmulti area :shape)
        (defmethod area :square [{:keys [side]}]
          (* side side))
      SOLUTION
      placeholders: %w[area side],
      unchanged: %w[*]
    )
  end

  def test_renames_named_anonymous_functions
    assert_names(
      <<~SOLUTION,
        (map (fn countdown [number] (when (pos? number) (countdown (dec number)))) numbers)
      SOLUTION
      placeholders: %w[countdown number],
      unchanged: %w[pos? dec]
    )
  end

  def test_renames_names_bound_by_with
    assert_names(
      <<~SOLUTION,
        (with-open [file (io/reader "cars.txt")]
          (slurp file))
        (with-local-vars [total 0]
          (var-get total))
      SOLUTION
      placeholders: %w[file total],
      unchanged: %w[slurp var-get]
    )
  end

  def test_renames_names_in_conditional_bindings
    assert_names(
      <<~SOLUTION,
        (if-some [color (first colors)] color)
        (when-some [size (first sizes)] size)
        (when-first [price prices] price)
      SOLUTION
      placeholders: %w[color size price],
      unchanged: %w[first]
    )
  end

  def test_renames_names_in_doseq_and_dotimes
    assert_names(
      <<~SOLUTION,
        (doseq [price prices
                :let [total (* price 2)]]
          (println total))
        (dotimes [index 3]
          (println index))
      SOLUTION
      placeholders: %w[price total index],
      unchanged: %w[println]
    )
  end

  def test_renames_names_in_patterns_that_stay_as_written
    assert_names(
      <<~SOLUTION,
        (doseq [{:keys [width] :or {width 1} :as box} boxes]
          (println box width))
      SOLUTION
      placeholders: %w[width box],
      unchanged: %w[println]
    )
  end

  def test_renames_protocols_and_methods
    assert_names(
      <<~SOLUTION,
        (defprotocol Shape
          (area [shape]))
        (defrecord Square [side]
          Shape
          (area [square] (* side side)))
        (.area (->Square 2))
      SOLUTION
      placeholders: %w[Shape area shape Square side square],
      unchanged: %w[*]
    )
  end

  def test_renames_records_and_fields
    assert_names(
      <<~SOLUTION,
        (defrecord Point [left top])
        (defn points []
          [(->Point 1 2)
           (map->Point {:left 1 :top 2})
           (Point. 1 2)])
      SOLUTION
      placeholders: %w[Point left top points],
      unchanged: %w[defrecord]
    )
  end

  def test_renames_rest_parameters
    assert_names(
      <<~SOLUTION,
        (defn total [start & prices]
          (apply + start prices))
      SOLUTION
      placeholders: %w[total start prices],
      unchanged: %w[apply +]
    )
  end

  def test_renames_the_parameters_of_implementations
    assert_names(
      <<~SOLUTION,
        (reify Object
          (toString [car] (describe car)))
        (proxy [Object] []
          (equals [other] (same? other)))
        (extend-type String
          Shape
          (area [text] (count text)))
        (extend-protocol Shape
          Long
          (area [number] number))
      SOLUTION
      placeholders: %w[car other text number],
      unchanged: %w[toString equals count]
    )
  end

  def test_renames_types_structs_and_interfaces
    assert_names(
      <<~SOLUTION,
        (deftype Counter [total])
        (Counter. 5)
        (defstruct car :color :wheels)
        (struct car "red" 4)
        (definterface Shape
          (area [scale]))
      SOLUTION
      placeholders: %w[Counter total car Shape area scale],
      unchanged: %w[defstruct struct]
    )
  end

  def test_renames_unused_parameters
    assert_names(
      <<~SOLUTION,
        (defn first-of [left _]
          left)
      SOLUTION
      placeholders: %w[first-of left _],
      unchanged: %w[]
    )
  end

  def test_renames_variables_and_functions
    assert_names(
      <<~SOLUTION,
        (def limit 10)
        (defonce start 1)
        (defn add [left right]
          (+ left right))
        (defn- double [number]
          (add number number))
      SOLUTION
      placeholders: %w[limit start add left right double number],
      unchanged: %w[+]
    )
  end

  def test_replaces_generated_names_in_macros
    assert_names(
      <<~SOLUTION,
        (defmacro double [number]
          `(let [value# ~number] (+ value# value#)))
        (defn change [left]
          (double (inc left)))
      SOLUTION
      placeholders: %w[double number value# change left],
      unchanged: %w[inc]
    )
  end
end
