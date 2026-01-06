import System.IO

data Tree a = Leaf | Node (Tree a) a (Tree a)
    deriving (Show)
--

inv_tup_tree :: Tree (Integer, Integer)
inv_tup_tree = aux (0, 0)
    where 
        aux (l, r) = Node (aux $ (l + 1, r) ) (l, r) (aux $ (l, r + 1) )
--

cut :: Integer -> Tree a -> Tree a 
cut 0 _ = Leaf 
cut n Leaf = Leaf 
cut n (Node l v r) = Node (cut (n - 1) l) v (cut (n - 1) r )
--

insert :: (Ord a) => a -> Tree a -> Tree a
insert a Leaf = Node Leaf a Leaf
insert a (Node left value right)
    | a < value = Node (insert a left) value right  
    | a > value = Node left value (insert a right)
--

inorder :: Tree a -> [a] 
inorder Leaf = [] 
inorder (Node left value right) = inorder left ++ [v] ++ inorder right

-- getSearchWords :: IO [String]
-- getSearchWords = do
--     putStrLn "Specify the words to search: "
--     aux 
--     where 
--         aux = do
--             putStr "> "
--             line < getLine 
--             if line == "" then
--                 return []
--             else do
--                 xs <- aux
--                 return $ line:xs 
--

main :: IO ()
main = do
    hSetBuffering stdout NoBuffering 
    -- print( cut 3 inv_tup_tree )
    
    -- sws <- getSearchWords 
    print 1