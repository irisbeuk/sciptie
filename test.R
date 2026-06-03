#read csv file with car_data, model and sales columns
library(readr)
data <- read_csv("car_data.csv", col_types = cols(sales = col_number()))
#print the first 6 rows of the data
head(data)
#plot the sales of each car brand
library(ggplot2)
ggplot(data, aes(x = brand, y = sales)) +
  geom_bar(stat = "identity", fill = "blue") +
  theme_minimal() +
  labs(title = "Sales of Car Brands", x = "Car Brand", y = "Sales") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

#make a multiple regression model with sales as the dependent variable and engine as the independent variable
model <- lm(sales ~ engine, data = data)
#print the summary of the model
summary(model)