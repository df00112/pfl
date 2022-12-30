-- a)

binom :: Integer -> Integer -> Integer
binom n k = div (product [1..n]) ((product [1..k])*(product [1..(n-k)]))


-- b)

binom' :: Integer -> Integer -> Integer
binom' n k = if k >= n - k 
    then binom n k 
    else div (product [n-k+1..n]) (product [1..k])