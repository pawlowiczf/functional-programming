actSeq = putChar 'A' >> putChar 'G' >> putChar 'H' >> putChar '\n'

doActSeq = do 
    putChar 'A'
    putChar 'G'
    putChar 'H'
    putChar '\n'
--

echo1 = getLine >>= putStrLn 

dEcho1 = do
    line <- getLine 
    putStrLn line 