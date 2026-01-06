
quickSort [] = []
quickSort (x:xs) = 
    let smallerSorted = quickSort [a | a <- xs, a <= x]
        biggerSorted  = quickSort [a | a <- xs, a > x ]
    in smallerSorted ++ [x] ++ biggerSorted 
--

main :: IO ()
main = do

    let array = [0, 3, -3, 5, 9, 16, 2, -6]
    print $ quickSort array
