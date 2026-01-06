import Data.Either 
-- Functions:
-- lefts :: [Either a b] -> [a] 
-- rights :: [Either a b] -> [b] 
-- isLeft, isRight :: Either a b -> Bool

-- ! either :: (a -> c) -> (b -> c) -> Either a b -> c 
--      function for left, function for right, left or right either
--      if Either is left, we apply left function, if right we apply right function 


-- data Either a b = Left a | Right b
-- data Either = Left Int | Right String 

f = either (\l -> "Number") (\r -> r) 

-- ! partitionEithers :: [Either a b] -> ([a], [b])

g = partitionEithers 

main :: IO ()
main = do

    print( f (Left 1) )
    print( f (Right "Hello" ) )

    let array = [Left 2, Right "Hi", Left 4, Left 16, Right "Jestem tutaj", Right "Cracow"]
    print( g array )

    let array = [Left 2, Right True, Right False, Left 14]
    print( g array )
