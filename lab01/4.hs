isDigit :: Char -> Bool 
isDigit a 
    | 48 <= fromEnum a && fromEnum a <= 57 = True 
    | otherwise = False 
--
charToNum :: Char -> Int
charToNum a = digitToInt a 


main :: IO ()
main = do 
    
    print $ isDigit '1'
    print $ isDigit 'A'
    print $ isDigit '0'
    print $ isDigit 'e'

    print $ charToNum '1'
    print $ charToNum '1'
    print $ charToNum '1'
