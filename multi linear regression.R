# 1. Importing Dataset
dataset = read.csv("Admission_Predict.csv")

# 2. Slicing Data
data = dataset[, 2:9]

# 3. Importing Data Splitting Library
library(caTools)

# 4. Generating Random Numbers
set.seed(123)

# 5. Data Splitting
split = sample.split(data$Chance.of.Admit, SplitRatio = 0.7)

# 6. Training Data
training_set = subset(data, split == TRUE)
View(training_set)

# 7. Testing Data
testing_set = subset(data, split == FALSE)
View(testing_set)

# 8. Applying Regression
regressor = lm(formula = Chance.of.Admit ~ ., data = training_set)

# 9. Prediction
y_pred = predict(regressor, newdata = testing_set)
View(y_pred)

# 10. Visualization
plot(testing_set$Chance.of.Admit, type = 'o', col = 'blue',
     xlab = 'Test Data', ylab = 'COA')

lines(y_pred, type = 'o', col = 'red')

