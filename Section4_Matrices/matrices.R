# ?matrix()
my.data <- 1:20
my.data

A <- matrix(my.data, 4, 5)
A

# Get number 10 using indexes:
A[2,3]

B <- matrix(my.data, 4, 5, byrow = TRUE)
B

B[2,5]


# ?rbind()
r1 <- c("I", "am", "happy")
r2 <- c("What", "a", "day")
r3 <- c(1,2,3)
C <- rbind(r1,r2,r3)
C


# ?cbind()
c1 <- 1:5
c2 <- -1:-5
D <- cbind(c1, c2)
D



f1 <- c("I", "am", "Fer")
f2 <- c("I", "like", "bikes")
f3 <- c("and", "acrobatics", "too")

# Bind vectors by rows:
E <- rbind(f1, f2, f3)
E

# Bind vectors by columns:
F <- cbind(f1, f2, f3) 
F

