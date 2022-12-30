mylast :: [a] -> a

mylast [] = error "empty"
mylast x = head (reverse x)

--mylast x = head (drop ((length x)-1))