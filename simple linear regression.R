dataset = read.csv("Admission_Predict.csv")

gre = dataset[, 2]
coa = dataset[, 9]

data = data.frame(gre, coa)

library(caTools)

set.seed(123)

split = sample.split(data$coa, SplitRatio = 0.7)

training_set = subset(data, split == TRUE)
testing_set = subset(data, split == FALSE)

regressor = lm(coa ~ gre, data = training_set)

y_pred = predict(regressor, newdata = testing_set)

View(y_pred)

plot(testing_set$gre, testing_set$coa,
     main = "Simple Linear Regression",
     xlab = "GRE Score",
     ylab = "Chance of Admit",
     col = "blue",
     pch = 19)

abline(regressor, col = "red", lwd = 2)