toUpper :: Char -> Char 
toUpper a = toEnum $ fromEnum a - 32 

toLower :: Char -> Char 
toLower a = toEnum $ fromEnum a + 32 

main :: IO ()
main = do 

    let array = ['B', 'C', 'A', 'H']
    print $ map (\x -> toLower x) array 

    let array = ['b', 'c', 'a', 'h']
    print $ map (\x -> toUpper x) array

    let array = [1, 2, 3]
    print $ map (\x -> x + 1) array 