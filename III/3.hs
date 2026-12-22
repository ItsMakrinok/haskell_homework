{-
3. Из заданного html-файла в новый файл выписать все URL из ссылок вида <a href="https://..."
-}

import GHC.IO.Encoding
import Text.Regex.Posix

f3 :: String -> [String]
f3 s = [url | [_,url] <- s =~ "<a href=\"(https://[^\"]+)\"" :: [[String]]]

main = do
    setLocaleEncoding utf8
    s <- readFile "L1.html"
    writeFile "urls.txt" (unlines (f3 s))
    print(f3 "<a href=\"https://site.ru\">" == ["https://site.ru"])