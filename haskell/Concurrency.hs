import Control.Concurrent

-- forkIO :: IO () -> IO ThreadID
-- startuje nowy thread

-- MVar
-- newEmptyMVar :: IO (MVar a) - nowa zmienna mvar pusta 
-- newMVar :: a -> IO (MVar a) - zmienna mvar z dana wartoscia 
-- takeMVar :: MVar a -> IO a  - wez wartosc z mvar 
-- putMVar :: MVar a -> a -> IO () - wstaw wartosc do mvar 

-- Chan (channels) shared FIFO queues (can grow indefinietely)
-- newChan :: IO (Chan a)
-- writeChan :: Chan a -> a -> IO ()
-- readChan :: Chan a -> IO a 

-- f :: Int -> Int -> IO ()
-- f a b = do 
--     let x = a + b
--     putStrLn $! show x 
-- --

-- main :: IO () 
-- main = do 
--     forkIO $ f 1 2 
--     print 1

-- f :: Int -> Int -> MVar Int -> IO ()
-- f a b mVar = do
--     putMVar mVar $! (a + b)
-- -- 

-- main :: IO ()
-- main = do 
--     mVar <- newEmptyMVar 
--     forkIO $ f 1 2 mVar 
--     result <- takeMVar mVar 
--     putStrLn $ show result 

getGreeting :: IO String 
getGreeting = do 
    threadID <- myThreadId -- myThreadID zwraca id danego thread 
    let greeting = "Hello from " ++ show threadID 
    return $! greeting 
--

threadHello :: IO ()
threadHello = do 
    greeting <- getGreeting 
    putStrLn greeting 

main :: IO ()
main = do 
    --
    forkIO threadHello 
    return ()