require "test_helper"

class ClojureRepresentationExpansionsTest < RosettaTest
  track "clojure"

  def test_expands_and
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn start? [ready fueled unlocked]
        (and ready fueled unlocked))
    SOLUTION
      (defn start? [ready fueled unlocked]
        (and ready (and fueled unlocked)))
    SAME
  end

  def test_expands_cond_threads_that_thread_last
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defn change [number up?]
        (cond->> number up? (- 1)))
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2)
                (local PLACEHOLDER_3))
              (list_lit let
                (vec_lit g PLACEHOLDER_2 g
                  (list_lit if PLACEHOLDER_3
                    (list_lit - 1 g) g)) g)))))

      PLACEHOLDER_1: change
      PLACEHOLDER_2: number
      PLACEHOLDER_3: up?
    REPRESENTATION
  end

  def test_expands_cond_threads
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defn change [number up?]
        (cond-> number up? inc))
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2)
                (local PLACEHOLDER_3))
              (list_lit let
                (vec_lit g PLACEHOLDER_2 g
                  (list_lit if PLACEHOLDER_3
                    (list_lit inc g) g)) g)))))

      PLACEHOLDER_1: change
      PLACEHOLDER_2: number
      PLACEHOLDER_3: up?
    REPRESENTATION
  end

  def test_expands_if_let
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defn size [car]
        (if-let [wheels (:wheels car)] wheels 4))
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2))
              (list_lit let
                (vec_lit G__1
                  (list_lit :wheels PLACEHOLDER_2))
                (list_lit if G__1
                  (list_lit let
                    (vec_lit
                      (local PLACEHOLDER_3) G__1) PLACEHOLDER_3) 4))))))

      PLACEHOLDER_1: size
      PLACEHOLDER_2: car
      PLACEHOLDER_3: wheels
    REPRESENTATION
  end

  def test_expands_macros_with_a_body
    assert_same_representation <<~SOLUTION, <<~SAME
      (defmacro unless [test & body]
        `(if ~test nil (do ~@body)))
      (defn greet [name]
        (unless name (println "Hello") "you"))
    SOLUTION
      (defmacro unless [test & body]
        `(if ~test nil (do ~@body)))
      (defn greet [name]
        (if name nil (do (println "Hello") "you")))
    SAME
  end

  def test_expands_macros_with_docstrings
    assert_same_representation <<~SOLUTION, <<~SAME
      (defmacro unless
        "The opposite of if"
        [test result]
        `(if ~test nil ~result))
      (defn greet [name]
        (unless name "you"))
    SOLUTION
      (defmacro unless
        "The opposite of if"
        [test result]
        `(if ~test nil ~result))
      (defn greet [name]
        (if name nil "you"))
    SAME
  end

  def test_expands_or
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn stop? [broken empty locked]
        (or broken empty locked))
    SOLUTION
      (defn stop? [broken empty locked]
        (or broken (or empty locked)))
    SAME
  end

  def test_expands_some_threads_that_thread_last
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defn next-size [size]
        (some->> size (- 1)))
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2))
              (list_lit let
                (vec_lit g PLACEHOLDER_2 g
                  (list_lit if
                    (list_lit nil? g) nil
                    (list_lit - 1 g))) g)))))

      PLACEHOLDER_1: next-size
      PLACEHOLDER_2: size
    REPRESENTATION
  end

  def test_expands_some_threads
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defn next-size [car]
        (some-> car :size inc))
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2))
              (list_lit let
                (vec_lit g PLACEHOLDER_2 g
                  (list_lit if
                    (list_lit nil? g) nil
                    (list_lit :size g)) g
                  (list_lit if
                    (list_lit nil? g) nil
                    (list_lit inc g))) g)))))

      PLACEHOLDER_1: next-size
      PLACEHOLDER_2: car
    REPRESENTATION
  end

  def test_expands_the_solutions_macros
    assert_same_representation <<~SOLUTION, <<~SAME
      (defmacro unless [test result]
        `(if ~test nil ~result))
      (defn greet [name]
        (unless name "you"))
    SOLUTION
      (defmacro unless [test result]
        `(if ~test nil ~result))
      (defn greet [name]
        (if name nil "you"))
    SAME
  end

  def test_expands_threads_before_the_macros_in_their_steps
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn both? [left right]
        (-> left (and right)))
    SOLUTION
      (defn both? [left right]
        (and left right))
    SAME
  end

  def test_expands_when_let
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defn size [car]
        (when-let [wheels (:wheels car)]
          (println wheels)
          wheels))
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2))
              (list_lit let
                (vec_lit G__1
                  (list_lit :wheels PLACEHOLDER_2))
                (list_lit if G__1
                  (list_lit do
                    (list_lit let
                      (vec_lit
                        (local PLACEHOLDER_3) G__1)
                      (list_lit println PLACEHOLDER_3) PLACEHOLDER_3))))))))

      PLACEHOLDER_1: size
      PLACEHOLDER_2: car
      PLACEHOLDER_3: wheels
    REPRESENTATION
  end

  def test_leaves_calls_with_too_few_arguments_as_written
    assert_representation <<~'SOLUTION', <<~REPRESENTATION
      (defmacro add [a b] `(+ ~a ~b))
      (defn f [] (add 1))
    SOLUTION
      (source
        (list_lit defmacro
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2)
                (local PLACEHOLDER_3))
              (syn_quoting_lit `
                (list_lit +
                  (unquoting_lit ~ PLACEHOLDER_2)
                  (unquoting_lit ~ PLACEHOLDER_3))))))
        (list_lit def
          (definition PLACEHOLDER_4)
          (list_lit fn*
            (list_lit
              (vec_lit)
              (list_lit PLACEHOLDER_1 1)))))

      PLACEHOLDER_1: add
      PLACEHOLDER_2: a
      PLACEHOLDER_3: b
      PLACEHOLDER_4: f
    REPRESENTATION
  end

  def test_leaves_calls_with_too_many_arguments_as_written
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      (defmacro add [a b] `(+ ~a ~b))
      (defn f [] (add 1 2 3))
    SOLUTION
      (defmacro add [a b] `(+ ~a ~b))
      (defn f [] (add 1 2))
    DIFFERENT
  end

  def test_leaves_quoted_forms_as_written
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (def colors '(when red blue))
    SOLUTION
      (def colors '(if red (do blue)))
    DIFFERENT
  end

  def test_takes_apart_a_map_and_keeps_the_whole
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (let [{width :width :as box} (make-box)]
        (grow box width))
    SOLUTION
      (source
        (list_lit let
          (vec_lit G__1
            (list_lit make-box)
            (local PLACEHOLDER_1)
            (list_lit get G__1 :width)
            (local PLACEHOLDER_2) G__1)
          (list_lit grow PLACEHOLDER_2 PLACEHOLDER_1)))

      PLACEHOLDER_1: width
      PLACEHOLDER_2: box
    REPRESENTATION
  end

  def test_takes_apart_a_vector_and_keeps_the_whole
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (let [[start :as numbers] (range 5)]
        (conj numbers start))
    SOLUTION
      (source
        (list_lit let
          (vec_lit G__1
            (list_lit range 5)
            (local PLACEHOLDER_1)
            (list_lit nth G__1 0 nil)
            (local PLACEHOLDER_2) G__1)
          (list_lit conj PLACEHOLDER_2 PLACEHOLDER_1)))

      PLACEHOLDER_1: start
      PLACEHOLDER_2: numbers
    REPRESENTATION
  end

  def test_takes_apart_maps_in_let
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (let [{width :width height "height"} box]
        (* width height))
    SOLUTION
      (source
        (list_lit let
          (vec_lit G__1 box
            (local PLACEHOLDER_1)
            (list_lit get G__1 :width)
            (local PLACEHOLDER_2)
            (list_lit get G__1 "height"))
          (list_lit * PLACEHOLDER_1 PLACEHOLDER_2)))

      PLACEHOLDER_1: width
      PLACEHOLDER_2: height
    REPRESENTATION
  end

  def test_takes_apart_nested_vectors
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (let [[name [width height]] box]
        (println name width height))
    SOLUTION
      (source
        (list_lit let
          (vec_lit G__1 box
            (local PLACEHOLDER_1)
            (list_lit nth G__1 0 nil) G__2
            (list_lit nth G__1 1 nil)
            (local PLACEHOLDER_2)
            (list_lit nth G__2 0 nil)
            (local PLACEHOLDER_3)
            (list_lit nth G__2 1 nil))
          (list_lit println PLACEHOLDER_1 PLACEHOLDER_2 PLACEHOLDER_3)))

      PLACEHOLDER_1: name
      PLACEHOLDER_2: width
      PLACEHOLDER_3: height
    REPRESENTATION
  end

  def test_takes_apart_parameters
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defn area [[width height] scale]
        (* width height scale))
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit G__1
                (local PLACEHOLDER_2))
              (list_lit let
                (vec_lit G__2 G__1
                  (local PLACEHOLDER_3)
                  (list_lit nth G__2 0 nil)
                  (local PLACEHOLDER_4)
                  (list_lit nth G__2 1 nil))
                (list_lit * PLACEHOLDER_3 PLACEHOLDER_4 PLACEHOLDER_2))))))

      PLACEHOLDER_1: area
      PLACEHOLDER_2: scale
      PLACEHOLDER_3: width
      PLACEHOLDER_4: height
    REPRESENTATION
  end

  def test_takes_apart_the_rest_of_a_vector
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (let [[start & others] numbers]
        (cons start others))
    SOLUTION
      (source
        (list_lit let
          (vec_lit G__1 numbers
            (local PLACEHOLDER_1)
            (list_lit nth G__1 0 nil)
            (local PLACEHOLDER_2)
            (list_lit nthnext G__1 1))
          (list_lit cons PLACEHOLDER_1 PLACEHOLDER_2)))

      PLACEHOLDER_1: start
      PLACEHOLDER_2: others
    REPRESENTATION
  end

  def test_takes_apart_vectors_in_let
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (let [[width height] size]
        (* width height))
    SOLUTION
      (source
        (list_lit let
          (vec_lit G__1 size
            (local PLACEHOLDER_1)
            (list_lit nth G__1 0 nil)
            (local PLACEHOLDER_2)
            (list_lit nth G__1 1 nil))
          (list_lit * PLACEHOLDER_1 PLACEHOLDER_2)))

      PLACEHOLDER_1: width
      PLACEHOLDER_2: height
    REPRESENTATION
  end
end
