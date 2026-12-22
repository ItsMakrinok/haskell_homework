{-6*. Если смогли поставить пакет iconv, то его средствами ещё и в кодировках CP1251 и koi8r.
Если не смогли, то попробовать штатными средствами модуля

GHC.IO.Encoding

как указано выше.-}


import GHC.IO.Encoding
import System.IO

save s filename encoding = do
    h <- openFile filename WriteMode
    enc <- mkTextEncoding encoding
    hSetEncoding h enc
    hPutStr h s
    hClose h

    h2 <- openFile filename ReadMode
    hSetEncoding h2 enc
    t <- hGetContents h2
    print(s == t)
    hClose h2

main = do
    setLocaleEncoding utf8
    s <- readFile "headings.txt"
    save s "headings1251.txt" "CP1251"
    save s "headingskoi8r.txt" "KOI8-R"
