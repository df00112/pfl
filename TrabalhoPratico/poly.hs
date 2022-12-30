import Data.List
import Data.String
import System.IO

data Monom = Monom { coeff :: Integer, var :: String, power :: Integer } deriving (Show, Eq)

{--}
data MyExpression
    = MyExpression MyCoefficients MyVariables MyExponents

type MyCoefficients = [Integer]
type MyVariables = [String]
type MyExponents = [[Integer]]

--- converters

charToString :: Char -> String
charToString c = [c]

myIntToStr :: Integer -> String
myIntToStr x
    | x == 0 = ['0']
    | x == 1 = ['1']
    | x == 2 = ['2']
    | x == 3 = ['3']
    | x == 4 = ['4']
    | x == 5 = ['5']
    | x == 6 = ['6']
    | x == 7 = ['7']
    | x == 8 = ['8']
    | x == 9 = ['9']
    | x > 9 = (myIntToStr (x `div` 10)  ++ myIntToStr (mod x 10 ))
    | otherwise = []

--- show

showVarWithExponent :: String -> [Integer] -> String
showVarWithExponent [] _ = []
showVarWithExponent _ [] = []
showVarWithExponent (x:xs) (y:ys) = show x ++ "^" ++ show y ++ showVarWithExponent xs ys

showMonom :: Integer -> String -> [Integer] -> String
showMonom 0 _ _ = []
showMonom _ [] _ = []
showMonom _ _ [] = []
showMonom x y z 
    | x < 0 = "-" ++ myIntToStr (abs x) ++ "*" ++ showVarWithExponent y z
    | x > 0 = "+" ++ myIntToStr x ++ "*" ++ showVarWithExponent y z
    | otherwise = []

showMyExpression :: MyCoefficients -> MyVariables -> MyExponents -> String
showMyExpression [] _ _ = []
showMyExpression _ [] _ = []
showMyExpression _ _ [] = []
showMyExpression (x:xs) (y:ys) (z:zs) = showMonom x y z ++ showMyExpression xs ys zs

--- operations



aFunction :: [String] -> [[Integer]] -> [(String, [Integer])]
aFunction [] _ = []
aFunction _ [] = []
aFunction (x:xs) (y:ys) = (x, y) : aFunction xs ys

bFunction :: (String, [Integer]) -> [(String, [Integer])] -> [Int]
bFunction ([],[]) _ = []
bFunction ([],_) _ = []
bFunction (_,[]) _ = []
bFunction _ [] = []
bFunction x y = elemIndices x y

-- normalize
{-
normalize :: MyCoefficients -> MyVariables -> MyExponents -> [MyExpression]
normalize [] = error("empty")
normalize [x,y,z] 
    = [x,y,z] 
-}

-- sum

-- 
