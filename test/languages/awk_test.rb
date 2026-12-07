require "test_helper"

class AwkTest < RosettaTest
  track "awk"

  def test_comments_and_layout_are_ignored
    assert_same_representation "#!/usr/bin/awk -f\n# Says hello.\nEND {\n  # the greeting\n  print \"hi\"\n}\n",
      'END { print "hi" }'
  end

  def test_imports_are_dropped
    assert_same_representation "@include \"array-utils.awk\"\n@load \"ordchr\"\n{ print $1 }\n", "{ print $1 }"
  end

  def test_names_the_solution_defines_are_renamed
    assert_same_representation "function divisible(year, n) { return year % n == 0 }\n{ print divisible($1, 4) }",
      "function div(y, k) { return y % k == 0 }\n{ print div($1, 4) }"
    assert_same_representation "BEGIN { name = \"you\" }\nNF { name = $0 }\nEND { print name }",
      "BEGIN { who = \"you\" }\nNF { who = $0 }\nEND { print who }"
  end

  def test_names_from_outside_are_kept
    refute_same_representation "{ print toupper($1) }", "{ print tolower($1) }"
    refute_same_representation 'BEGIN { FS = "," }', 'BEGIN { OFS = "," }'
  end

  def test_things_that_must_stay_apart
    refute_same_representation "{ x = x + 1 }", "{ x = x - 1 }"
    refute_same_representation "{ print $1 }", "{ print $2 }"
    refute_same_representation "{ print a, b }", "{ print a b }"
    refute_same_representation "/x/", "/x/ {}"
    refute_same_representation "{ x++ }", "{ ++x }"
  end

  def test_a_shell_script_gets_bashs_representation_with_awks_version
    script = "#!/bin/sh\n# Task 1\nawk '{ print $1 }' ./passwd\n"
    result = represent(script, filename: "basics.sh")
    assert_equal Rosetta::Languages::Bash::Common::Spec, result.language
    assert_equal Rosetta::RepresentSolution.("bash", { "basics.sh" => script }).representation, result.representation
    assert_equal Rosetta::Languages::Awk::Common::Spec.version, result.version
  end

  def test_a_shell_script_beside_an_awk_file_is_ignored
    files = { "solution.awk" => "{ print $1 }", "run.sh" => "awk -f solution.awk\n" }
    assert_equal represent("{ print $1 }").representation, Rosetta::RepresentSolution.(track, files).representation
  end

  def test_a_solution_that_does_not_parse_gets_basics_representation
    assert_basic_representation "{ x = (\n"
  end
end
