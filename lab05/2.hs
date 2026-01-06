echo2 = getLine >>= \line -> putStrLn $ line ++ "!"

doEcho2 = do 
    line <- getLine 
    putStrLn $ line ++ "!"
--

echo3 :: IO ()
echo3 = getLine >>= \l1 -> getLine >>= \l2 -> putStrLn $ l1 ++ l2 

doEcho3 = do 
    lineA <- getLine 
    lineB <- getLine 
    print $ lineA ++ lineB 
--

dialog :: IO ()
dialog = putStr "What is your happy number? "
    >> getLine 
    >>= \n -> let num = read n :: Int in 
        if num == 7 then putStrLn "Ah, lucky 7!"
        else if odd num 
            then putStrLn "Odd number!"
            else putStrLn "Even number"
        -- 
--

doDialog = do
    putStr "What is your number? "
    line <- getLine 
    let number = (read line) :: Int 

    if number == 7 then putStrLn "Ah, lucky 7!"
    else if odd number 
        then putStrLn "Odd number!"
        else putStrLn "Even number"
--
