first = getLine >>= \s -> return 3 >>= \n -> putStrLn $ show n ++ s



doFirst = do
    s <- getLine
    n <- return 3
    putStrLn $ s ++ show n


--ma zwracać liste ścieżek od korzenia w dół
data Tree a = Node a (Tree a) (Tree a)
            | Leaf

paths :: Tree a -> [[a]]
paths Leaf = pure []
paths (Node a lt rt) = concat $ ([(a:)] <*>) <$> ( fmap paths [lt, rt])

t = Node 1 (Node 2 Leaf Leaf) (Node 3 (Node 4 Leaf Leaf) Leaf)


pathsSum :: Num a => Tree a -> [a]
pathsSum Leaf = pure 0
pathsSum (Node a lt rt) = concat $ ([(a+)] <*>) <$> (fmap pathsSum [lt, rt])



-- do
--     s <- getLine 
--     n <- return 3 
--     putStrLn $ s ++ show n 


