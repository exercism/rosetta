require "test_helper"

class JavaScriptElysesAnalyticEnchantmentsAnalysisTest < RosettaTest
  track "javascript"
  exercise "elyses-analytic-enchantments"

  def test_avoids_every
    assert_comments [["javascript.general.prefer_built_in_method (actionable)", { type: "Array", method: "every" }]], <<~SOLUTION
      export const isEachCardEven = (stack) => !stack.some((card) => card % 2 === 1);
    SOLUTION
  end

  def test_avoids_find_index
    assert_comments [["javascript.general.prefer_built_in_method (actionable)", { type: "Array", method: "findIndex" }]], <<~SOLUTION
      export const getFirstEvenCardPosition = (stack) => stack.map((card) => card % 2).indexOf(0);
    SOLUTION
  end

  def test_avoids_find
    assert_comments [["javascript.general.prefer_built_in_method (actionable)", { type: "Array", method: "find" }]], <<~SOLUTION
      export const getFirstOddCard = (stack) => stack.filter((card) => card % 2 === 1)[0];
    SOLUTION
  end

  def test_avoids_includes
    assert_comments [["javascript.general.prefer_built_in_method (actionable)", { type: "Array", method: "includes" }]], <<~SOLUTION
      export const doesStackIncludeCard = (stack, card) => stack.indexOf(card) !== -1;
    SOLUTION
  end

  def test_avoids_index_of
    assert_comments [["javascript.general.prefer_built_in_method (actionable)", { type: "Array", method: "indexOf" }]], <<~SOLUTION
      export const getCardPosition = (stack, card) => stack.findIndex((item) => item === card);
    SOLUTION
  end

  def test_avoids_some
    assert_comments [["javascript.general.prefer_built_in_method (actionable)", { type: "Array", method: "some" }]], <<~SOLUTION
      export const doesStackIncludeOddCard = (stack) => stack.filter((card) => card % 2 === 1).length > 0;
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      export const getCardPosition = (stack, card) => stack.indexOf(card);
      export const doesStackIncludeCard = (stack, card) => stack.includes(card);
      export const isEachCardEven = (stack) => stack.every((card) => card % 2 === 0);
      export const doesStackIncludeOddCard = (stack) => stack.some((card) => card % 2 === 1);
      export const getFirstOddCard = (stack) => stack.find((card) => card % 2 === 1);
      export const getFirstEvenCardPosition = (stack) => stack.findIndex((card) => card % 2 === 0);
    SOLUTION
  end

  def test_loops_with_for_each
    assert_comments ["javascript.elyses-analytic-enchantments.must_avoid_imperative_loop (essential)"], <<~SOLUTION
      export function doesStackIncludeCard(stack, card) {
        let found = false;
        stack.forEach((item) => {
          if (item === card) found = true;
        });
        return found;
      }
    SOLUTION
  end

  def test_loops_with_for_of
    assert_comments ["javascript.elyses-analytic-enchantments.must_avoid_imperative_loop (essential)"], <<~SOLUTION
      export function doesStackIncludeCard(stack, card) {
        for (const item of stack) {
          if (item === card) return true;
        }
        return false;
      }
    SOLUTION
  end

  def test_loops_with_for
    assert_comments ["javascript.elyses-analytic-enchantments.must_avoid_imperative_loop (essential)"], <<~SOLUTION
      export function doesStackIncludeCard(stack, card) {
        for (let i = 0; i < stack.length; i++) {
          if (stack[i] === card) return true;
        }
        return false;
      }
    SOLUTION
  end

  def test_names_only_the_first_missing_method
    assert_comments [["javascript.general.prefer_built_in_method (actionable)", { type: "Array", method: "includes" }]], <<~SOLUTION
      export const doesStackIncludeCard = (stack, card) => stack.indexOf(card) !== -1;
      export const isEachCardEven = (stack) => !stack.some((card) => card % 2 === 1);
    SOLUTION
  end
end
