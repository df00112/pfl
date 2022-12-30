-- 2.1 a)
myand :: [Bool] -> Bool

myand [] = True
myand (x:xs) = x && myand xs

-- 2.1 b)
myor :: [Bool] -> Bool

myor [] = False
myor (x:xs) = x || myor xs

-- 2.1 c)
myconcat :: [[a]] -> [a]

myconcat [] = []
myconcat (x:xs) = x ++ myconcat (xs)

-- 2.1 d)
myreplicate :: Int -> a -> [a]

myreplicate x y
    | x < 0 = []
    | otherwise = y : myreplicate (x-1) y

-- 2.1 e) 
(?!) :: [a] -> Int -> a
(x:_) ?! 0 = x
(_:xs) ?! n =  xs ?! (n-1)

-- 2.1 f)
myelem :: Eq a => a -> [a] -> Bool

myelem _ [] = False
myelem y (x:xs)
    | x == y = True
    | otherwise = myelem y xs

-- 2.2
intersperse :: a -> [a] -> [a]

intersperse _ [] = []
intersperse _ [x] = [x]
intersperse y (x:xs) = x : y : intersperse y xs

-- 2.3
mdc :: Integer -> Integer -> Integer

mdc x 0 = x
mdc x y = mdc y (mod x y)

-- 2.4
-- a)
myinsert :: Ord a => a -> [a] -> [a]

myinsert n [] = [n]
myinsert n (x:xs)
    | n <= x = n:x:xs
    | otherwise = x : myinsert n xs

-- b)
myisort :: Ord a => [a] -> [a]

myisort [] = []
myisort (x:xs) = myinsert x (myisort xs)

-- 2.5
-- a)
myMinimum :: Ord a => [a] -> a

myMinimum [] = error ("empty")
myMinimum [x] = x
myMinimum (x:xs)
    | y < x = y
    | otherwise = x
    where y = myMinimum xs