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
        -- (length xss == 0) の場合
        "#1" ~: cartesianProduct ([] :: [String]) ~?= [
            []
        ],

        -- (length xss == 1) の場合
        "#2" ~: cartesianProduct ["a"] ~?= [
            "a"
        ],
        "#3" ~: cartesianProduct ["ab"] ~?= [
            "a", "b"
        ],
        "#4" ~: cartesianProduct ["abc"] ~?= [
            "a", "b", "c"
        ],

        -- (length xss == 2) の場合
        "#5" ~: cartesianProduct ["a", "bcd"] ~?= [
            "ab", "ac", "ad"
        ],
        "#6" ~: cartesianProduct ["ab", "cd"] ~?= [
            "ac", "ad", "bc", "bd"
        ],
        "#7" ~: cartesianProduct ["abc", "d"] ~?= [
            "ad", "bd", "cd"
        ],

        -- (length xss == 2) の場合
        "#8" ~: cartesianProduct ["a", "bc", "def"] ~?= [
            "abd", "abe", "abf", "acd", "ace", "acf"
        ],
        "#9" ~: cartesianProduct ["a", "bcd", "ef"] ~?= [
            "abe", "abf", "ace", "acf", "ade", "adf"
        ],
        "#10" ~: cartesianProduct ["ab", "c", "def"] ~?= [
            "acd", "ace", "acf", "bcd", "bce", "bcf"
        ],
        "#11" ~: cartesianProduct ["ab", "cde", "f"] ~?= [
            "acf", "adf", "aef", "bcf", "bdf", "bef"
        ],
        "#12" ~: cartesianProduct ["abc", "d", "ef"] ~?= [
            "ade", "adf", "bde", "bdf", "cde", "cdf"
        ],
        "#13" ~: cartesianProduct ["abc", "de", "f"] ~?= [
            "adf", "aef", "bdf", "bef", "cdf", "cef"
        ]
    ]

