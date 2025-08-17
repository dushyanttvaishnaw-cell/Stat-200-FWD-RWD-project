auto_data <- read.csv("Automobile_data.csv")
autodata<- na.omit(auto_data)

str(autodata$price)  # Check the structure of the column
autodata$price <- as.numeric(as.character(autodata$price))
# Identify problematic rows
invalid_rows <- which(is.na(autodata$price))
print(autodata[invalid_rows, ])

# Decide how to handle them (e.g., remove rows or replace with mean/median)
autodata <- autodata[!is.na(autodata$price), ]

boxplot(autodata$price, main="Price Range", ylab="Price", col="blue")


### Q1 - Does fuel type impact price? ###

# Null Hypo: Difference between means = 0
# Alternate Hypo : Difference means > 0 

autodata$price <- as.numeric(autodata$price)
price.gas <- autodata[autodata$fuel.type %in% "gas",]$price
price.diesel <- autodata[autodata$fuel.type %in% "diesel",]$price

length(price.gas)
length(price.diesel)
boxplot(price~fuel.type,data=autodata, main="Price vs Fuel Type", xlab="Fuel Type", ylab="Price")
mean(price.gas)
sd(price.gas)
mean(price.diesel)
sd(price.diesel)

library(car)

Two_Sample_Ttest <- t.test(price.gas, price.diesel, var.equal = TRUE, alternative = 'two.sided', paired=FALSE)
Two_Sample_Ttest

# P-value = 0.119 
# P>alpha(0.05). Accept null hypothesis 
# Difference between means is 0. Fuel type does not impact price

### Q2 - Does drive train impact price? ###

# Null Hypo: Difference between means = 0
# Alternate Hypo : Difference means > 0 

autodata$price <- as.numeric(autodata$price)
price.fwd <- autodata[autodata$drive.wheels %in% "fwd",]$price
price.rwd <- autodata[autodata$drive.wheels %in% "rwd",]$price
length(price.fwd)
length(price.rwd)

auto<- autodata[autodata$drive.wheels %in% "fwd",]
auto1<- autodata[autodata$drive.wheels %in% "rwd",]
boxplot(price~drive.wheels, data=auto, main="Price vs FWD", xlab="FWD", ylab="Price")
boxplot(price~drive.wheels, data=auto1, main="Price vs RWD", xlab="RWD", ylab="Price")

mean(price.fwd)
sd(price.fwd)
mean(price.rwd)
sd(price.rwd)

Two_Sample_Ttest1 <- t.test(price.rwd, price.fwd, var.equal = TRUE, alternative = 'two.sided', paired=FALSE)
Two_Sample_Ttest1

# P-value = 2.2e-16 
# P<alpha(0.05). Reject null hypothesis 
# Difference between means is not zero. Drive train does impact price