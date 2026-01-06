safeTail :: [a] -> Either String [a] 
safeTail [] = Left "Empty list!"
safeTail (x:xs) = Right xs 

doSafeTail3x :: [a] -> Either String [a] 
doSafeTail3x xs = do 
    t1 <- safeTail xs 
    t2 <- safeTail t1 
    t3 <- safeTail t2 
    return t3 
-- 

safeDiv :: Int -> Int -> Either String Int 
safeDiv x y 
    | y /= 0 = Right $ x `div` y 
    | otherwise = Left "Cannot div by zero"

