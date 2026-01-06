myFun x = 2 * x 

add2T :: Num a => (a, a) -> a 
add2T (x, y) = x + y 

add2C :: Num a => a -> a -> a
-- add2C :: Num a => a -> (a -> a) 
add2C x y = x + y 

-- currying - rozwijanie funkcji 
-- uncurrying - zwijanie funkcji 

-- curry fst 2 3 -- bierze za argument funkcje, ktora 
-- jest uncurried i ją rozwija 

-- uncurry mod (5,4) - bierze za argument funkcje, ktora 
-- jest curried i ją zwija


add3T :: Num a => (a, a, a) -> a 
add3T (x, y, z) = x + y + z 

add3C :: Num a => a -> a -> a -> a 
add3C a b c = a + b + c

-- Własne funkcje curry, uncurry 
curry2 :: ( (a, b) -> c ) -> a -> (b -> c)
curry2 f a b = f (a, b)

uncurry2 :: (a -> b -> c) -> (a, b) -> c 
uncurry2 f (a,b) = f a b 

curry3 :: ( (a, b, c) -> d) -> a -> b -> c -> d 
curry3 f a b c = f (a, b, c)

uncurry3 :: (a -> b -> c -> d) -> (a, b, c) -> d 
uncurry3 f (a, b, c) = f a b c 
-- itd.


flip2 :: (a -> b -> c) -> b -> a -> c
flip2 f a b = f b a 

