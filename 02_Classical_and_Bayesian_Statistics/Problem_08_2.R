"Problem 8.2
The MASS library contains the Boston data set, which records medv (median house value)
for 506 neighborhoods around Boston. We will seek to predict medv using 13 predictors
such as rm (average number of rooms per house), age (average age of houses), and lstat
(percent of households with low socioeconomic status).
Hint: You have to load he MASS library with
library(MASS)
a) To find out more about the data set, we can type ?Boston.(∗∗)
b) Which column names are available?(∗∗)
c) Use the attach(...)-command to let R recognize the column names of the data set(∗)
Boston.
d) We will start by using the lm() function to fit a simple linear regression model,
with medv as the response and lstat as the predictor.
i) Define the simple regression model using the two variables above.(∗)
ii) The basic syntax is lm(y ~ x, data=...) , where y is the response, x is the pre-(∗∗)
dictor, and data is the data set in which these two variables are kept.
lm_fit <- lm(...)
summary(lm_fit)
e) We can use the names(...) function in order to find out what other pieces of infor-(∗)
mation are stored in lm.fit.
f) Although we can extract these quantities by name — e.g. lm.fit$coefficients — it(∗∗)
is safer to use the extractor functions like coef(...) to access them.
Interpret these values and the corresponding p–values in the summary above.
g) In order to obtain a confidence interval for the coefficient estimates, we can use(∗∗)
the confint(...) command.
Give an interpretation of these values.
h) We will now plot medv and lstat along with the least squares regression line using(∗∗)
the plot(...) and abline() functions (see exercise sheet 2).
Use lty = ..., pch = ... and col = ... to make the plot look nicer.
i) Interpret the R2 value in the summary–output above."

# a
library(MASS)
?Boston

# b
colnames(Boston)

# c
attach(Boston)

# d
# I) medv = B_0 + B_1*lstat
# II )
lm_fit <- lm(medv ~ lstat)
summary(lm_fit)

# e
names(lm_fit)

# f
lm_fit$coefficients
"p-values for intercept and slope is almost 0, so H0 is rejected
	medv = 34.553 84– 0.950*lstat
For lstat (lower status of population in %) equal 0, the median value of 
owner-occupied homes (medv) is equal 34.553 * 1000$
For one additional pp of lstat, the medv is decresed by 0.95005*1000$
The p-value for lstat is close to 0 and therefore highly significant because 
less than significance level of 0.05. The socioeconomic status does have 
an influence on the median house value."

# g
confint(lm_fit)
"Confidence interval is 95%, The intercept has interval [33.448, 35.659], and 
lstat coefficient [-1.026, -0.874] which does not contain 0, the H0 is rejected "

# h
plot(lstat, medv, col = "blue", pch = 20)
abline(lm_fit, col= "orange", lwd = 3)

#i
"R^2 – vlaue is equal 0.5441,  so about 54 % of the variability is explained by the model."

