-- 1) Co zwróci poniższe wyrażenie?
l2 = [ (j, i, [i, j]) | i <- [1..4], j <- [1..2], j > i ]
-- zwróci [ ( 2, 1, [1,2] ) ]

-- 2) Jaki jest typ następującego wyrażenia:
-- (+ 0.1) 
-- Fractional(a) => a -> a 

-- 3) Co zwróci poniższe wyrażenie?
l1 = [ (i, j) | i <- [3..4], j <- [1..2] ]
-- zwróci (3,1), (3,2), (4,1), (4,2)

-- 4) Jaki jest typ następującego wyrażenia?
-- (-) 3 2 
-- Num a => a 

-- 5) Jaki jest typ następującego wyrażenia?
-- (-) 5 
-- Num a => a -> a 

-- 6) Co zwróci poniższe wyrażenie?
-- l3 = [ [1..i] | i <- [1] ++ [2,3] ]
-- zwróci [ [1], [1,2], [1,2,3] ]

-- 7) Uzupełnij definicję funkcji prod np. prod [1,2,3] = 6 
prod :: Num a => [a] -> a 
prod [] = 1 
prod (x:xs) = x * prod xs 

-- 8) Uzupełnij defnicję funkcji, obliczającej długość listy 
length' :: [a] -> Int 
length' = loop 0 
    where 
        loop acc [] = acc 
        loop acc (_:xs) = loop (acc + 1) xs 
--

-- 9) Uzupełnij poniższe wyrażenie tak, by jego wartością była lista różnic a - b par liczb (a, b) od 1 do 5
-- takich, że b < a i których suma jest parzysta.

array = [ a - b | a <- [1..5], b <- [1..(a - 1)], even (a + b) ]

-- 10) Uzupełnij poniższe wyrażenie tak, by jego wartością była lista iloczynów par liczb (a,b) od 1 do 8 takich, że b <= a
-- i których różnica jest nieparzysta 

array2 = [ a * b | a <- [1..8], b <- [1..a], odd (a - b) ]

-- 11) Uzupełnij poniższy fragment kody tak, by definiował funkcję liczącą sumę kwadratów elementów tablicy 

sumSquares :: Num a => [a] -> a 
sumSquares = loop 0 
    where 
        loop acc [] = acc 
        loop acc (x:xs) = loop (x^2 + acc) xs 
--


zipWith' f [] [] = []
zipWith' f (x:xs) (y:ys) = f x y : zipWith' f xs ys 