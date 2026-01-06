count e = foldr (\x acc -> if x == e then acc + 1 else acc) 0 
isAll e = foldr ( \x acc -> e == x && acc ) True 

main :: IO ()
main = do
    
    let array = [1, 2, 4, 3, 4]
    let suma = foldr (+) 1
    print( suma array )

    print( count 3 array ) -- ile jakis element pojawia sie w danej tablicy 
    print( isAll 3 array )

    
