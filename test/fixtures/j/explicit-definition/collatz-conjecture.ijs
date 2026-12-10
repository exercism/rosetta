steps =: monad define
  NB. Counts the steps that the Collatz process takes to reach 1.
  count =. 0
  while. y ~: 1 do.
    if. 0 = 2 | y do.
      y =. y % 2
    else.
      y =. 1 + 3 * y
    end.
    count =. count + 1
  end.
  count
)
