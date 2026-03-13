

myplot <- function(data, rows=1:10){
  Data <- data[rows,,drop=F]
  matplot(t(Data), type="b", pch=15:18, col=c(1:4,6))
  legend("bottomleft", inset=0.01, legend=Players[rows], col=c(1:4,6), pch=15:18, horiz=F)
}

# Free Throw Attempts per Game
myplot(FreeThrowAttempts/Games) # The statistics seem quite constant, with a little trend down in general. During the first seasons in the data set there are from 5 to 12 field goal attempts and in the last season the trend went to 2-8 attempts per player.

# Accuracy of Free Throws
myplot(FreeThrows/FreeThrowAttempts) # Accuracy metrics tend to be between 0.7 and 0.9, which is, in general, a high level of accuracy. Nevertheless Dwight Howard has a significantly lower accuracy metric. He is around 0.5-0.6, which is 0.2 below the mean of the other players.

# Player playing style: 2 vs 3 points preference (excluding Free Throws)
myplot((Points-FreeThrows)/FieldGoals) # In general, there seems to be a preference for 2 points for most players as most of the data is closer to 2 points (between 2 and 2.15), although players like Joe Johnson tend more to 2.35 during the last 4 seasons, from where we can deduct he's been betting more for 3 point shots.
