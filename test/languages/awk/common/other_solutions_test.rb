require "test_helper"

# A shell script is read with Bash's rules and AWK's version. The cases in
# representation/fixtures/ show what Bash's rules make of it, but a case
# can't show which language read it.
class AwkOtherSolutionsTest < RosettaTest
  track "awk"

  def test_a_shell_script_gets_bashs_representation_with_awks_version
    script = "#!/bin/sh\n# Task 1\nawk '{ print $1 }' ./passwd\n"
    result = represent(script, filename: "basics.sh")
    assert_equal Rosetta::Languages::Bash::Common::Spec, result.language
    assert_equal Rosetta::RepresentSolution.("bash", { "basics.sh" => script }).representation, result.representation
    assert_equal Rosetta::Languages::Awk::Common::Spec.version, result.version
  end
end
