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

xi <- c(120, 107, 110, 116, 114, 111, 113, 117, 114, 112)
yi <- c(110, 111, 107, 108, 110, 105, 107, 106, 111, 111)

"
a) They are unpaired, there is not connection between female jackals and male jackals
"

"
b) 
H0: miu_xi = miu_yi
HA: miu_xi <> miu_yi
"

"
c)
"
t.test(xi, yi, paired=FALSE, alternative="two.sided")


"Welch Two Sample t-test

data:  xi and yi
t = 3.4843, df = 14.894, p-value = 0.00336
alternative hypothesis: true difference in means is not equal to 0
95 percent confidence interval:
  1.861895 7.738105
sample estimates:
  mean of x mean of y 
113.4     108.6 
"
"
p-value is smaller then 0.05, we reject H0, the jaw leghts between male and female jackals are not the same 
"


"
d)
"
wilcox.test(xi, yi, paired=FALSE, alternative="two.sided")
"

	Wilcoxon rank sum exact test

data:  xi and yi
W = 87.5, p-value = 0.003063
alternative hypothesis: true location shift is not equal to 0
"
"
p-value is smaller then 0.05, we reject H0, the jaw leghts between male and female jackals are not the same 
"

"e)
We do not know the distribution, we should trust more Wilcoxon test"