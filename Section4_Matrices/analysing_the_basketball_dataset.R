

myplot <-function(data, rows=1:10){
  Data <- data[rows,,drop=F]
  matplot(t(Data), type="b", pch=15:18, col=c(1:4,6))
  legend("bottomleft", inset=0.01, legend=Players[rows], col=c(1:4,6), pch=15:18, horiz=F)
}

# Salary
myplot(Salary)
myplot(Salary/Games) # Anomalies due to injuries because 2 players didn't get to play much that year, but were getting paid.
myplot(Salary/FieldGoals)
# Salary is not affected by injuries, but the games metrics are.

# In-Game metrics
myplot(MinutesPlayed)
myplot(Points)
# How do we get injuries out of the equation? --> NORMALIZE

# In-Game metrics normalized -- metrics not affected by injuries
myplot(FieldGoals/Games)
myplot(FieldGoals/FieldGoalAttempts)
myplot(FieldGoalAttempts/Games)
myplot(Points/Games)

# Interesting observations
myplot(MinutesPlayed/Games)
myplot(Games)

# Times is valuable
myplot(FieldGoals/MinutesPlayed)

# Player style -- 2 point vs. 3 points shots
myplot(Points/FieldGoals)
