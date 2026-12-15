require "test_helper"

class ElmTicketPleaseAnalysisTest < RosettaTest
  track "elm"
  exercise "ticket-please"

  def test_allows_a_solution_without_assign_ticket_to
    assert_comments [], <<~SOLUTION
      emptyComment ( _, comment ) =
          String.isEmpty comment
    SOLUTION
  end

  def test_assign_ticket_to_without_a_record_update
    assert_comments ["elm.ticket-please.assignTicketTo_use_record_update (actionable)"], <<~SOLUTION
      assignTicketTo user (Ticket ({ status } as ticket)) =
          case status of
              Closed ->
                  Ticket ticket

              _ ->
                  Ticket (setAssignee user ticket)
    SOLUTION
  end

  def test_assign_ticket_to_without_an_underscore_branch
    assert_comments ["elm.ticket-please.assignTicketTo_ignore_cases (actionable)"], <<~SOLUTION
      assignTicketTo user (Ticket ({ status } as ticket)) =
          case status of
              Closed ->
                  Ticket ticket

              Open ->
                  Ticket { ticket | assignedTo = Just user }
    SOLUTION
  end

  def test_assign_ticket_to_without_patterns_in_the_argument
    assert_comments ["elm.ticket-please.destructure_assignTicketTo_argument (essential)"], <<~SOLUTION
      assignTicketTo user ticket =
          { ticket | assignedTo = Just user }
    SOLUTION
  end

  def test_assigned_to_dev_team_without_patterns_in_the_argument
    assert_comments ["elm.ticket-please.destructure_assignedToDevTeam_argument (essential)"], <<~SOLUTION
      assignedToDevTeam ticket =
          case ticket.assignedTo of
              Just (User "Alice") ->
                  True

              _ ->
                  False
    SOLUTION
  end

  def test_assigned_to_dev_team_without_patterns_in_the_case
    assert_comments ["elm.ticket-please.destructure_assignedToDevTeam_expressions (essential)"], <<~SOLUTION
      assignedToDevTeam (Ticket { assignedTo }) =
          assignedTo == Just (User "Alice")
    SOLUTION
  end

  def test_empty_comment_without_a_tuple_pattern
    assert_comments ["elm.ticket-please.destructure_emptyComment_argument (essential)"], <<~SOLUTION
      emptyComment pair =
          String.isEmpty (Tuple.second pair)
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      emptyComment ( _, comment ) =
          String.isEmpty comment


      numberOfCreatorComments (Ticket { createdBy, comments }) =
          let
              ( creator, _ ) =
                  createdBy
          in
          List.filter (\( commenter, _ ) -> commenter == creator) comments |> List.length


      assignedToDevTeam (Ticket { assignedTo }) =
          case assignedTo of
              Just (User "Alice") ->
                  True

              _ ->
                  False


      assignTicketTo user (Ticket ({ status } as ticket)) =
          case status of
              Closed ->
                  Ticket ticket

              _ ->
                  Ticket { ticket | assignedTo = Just user }
    SOLUTION
  end

  def test_number_of_creator_comments_without_a_tuple_in_a_lambda
    assert_comments ["elm.ticket-please.destructure_numberOfCreatorComments_expressions (essential)"], <<~'SOLUTION'
      numberOfCreatorComments (Ticket { createdBy, comments }) =
          let
              ( creator, _ ) =
                  createdBy
          in
          List.length (List.filter (\comment -> Tuple.first comment == creator) comments)
    SOLUTION
  end

  def test_number_of_creator_comments_without_a_tuple_in_a_let
    assert_comments ["elm.ticket-please.destructure_numberOfCreatorComments_expressions (essential)"], <<~'SOLUTION'
      numberOfCreatorComments (Ticket { createdBy, comments }) =
          List.filter (\( commenter, _ ) -> commenter == Tuple.first createdBy) comments |> List.length
    SOLUTION
  end

  def test_number_of_creator_comments_without_patterns_in_the_argument
    assert_comments ["elm.ticket-please.destructure_numberOfCreatorComments_argument (essential)"], <<~'SOLUTION'
      numberOfCreatorComments ticket =
          let
              ( creator, _ ) =
                  ticket.createdBy
          in
          List.filter (\( commenter, _ ) -> commenter == creator) ticket.comments |> List.length
    SOLUTION
  end
end
