

MyFirstVector <- c(3, 45, 56, 732)
MyFirstVector
is.numeric(MyFirstVector)
is.integer(MyFirstVector)
is.double(MyFirstVector)

V2 <- c(3L, 12L, 243L, 0L) # L specifies to store as integer.
is.numeric(V2)
is.integer(V2)
is.double(V2)

# You can't mix different types within a vector. If you add a number here, R 
# will store it as a character.

V3 <- c("a", "B23", "Hello", 7)
V3
is.character(V3)
is.numeric(V3)


seq() # sequence - loke ':'
rep() # replicate

seq(1,15) # Gives more flexibility
1:15

seq(1,15,2) # (start, end, steps)
z <- seq(1,15,4)
z

rep(3,100) # replicate 'x' 'y times'.
d <- rep(3,50)
rep("a", 5)

x <- c(80, 20)
y <- rep(x, 10)
y
