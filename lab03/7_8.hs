import Data.Char

onlyEven [] = []
onlyEven xs = filter (\x -> even x) xs 


filter' :: (a -> Bool) -> [a] -> [a] 
filter' f (x:xs) 
    | f x = x : filter' f xs 
    | otherwise = filter f xs
--

onlyUpper = filter (\x -> isUpper x) 
onlyEven' = filter' (\x -> even x) 


-- Map:

map' :: (a -> b) -> [a] -> [b] 
map' f []     = [] 
map' f (x:xs) = f x : map' f xs 

doubleElems = map' (*2)
sqrElems    = map' (sqrt)
lowerCase   = map' (toLower) 

