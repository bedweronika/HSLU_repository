"A research team is interested in estimating the impact of incentives and 
reminders on vaccination against the seasonal flu. The individual level data 
is in lecture9_vaccination.csv."
df <- read.csv('./Out_Data/lecture9_vaccination.csv')
dim(df) # [1] 1034    5


"1. Calculate the mean effect for both treatments. How do you interpret them?"
D_incentive_mean <- df %>% group_by(D_incentive) %>% summarise(Vaccinated_mean = mean(Vaccinated))
D_reminder_mean <- df %>% group_by(D_reminder) %>% summarise(Vaccinated_mean = mean(Vaccinated))

D_incentive_mean$Vaccinated_mean[2] - D_incentive_mean$Vaccinated_mean[1] # [1] 0.3694391
D_reminder_mean$Vaccinated_mean[2] - D_reminder_mean$Vaccinated_mean[1] # [1] 0.1102515


"2. Perform the following regression of the long model:"
summary(lm(Vaccinated ~ D_incentive*D_reminder, data=df)) 
"Call:
lm(formula = Vaccinated ~ D_incentive * D_reminder, data = df)

Residuals:
    Min      1Q  Median      3Q     Max 
-0.8821  0.0000  0.1179  0.3726  0.4882 

Coefficients:
                       Estimate Std. Error t value Pr(>|t|)    
(Intercept)            0.511811   0.024127  21.213  < 2e-16 ***
D_incentive            0.370318   0.033828  10.947  < 2e-16 ***
D_reminder             0.115565   0.033828   3.416  0.00066 ***
D_incentive:D_reminder 0.002305   0.047840   0.048  0.96158    
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 0.3845 on 1030 degrees of freedom
Multiple R-squared:  0.2031,	Adjusted R-squared:  0.2007 
F-statistic: 87.48 on 3 and 1030 DF,  p-value: < 2.2e-16
"
        
"3. Which coefficients are the mean effects? "
# The baseline vaccination probability is 51.1%
# incentive's probability is 37% (if reminder is constant) which gives 88.1%
# remainder's probability is 11.2% (if incentive is constant) which gives 62.7%


"4. Is there a positive interaction term between giving the incentive 
and providing a reminder? Is it significant? "
# interaction coefficient is alsmodt 0, and p_val is 0.96 it is not statisticly significiant


"5. Use the following command to generate an interaction plot:" 
interaction.plot(x.factor=df$D_incentive, trace.factor=df$D_reminder, 
                 response=df$Vaccinated, type="l", xlab="Incentive treatment", 
                 trace.label="Reminder treatment", ylab="Vaccinated") 


"6. How do you interpret the interaction plot? Is there a relationship to 
the regression model?""
# solid line coresponds to vaccination reminder
# dotted line corresponds to no vaccination reminder
