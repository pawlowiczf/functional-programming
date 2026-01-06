-- foldr :: (a -> b -> b) -> b -> [a] -> b
-- foldr f a []     = a
-- foldr f a (x:xs) = f x (foldr f a xs)

-- Reverse the list using 1 folding 
reverseL array = foldl (\acc x -> x : acc) [] array

--All prefixes of array: [1,2,3] -> [ [1], [1,2], [1,2,3] ]
prefixes array = foldr (\x acc -> [x] : ( map (\y -> x : y) acc ) ) [] array

main :: IO ()
main = do

    let array = [1, 2, 3]
    print (reverseL array)

    let array = [4, 9, 16]
    print (reverseL array)

    let array = [1, 2, 3]
    print (prefixes array)
    
    