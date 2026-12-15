require "test_helper"

class ElmMazeMakerAnalysisTest < RosettaTest
  track "elm"
  exercise "maze-maker"

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      room =
          Random.map Room treasure


      maze =
          Random.uniform deadend [ room, branch (Random.lazy (\_ -> maze)) ]


      mazeOfDepth depth =
          if depth == 0 then
              Random.uniform deadend [ room ]

          else
              branch (mazeOfDepth (depth - 1))
    SOLUTION
  end

  def test_maze_of_depth_without_recursion
    assert_comments ["elm.maze-maker.use_mazeOfDepth_recursively (essential)"], <<~SOLUTION
      mazeOfDepth depth =
          if depth == 0 then
              deadend

          else
              Random.uniform room [ branch deadend ]
    SOLUTION
  end

  def test_maze_of_depth_without_room
    assert_comments ["elm.maze-maker.mazeOfDepth_use_deadend_room_branch (essential)"], <<~SOLUTION
      mazeOfDepth depth =
          if depth == 0 then
              deadend

          else
              branch (mazeOfDepth (depth - 1))
    SOLUTION
  end

  def test_maze_without_branch
    assert_comments ["elm.maze-maker.maze_use_deadend_room_branch (essential)"], <<~'SOLUTION'
      maze =
          Random.uniform deadend [ room, Random.lazy (\_ -> maze) ]
    SOLUTION
  end

  def test_maze_without_recursion
    assert_comments ["elm.maze-maker.use_maze_recursively (essential)"], <<~SOLUTION
      maze =
          Random.uniform deadend [ room, branch other ]
    SOLUTION
  end

  def test_room_without_treasure
    assert_comments ["elm.maze-maker.room_use_treasure (essential)"], <<~SOLUTION
      room =
          Random.constant (Room Gold)
    SOLUTION
  end
end
