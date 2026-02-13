
N <- 10000 # Number of iterations. The larger, the more accurate.
counter <- 0
counter_in_range <- 0
while(counter < N){
  val <- rnorm(1)
  counter <- counter + 1
  
  if(val>-1 & val<1){counter_in_range <- counter_in_range + 1}
}

demonst <- counter_in_range/N
demonst