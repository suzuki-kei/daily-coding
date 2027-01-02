module List where

cartesianProduct ::
    [[a]] -> [[a]]
cartesianProduct [] =
    [[]]
cartesianProduct (xs : xss) =
    let
        yss = cartesianProduct xss
    in
        combine xs yss
    where
        combine xs yss =
            concatMap (\x -> prependAll x yss) xs
        prependAll x yss =
            map (\ys -> x : ys) yss

