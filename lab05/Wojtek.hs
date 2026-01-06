main = do 
    x <- return "1" 
    y <- getLine 
    z <- return "2" 
    -- return (x,y,z)
    print (x, y,z)