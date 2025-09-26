import Data.List (intercalate)
import System.Environment (getArgs)

main :: IO ()
main = do
  args <- getArgs
  putStrLn (intercalate "\n" args)