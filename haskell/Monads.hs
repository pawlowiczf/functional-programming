-- (>>=) :: Monad m => m a -> (a -> m b) -> m b 
maybeadd :: Num b => Maybe b -> b -> Maybe b
maybeadd mx y = mx >>= (\x -> Just $ x + y) 

maybeadd2 :: Num b => Maybe b -> Maybe b -> Maybe b 
maybeadd2 mx my = mx >>= (\x -> my >>= (\y -> Just $ x + y) )

maybeadd3 :: Num b => Maybe b -> Maybe b -> Maybe b 
maybeadd3 mx my = mx >>= (\x -> my >>= (\y -> return $ x + y) )

-- Nie trzeba uzywac tak skomplikowanych zagniezdzen bindu >>=. Mozna uzyc czegos innnego:
monadd mx my = do
    x <- mx 
    y <- my 
    return $ x + y

main :: IO ()
main = do
    --
    print $ maybeadd Nothing 1 
    print $ maybeadd (Just 2) 4 

    print $ maybeadd2 Nothing (Just 1)
    print $ maybeadd2 (Just 2) (Just 1)

    print $ monadd (Just 2) (Just 3)
    print $ monadd Nothing (Just 3)

    



