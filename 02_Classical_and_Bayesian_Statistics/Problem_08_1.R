"Problem 8.1
In this task we use the data set Auto, which is contained in the library ISLR.
library(ISLR)
If an error message appears, the library must be installed first (this only needs to be
done once):
install.packages('ISLR')
a) Investigate the data record with head(Auto) and ?Auto or help(Auto).(∗∗)
b) Adjust the model to a simple linear regression with mpg as the target variable and(∗)
horsepower as the predictor.
c) Use the lm() command to perform this regression.
Use the summary() command to output the results. Comment on it:
i) Is there a connection between the target variable and the predictor?(∗∗)
ii) How do you interpret the coefficients for (intercept) and horsepower? Is the(∗∗)
correlation positive or negative?
iii) How do you determine the confidence intervals (with confint()) and inter-(∗∗)
pret them?
iv) Interpret the R2 value.(∗∗)
d) Plot response variable and the predictor with the regression line (abline). How(∗∗)
do you interpret this plot compared to the summary() output."

#install.packages("ISLR")
library(ISLR)
# a
head(?Auto)

# b  mpg = B_0 + B_1 * horsepower

# c
summary(lm(Auto$mpg ~ Auto$horsepower))
"Call:
lm(formula = Auto$mpg ~ Auto$horsepower)

Residuals:
     Min       1Q   Median       3Q      Max 
-13.5710  -3.2592  -0.3435   2.7630  16.9240 

Coefficients:
                 Estimate Std. Error t value Pr(>|t|)    
(Intercept)     39.935861   0.717499   55.66   <2e-16 ***
Auto$horsepower -0.157845   0.006446  -24.49   <2e-16 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 4.906 on 390 degrees of freedom
Multiple R-squared:  0.6059,	Adjusted R-squared:  0.6049 
F-statistic: 599.7 on 1 and 390 DF,  p-value: < 2.2e-16"

"	i) Is there a connection between the target variable and the predictor?
Yes, there is a relationship between target variable and predictor because 
p-value is almost 0 and multiple R^2 is 0.6059. The fuel consumption depends on the horsepower."

"ii) How do you interpret the coefficients for (intercept) and horsepower? 
If horsepower is 0, then fuel consumption (miles per gallon) mpg is 39.9 
(which does not make sense)
Each additional horsepower unit is associated with an average decrease of 0,158 mpg.
The correlation is negative."

# iii) How do you determine the confidence intervals (with confint()) and interpret them?
confint(lm(Auto$mpg ~ Auto$horsepower))
"                    2.5 %     97.5 %
(Intercept)     38.525212 41.3465103
Auto$horsepower -0.170517 -0.1451725"
"It represents confidence interval 95%, separately for intercept and coefficient. 
The confidence level is quite big but the intervals reprezented by quantiles are 
quite narrow, confidence interval for horsepower [-0.175, -0.145 ] 
does not contain 0, se H0 should be rejected "

# d
plot(Auto$horsepower, Auto$mpg, col = "green")
abline(lm(Auto$mpg ~ Auto$horsepower), col = "red")
"we can see here negative correlation, and the correlation is not very strong, 
the data seams to be curved, mpg drops steeply at low horsepower and flattens 
at high horsepower; the linear fit therefore leaves systematic residuals 
 the point cloud does not fall linearly (weak R2 value)"
