"You are interested in exploring three components of a weight loss intervention: 
A. Keeping a food diary, 
B. Increasing activity, 
C. Home visit. 
You investigate all eight (23 ) combinations of conditions. The dataset 
lecture9_weight_loss.csv includes the variable weight loss (y). It measures 
the weight after the intervention minus the weight before 
the intervention (in kg). Notation is such that the control condition is denoted 
as −1."
df <- read.csv('./Out_Data/lecture9_weight_loss.csv')
dim(df) # [1] 800   5


"1. Calculate the mean effect of each of the treatments."
A_mean <- df %>% group_by(A) %>% summarise(y_mean = mean(y))
B_mean <- df %>% group_by(B) %>% summarise(y_mean = mean(y))
C_mean <- df %>% group_by(C) %>% summarise(y_mean = mean(y))

A_mean$y_mean[2] - A_mean$y_mean[1] # [1] 0.4554145
B_mean$y_mean[2] - B_mean$y_mean[1] # [1] -1.892005
C_mean$y_mean[2] - C_mean$y_mean[1] # [1] 0.5768074


"2. Perform the following regression of the long model"
summary(lm(y ~ factor(A) * factor(B) * factor(C), data = df))
"Call:
lm(formula = y ~ factor(A) * factor(B) * factor(C), data = df)

Residuals:
    Min      1Q  Median      3Q     Max 
-3.3880 -0.6415 -0.0145  0.6127  3.2177 

Coefficients:
                                 Estimate Std. Error t value Pr(>|t|)    
(Intercept)                       0.94324    0.10015   9.418  < 2e-16 ***
factor(A)1                        0.03498    0.14163   0.247  0.80501    
factor(B)1                       -1.08863    0.14163  -7.686 4.48e-14 ***
factor(C)1                        0.89800    0.14163   6.340 3.85e-10 ***
factor(A)1:factor(B)1            -0.37744    0.20030  -1.884  0.05988 .  
factor(A)1:factor(C)1             0.58690    0.20030   2.930  0.00349 ** 
factor(B)1:factor(C)1            -1.86071    0.20030  -9.290  < 2e-16 ***
factor(A)1:factor(B)1:factor(C)1  1.26283    0.28327   4.458 9.46e-06 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 1.001 on 792 degrees of freedom
Multiple R-squared:  0.5565,	Adjusted R-squared:  0.5526 
F-statistic:   142 on 7 and 792 DF,  p-value: < 2.2e-16"


"3. How do you interpret the coefficients of the regression?"
# intercept is 0.94
# A is not statistically significant
# B, A*B, B*C have negative slope coefficient