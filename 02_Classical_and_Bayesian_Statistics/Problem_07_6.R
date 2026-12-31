"Problem 7.6
(Continuation of Problem 2.3)
From our own experience, we have the impression that in married couples the husband
tends to be older than his wife. Now we want to examine with a hypothesis test whether
this is the case.
The data set husband_wife.csv contains the values of height and age for men and women
of 170 British married couples. The height of husbands and wives is given in cm and
the age in years.

In Problem 2.3, we have already seen the box plot for the age difference of the married
couples.

In about 50 % of the married couples the age difference is between 0 and about 5 years.
In about 25 % of the married couples the wife is older than the husband. Our assumption seems to be correct, but the question still remains whether the difference is statistically significant.
a) We want to investigate our assumption that husbands are more likely to be older
their wives with a hypothesis test.
  (∗) i) Do you choose a paired or unpaired test? Justify your answer.
  (∗) ii) Do you choose a one- or two-sided test? Justify your answer.
  (∗∗) iii) We assume normal distribution of the data. Carry out a hypothesis test at a
  significance level of 5 %.
  Formulate the null and alternative hypothesis and perform the test and make
  the test decision.
  Make the test decision with the confidence interval.
  iv) If you do not assume a normal distribution, which test do you choose? Carry
  out this test and interpret the result.
b) We are studying the differences in height between women and men. In general,
men are larger than women. In England, according to Wikipedia, men are on
average 13 cm taller than women.
  (∗) i) Which test is appropriate here (one- or two-sided, paired or unpaired)? Justify your answer.
  (∗) ii) Formulate the null and alternative hypothesis.
  (∗∗) iii) Is the statement that on average the men are 13 cm taller than the women
  statistically significantly refuted by our data set at a significance level of 5 %?
  Perform the test and interpret the result. We assume that the body heights
  are normally distributed.
  Make the test decision with the confidence interval.
"

mf <- read.csv("./Problem_07files/husband_wife.csv")
diff <- mf$age.husband - mf$age.wife  # mf$age.husband is equivalent to mf[, 'age.husband']
diff

boxplot(diff, col = 'orange')

"a) 
    i) paired - there are the groups of data for wife and husband, the sizes of the grous are the same
    ii) one_side - we want ro check if husband are older then wifes
    iii) H0: diff = 0
         HA: diff <> 0"

    t.test(diff)

"
	One Sample t-test

data:  diff
t = 7.1518, df = 169, p-value = 2.474e-11
alternative hypothesis: true mean is not equal to 0
95 percent confidence interval:
 1.618286 2.852302
sample estimates:
mean of x 
 2.235294 
"
"
p-value < 0.05, we reject null hipothesis and assume that 
statistically there is siginificant  diffrence in the age between husbands and wifes.
conficenve interval is [1.618286, 2.852302] and estimated mean 2.235294 
"

"   IV) "
wilcox.test(diff)
"
	Wilcoxon signed rank test with continuity correction

data:  diff
V = 9460, p-value = 3.977e-12
alternative hypothesis: true location is not equal to 0
"
"p-value < 0.05, we reject null hipothesis"


"b) 
    I) unpaired - there is no any connection between tested women and men
        onesife - we want to check if men are higer then women
    II) H0: The differences between the height of husband and wife is equal 13 
        HA:  The differences between the height of husband and wife is not equal 13  
    III) 
"
diff_height <- mf$height.husband - mf$height.wife
t.test(diff_height-13)
"
	One Sample t-test

data:  diff_height - 13
t = -0.76053, df = 169, p-value = 0.448
alternative hypothesis: true mean is not equal to 0
95 percent confidence interval:
 -1.5863407  0.7039878
sample estimates:
 mean of x 
-0.441176"
