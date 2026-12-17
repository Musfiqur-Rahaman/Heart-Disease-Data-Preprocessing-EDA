data <- read.csv(file.choose())

head(data)
str(data)
summary(data)

colSums(is.na(data))

data$chol[is.na(data$chol)] <- median(data$chol, na.rm = TRUE)
data$trestbps[is.na(data$trestbps)] <- median(data$trestbps, na.rm = TRUE)
data$thalach[is.na(data$thalach)] <- median(data$thalach, na.rm = TRUE)

colSums(is.na(data))


boxplot(data$chol, main="Cholesterol Outliers", col="lightblue")
Q1_chol <- quantile(data$chol, 0.25)
Q3_chol <- quantile(data$chol, 0.75)
IQR_chol <- Q3_chol - Q1_chol
lower_chol <- Q1_chol - 1.5 * IQR_chol
upper_chol <- Q3_chol + 1.5 * IQR_chol
data$chol[data$chol < lower_chol] <- lower_chol
data$chol[data$chol > upper_chol] <- upper_chol
boxplot(data$chol, main="Cholesterol After IQR Fix", col="lightgreen")


boxplot(data$oldpeak, main="Oldpeak Outliers", col="orange")
Q1_op <- quantile(data$oldpeak, 0.25)
Q3_op <- quantile(data$oldpeak, 0.75)
IQR_op <- Q3_op - Q1_op
lower_op <- Q1_op - 1.5 * IQR_op
upper_op <- Q3_op + 1.5 * IQR_op
data$oldpeak[data$oldpeak < lower_op] <- lower_op
data$oldpeak[data$oldpeak > upper_op] <- upper_op
boxplot(data$oldpeak, main="Oldpeak After IQR Fix", col="pink")

data$trestbps[data$trestbps < 0] <- median(data$trestbps[data$trestbps > 0])
min(data$trestbps)

sum(duplicated(data))
data <- data[!duplicated(data), ]
sum(duplicated(data))

table(data$sex)

data$sex[data$sex == "M"] <- 1
data$sex[data$sex == "F"] <- 0
data$sex <- as.numeric(data$sex)

table(data$sex)

data$cp <- as.factor(data$cp)
data$fbs <- as.factor(data$fbs)
data$restecg <- as.factor(data$restecg)
data$exang <- as.factor(data$exang)
data$slope <- as.factor(data$slope)
data$ca <- as.factor(data$ca)
data$thal <- as.factor(data$thal)
data$target <- as.factor(data$target)

str(data)

cols <- c("age", "trestbps", "chol", "thalach", "oldpeak")

for (col in cols) {
  min_val <- min(data[[col]], na.rm = TRUE)
  max_val <- max(data[[col]], na.rm = TRUE)
  
  if (max_val != min_val) {
    data[[col]] <- (data[[col]] - min_val) / (max_val - min_val)
  }
}

summary(data)

filter_age <- subset(data, age > 0.6)
filter_chol <- subset(data, chol > 0.7)
filter_disease <- subset(data, target == 1)
nrow(filter_age)
nrow(filter_chol)
nrow(filter_disease)

table(data$target)

prop.table(table(data$target))

dim(data)

library(dplyr)

numeric_vars <- data %>% select(age, trestbps, chol, thalach, oldpeak)

descriptive_stats <- data.frame(
  Variable = colnames(numeric_vars),
  Mean = sapply(numeric_vars, mean),
  Median = sapply(numeric_vars, median),
  Min = sapply(numeric_vars, min),
  Max = sapply(numeric_vars, max),
  Range = sapply(numeric_vars, function(x) max(x) - min(x)),
  SD = sapply(numeric_vars, sd),
  IQR = sapply(numeric_vars, IQR)
)

descriptive_stats

hist(data$age, main="Age Distribution", xlab="Age (scaled)",
     col="skyblue", border="white")

barplot(table(data$sex), main="Gender Distribution",
        xlab="Sex (0=Female,1=Male)", col=c("pink","lightblue"))

barplot(table(data$cp), main="Chest Pain Types",
        xlab="Chest Pain Type", col="orange")

hist(data$chol, main="Cholesterol Distribution",
     xlab="Cholesterol (scaled)", col="green", border="white")

boxplot(data$chol, main="Cholesterol Boxplot", col="lightgreen")

hist(data$thalach, main="Heart Rate Distribution",
     xlab="Heart Rate (scaled)", col="purple", border="white")

barplot(table(data$target), main="Heart Disease Distribution",
        xlab="Target", col=c("grey","red"))

boxplot(age ~ target, data=data, main="Age vs Disease",
        xlab="Target", ylab="Age (scaled)", col="yellow")


boxplot(thalach ~ cp, data=data,
        main="Heart Rate Across Chest Pain Types",
        xlab="Chest Pain Type", ylab="Heart Rate (scaled)",
        col="lightblue")


boxplot(chol ~ target, data=data,
        main="Cholesterol Variation Across Disease Class",
        xlab="Target", ylab="Cholesterol (scaled)",
        col="lightgreen")


set.seed(123)

sample_index <- sample(1:nrow(data), 0.7 * nrow(data))

train_data <- data[sample_index, ]
test_data <- data[-sample_index, ]

nrow(train_data)
nrow(test_data)
