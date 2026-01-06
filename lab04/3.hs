-- data BinaryTree = EmptyTree | Node Int BinaryTree BinaryTree

-- sumBinaryTree :: BinaryTree -> Int 
-- sumBinaryTree EmptyTree = 0 
-- sumBinaryTree (Node value lp rp) = sumBinaryTree lp + value + sumBinaryTree rp 

data BinTree a = EmptyTree | Node a (BinTree a) (BinTree a)
-- analogicznie funkcja do sumowania wygląda dla takiego drzewa uogólnionego



data Expr a = Lit a | Add (Expr a) (Expr a) 

eval :: Num a => Expr a -> a 
eval (Lit n) = n 
eval (Add e1 e2) = eval e1  + eval e2 

