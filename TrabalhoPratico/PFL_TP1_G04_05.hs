import Data.List
import Data.String
import Data.Char
import System.IO

{-a data type named Monom, to store monomial's coefficients, 
variables and exponents. This data type can be shown and compared-}
data Monom = Monom { coeff :: Int, vars :: String, powers :: [Int] } deriving (Show, Eq, Ord)

--this type represents an expression of various monimials (that is, a polynomial)
type MyExpression = [Monom]


-- converters

--this function converts strings to ints, multiple or single digit work
stringToInt :: String -> Int    
stringToInt [] = error("empty string")
stringToInt (x:xs) 
    | all isDigit (x:xs) = read (x:xs) :: Int
    | x == '-' = read (x:xs) :: Int
    | x == '+' = read xs :: Int
    | otherwise = 0

-- constants

--this constant has every letter of the alphabet
letters :: String
letters = "abcdefghijklmnopqrstuvwxyz"   

--this constant has every digit and the - operator
numbersAndMinus :: String
numbersAndMinus = "1234567890-"  

--this constant has every digit and the - and + operators
numbersAndSymbols :: String
numbersAndSymbols = "1234567890+-"  

-- auxiliary functions


{-this function compares two monomial's exponents, returning the Ordering GT if monom1's biggest exponent is
 smaller than monom2's biggest exponent and LT otherwise.  If the biggest exponent of both monomials is the same, 
 their variables will be compared-}
compareExps :: Monom -> Monom -> Ordering  
compareExps (monom1) (monom2)
    | null (powers monom1) = GT
    | null (powers monom2) = LT
    | maximum (powers monom1) < maximum (powers monom2) = GT
    | maximum (powers monom1) > maximum (powers monom2) = LT
    | maximum (powers monom1) == maximum (powers monom2) = compare (maximum (vars monom1)) (maximum (vars monom2))
    | otherwise = error("Exception at comparing")



--function that sorts a polynomial expression by comparing their exponents, and then their variables if needed
sortByExps :: MyExpression -> MyExpression
sortByExps myExpression = sortBy compareExps myExpression 


--function that filters spaces, return only the non-space characters
removeSpace :: String -> String
removeSpace x = filter (/= ' ') x  


--function that inserts a space between monomials, doing that by localizing the + and - operators
insertSeparator :: String -> String
insertSeparator [] = []
insertSeparator [x] = [x]
insertSeparator (x:xs)
    | x == '+' = ' ' : x : insertSeparator xs
    | x == '-' = ' ' : x : insertSeparator xs
    | otherwise = x : insertSeparator xs


--function that splits a string by a separator (sep) into a list of string
split :: Char -> String -> [String]
split _ [] = []
split sep str = x : split sep (drop 1 y) where (x, y) = span (/= sep) str

-- function that adds '1*' in case there is no coefficient (in case the coefficient 1 is omitted)
parse :: [String] -> [String]
parse x = map addCoeOne x

-- function that adds '^1' in case there is no exponent (in case the exponente 1 is omitted)
parse' :: [String] -> [String]
parse' x = map addExpOne x

-- function that adds '*' between a number and a variable if the * is omitted
parse'' :: [String] -> [String]
parse'' x = map addAsterisk x

{-function that receives a list of monomials in a String format (a list of string monomials) and converts each
 one to the data type Monom and creates a list MyExpression (a polynomial) with all the monomials-}
finalParse :: [String] -> MyExpression
finalParse [] = []
finalParse (x:xs)
    | x == "" = [] ++ finalParse xs
    | stringToInt(getCoeff x) == 0 = [] ++ finalParse xs
    | otherwise = [Monom (stringToInt(getCoeff x)) (getVars x) (splitExps (getExps x False False))] ++ finalParse xs

