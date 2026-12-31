"The body temperature of 10 patients is measured at the time of administration of a drug
(T1) and 2 hours later (T2). The aim is to test with a hypothesis test whether this drug
has a fever-lowering effect.
Patient-Nr. 1 2 3 4 5 6 7 8 9 10
Temp. 1 in ◦C 39.1 39.3 38.9 40.6 39.5 38.4 38.6 39.0 38.6 39.2
Temp. 2 in ◦C 38.1 38.3 38.8 37.8 38.2 37.3 37.6 37.8 37.4 38.1
a) Is it a paired or unpaired test? Justify your answer.(∗)
b) Is it a one- or two-sided test? Justify your answer.(∗∗)
c) Formulate the null and alternative hypothesis.(∗)
d) Assume that the data are normally distributed. Which test do you choose? Carry(∗∗)
out the test with R at significance level 5 %. What is your conclusion?
e) If we cannot assume that the data are normally distributed, which test do you(∗∗)
choose? Perform this at significance level 5 %.
f) Explain the difference of the p-values in subtasks d) and e)"

"a) That is parried test, because the temperature measurement are taken under 
the same patient after getting the drug and 2 h"

"b) One side test, we want to check if the drugs are positive effect on the fever lowering"

"c) H0: the average temperature after taking the drugs by patients is the same like average temperature 2 h after  
%mu_{teperature after drug} = %mu_{temperature 2 h after}
HA: the average temperature after taking the drugs by patients is higher then average temperature 2 h after  
%mu_{teperature after drug} > %mu_{temperature 2 h after}
"

# d
temp_1 = c(39.1, 39.3, 38.9, 40.6, 39.5, 38.4, 38.6, 39.0, 38.6, 39.2)
temp_2 = c(38.1, 38.3, 38.8, 37.8, 38.2, 37.3, 37.6, 37.8, 37.4, 38.1)

t.test(temp_1, temp_2, paired=T, alternative = "greater")
"	Paired t-test

data:  temp_1 and temp_2
t = 5.6569, df = 9, p-value = 0.0001554
alternative hypothesis: true mean difference is greater than 0
95 percent confidence interval:
 0.7976252       Inf
sample estimates:
mean difference 
           1.18  "
# p-val = 0.00015, significant level is 5%, so we reject null hypothesis, the fact that drugs has a fever-lowering effect is strongly significant.

# e
wilcox.test(temp_1, temp_2, paired=T, alternative = "greater")
"
	Wilcoxon signed rank exact test

data:  temp_1 and temp_2
V = 55, p-value = 0.0009766
alternative hypothesis: true location shift is greater than 0
"

"f)
p_value in t-test: 		0.0001554
p_value in wilcoxon test: 	0.0009766

Both tests say the same thing: the drug works. Wilcoxon's p-value is bigger, 
but that's not because its answer is worse. Wilcoxon throws away the exact 
numbers and only looks at their order (which patient dropped more, which less). 
It keeps less information, so it is weaker at spotting a real effect.
Here n = 10, and with only 10 patients the smallest p-value Wilcoxon can ever 
give is 1/1024 ≈ 0.001 — and that's exactly what we got. So Wilcoxon simply hit 
its limit. Same conclusion, just a bigger p. And if the data were skewed, 
it would be the t-test p-value we shouldn't trust. 
However, the t-test suggests that it is more “precise”. This is true, but only if the
data are normally distributed, which is often not known."