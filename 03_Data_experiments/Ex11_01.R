"You want to conduct a study on how higher income affects work performance among 
cashiers. In an experiment, you randomly add 1000 Swiss Francs to the earnings 
of individuals in the experimental group, but not to those in the control group. 
You measure performance by the number of items scanned in an hour. The standard 
deviation of the outcome is 100, and you expect a treatment effect of about 20."


"1. What is Cohen’s D?"
Cohen_D <- 20/100
Cohen_D


"2. Perform a power calculation of β = 0.2 (power=0.8) for a two-sided test with 
α = 0.05 using the command power.t.student from the library pwrss. "
#install.packages('pwrss')
library(pwrss)
power.t.student(d = 0.2, power=0.8, alternative = "two.sided", alpha = 0.05)
"+--------------------------------------------------+
|             SAMPLE SIZE CALCULATION              |
+--------------------------------------------------+

Student's T-Test (Independent Samples)

----------------------------------------------------
Hypotheses
----------------------------------------------------
  H0 (Null)        : d - null.d  = 0
  H1 (Alternative) : d - null.d != 0

----------------------------------------------------
Results
----------------------------------------------------
  Effect Size (d)      = 0.200 (vs. null.d = 0)
  Sample Size          = 394 and 394  <<
  Type 1 Error (alpha) = 0.050
  Type 2 Error (beta)  = 0.199
  Statistical Power    = 0.801"


"3. Repeat (2) for a power of 0.9 and 0.95. What do you observe?"
power.t.student(d = 0.2, power=0.9, alternative = "two.sided", alpha = 0.05)
"+--------------------------------------------------+
|             SAMPLE SIZE CALCULATION              |
+--------------------------------------------------+

Student's T-Test (Independent Samples)

----------------------------------------------------
Hypotheses
----------------------------------------------------
  H0 (Null)        : d - null.d  = 0
  H1 (Alternative) : d - null.d != 0

----------------------------------------------------
Results
----------------------------------------------------
  Effect Size (d)      = 0.200 (vs. null.d = 0)
  Sample Size          = 527 and 527  <<
  Type 1 Error (alpha) = 0.050
  Type 2 Error (beta)  = 0.100
  Statistical Power    = 0.900"

power.t.student(d = 0.2, power=0.95, alternative = "two.sided", alpha = 0.05)
"+--------------------------------------------------+
|             SAMPLE SIZE CALCULATION              |
+--------------------------------------------------+

Student's T-Test (Independent Samples)

----------------------------------------------------
Hypotheses
----------------------------------------------------
  H0 (Null)        : d - null.d  = 0
  H1 (Alternative) : d - null.d != 0

----------------------------------------------------
Results
----------------------------------------------------
  Effect Size (d)      = 0.200 (vs. null.d = 0)
  Sample Size          = 651 and 651  <<
  Type 1 Error (alpha) = 0.050
  Type 2 Error (beta)  = 0.050
  Statistical Power    = 0.950"
# smaple size increased
# type 1 error is the same (alpha is the same)
# type 2 error decreased (beta increased - becasue of Statistical power)


"4. Repeat (2) with a power of 0.8 and α = 0.01. "
power.t.student(d = 0.2, power=0.8, alternative = "two.sided", alpha = 0.01)
"+--------------------------------------------------+
|             SAMPLE SIZE CALCULATION              |
+--------------------------------------------------+

Student's T-Test (Independent Samples)

----------------------------------------------------
Hypotheses
----------------------------------------------------
  H0 (Null)        : d - null.d  = 0
  H1 (Alternative) : d - null.d != 0

----------------------------------------------------
Results
----------------------------------------------------
  Effect Size (d)      = 0.200 (vs. null.d = 0)
  Sample Size          = 586 and 586  <<
  Type 1 Error (alpha) = 0.010
  Type 2 Error (beta)  = 0.200
  Statistical Power    = 0.800"


"5. You conducted the experiments and have stored the results in 
lecture11_income_performance.csv. What treatment effect do you estimate? "
df <- read.csv('./Out_Data/lecture11_income_performance.csv')
dim(df) # [1] 500   3
summary(lm(Y~D, df))
"Call:
lm(formula = Y ~ D, data = df)

Residuals:
    Min      1Q  Median      3Q     Max 
-164.24  -94.24   -1.90   88.10  168.10 

Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)  834.240      6.289 132.656   <2e-16 ***
D             17.660      8.894   1.986   0.0476 *  
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 99.43 on 498 degrees of freedom
Multiple R-squared:  0.007855,	Adjusted R-squared:  0.005863 
F-statistic: 3.943 on 1 and 498 DF,  p-value: 0.04762"