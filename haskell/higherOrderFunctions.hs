add1 = ( \x y z -> x + y + z ) 
add2 = ( \x -> x + 1)

-- add x y = x + y
-- add x = (\y -> x + y)
add = ( \x -> ( \y -> x + y ) )

main :: IO ()
main = do
    
    let a = [1, 2, 3, 4]
    let b = map (\x -> x + 1) a 
    print b
    
    let a = [(1,2), (2, 3), (3, 4) ]
    let b = map (\(x, y) -> x + y) a 
    print b

    -- filter :: (a -> Bool) -> [a] -> [a]
    -- jesli Bool == True, to element znajdzie sie w nowej liscie 

    let a = [1, 2, 3, 4, 5]
    let b = filter (\x -> x > 2) a 
    print b

    let a = [ (1,1), (2,3), (3, 4), (3,3), (5,5), (5,1) ]
    let b = filter ( \(x, y) -> (x /= y) ) a
    print b

    -- let g = add 5 
    -- print( g 3 )

    let func = add 1
    print( func 1 )
