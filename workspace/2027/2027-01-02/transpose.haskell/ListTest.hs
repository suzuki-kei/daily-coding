module ListTest where

import List (transpose)
import Test.HUnit ((~:))
import Test.HUnit ((~?=))
import Test.HUnit (Test)
import Test.HUnit (runTestTTAndExit)
import Test.HUnit (test)

main ::
    IO ()
main =
    runTestTTAndExit transposeTests

transposeTests ::
    Test
transposeTests =
    test [
        "#1"  ~: transpose ([] :: [[Int]])          ~?= [],
        "#2"  ~: transpose [[1]]                    ~?= [[1]],
        "#3"  ~: transpose [[1], [2]]               ~?= [[1, 2]],
        "#4"  ~: transpose [[1], [2], [3]]          ~?= [[1, 2, 3]],
        "#5"  ~: transpose [[1, 2]]                 ~?= [[1], [2]],
        "#6"  ~: transpose [[1, 2, 3]]              ~?= [[1], [2], [3]],
        "#7"  ~: transpose [[1], [2, 3], [4, 5, 6]] ~?= [[1, 2, 4], [3, 5], [6]],
        "#8"  ~: transpose [[1], [2, 3, 4], [5, 6]] ~?= [[1, 2, 5], [3, 6], [4]],
        "#9"  ~: transpose [[1, 2], [3], [4, 5, 6]] ~?= [[1, 3, 4], [2, 5], [6]],
        "#10" ~: transpose [[1, 2], [3, 4, 5], [6]] ~?= [[1, 3, 6], [2, 4], [5]],
        "#11" ~: transpose [[1, 2, 3], [4], [5, 6]] ~?= [[1, 4, 5], [2, 6], [3]],
        "#12" ~: transpose [[1, 2, 3], [4, 5], [6]] ~?= [[1, 4, 6], [2, 5], [3]]
    ]

