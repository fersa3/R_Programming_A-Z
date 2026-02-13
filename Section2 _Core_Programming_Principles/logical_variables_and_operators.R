# Logical variables and operators:
# TRUE T
# FALSE F

4 < 5
10 > 100
4 == 5
5 != 4

# ! NOT
# | OR
# & AND
# isTRUE(x)

result <- 4 < 5
result
typeof(result)

# Not true
result2 <- !TRUE
result2 <- !(5 > 2)

# One is true
result | result2

# Both are true
result & result2

isTRUE(result)





