fiveToPower_ :: Integer -> Integer 
fiveToPower_ = (5^)

_ToPower5 :: Num a => a -> a 
_ToPower5 = (^5) 

subtrNFrom5 :: Num a => a -> a 
subtrNFrom5 = (5-)  
-- subtrNFrom5 = (-) 5

subtr5From_ :: Num a => a -> a 
subtr5From_ = ( + (-5) ) 
-- robimy taki myk, że dajemy plus, a wartość liczby zmieniamy na przeciwny
-- subtr5From_ = flip (-) 5 
-- subtract a b - zwraca b - a 
-- subtr5From_ = subract 5 
 
flip2 :: (a -> b -> c) -> b -> a -> c
-- flip2 :: (a -> b -> c) -> (b -> a) -> c
flip2 f x y = f y x 
-- możemy to rozumieć tak:
-- flip2 przyjmuje funkcję dwuargumentową i zwraca typ c 
-- lub przyjmuje funkcję, zmienną b, zmienną a i 
-- zwraca zmienną typu c 

fibs = 0 : 1 : zipWith (+) fibs (tail fibs) :: [Int]
