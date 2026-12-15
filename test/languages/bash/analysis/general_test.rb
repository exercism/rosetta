require "test_helper"

class BashGeneralAnalysisTest < RosettaTest
  track "bash"

  def test_allows_other_comments_that_look_like_the_boilerplate
    assert_comments [], <<~SOLUTION
      #!/usr/bin/env bash

      # *** please remove these comments ***
      echo "Hello, ${1:-World}"
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      #!/usr/bin/env bash

      main() {
        echo "Hello, ${1:-World}"
      }

      main "$@"
    SOLUTION
  end

  def test_leaves_in_boilerplate_comment
    assert_comments ["bash.general.boilerplate_comment (actionable)"], <<~SOLUTION
      #!/usr/bin/env bash

      # Some notes
      #
      # *** PLEASE REMOVE THESE COMMENTS BEFORE SUBMITTING YOUR SOLUTION ***
      echo "Hello, ${1:-World}"
    SOLUTION
  end
end
