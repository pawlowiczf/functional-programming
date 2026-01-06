import Data.Char


main :: IO ()
main = do

    -- putStrLn "Hello World"
    -- let hw = putStrLn "Hello World"
    -- hw

    -- putStrLn "What is your name?"
    -- name <- getLine 
    -- putStrLn("Hello " ++ name ++ ".")

    -- putStrLn "What is your name?"
    -- name <- getLine 
    -- let uname = map toUpper name 
    -- putStrLn ("Hello " ++ uname ++ ".")

    i <- getLine 
    if i /= "quit" then do
        putStrLn("Input: " ++ i)
        main 
    else
        return ()





