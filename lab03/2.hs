-- 2) Funkcje wyższego rzędu: funkcje jako parametry/argumenty
import Data.List
import Data.Char 

sum' :: Num a => [a] -> a 
sum' [] = 0 
sum' (x:xs) = x + sum' xs 

-- Sumowanie kwadratow elementow listy
sumSquare [] = 0 
sumSquare (x:xs) = x^2 + sumSquare xs

sumWith :: Num a => (a -> a) -> [a] -> a 
sumWith f [] = 0 
sumWith f (x:xs) = f x + sumWith f xs 

sum2     = sumWith (*1)  
sumSqr   = sumWith (sqrt)
sumCube  = sumWith (^3)
sumAbs   = sumWith abs

-- Dodaj potęgi 5 każdego elementu do siebie
addingPower5 = sumWith (^5) [1..15] 

-- Długość listy 
listLength = sumWith (\x -> 1) 
-- const x = 1 - FUNKCJA !

-- Iloczyn elementow tablicy
prod' :: Num a => [a] -> a 
prod' [] = 1 
prod' (x:xs) = x * prod' xs 


prodWith :: Num a => (a -> a) -> [a] -> a 
prodWith f [] = 1 
prodWith f (x:xs) = f x * prodWith f xs 

f x = x + 1 
g x = 2 * x 
-- h x = g (x + f x)
h x = g $ x + f x 


toLow xs = map (\x -> toLower ( head x ) : tail x) xs 


-- addOne xs = map (\x -> x + 1) xs 
addOne xs = map (-1) xs 


sumElements array = foldl (*) 1 array 