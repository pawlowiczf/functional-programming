import Data.Maybe 

sqrtN x 
    | x >= 0 = Just ( sqrt x )
    | otherwise = Nothing 

main :: IO ()
main = do

    let n = 16
    print( sqrtN n )
    print( isJust $ sqrtN n ) -- sprawdza czy cos jest typu Just
    print( isNothing $ sqrtN n) -- sprawdza czy cos jest typu Nothing 
    print( fromJust $ sqrtN n) -- zwraca po prostu wartosc bez typu Just

    print "-----------"

    let n = -5 
    print( sqrtN n )
    print( isJust $ sqrtN n )
    print( isNothing $ sqrtN n)
    
    print "-----------"

    print ( fromMaybe 3.1415 Nothing )
    print ( fromMaybe 3.1415 $ Just 2.7183 )
    -- fromMaybe - jesli cos jest typu Just to zwraca te wartosc, ale jesli
    -- jest typu Nothing to zwraca domyslna wartosc, czyli pierwszy argument (3.1415)
    

    -- funkcja maybe jest tez wazna

    