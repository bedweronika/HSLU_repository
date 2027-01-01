"Problem 8.4
We investigate further the data set Boston.
In order to fit a multiple linear regression model using least squares, we again use the
lm() function. The syntax lm(y ~ x1 + x2 + x3) is used to fit a model with three predic-
tors, x1 , x2 , and x3 . The summary() function now outputs the regression coefficients for
all the predictors.

a) Fit a multiple linear regression model with response variable medv and predictors(∗∗)
lstat and age.
Define the model and interpret all values in the summary() output which we dis-
  cussed in class (coefficients, its P values, R2 value, P value of the F-statistics).
b) The Boston data set contains 13 variables, and so it would be cumbersome to have(∗∗)
to type all of these in order to perform a regression using all of the predictors.
Instead, we can use the following short-hand lm(medv ~ ., data = Boston).
In the summary() output interpret the coefficient of age and the corresponding p-
  value compare this with the output in a) and explain the difference.
c) The R2 value is bigger than the one calculated in a). Explain.(∗∗)
d) It is easy to include interaction terms in a linear model using the lm() function.(∗∗)
The syntax lstat:black tells R to include an interaction term between lstat and
black.
The syntax lstat * age simultaneously includes lstat, age, and the interaction
term lstat × age as predictors; it is a shorthand for lstat + age + lstat:age.
Again, discuss all the values in the summary() of lstat*age as in a)."

library(MASS)
?Boston


#a 
# Mdev = B_0 + B_1*lstat + B_2*age

fit <- lm(medv ~ lstat + age, data = Boston)
summary(fit)
"Call:
lm(formula = medv ~ lstat + age, data = Boston)

Residuals:
    Min      1Q  Median      3Q     Max 
-15.981  -3.978  -1.283   1.968  23.158 

Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept) 33.22276    0.73085  45.458  < 2e-16 ***
lstat       -1.03207    0.04819 -21.416  < 2e-16 ***
age          0.03454    0.01223   2.826  0.00491 ** 
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 6.173 on 503 degrees of freedom
Multiple R-squared:  0.5513,	Adjusted R-squared:  0.5495 
F-statistic:   309 on 2 and 503 DF,  p-value: < 2.2e-16"

"Model: Mdev = 33.2228 -1.0321*lstat + 0.0345*age
B0: 33.2228
If the lstat and age are 0, then medium value of woner -occupied homes is 33.22276*1000$
B1: -1.0321
If age is constant, then when lower status of the population increase by 1 pp 
then the mvp will decrease for 1.0321*1000$
B2: 0.03454
If lstat is constant then when age increase by 1 year the medv will increase by 0.0345*1000$

p-values for intercept and lstat are almost 0, and p-value for age 
is almost 0.005, all p-values are lover then significant level 5% (even 1%) 
ao we do reject H0
F-test: F = 309, p < 2e-16 → the overall model is significant (at least one 
predictor has a non-zero effect)"


# b
summary(lm(medv ~ ., data = Boston))
"
Call:
lm(formula = medv ~ ., data = Boston)

Residuals:
    Min      1Q  Median      3Q     Max 
-15.595  -2.730  -0.518   1.777  26.199 

Coefficients:
              Estimate Std. Error t value Pr(>|t|)    
(Intercept)  3.646e+01  5.103e+00   7.144 3.28e-12 ***
crim        -1.080e-01  3.286e-02  -3.287 0.001087 ** 
zn           4.642e-02  1.373e-02   3.382 0.000778 ***
indus        2.056e-02  6.150e-02   0.334 0.738288    
chas         2.687e+00  8.616e-01   3.118 0.001925 ** 
nox         -1.777e+01  3.820e+00  -4.651 4.25e-06 ***
rm           3.810e+00  4.179e-01   9.116  < 2e-16 ***
age          6.922e-04  1.321e-02   0.052 0.958229    
dis         -1.476e+00  1.995e-01  -7.398 6.01e-13 ***
rad          3.060e-01  6.635e-02   4.613 5.07e-06 ***
tax         -1.233e-02  3.760e-03  -3.280 0.001112 ** 
ptratio     -9.527e-01  1.308e-01  -7.283 1.31e-12 ***
black        9.312e-03  2.686e-03   3.467 0.000573 ***
lstat       -5.248e-01  5.072e-02 -10.347  < 2e-16 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 4.745 on 492 degrees of freedom
Multiple R-squared:  0.7406,	Adjusted R-squared:  0.7338 
F-statistic: 108.1 on 13 and 492 DF,  p-value: < 2.2e-16"

"In this case age P-value is equal 0.958. it significantly high comparing to a) 
(where was 0.00491) .  It means that other values hard greather influence on medv 
when we consider all  values in the model."


# C
"R^2 in a: 0.5513
R^2 in c:  0.7406
The full model qith 13 predictors explains 74% of the variability in medv 
versus 55% for the model with only lstat and age; adjusted R² and the residual 
standard error confirm the improvement is genuine, not just the effect of adding 
more predictors. "


# D
fit <- lm(medv ~ lstat + age + z, data = Boston)
summary(fit)
"mdev = B0 + B1 *lstat + B2 *age + B12 * lstat * age
intercept B0 = 36.0885359
when lstat and age are 0 , then mdev is equal 36.0885359*1000$
Coefficient:
B1 = -1.3921168
By the age constant, the lstat will increase by one precent point then mdev will 
decrease of 1.3921168 * 1000$
B2 = -0.0007209
By lstat constant, when age is incresed by 1 year the mdev decrese by  0.0007209 * 1000$
B12 =  0.0041560 – we did not interpreter during the lectures, it is difficult

p-values for intercept and lstat are almost 0, p value for age is very high 0.971, 
p-value for interaction of age and lstat is 0.025. We do not reject H0, because 
p-value for age is bigger then 5% of significant level

The R2 value is 0.56, therefore about 56 % of the variation is explained by the model."