


Games
rownames(Games)
colnames(Games)
Games["LeBronJames", "2012"]

FieldGoals

# Get field goals per game:
round(FieldGoals/Games,1)

# Get minutes per game:
round(MinutesPlayed/Games)
MinutesPlayed


# Get Field Goal attempts per game:
round(FieldGoalAttempts/Games)

# Get Field Goals per attempts:
round(FieldGoals/FieldGoalAttempts,2)

