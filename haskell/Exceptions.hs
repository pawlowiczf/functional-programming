import Control.Exception 

data MyError = ErrorA | ErrorB
    deriving Show 
--

instance Exception MyError 
