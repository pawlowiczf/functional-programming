-- Funkcje anonimowe i currying 

f1 = \x -> x - 2 
f2 = \x -> \y -> sqrt( x^2 + y^2 )
f3 = ( \x y z -> sqrt( fromIntegral $ x^2 + y^2 + z^2 ) ) :: Integer -> Integer -> Integer -> Double

f4 = \x -> 2 * x
f5 = \x -> x ^ 2
f6 = \x -> 2 ^ x 
f7 = \x -> 2 / x 
f8 = \x -> 3 / x 
f9 = \x -> 4 - x 

sqrt' = \x -> sqrt(x) 
abs'  = \x -> if x >= 0 then x else -x

f10 = \x -> if x `mod` 2 == 0 then True else False
f11 = \x -> let y = sqrt(x) in 2 * y^3 * (y + 1)

f12 = \x -> case x of { 1 -> 3 ;  _ -> 0 }
