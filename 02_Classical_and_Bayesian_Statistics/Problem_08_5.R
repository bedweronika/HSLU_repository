"Problem 8.5
The library ISLR contains the data set Carseats. We want Sales (number of child car seats)
based on different predictors in 400 different locations.
The data set contains qualitative predictors, such as ShelveLoc as an indicator of the lo-
cation in the rack, i.e. the space in a shop where the car seat is displayed. The predictor
assumes the three values Bath, Medium and Good. For qualitative variables R generates
dummy variables automatically.
a) Examine the data set with head(Carseat) and ?Carseat.(∗)
b) Find a multiple regression model with lm() to predict Sales from Price, Urban and(∗∗)
US.
c) Interpret the coefficients in this model. Be aware that some variables are qualita-(∗∗)
tive.
d) Write the model as an equation. Make sure that you treat the qualitative variables(∗)
correctly.
e) For which predictors can the null hypothesis H0 : βj = 0 be rejected?(∗)
f) Based on the previous question, find a smaller model that only uses predictors(∗∗)
for which there is evidence of a relationship with the response variable.
g) How exactly do the models in b) and f) fit the data?"

# a
#install.packages("ISLR")
library(ISLR)
head(Carseats)
?Carseats


# b
summary(lm(Sales~Price + Urban + US, data = Carseats))
"Call:
lm(formula = Sales ~ Price + Urban + US, data = Carseats)

Residuals:
    Min      1Q  Median      3Q     Max 
-6.9206 -1.6220 -0.0564  1.5786  7.0581 

Coefficients:
             Estimate Std. Error t value Pr(>|t|)    
(Intercept) 13.043469   0.651012  20.036  < 2e-16 ***
Price       -0.054459   0.005242 -10.389  < 2e-16 ***
UrbanYes    -0.021916   0.271650  -0.081    0.936    
USYes        1.200573   0.259042   4.635 4.86e-06 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 2.472 on 396 degrees of freedom
Multiple R-squared:  0.2393,	Adjusted R-squared:  0.2335 
F-statistic: 41.52 on 3 and 396 DF,  p-value: < 2.2e-16"


# c
"B0:  13.043469
The coefficient 13.04 is a bit difficult to interpret. This is the average sales 
figures in shops reached in rural areas outside the USA, with the price of child 
seats still being $0 (not very realistic).
B1: -0.054459
If Urban and US are 0 (no),  Price company charges for car seats at each site  
decrease by 0.05$ for one car seat
The coefficient −0.05 indicates that for an increase of one dollar, an average 
of 0.05 units of child seats are sold less.
B2: -0.021916
The coefficient −0.021 means that on average 0.021 less units are sold in urban 
areas compared to rural areas.
B3: 1.200573 
The 1.2 coefficient means that 1.2 more units are sold within the US compared to 
shops outside the USA. Perhaps child seats are compulsory in the USA."


# d
"Model:
For Urban we choose the dummy variable: 
  x_2i = left lbrace binom {1	if ith person lives in urban area} {0 if ith person 
  lives in rural area} right rbrace 
For US we choose the dummy variable:
x_3i = left lbrace binom {1	if ith person lives in the USA} {0 if ith person does 
not live in the USA} right rbrace 

mODEL: 
y_i = %beta_0 + %beta_1 · Price + %beta_2 x_2i + %beta_3 x_3i + %varepsilon_i  = 
%beta_0 + %beta_1 · Price + 
left lbrace stack{ 
{%beta_2 + %beta_3 + %varepsilon_i  if ith person lives in urban are in the USA }  #
{%beta_2 + %varepsilon_i  if ith person lives in urban are outside the USA } # 
{%beta_3 + %varepsilon_i  if ith person lives in rural are in the USA } # 
{%varepsilon_i  if ith person lives in rural area outside the USA}
}  right rbrace "


# e
"H0 can be rejected for all except Urabn (p-value 0.936 > 5%)"

# f
summary(lm(Sales~Price + US, data = Carseats))
"Call:
lm(formula = Sales ~ Price + US, data = Carseats)

Residuals:
    Min      1Q  Median      3Q     Max 
-6.9269 -1.6286 -0.0574  1.5766  7.0515 

Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept) 13.03079    0.63098  20.652  < 2e-16 ***
Price       -0.05448    0.00523 -10.416  < 2e-16 ***
USYes        1.19964    0.25846   4.641 4.71e-06 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 2.469 on 397 degrees of freedom
Multiple R-squared:  0.2393,	Adjusted R-squared:  0.2354 
F-statistic: 62.43 on 2 and 397 DF,  p-value: < 2.2e-16"

"For US we choose the dummy variable:  
x_2i = left lbrace binom {1	if ith person lives in the USA} 
{0 if ith person does not live in the USA} right rbrace 


MOdel:
x_2i = left lbrace binom {1	if ith person lives in the USA} 
{0 if ith person does not live in the USA} right rbrace "

# g
"R^2 b: 0.2393
R^2 b:  0.2393
For both models R^2 is the same, and both p_values are almost 0.
That means that although the correlation is verified the fit is bad, 
because only 23 % of the variability of the Sales can be explained by the model."
