{-import Data.List
import Data.String
import Data.Char
import System.IO

data Monom = Monom { coeff :: Int, vars :: String, powers :: [Int] } deriving (Show, Eq, Ord)

type MyExpression = [Monom]


-- converters

charToString :: Char -> String
charToString c = [c]

stringToInt :: String -> Int
stringToInt [] = error("empty string")
stringToInt (x:xs) 
    | all isDigit (x:xs) = read (x:xs) :: Int
    | x == '-' = read xs :: Int
    | x == '+' = read xs :: Int
    | otherwise = 0

-- constants

letters :: String
letters = "abcdefghijklmnopqrstuvwxyz"

numbersAndMinus :: String
numbersAndMinus = "1234567890-"

numbersAndSymbols :: String
numbersAndSymbols = "1234567890+-"

numbersAndSymbols' :: String
numbersAndSymbols' = "1234567890+-*"
-- auxiliary functions
compareExps :: Monom -> Monom -> Ordering
compareExps (monom1) (monom2)
    | maximum (powers monom1) < maximum (powers monom2) = GT
    | maximum (powers monom1) > maximum (powers monom2) = LT
    | maximum (powers monom1) == maximum (powers monom2) = compare (maximum (vars monom1)) (maximum (vars monom2))
    | otherwise = error("Exception at comparing")

-- sort
sortByExps :: MyExpression -> MyExpression
sortByExps myExpression = sortBy compareExps myExpression

-- remove empty space
removeSpace :: String -> String
removeSpace x = filter (/= ' ') x

-- insert empty space
insertSeparator :: String -> String
insertSeparator [] = []
insertSeparator [x] = [x]
insertSeparator (x:xs)
    | x == '+' = ' ' : x : insertSeparator xs
    | x == '-' = ' ' : x : insertSeparator xs
    | otherwise = x : insertSeparator xs

-- split a string by sep into list of strings
split :: Char -> String -> [String]
split _ [] = []
split sep str = x : split sep (drop 1 y) where (x, y) = span (/= sep) str

-- adds '1*...' in case of no coefficient
parseExpression :: [String] -> [String]
parseExpression x = map addCoeOne x

-- adds '...^1' in case of no exponent
parseExpression' :: [String] -> [String]
parseExpression' x = map addExpOne x

-- receives list of Monom at String format and converts each one to Monom and insert to List MyExpression
finalParse :: [String] -> MyExpression
finalParse [] = []
finalParse (x:xs)
    | x == "" = [] ++ finalParse xs
    | stringToInt(getCoeff x) == 0 = [] ++ finalParse xs
    | otherwise = [Monom (stringToInt(getCoeff x)) (getVars x) (getExponents (split ' ' (insertSeparator' x)))] ++ finalParse xs

readExpression :: String -> MyExpression
readExpression [] = []
readExpression x = finalParse(parseExpression'(parseExpression(split ' ' (insertSeparator (removeSpace x)))))


-- get monomial's coefficients
getCoefficients :: String -> Bool -> Bool -> String
getCoefficients [] _ _ = []
getCoefficients (x:xs) hasExpBefore hasNumberBefore
    | x=='^' = getCoefficients xs True False
    | ((elem x numbersAndMinus && not hasExpBefore) || (elem x numbersAndMinus && hasNumberBefore)) = [x] ++ getCoefficients xs False True 
    | elem x numbersAndMinus && hasExpBefore = getCoefficients xs True False
    | otherwise = getCoefficients xs False False 
-- this function should be called like this: getCoefficients (x:xs) False True
-- the String should have the right format beforehand

-- new way to get coeff -- works
getCoeff :: String -> String
getCoeff "" = ""
getCoeff (x:xs) 
    | elem x numbersAndSymbols = [x] ++ getCoeff xs
    | otherwise = []



--adding coefficient 1 where it is omitted
addCoeOne :: String -> String
addCoeOne [] = []
addCoeOne (x:xs) 
    | x=='-' && elem (head xs) letters = "-1*" ++ xs
    | x=='+' && elem (head xs) letters = "+1*" ++ xs
    | elem x letters = "1*"++(x:xs)
    | otherwise = (x:xs)


-- adding exponent 1 where it is omitted
addExpOne :: String -> String
addExpOne [] = []
addExpOne (x:xs) 
    | null xs && (elem x letters) = [x] ++ "^1" -- when there's only one element, x
    | elem x letters && ((head xs) /= '^') && (elem (head xs) letters) = [x] ++ "^1*" ++ addExpOne xs
    | elem x letters && ((head xs) /= '^') && not ((elem (head xs) letters))= [x] ++ "^1" ++ addExpOne xs
    | otherwise = [x] ++ addExpOne xs

--get monomial's variables
getVars :: String -> String
getVars [] = []
getVars (x:xs) 
    | elem x letters = [x] ++ getVars xs
    | otherwise = getVars xs


-- get monomial's exponents
getExps :: String -> Bool -> Bool -> String
getExps [] _ _ = []
getExps (x:xs) hasExpBefore hasNumberBefore
    | x =='^' = getExps xs True False
    | (elem x numbersAndMinus && hasExpBefore) ||(elem x numbersAndMinus && hasNumberBefore) = [x]++getExps xs True True
    | x =='*' = "," ++ getExps xs False False
    | otherwise = getExps xs False False
-- this function should be called like this: getExps (x:xs) False False
-- the result will always start with a comma "," (because of coefficients) that needs to be taken out, like using tail


-- insert empty space
insertSeparator' :: String -> String
insertSeparator' [] = []
insertSeparator' (x:xs)
    | isLetter x == True = ' ' : x : insertSeparator' xs
    | otherwise = x : insertSeparator' xs

--

findExponent :: String -> String
findExponent [] = []
findExponent (x:xs)
    | x /= '^' = findExponent xs
    | otherwise = getExponent xs

getExponent :: String -> String
getExponent [] = [] 
getExponent (x:xs)
    | isDigit x = [x] ++ getExponent xs
    | otherwise = []

getExponents :: [String] -> [Int]
getExponents [] = []
getExponents (x:xs) 
    | x == "" =  [] ++ getExponents xs
    | x /= "" && ((any elem numbersAndSymbols') == True) = [] ++ getExponents xs
    | x /= "" && (all isDigit x /= True) = [stringToInt(findExponent x)] ++ getExponents xs
    | otherwise = error("empty string inside list")

splitExps :: String -> [Int]
splitExps x = map stringToInt (split ',' (tail x))


-- display
varWithExp :: String -> [Int] -> String
varWithExp [] _ = []
varWithExp _ [] = []
varWithExp (x:xs) (y:ys) 
    | y == 0 = "" ++ varWithExp xs ys
    | y /= 0 = [x] ++ "^" ++ show y ++ "*" ++ varWithExp xs ys
    | otherwise = "" ++ varWithExp xs ys

varWithExpAndMul :: String -> [Int] -> String
varWithExpAndMul [] _ = ""
varWithExpAndMul _ [] = error("invalid second argument")
varWithExpAndMul x y 
    | varWithExp x y /= "" = init (varWithExp x y)
    | otherwise = ""

showMonom :: Monom -> String
showMonom (Monom x y z)
    | x > 0 && varWithExpAndMul y z /= "" = "+" ++ show x ++ "*" ++ varWithExpAndMul y z
    | x > 0 && varWithExpAndMul y z == "" = "+" ++ show x ++ varWithExpAndMul y z
    | x == 0 = []
    | x < 0 && varWithExpAndMul y z == "" = show x ++ varWithExpAndMul y z
    | x < 0 && varWithExpAndMul y z /= "" = show x ++ "*" ++ varWithExpAndMul y z
    | otherwise = error("invalid argument")

showExpression :: MyExpression -> String
showExpression [] = ""
showExpression (x:xs) = showMonom x ++ showExpression xs 

-- normalize
removeElem :: [a] -> Int -> [a]
removeElem []  _ = []
removeElem x n = take n x ++ drop (1 + n) x


-- normalize aux functions
zipExponents :: [Int] -> [(Int, Int)]
zipExponents [] = error("empty")
zipExponents x = zip x [0..]

removeExponents :: [Int] -> [Int] -> [(Int, Int)] -> [Int]
removeExponents _ _ [] = []
removeExponents [] _ _ = []
removeExponents l [] _ = l
removeExponents (x:xs) (y:ys) (z:zs)
    | snd(z) == y = removeExponents xs ys zs
    | otherwise = x:removeExponents xs (y:ys) zs

listVars :: Monom -> String
listVars (Monom 0 _ _ ) = ""
listVars (Monom _ "" _) = ""
listVars (Monom _ _ []) = ""
listVars (Monom x (y:ys) (z:zs)) = (take z (repeat y)) ++ (listVars (Monom x ys zs))

count :: Eq a => a -> [a] -> Int
count x [] = 0
count x (y:ys) | x==y = 1+(count x ys)
               | otherwise = count x ys

frequency :: Eq a => [a] -> [(a,Int)] 
frequency list = [(y, count y list) | y <- nub list]

-- use built-in sort to sort the above result

normalizeMonom :: Monom -> Monom
normalizeMonom (Monom _ "" _) = error("invalid arguments")
normalizeMonom (Monom _ _ []) = error("invalid arguments")
normalizeMonom (Monom x y z) = Monom x (fst temp) (snd temp)
    where temp = unzip (sort(frequency (listVars (Monom x y z))))

normalizeAllMonom :: MyExpression -> MyExpression
normalizeAllMonom [] = []
normalizeAllMonom (x:xs) = normalizeMonom x : normalizeAllMonom xs


normalizeExpression :: MyExpression -> MyExpression
normalizeExpression [] = []
normalizeExpression [x] = [normalizeMonom x]
normalizeExpression (x:xs) 
    | elemMonom x (xs) == False = [normalizeMonom x] ++ normalizeExpression xs
    | otherwise = normalizeAllMonom ([normalizeMonom(sumMonom x (findMonom x xs))] ++ normalizeExpression (delete (findMonom x xs) (xs)))

sortAfterNormExps :: MyExpression -> MyExpression
sortAfterNormExps x = sortByExps (normalizeExpression x)

-- findMonom -> return the first occurrence of same vars and exponent
findMonom :: Monom -> MyExpression -> Monom
findMonom _ [] = error("empty expression")
findMonom (Monom a b c) (x:xs) 
    | compareMonom (Monom a b c) x = x
    | otherwise = findMonom (Monom a b c) xs


-- compare monom's vars and exponents, if equal then true, else false
compareMonom :: Monom -> Monom -> Bool
compareMonom (Monom _ b c) (Monom _ f g)
    | b == f && c == g = True
    | otherwise = False

elemMonom :: Monom -> MyExpression -> Bool
elemMonom _ [] = False
elemMonom (Monom a b c) (x:xs) = compareMonom (Monom a b c)  x || elemMonom (Monom a b c) xs

-- sum
sumMonom :: Monom -> Monom -> Monom
sumMonom (Monom a b c) (Monom e f g) 
    | compareMonom (Monom a b c) (Monom e f g) == True = Monom (a+e) b c
    | otherwise = error("Monom with different variables")

sumExpression :: MyExpression -> MyExpression -> MyExpression
sumExpression x y = sortAfterNormExps (normalizeExpression x ++ normalizeExpression y)

-- multiply -> sum element with same index
mulMonom :: Monom -> Monom -> Monom
mulMonom (Monom a b c) (Monom e f g) = normalizeMonom (Monom (a*e) (b ++ f) (c ++ g))

mulExpression :: MyExpression -> MyExpression -> MyExpression
mulExpression _ [] = []
mulExpression [] _ = []
mulExpression (x:xs) y = sortAfterNormExps (map (mulMonom x) y ++ mulExpression xs y)

-- derive
deriveMonom :: Char -> Monom -> Monom
deriveMonom x (Monom a b c)
    | elem x b = Monom (a * (c !! (myFindIndex x b))) b (subtractByOne (myFindIndex x b) (zipExponents c))
    | otherwise = Monom 0 b c

myFindIndex :: Char -> String -> Int
myFindIndex x [] = 0
myFindIndex x (y:ys) 
    | x == y = 0
    | otherwise = 1 + myFindIndex x ys

subtractByOne :: Int -> [(Int, Int)] -> [Int]
subtractByOne x [] = []
subtractByOne x (y:ys)
    | x == snd y = [fst y -1] ++ map (fst) ys
    | otherwise = subtractByOne x ys

deriveExpression :: Char -> MyExpression -> MyExpression
deriveExpression _ [] = []
deriveExpression x [y] = sortAfterNormExps [deriveMonom x y]
deriveExpression x (y:ys) = sortAfterNormExps ([deriveMonom x y] ++ deriveExpression x ys)


-- options
option_one :: MyExpression -> IO()
option_one x = do
    putStrLn "Chose option 1."
    putStrLn "Normalized expression:"
    print (showExpression (sortAfterNormExps x))

option_two :: MyExpression -> IO()
option_two x = do
    putStrLn "Chose option 2."
    putStr "Insert another expression:"
    str <- getLine
    putStrLn ("You have entered: " ++ (removeSpace str))
    let secondExpression = sortAfterNormExps (readExpression str)
    putStrLn "Printing the results..."
    print (showExpression (sumExpression x secondExpression))

option_three :: MyExpression -> IO()
option_three x = do
    putStrLn "Chose option 3."
    putStr "Insert another expression:"
    str <- getLine
    putStrLn ("You have entered: " ++ (removeSpace str))
    let secondExpression = sortAfterNormExps (readExpression str)
    putStrLn "Printing the results..."
    print (showExpression (mulExpression x secondExpression))

option_four :: MyExpression -> IO()
option_four x = do
    putStrLn "Chose option 4."
    putStr "Insert a variable:"
    str <- getChar
    putStrLn ("You have entered: " ++ [str])
    if isLetter str then option_four_result x str 
    else putStrLn "Please enter a correct variable."
                    
option_four_result :: MyExpression -> Char -> IO()
option_four_result x y = do
    putStrLn "Printing the results..."
    print (showExpression (deriveExpression y x))

operate :: Int -> MyExpression -> IO()
operate x y
    | x == 1 = option_one y
    | x == 2 = option_two y
    | x == 3 = option_three y
    | x == 4 = option_four y
    | otherwise = putStrLn "Choose a valid option between 1 and 4."

-- receive
main :: IO()
main = do
    putStrLn "Insert your expression"
    expression <- getLine
    putStrLn ("You have entered: " ++ (removeSpace expression))
    let modExpression = readExpression expression
    putStrLn "Printing..."
    print (showExpression (readExpression expression))
    menu modExpression

menu :: MyExpression -> IO()
menu x = do
    putStrLn "What would you like to do?"
    putStrLn "1:Normalize"
    putStrLn "2:Sum"
    putStrLn "3:Multiply"
    putStrLn "4:Derive"
    option <- getLine
    operate (stringToInt option) x-}

listarQuadrados :: (Ord a, Num a) => a -> [a] 
listarQuadrados n = quadrados 1
    where 
        quadrados i
            | i<=n = i^2 : quadrados (i+1)
            | otherwise = []

