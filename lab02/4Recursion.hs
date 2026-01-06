fib :: (Num a, Eq a) => a -> a 
fib n = 
    if n == 0 || n == 1 then n 
    else fib(n - 2) + fib(n - 1) 
--

fibs = 0 : 1 : zipWith (+) fibs (tail fibs) :: [Int]


sum' :: Num a => [a] -> a 
sum' [] = 0
sum' (x:xs) = x + sum' xs

length' :: [a] -> Int 
length' [] = 0 
length' (x:xs) = 1 + length' xs 

or' [] = False
or' (x:xs) 
    | x == True = True 
    | otherwise = or' xs 
--

-- or' :: [Bool] -> Bool -- or' [True, False, True] = True
-- or' [x] = x
-- or' (x:xs) = x || or' xs

elem' _ [] = False 
elem' n (x:xs) 
    | n == x =  True 
    | otherwise = elem' n xs 
--

selectEven [] = []
selectEven (x:xs)
    | mod x 2 == 0 =  x : selectEven xs 
    | otherwise = selectEven xs 
--


sum2 :: Num a => [a] -> a 
sum2 xs = loop 0 xs 
    where 
        loop acc [] = acc 
        loop acc (x:xs) = loop (acc + x) xs 
--

sum3 :: Num a => [a] -> a 
sum3 = loop 0
    where 
        loop acc [] = acc 
        loop acc (x:xs) = loop (acc + x) xs 
--


isOdd :: (Ord a, Num a) => a -> Bool 
isOdd n 
    | n <= 0 = False 
    | otherwise = isEven (n - 1) 
--

isEven :: (Ord a, Num a) => a -> Bool 
isEven n 
    | n < 0 = False 
    | n == 0 = True 
    | otherwise = isOdd(n - 1) 
--

ackerFun m n 
    | m == 0 = n +  1 
    | n == 0 = ackerFun (m - 1) 1 
    | otherwise = ackerFun (m - 1) (ackerFun m (n - 1) )
--

quickSort :: Ord a => [a] -> [a] 
quickSort [] = []
quickSort (x:xs) = ( quickSort left ) ++ [x] ++ ( quickSort right )
    where
        left  = filter (<=x) xs 
        right = filter (> x) xs 
--

-- można też zrobić z akumulatorem
merge [] ys = ys 
merge xs [] = xs 
merge (x:xs) (y:ys)
    | x < y = x : merge xs (y:ys)
    | otherwise = y : merge (x:xs) ys 
--

mergeSort :: Ord a => [a] -> [a] 
mergeSort []  = []
mergeSort [x] = [x]
mergeSort xs = merge (mergeSort leftPart) (mergeSort rightPart)
    where 
        half = div (length xs) 2 
        leftPart  = take half xs 
        rightPart = drop half xs 
--

reverse' :: [a] -> [a] 
reverse' [x] = [x]
reverse' (x:xs) = reverse' xs ++ [x]

reverse'' :: [a] -> [a] 
reverse'' xs = loop [] xs
    where 
        loop array [] = array
        loop array (x:xs) = loop (x : array) xs
--


fst2Eq :: Eq a => [a] -> Bool
fst2Eq (x:y:_) 
    | x == y = True 
fst2Eq _ = False
