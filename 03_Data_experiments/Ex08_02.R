"Amundson et al. (2017) conducted a clinical trial comparing three different 
treatments for pain management during knee surgery. The primary outcome was the 
maximum pain score reported one day after surgery, measured on a numerical rating 
scale from 0 to 10, with higher scores indicating more severe pain. The study 
included 150 participants. The data is in lecture8_painstudy.csv."
df <- read.csv('./Out_Data/lecture8_painstudy.csv.')
dim(df) # [1] 150   2


"1. Look at the distribution of the pain measure across groups.  What do you observe?"
library(ggplot2)
ggplot(df, aes(x=trt, y=pain, color=trt)) +
  geom_jitter(width = 0.2, height=0, size=2, alpha=0.7) + 
  stat_summary(fun=mean, geom="point", shape="-", size = 4, color = "black") +
  theme_bw()
# the patients from group C indicated the pain much lower then patients from groups A and B


"2. Calculate the group means"
df %>% group_by(trt) %>% summarize(pain_mean = mean(pain))
"# A tibble: 3 × 2
  trt   pain_mean
  <chr>     <dbl>
1 A          6.2 
2 B          7.32
3 C          3.64"
  
  
"3. You want to compare the impact of the three treatments using ANOVA. 
What are the null hypothesis and the alternative hypothesis? "
# H0: u_A = u_B = u_C
# HA: at lest 2 from 3 u are not equal


"4. Compute the ANOVA test statistics and perform a test at 
the 5% significance level. How do you interpret the results?"
summary(aov(pain ~ trt, df))
"             Df Sum Sq Mean Sq F value Pr(>F)    
trt           2  355.8   177.9   98.92 <2e-16 ***
Residuals   147  264.4     1.8                   
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1"
# we reject H0 because p < 0.05


"5. Compare the mean effects of the treatments using three t-tests 
(A vs. B, A vs. C, and B vs. C), applying the adjusted α ∗ for tests 
at the 5% significance level. What do these results mean? "
t.test(pain~trt, df %>% filter(trt %in% c('A', 'B')))
"	Welch Two Sample t-test

data:  pain by trt
t = -4.4836, df = 95.809, p-value = 2.036e-05
alternative hypothesis: true difference in means between group A and group B is not equal to 0
95 percent confidence interval:
 -1.6158616 -0.6241384
sample estimates:
mean in group A mean in group B 
           6.20            7.32 
"

t.test(pain~trt, df %>% filter(trt %in% c('A', 'C')))
"	Welch Two Sample t-test

data:  pain by trt
t = 8.9708, df = 96.657, p-value = 2.296e-14
alternative hypothesis: true difference in means between group A and group C is not equal to 0
95 percent confidence interval:
 1.993592 3.126408
sample estimates:
mean in group A mean in group C 
           6.20            3.64 "

t.test(pain~trt, df %>% filter(trt %in% c('B', 'C')))
"	Welch Two Sample t-test

data:  pain by trt
t = 13.715, df = 91.597, p-value < 2.2e-16
alternative hypothesis: true difference in means between group B and group C is not equal to 0
95 percent confidence interval:
 3.147046 4.212954
sample estimates:
mean in group B mean in group C 
           7.32            3.64"

alfa_star <- 0.05/(3*(3-1)/2)
alfa_star # 0.01666667 -> alpha <- 1.6%
# H0 is rejected in each case wbecashe everhere p_val < alpha_star (1.6%)

