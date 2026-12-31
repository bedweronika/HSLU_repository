"
Problem 7.3
The following table shows the jaw lengths of 10 male and 10 female golden jackals:
Male xi 120 107 110 116 114 111 113 117 114 112
Female yj 110 111 107 108 110 105 107 106 111 111
We want to investigate whether the male and female jackals have different jaw lengths.

(∗∗) a) Are the samples paired or unpaired? Justify your answer.
(∗) b) Formulate null and alternative hypothesis.
(∗∗) c) Perform a t-test with the help of R. Interpret the p-value and the resulting test
decision.
d) Perform a Wilcoxon test with the help of R. Again, interpret the p-value and make
the test decision.
e) If the results of the two tests are different, which one would you rather trust?
Why?
"
# Read in dataset
jackals <- read.table(file="./Problem_07files/jackals.txt", header=TRUE)
"
a) They are unpaired, there is not connection between female jackals and male jackals
"

"
b) 
H0: length of the jaws for males is the same like for female  miu_xi = miu_yi
HA: length of the jaws is diffentef for male and female  miu_xi <> miu_yi
"

"
c)
"
t.test(jackals$M, jackals$W, paired=FALSE, alternative="two.sided")

"	Welch Two Sample t-test

data:  jackals$M and jackals$W
t = 3.4843, df = 14.894, p-value = 0.00336
alternative hypothesis: true difference in means is not equal to 0
95 percent confidence interval:
 1.861895 7.738105
sample estimates:
mean of x mean of y 
    113.4     108.6 "

"p value = 0.003, if we assume the significant level is equal to 1%, we reject 
the null hypothesis, the difference is statistically significant (p ≈ 0,003)"

# d)
wilcox.test(jackals$M, jackals$W, paired=FALSE, alternative="two.sided")
"Wilcoxon rank sum exact test

data:  jackals$M and jackals$W
W = 87.5, p-value = 0.003063
alternative hypothesis: true location shift is not equal to 0"
"p- value = 0.003, if we assume that significant level is 1%, we reject the null 
hypothesis and the rejection is strongly significant"

"e)
Here both tests agree (p ≈ 0,003), so the conclusion does not depend on the test. 
If they disagreed, I would prefer Wilcoxon when normality or equal variances are 
doubtful (small n = 10, outliers, skew), and t-test when the distributions are 
roughly normal — the t-test is more powerful then, so with n = 10 it can detect 
a difference Wilcoxon misses. The t-test's robustness to moderate non-normality 
is limited at n = 10, which is why Wilcoxon is the safer default here. "