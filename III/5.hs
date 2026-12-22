{-5. Затем файл заголовков средствами Haskell сохранить в кодировке CP866 (

штатными средствами модуля  GHC.IO.Encoding как указано в лекции-10 в разделе "Корректная работа с кодировками на уровне потоков ввода-вывода" ).
-}

import GHC.IO.Encoding
import System.IO

main = do
    setLocaleEncoding utf8
    s <- readFile "headings.txt"
    h <- openFile "headings866.txt" WriteMode
    enc <- mkTextEncoding "CP866"
    hSetEncoding h enc
    hPutStr h s
    hClose h
    
    h2 <- openFile "headings866.txt" ReadMode
    hSetEncoding h2 enc
    t <- hGetContents h2
    print(s == t)
    hClose h2
