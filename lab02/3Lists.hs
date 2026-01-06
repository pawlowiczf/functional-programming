import Data.List 

-- reverse xs - odwraca listę
-- last xs - zwraca ostatni element listy xs 
-- init xs - zwraca listę bez ostatniego elementu 
-- null xs - sprawdza, czy lista jest pusta(bool)
-- take, drop 
-- any (>2) xs - sprawdza, czy istnieje element >2 w tablicy xs 
-- all (>0) xs - sprawdza, czy wszystkie elementy listy są >0 (bool)
-- zip 
-- splitAt 2 xs - rozdziela tablicę na dwie częsci na indexie 2 (zwraca tablicę tablic)
-- sort xs - sortuje 
-- 2 'elem' xs - czy 2 jest elementem tablicy xs 

-- minimum xs, maximum xs 
-- sum xs, product xs 

isPalindrome :: String -> Bool 
isPalindrome xs = xs == reverse xs 

getElemAtIdx :: Int -> [a] -> a 
getElemAtIdx n xs = head $ drop n xs

capitalize :: [Char] -> [Char]
capitalize (x:xs) = (toEnum $ -32 + fromEnum x ) : xs 

isPrime :: Integral t => t -> Bool
isPrime n = [ i | i <- [2..n - 1], n `mod` i == 0] == []


-- sito Eratostenesa:
primes :: [Int]
primes = eratoSieve [2..]
 where
   eratoSieve :: [Int] -> [Int]
   eratoSieve (p : xs) = p : eratoSieve [x | x <- xs, x `mod` p /= 0]

-- sito Eratostenesa:
primes2 n = eratoSieve [2..n]
    where 
        eratoSieve [] = []
        eratoSieve (p:xs) = p : eratoSieve [x | x <- xs, x `mod` p /= 0]
--

howManyPrimes n = length $ primes2 n
