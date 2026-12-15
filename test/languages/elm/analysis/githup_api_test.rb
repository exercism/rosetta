require "test_helper"

class ElmGithupApiAnalysisTest < RosettaTest
  track "elm"
  exercise "githup-api"

  def test_decode_comment_without_decode_links
    assert_comments ["elm.githup-api.decode_comment_uses_helper_functions (essential)"], <<~SOLUTION
      decodeComment =
          Decode.map4 Comment decodeId decodePullRequestReviewId decodeUser decodeSide
    SOLUTION
  end

  def test_decode_comments_without_decode_comment
    assert_comments ["elm.githup-api.decode_comments_uses_decode_comment (essential)"], <<~SOLUTION
      decodeComments =
          Decode.list (Decode.map Comment Decode.int)
    SOLUTION
  end

  def test_decode_user_without_decode_name
    assert_comments ["elm.githup-api.decode_user_uses_id_and_name_helpers (essential)"], <<~SOLUTION
      decodeUser =
          Decode.map2 User decodeId (Decode.field "name" Decode.string)
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      decodeUser =
          Decode.map2 User decodeId decodeName


      decodeComment =
          Decode.map5 Comment decodeId decodePullRequestReviewId decodeUser decodeSide decodeLinks


      decodeComments =
          Decode.list decodeComment
    SOLUTION
  end
end
