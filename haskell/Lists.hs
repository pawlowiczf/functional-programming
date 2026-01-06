import Data.List

-- dodawanie liczby na koniec listy 
append :: t -> [t] -> [t]
append number [] = [number]
append number (x:xs) = x : append number xs 

-- generowanie listy z elementami z przedzialu [n, m]
generate :: (Ord t, Num t) => t -> t -> [t]
generate n m 
    | m < n  = []
    | m == n = [n]
    | n < m  = n : generate (n + 1) m
-- -- -- 

-- dlugosc tablicy 
lengthA :: Num a1 => [a2] -> a1
lengthA [] = 0
lengthA (_:array) = 1 + lengthA array

-- mozna takze do dlugosci uzyc funkcji:
-- lengthB = foldr (\x acc -> acc + 1) 0

-- tail function
tailA [] = []
tailA (x:array) = array

-- suma elementow tablicy
sumA [] = 0
sumA (x:xs) = x + sum xs 
-- -- -- 

evens :: [Int] -> [Int]
evens [] = []
evens (x:xs) 
    | mod x 2 == 0 = x : evens xs 
    | otherwise = evens xs 
-- -- --

contain number [] = False 
contain number (x:array)
    | x == number = True 
    | otherwise = contain number array
--- --- --

duplicates [] = [] 
duplicates (x:xs)
    | contain x xs = duplicates xs  
    | otherwise = x : duplicates xs
-- -- --


ascending [] = True
ascending [number] = True 
ascending (x:y:xs) = ( x <= y ) && ascending (y:xs)


main :: IO ()
main = do
    
    let array = [5, 4, 3, 9, 1]
    
    print( head array ) -- pierwszy element tablicy 
    print( last array ) -- ostatni element tablicy
    print( tail array ) -- tablica bez pierwszego elementu 
    print()
    print( length array ) -- rozmiar tablicy
    print( init array ) -- tablica bez ostatniego elementu
    print( null array ) -- czy tablica jest pusta?
    print( lengthA array ) 

    let lengthB = foldr (\x acc -> acc + 1) 0
    print( lengthB array)
    
    print( tailA array )
    
    let array2 = [False, False, True]
    print( and array2 ) -- logiczny funktor koniunkcji 
    print( or  array2 ) -- logiczny funktor alternatywy

    -- List comprehension 
    let array3 = [1, 2, 3, 4, 5]

    let array4 = [ 2*x | x <- array3 ] 
    print array4

    let array4 = [ 2*x | x <- array3, x > 3 ] -- z warunkiem, ze bierzemy elementy tylko > 3 
    print array4

    let array = [ (x, y) | x <- [1, 2, 3], y <- [4, 5, 6] ]
    print array

    print( sumA array3 ) -- suma elementow tablicy

    let array = [1,2,3,4,5,6,7]
    print( evens array )
    print( contain 4 array ) -- czy tablica zawiera jakis element 
    print( contain 8 array )

    let array = [1, 2, 2, 3, 1, 9, 3, 5]
    print( duplicates array ) -- usuwanie duplikatow z tablicy 

    let array = [1, 2, 3]
    print( ascending array ) -- czy elementy tablicy sa w porzadku rosnacym 
    let array = [1, 3, 2]
    print( ascending array ) 