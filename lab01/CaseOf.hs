not' b = case b of 
    False -> True 
    True  -> False 
--

abs' n = case (n >= 0) of 
    True -> n 
    _    -> -n
--

negate' n = -n 

main :: IO()
main = do 
    -- 
    print $ not' True 
    print $ not' False 