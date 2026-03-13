
#?read.csv()


# Method 1: Select the file manually
stats <- read.csv(file.choose())
stats

# Method 2: Set WD (Working Directory) and read data
getwd()
# Windows:
setwd("C:\\Users\\Segula\\Documents\\Fers\\R Programming A-Z\\Section5_Data_Frames")
getwd()
rm(stats) # Remove current stats variable
stats <- read.csv("S5-Demographic-Data.csv")
stats

#--------------- Exploring Data ---------------#
nrow(stats)
# Imported 195 rows
ncol(stats)
head(stats) # can also use head(stats, n=5) to specify the num of rows
tail(stats, n=8)
str(stats) # str = structure
# runif() = R unif
# rnorm() = R norm
summary(stats)

#--------------- Using the $ sign ---------------#
stats
head(stats)
stats[3,3]
stats[3, "Birth.rate"]
stats$Internet.users
stats$Internet.users[2]
stats[,"Internet.users"]

# For factors, on this version of R (> 4.0), first convert categoric to Factor column:
stats$Income.Group <- as.factor(stats$Income.Group)
levels(stats$Income.Group)

#--------------- Basic operations with a Data Frame ---------------#
stats[1:10,] # subsetting
stats[c(4,100),]
stats[3:9,]
is.data.frame(stats[1,]) # Stays as a data frame, no need for drop=F
stats[,1]
is.data.frame(stats[,1,drop=F]) # A column will not be a data frame, will need drop=F

# Multiply columns
head(stats)
stats$Birth.rate * stats$Internet.users
stats$Birth.rate + stats$Internet.users

# Add a column
head(stats)
stats$MyMeaninglessCalc <- stats$Birth.rate * stats$Internet.users

# Test of knowledge :) If vector has insufficient length, it will be recycled.
stats$xyz <- 1:5
head(stats, n=19)

# Remove a column
stats$MyMeaninglessCalc <- NULL
stats$xyz <- NULL
head(stats)

#--------------- Filtering Data Columns ---------------#
head(stats)
filter <- stats$Internet.users < 2
stats[filter,] # Binary vector. It will only display values where filter == TRUE.

stats[stats$Birth.rate > 40,]
stats[stats$Birth.rate > 40 & stats$Internet.users < 2,]
levels(stats$Income.Group)
stats[stats$Income.Group == "High income",]

# Find the info for Malta
stats[stats$Country.Name == "Malta",]

#--------------- Introduction to qplot() ---------------#

#install.packages("ggplot2")
#library(ggplot2)
#?qplot

qplot(data=stats, x=Internet.users)
qplot(data=stats, x=Income.Group, y=Birth.rate)
qplot(data=stats, x=Income.Group, y=Birth.rate, size=I(3),
      colour=I("purple"))
qplot(data=stats, x=Income.Group, y=Birth.rate, geom="boxplot")

#--------------- Visualizing what we need ---------------#
qplot(data=stats, x=Internet.users, y=Birth.rate)
qplot(data=stats, x=Internet.users, y=Birth.rate, size=I(2), colour=I("red"))
qplot(data=stats, x=Internet.users, y=Birth.rate, size=I(2),
      colour=Income.Group)

#--------------- Building Data Frames ---------------#
mydf <- data.frame(Countries_2012_Dataset, Codes_2012_Dataset, Regions_2012_Dataset)
head(mydf)
#colnames(mydf) <- c("Country", "Code", "Region")
#head(mydf)
rm(mydf)

mydf <- data.frame(Country=Countries_2012_Dataset, Code=Codes_2012_Dataset, 
                   Region=Regions_2012_Dataset)
head(mydf)
tail(mydf)
summary(mydf)
mydf$Region <- as.factor(mydf$Region)
summary(mydf)

#--------------- Merging Data Frames ---------------#
head(stats)
head(mydf)

#?merge()
merged <- merge(stats, mydf, by.x="Country.Code", by.y="Code")
head(merged)
merged$Country <- NULL # Remove extra - duplicate column
head(merged)
tail(merged)

#--------------- Visualizing with the new split ---------------#
qplot(data=merged, x=Internet.users, y=Birth.rate, size=I(2), colour=Region)

# 1. Shapes (from 0 - 25)
qplot(data=merged, x=Internet.users, y=Birth.rate, size=I(2), colour=Region,
      shape=I(8))

# 2. Transparency
qplot(data=merged, x=Internet.users, y=Birth.rate, size=I(3), colour=Region,
      shape=I(19), alpha=I(0.6))

# 3. Title
qplot(data=merged, x=Internet.users, y=Birth.rate, size=I(3), colour=Region,
      shape=I(19), alpha=I(0.6), main="Birth rate vs. Internet users")





