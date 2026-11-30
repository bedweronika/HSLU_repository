"
Problem 7.2
Two depth gauges measure the following values for the depth of lakes at 9 different
locations:
Gauge A 120 265 157 187 219 288 156 205 163
Gauge B 127 281 160 185 220 298 167 203 171
We assume that the measurements are normally distributed.
Earlier studies show that gauge B systematically measures larger values than gauge
A. Do the readings confirm this assumption or is a random fluctuation plausible as an
explanation?
(∗∗) a) Are the samples paired or independent?
(∗∗) b) Do we perform a one- or two-sided test? Justify your answer.
(∗∗) c) Perform a t-test at significance level of α = 0.05. Formulate explicitly the model
assumptions, the null hypothesis, the alternative hypothesis, and the test result.
"


"
a) they are PAIRED SAMPLES, the lakes aere merured by 2 diffrent gauges
"

"
b) One-Side test: we want to see if Gauge B gives larger values
"

"
c)
"
A <- c(120, 265, 157, 187, 219, 288, 156, 205, 163)
B <- c(127, 281, 160, 185, 220, 298, 167, 203, 171)

t.test(A, B, paired=TRUE, alternative = "less")

"
	Paired t-test

data:  A and B
t = -2.7955, df = 8, p-value = 0.01168
alternative hypothesis: true mean difference is less than 0
95 percent confidence interval:
     -Inf -1.93449
sample estimates:
mean difference 
      -5.777778 
"

"p-value is less then 0.05, we reject H0, The gauge B produces statistically 
significantly larger values then gauge A"
