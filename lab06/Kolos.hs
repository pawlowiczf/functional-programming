import Control.Monad 

-- Uzupełnij funkcję tak, by liczyła sumę logarytmów podanych jej liczb 
-- i sygnalizowała błąd, jeśli któraś liczba nie jest dodatnia.

sumLog :: [Double] -> Maybe Double 
sumLog [] = Just 0 
sumLog (x:xs) = 
    if x <= 0 then Nothing 
    else do 
        s <- sumLog xs 
        return $ s + log x 
--

-- typy (>>) (return) (>=>) (return "Ala")

-- Uzupełnij definicję funkcji triples' tak, by była równoważna temu:
-- triples n = [ (a,b,c) | a <- [1..n], c <- [1..n], (a^2+b^2) `mod` c^2 == 1]

triples' n = do 
    let vals = [1..n]
    a <- vals 
    b <- vals 
    c <- vals 
    guard $ (a^2+b^2) `mod` c^2 == 1
    return (a,b,c)
--

-- Uzupełnij definicję tak, by liczyła silnię dla liczb nieujemnych, a dla ujemnych
-- sygnalizowała błąd. 

tryFactorial :: Int -> Maybe Int 
tryFactorial 0 = Just 1 
tryFactorial n = 
    if n < 0 then Nothing 
    else do 
        prev <- tryFactorial $ n - 1 
        return $ n * prev 