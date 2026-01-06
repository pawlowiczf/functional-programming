naturalN = asc 1
    where asc n = n : ( asc $ n + 1 )


main :: IO ()
main = do 

    let ones = 1 : ones 
    print( take 5 ones )
    print( take 5 $ map (2*) ones )
    -- print ones

    print( take 5 naturalN )
    print( take 10 $ filter (\x -> mod x 2 == 1 ) naturalN )

    

