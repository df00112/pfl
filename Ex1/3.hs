metades :: [a] -> ([a], [a])

{- recursive way
metades [] = ([],[])
metades [x] = ([x],[])
metades (x:y:xys) = (x:xs, y:ys) where (xs, ys) = metades xys
-}

-- using take drop length
metades x = if (mod (length x) 2 == 0) 
    then ((take half x), (drop half x)) 
    else ((take (half + 1) x), (drop (half + 1) x))
    where
        half = (div (length x) 2)

