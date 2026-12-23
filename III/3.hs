{-
3. Из заданного html-файла в новый файл выписать все URL из ссылок вида <a href="https://..."
-}

{-# LANGUAGE OverloadedStrings #-}
import qualified Data.ByteString.Char8 as B
import Data.Char (toLower)
import Text.Regex.Posix

f3 s = [url | tag:_ <- B.unwords (B.lines s) =~ tags :: [[B.ByteString]],
              [_,key,v] <- tag =~ attrs :: [[B.ByteString]],
              B.map toLower key == "href",
              let url = if B.head v == '"' || B.head v == '\'' then B.tail (B.init v) else v,
              "https://" `B.isPrefixOf` url]
    where
        tags = "<[aA][[:space:]]+([^<>\"']|\"[^\"]*\"|'[^']*')*>" :: B.ByteString
        attrs = "([[:alpha:]_:][[:alnum:]_.:-]*)[[:space:]]*=[[:space:]]*(\"[^\"]*\"|'[^']*'|[^[:space:]<>\"'`=]+)" :: B.ByteString

main = do
    s <- B.readFile "L1.html"
    B.writeFile "urls.txt" (B.unlines (f3 s))
    print(f3 "<a class='x' HREF=\"https://a.ru\"><a href='https://b.ru'>" == ["https://a.ru","https://b.ru"])
