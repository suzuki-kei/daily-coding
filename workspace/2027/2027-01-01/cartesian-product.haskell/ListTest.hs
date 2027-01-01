module ListTest where

import List (cartesianProduct)
import Test.HUnit ((~:))
import Test.HUnit ((~?=))
import Test.HUnit (Test)
import Test.HUnit (runTestTTAndExit)
import Test.HUnit (test)

main ::
    IO ()
main =
    runTestTTAndExit cartesianProductTests

cartesianProductTests ::
    Test
cartesianProductTests =
    test [
        "#1" ~: cartesianProduct ([] :: [[Int]])     ~?= [[]],
        "#2" ~: cartesianProduct [[1]]               ~?= [[1]],
        "#3" ~: cartesianProduct [[1, 2]]            ~?= [[1], [2]],
        "#4" ~: cartesianProduct [[1, 2, 3]]         ~?= [[1], [2], [3]],
        "#5" ~: cartesianProduct [[1, 2], [3, 4, 5]] ~?= [[1, 3], [1, 4], [1, 5], [2, 3], [2, 4], [2, 5]]
    ]

