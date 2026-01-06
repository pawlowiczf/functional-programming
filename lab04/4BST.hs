data BinTree a = Leaf | Node (BinTree a) a (BinTree a) 

depthOfBT :: BinTree a -> Int 
depthOfBT Leaf = 0 
depthOfBT (Node leftPart key rightPart) = 1 + max (depthOfBT leftPart) (depthOfBT rightPart) 

insertBT :: Ord a => BinTree a -> a -> BinTree a 
insertBT Leaf value = Node Leaf value Leaf 
insertBT (Node leftPart key rightPart) value
    | key < value = Node leftPart key (insertBT rightPart value)
    | otherwise = Node (insertBT leftPart value) key rightPart 
-- 

printTree :: BinTree a -> [a] 
printTree Leaf = [] 
printTree (Node leftPart key rightPart) = printTree leftPart ++ [key] ++ printTree rightPart
