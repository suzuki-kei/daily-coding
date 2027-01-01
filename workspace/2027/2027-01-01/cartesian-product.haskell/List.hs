module List where

cartesianProduct ::
    [[a]] -> [[a]]
cartesianProduct [] =
    [[]]
cartesianProduct (xs : xss) =
    let
        yss = cartesianProduct xss
    in
        concatMap (\x -> map (\ys -> x : ys) yss) xs

