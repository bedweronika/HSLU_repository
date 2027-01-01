"Problem 8.3
We want to perform a multiple linear regression for Auto.
First remove the variable name, as it is qualitative (model of the cars).
head(Auto)
mpg cylinders displacement horsepower weight acceleration year origin name
1 18 8 307 130 3504 12.0 70 1 chevrolet chevelle malibu
2 15 8 350 165 3693 11.5 70 1 buick skylark 320
3 18 8 318 150 3436 11.0 70 1 plymouth satellite
4 16 8 304 150 3433 12.0 70 1 amc rebel sst
5 17 8 302 140 3449 10.5 70 1 ford torino
6 15 8 429 198 4341 10.0 70 1 ford galaxie 500
Auto_1 <- within(Auto, rm(name))
head(Auto_1)
mpg cylinders displacement horsepower weight acceleration year origin
1 18 8 307 130 3504 12.0 70 1
2 15 8 350 165 3693 11.5 70 1
3 18 8 318 150 3436 11.0 70 1
4 16 8 304 150 3433 12.0 70 1
5 17 8 302 140 3449 10.5 70 1
6 15 8 429 198 4341 10.0 70 1
a) Produce with pairs scatterplot containing all variables of the data set.(∗∗)
b) Calculate the correlation matrix between the variables with cor().(∗∗)
Interpret the values for horsepower and displacement using the scatter plot above.
c) We use lm() to perform a multiple regression with the target variable mpg and all
other variables (except name) as predictors. Use again to interpret the output of
the summary() command.
i) Is there a relationship between the predictors and the response variable? Jus-
  tify this with the p value to the F value.
ii) Which predictors seem to have a statistically significant influence on the tar-(∗∗)
get variable?
  iii) What does the coefficient for year indicate?(∗∗)
d) Examine the model from c) still for interaction effects"

head(Auto)
Auto_1 <- within(Auto, rm(name))
head(Auto_1)

# a
pairs(Auto_1, col="blue")

# b
cor(Auto_1)
"R^2 for horsepower and displacement is equal 0.843 which indicate quite strong 
link between this 2 values. From the plot it shows the strong positive correlation 
for this 2 values"

# c
summary(lm(mpg ~ ., data = Auto_1))
# i)
"p_value corroborating to F value is almost 0, and thus there is a statistically
significant relationship between the response variable and the predictors."
# ii)
"The coefficient for displacement, wtight, year and origin have small p-value 
which is significant influence on the model"
# iii)
"The coefficient for year is positive. This means that with younger cars you can 
get further per gallon of petrol. The newer cars are more fuel efficient in general."

# d
fit <- lm(mpg ~ weight * year, data=Auto)
summary(fit)
"The p value of the interaction term is of the order of 8 · 10−14, i.e. very 
close to 0, so the null hypothesis that there is no interaction is rejected.
This can be explained by the fact that the weight has become smaller and smaller 
with younger cars."
