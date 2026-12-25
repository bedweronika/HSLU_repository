"Bloom, Han, and Liang (2024) explore the impact of hybrid working from home 
on employees in a Chinese technology company in 2021–2022. They ran an experiment 
in which employees with an odd-number birthday (born on the first, third, 
fifth and so on day of the month) were assigned to the treatment group. 
Members of the treatment group were allowed to work in hybrid mode. The dataset
lecture7_working_from_home.csv contains the experimental sample."
df <- read.csv('./Out_Data/lecture7_working_from_home.csv')
dim(df) # [1] 1612    5


"1. Look at the values of the outcome variable attrite_perc capturing whether 
individuals were still working for the firm after six months. "
smr <- df %>% group_by(treat) %>% summarise(attrite_perc_mean = mean(attrite_perc), attrite_perc_var = var(attrite_perc))
"# A tibble: 2 × 3
  treat attrite_perc_mean attrite_perc_var
  <int>             <dbl>            <dbl>
1     0              7.20             669.
2     1              4.80             457."


"2. Compute the treatment effect by comparing the mean of attrite_perc in the 
two groups. Is this a large effect?"
smr$attrite_perc_mean[2] - smr$attrite_perc_mean[1] # [1] -2.397142
# the effect is negative, and it is around 30% LOWER EFFECT


"3. Run a regression of attrite_perc on the treatment indicator treat. 
Is the point estimate statistically significant? "
summary(lm(attrite_perc~treat, df))
"Call:
lm(formula = attrite_perc ~ treat, data = df)

Residuals:
   Min     1Q Median     3Q    Max 
-7.195 -7.195 -4.798 -4.798 95.202 

Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)   7.1951     0.8299   8.670   <2e-16 ***
treat        -2.3971     1.1840  -2.025   0.0431 *  
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 23.77 on 1610 degrees of freedom
Multiple R-squared:  0.002539,	Adjusted R-squared:  0.00192 
F-statistic: 4.099 on 1 and 1610 DF,  p-value: 0.04307"
#  attrite_perc is  statistically significant in confidence interval 95%


"4. Repeat (3) for managers (role=1) and non-managers (role=0). 
Do you observe a differential effect? "
summary(lm(attrite_perc ~ treat, df %>% filter(role==1)))
"Call:
lm(formula = attrite_perc ~ treat, data = df %>% filter(role == 
    1))

Residuals:
   Min     1Q Median     3Q    Max 
-3.125 -3.125 -2.956 -2.956 97.044 

Coefficients:
            Estimate Std. Error t value Pr(>|t|)  
(Intercept)   2.9557     1.2077   2.447   0.0148 *
treat         0.1693     1.7322   0.098   0.9222  
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 17.21 on 393 degrees of freedom
Multiple R-squared:  2.432e-05,	Adjusted R-squared:  -0.00252 
F-statistic: 0.009557 on 1 and 393 DF,  p-value: 0.9222"
# attrite_perc is not statistically significant for managers

summary(lm(attrite_perc ~ treat, df %>% filter(role==0)))
"Call:
lm(formula = attrite_perc ~ treat, data = df %>% filter(role == 
    0))

Residuals:
   Min     1Q Median     3Q    Max 
-8.590 -8.590 -5.333 -5.333 94.667 

Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)    8.590      1.025   8.382   <2e-16 ***
treat         -3.257      1.460  -2.231   0.0259 *  
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 25.46 on 1215 degrees of freedom
Multiple R-squared:  0.00408,	Adjusted R-squared:  0.003261 
F-statistic: 4.978 on 1 and 1215 DF,  p-value: 0.02585"
# attrite_perc is  statistically significant for non managers with confidence interval 95%


"5. Look how the authors present the findings in their paper:
  How does this compare to your results?"
# the means and p-values are identical for all tests which we provided


"6. Look at further results: 
  How do you interpret them? Do they make sense?"
# the treatment effect under attrite_perc is statistically significant for women on CI 95% 
# is not significant for men

# the treatment effect under attrite_perc is statistically significant for 
# ppl wnich commute longer then 90 mins on CI 90% 

# AI: The treatment effect on attrition is statistically significant at the 10% level 
# for individuals whose commute is longer than 90 minutes (p = 0.0620).

  