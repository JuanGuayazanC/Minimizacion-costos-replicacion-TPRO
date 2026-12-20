minimizarCosto :: [Int] -> Int
minimizarCosto c = dp !! n
  where
    n = length c
    dp = [minCosto i | i <- [0..n]]

    -- Los servidores j..i forman un tramo cuya copia está en el servidor i.
    minCosto i
      | i == 0 = 0
      | otherwise = minimum [dp !! (j - 1) + c !! (i - 1) + costoAcceso j i | j <- [1..i]]

    costoAcceso :: Int -> Int -> Int
    costoAcceso j i = (i - j) * (i - j + 1) `div` 2

main :: IO ()
main = print (minimizarCosto [4, 23, 43, 56, 75])
