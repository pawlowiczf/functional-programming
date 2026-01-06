-- https://www.hackerrank.com/challenges/apple-and-orange/problem

solve :: [Int] -> [Int]
solve (s:t:a:b:m:n:rest) = [as, os]
    where as = length $ filter (\x -> s <= x && x <= t) $ map (\x -> x + a) $ take m rest 
          os = length $ filter (\x -> s <= x && x <= t) $ map (\x -> x + b) $ drop m rest 
--

main = interact $ unlines . map show . solve . map read . words 

-- take :: Int -> [a] -> [a] - tworzy liste z listy, ktora zawiera tylko okreslona ilosc pierwszy elementow np. 
-- take 3 [1,2,3,4,5] zwroci [1,2,3]

-- drop :: Int -> [a] -> [a] usuwa z listy pierwsze k-elementow np. 
-- drop 3 [1,2,3,4,5] zwroci [4,5]

-- :t drop 