--function that parses the input string written by the user
readExpression :: String -> MyExpression
readExpression [] = []
readExpression x = finalParse(parse''(parse'(parse(split ' ' (insertSeparator (removeSpace x))))))

--function that gets a monomial's coefficient
getCoeff :: String -> String
getCoeff "" = ""
getCoeff (x:xs) 
    | elem x numbersAndSymbols = [x] ++ getCoeff xs
    | otherwise = []

--function that adds the coefficient 1 where it is omitted
addCoeOne :: String -> String
addCoeOne [] = []
addCoeOne (x:xs) 
    | x=='-' && elem (head xs) letters = "-1*" ++ xs
    | x=='+' && elem (head xs) letters = "+1*" ++ xs
    | elem x letters = "1*"++(x:xs)
    | otherwise = (x:xs)

--function that adds the exponent 1 where it is omitted
addExpOne :: String -> String
addExpOne [] = []
addExpOne (x:xs) 
    | null xs && (elem x letters) = [x] ++ "^1" -- when there's only one element, x
    | elem x letters && ((head xs) /= '^') && (elem (head xs) letters) = [x] ++ "^1*" ++ addExpOne xs
    | elem x letters && ((head xs) /= '^') && not ((elem (head xs) letters))= [x] ++ "^1" ++ addExpOne xs
    | otherwise = [x] ++ addExpOne xs

--function that adds the multiplication operator * where it is omitted
addAsterisk :: String -> String
addAsterisk [] = []
addAsterisk [x] = [x]
addAsterisk (x:y:xs) 
    | isDigit x && isLetter y = [x] ++ "*" ++ addAsterisk (y:xs)
    | otherwise = [x] ++ addAsterisk (y:xs) 

--function that gets all monomial's variables
getVars :: String -> String
getVars [] = []
getVars (x:xs) 
    | elem x letters = [x] ++ getVars xs
    | otherwise = getVars xs


--function that gets all monomial's exponents
getExps :: String -> Bool -> Bool -> String
getExps [] _ _ = []
getExps (x:xs) hasExpBefore hasNumberBefore
    | x =='^' = getExps xs True False
    | (elem x numbersAndMinus && hasExpBefore) ||(elem x numbersAndMinus && hasNumberBefore) = [x]++getExps xs True True
    | x =='*' = "," ++ getExps xs False False
    | otherwise = getExps xs False False
-- this function should be called like this: getExps (x:xs) False False
-- the result will always start with a comma "," (because of coefficients) that needs to be taken out, like using tail


-- function that splits the string that contains a monomial's exponents, separated by ',' in list of exponents
splitExps :: String -> [Int]
splitExps [] = []
splitExps x = map stringToInt (split ',' (tail x))

{-function that receiving a string of vars and a list of exponents, shows them together in an only string 
(an extra asterisk appears in the end of the string-}
varWithExp :: String -> [Int] -> String
varWithExp [] _ = []
varWithExp _ [] = []
varWithExp (x:xs) (y:ys) 
    | y == 0 = "" ++ varWithExp xs ys
    | y /= 0 = [x] ++ "^" ++ show y ++ "*" ++ varWithExp xs ys
    | otherwise = "" ++ varWithExp xs ys


--function that returns the literal part of a monomial, removing the extra asterisk that appears in the end of varWithExp return
literal :: String -> [Int] -> String
literal [] _ = ""
literal _ [] = error("invalid second argument")
literal x y 
    | varWithExp x y /= "" = init (varWithExp x y)
    | otherwise = ""

--function that transforms a monomial from the Monom form to a string form
showMonom :: Monom -> String
showMonom (Monom x y z)
    | x > 0 && literal y z /= "" = "+" ++ show x ++ "*" ++ literal y z
    | x > 0 && literal y z == "" = "+" ++ show x ++ literal y z
    | x == 0 = ""
    | x < 0 && literal y z == "" = show x ++ literal y z
    | x < 0 && literal y z /= "" = show x ++ "*" ++ literal y z
    | otherwise = error("invalid argument")

--function that transforms a polynomial from the MyExpression form to a string form
showExpression :: MyExpression -> String
showExpression [] = ""
showExpression (x:xs) = showMonom x ++ showExpression xs 

--function that associates the exponents with their indexes
zipExponents :: [Int] -> [(Int, Int)]
zipExponents [] = error("empty")
zipExponents x = zip x [0..]

--function that returns a list of variables, each variable being repeated the amount of times corresponding to their exponent
listVars :: Monom -> String
listVars (Monom 0 _ _ ) = ""
listVars (Monom _ "" _) = ""
listVars (Monom _ _ []) = ""
listVars (Monom x (y:ys) (z:zs)) = (take z (repeat y)) ++ (listVars (Monom x ys zs))

--function that counts how many times a variable a appears in a list
count :: Eq a => a -> [a] -> Int
count _ [] = 0
count x (y:ys) | x==y = 1+(count x ys)
               | otherwise = count x ys

--function that counts how many times each variable appears inside a list
frequency :: Eq a => [a] -> [(a,Int)] 
frequency list = [(y, count y list) | y <- nub list]


--function that returns a monomial's normal form
normalizeMonom :: Monom -> Monom
normalizeMonom (Monom x "" []) = Monom x "" []
normalizeMonom (Monom x y z) = Monom x (fst temp) (snd temp)
    where temp = unzip (sort(frequency (listVars (Monom x y z))))

--function that normalizes every monomial belonging to a polynomial
normalizeAllMonom :: MyExpression -> MyExpression
normalizeAllMonom [] = []
normalizeAllMonom (x:xs) = normalizeMonom x : normalizeAllMonom xs

--function that normalizes a polynomial
normalizeExpression :: MyExpression -> MyExpression
normalizeExpression [] = []
normalizeExpression [x] = [normalizeMonom x]
normalizeExpression (x:xs) 
    | elemMonom x (xs) == False = [normalizeMonom x] ++ normalizeExpression xs
    | otherwise = normalizeAllMonom ([normalizeMonom(sumMonom x (findMonom x xs))] ++ normalizeExpression (delete (findMonom x xs) (xs)))

--function that normalizes a polynomial and sorts it by its exponents after being normalized
sortAfterNormExps :: MyExpression -> MyExpression
sortAfterNormExps x = sortByExps (normalizeExpression x)

--function that returns the first occurrence in a polynomial of a monomial that as the same vars and exponent as the given monomial
findMonom :: Monom -> MyExpression -> Monom
findMonom _ [] = error("empty expression")
findMonom (Monom a b c) (x:xs) 
    | compareMonom (Monom a b c) x = x
    | otherwise = findMonom (Monom a b c) xs


--function that compares two monomials' vars and exponents, returning true if they are equal and false otherwise
compareMonom :: Monom -> Monom -> Bool
compareMonom (Monom _ b c) (Monom _ f g)
    | b == f && c == g = True
    | otherwise = False

--function that sees if a monomial belongs to a polynomial, returning true if it is and false if it is not
elemMonom :: Monom -> MyExpression -> Bool
elemMonom _ [] = False
elemMonom (Monom a b c) (x:xs) = compareMonom (Monom a b c)  x || elemMonom (Monom a b c) xs

-- function that sums two monomials with same vars and exponent, summing their coefficients
sumMonom :: Monom -> Monom -> Monom
sumMonom (Monom a b c) (Monom e f g) 
    | compareMonom (Monom a b c) (Monom e f g) == True = Monom (a+e) b c
    | otherwise = error("Monom with different variables")

--function that sums two polynomials
sumExpression :: MyExpression -> MyExpression -> MyExpression
sumExpression x y = sortAfterNormExps (normalizeExpression x ++ normalizeExpression y)


-- function that multiplies two monomials, multiplying the coefficients, concatenating the variables and adding the exponents
mulMonom :: Monom -> Monom -> Monom
mulMonom (Monom a b c) (Monom e f g) = normalizeMonom (Monom (a*e) (b ++ f) (c ++ g))

-- function that multiplies two polynomials
mulExpression :: MyExpression -> MyExpression -> MyExpression
mulExpression _ [] = []
mulExpression [] _ = []
mulExpression (x:xs) y = sortAfterNormExps (map (mulMonom x) y ++ mulExpression xs y)

-- function that derives a monomial in order of the given variable
deriveMonom :: Char -> Monom -> Monom
deriveMonom x (Monom a b c)
    | elem x b = Monom (a * (c !! (myFindIndex x b))) b (subtractByOne (myFindIndex x b) (zipExponents c))
    | otherwise = Monom 0 b c

-- function that returns the index of the first occurrence of the character inside the string
myFindIndex :: Char -> String -> Int
myFindIndex _ [] = 0
myFindIndex x (y:ys) 
    | x == y = 0
    | otherwise = 1 + myFindIndex x ys

{-function that, if the 1st argument (index) matches the second element of a tuple (index),
subtracts the first element of the tuple (exponent value) by one and returns it inside a list.
Otherwise it just returns the first element of the tuple inside a list-}
subtractByOne :: Int -> [(Int, Int)] -> [Int]
subtractByOne _ [] = []
subtractByOne x (y:ys)
    | x == snd y = [fst y -1] ++ subtractByOne x ys
    | otherwise = [fst y] ++ subtractByOne x ys

-- function that derives every monomial of a polynomial (note that before deriving we have to normalize the polynomial first)
deriveExpression :: Char -> MyExpression -> MyExpression
deriveExpression _ [] = []
deriveExpression x [y] = sortAfterNormExps [deriveMonom x (normalizeMonom y)]
deriveExpression x (y:ys) = sortAfterNormExps ([deriveMonom x (normalizeMonom y)] ++ deriveExpression x ys)


-- Menu options

-- function that will be used if option one is chosen. It normalizes an expression and displays the result
option_one :: MyExpression -> IO()
option_one x = do
    putStrLn "Chose option 1."
    putStrLn "Normalized expression:"
    putStrLn (showExpression (sortAfterNormExps x))

-- function that will be used if option two is chosen. It does the sum of 2 polynomials and displays the result
option_two :: MyExpression -> IO()
option_two x = do
    putStrLn "Chose option 2."
    putStr "Insert another expression:"
    str <- getLine
    putStrLn ("You have entered: " ++ (removeSpace str))
    let secondExpression = sortAfterNormExps (readExpression str)
    putStrLn "Printing the results..."
    print (showExpression (sumExpression x secondExpression))


-- function that will be used if option three is chosen. It multiplies 2 polynomials and displays the result
option_three :: MyExpression -> IO()
option_three x = do
    putStrLn "Chose option 3."
    putStr "Insert another expression:"
    str <- getLine
    putStrLn ("You have entered: " ++ (removeSpace str))
    let secondExpression = sortAfterNormExps (readExpression str)
    putStrLn "Printing the results..."
    putStrLn (showExpression (mulExpression x secondExpression))

{-one of the functions that will be used if option four is chosen. It asks the user for the variable 
to perform the derivation-}
option_four :: MyExpression -> IO()
option_four x = do
    putStrLn "Chose option 4."
    putStr "Insert a variable:"
    str <- getChar
    putStrLn ("You have entered: " ++ [str])
    if isLetter str then option_four_result x str 
    else putStrLn "Please enter a correct variable."


{-one of the functions that will be used if option four is chosen. It derives the function by the given variable 
and displays the result-}
option_four_result :: MyExpression -> Char -> IO()
option_four_result x y = do
    putStrLn "Printing the results..."
    putStrLn (showExpression (deriveExpression y x))

-- function that applies the operation chosen by the user
operate :: Int -> MyExpression -> IO()
operate x y
    | x == 1 = option_one y
    | x == 2 = option_two y
    | x == 3 = option_three y
    | x == 4 = option_four y
    | otherwise = putStrLn "Choose a valid option between 1 and 4."

-- main function, asks the user for a polynomial expression
main :: IO()
main = do
    putStr "Insert your expression: "
    expression <- getLine
    putStrLn ("You have entered: " ++ (removeSpace expression))
    let modExpression = readExpression expression
    putStrLn "Printing..."
    putStrLn (showExpression modExpression)
    menu modExpression

-- function that shows the options menu
menu :: MyExpression -> IO()
menu x = do
    putStrLn "What would you like to do?"
    putStrLn "1:Normalize"
    putStrLn "2:Sum"
    putStrLn "3:Multiply"
    putStrLn "4:Derive"
    option <- getLine
    operate (stringToInt option) x
