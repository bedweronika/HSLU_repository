"
Problem 7.5
In the year 2013, within the framework of a international cooperation under the leadership of EAWAG in Dübendorf, concentrations of illegal substances in waste water
from 42 European cities during one week were investigated (Ort C. et all, Spatial differences and temporal changes in illicit drug use in Europe quantified by wastewater analysis,
                                                           Addiction 2014 Aug).
The median concentrations of ecstasy (MDMA) in waste water were measured on 7
consecutive days (6-12 March) in addition to other substances. On the basis of this
study, a widely read Swiss free newspaper stated that a lot more drugs are consumed
in Zurich than elsewhere.
The following table shows for the cities of Zurich and Basel the quantities of MDMA
that were extracted on the days of the week - the values can be found in the file mdma.txt.
The values are in mg per 1000 inhabitants per day.
Weekdays Wed Thu Fri Sat Sun Mon Tue
Zurich 16.3 12.7 14.0 53.3 117 62.6 27.6
Basel 10.4 8.91 11.7 29.9 46.3 25.0 29.4
Assume that the daily differences Di between the quantities of MDMA extracted per
thousand inhabitants in the wastewater of Zurich and Basel are independently normally distributed with expected value µD and standard deviation σD.
Hint:
  ... <- read.table('...', header = TRUE)
(∗∗) a) Estimate (calculate) from the data the mean and standard deviation of the differences, i.e. µbD and bσD.
(∗) b) Are the samples paired or unpaired? Justify your answer.
(∗) c) Formulate the null hypothesis and the alternative hypothesis if you want to check
the statement of the said free newspaper.
(∗∗) d) Perform a statistical test with the help of R on the significance level 5 %, assuming
that the data are normally distributed. What is your test decision?
  (∗∗) e) Specify the 95 % confidence interval for the differences Di (using R).
How do you interpret this confidence interval?
  (∗∗) f) Now perform a statistical test with the help of R at significance level of 5 %, assuming that the data are not normally distributed. What is your conclusion?
"

"a) "
df <- read.table("./Problem_07files/mdma.txt", header = TRUE)
df

d <- df$Zurich - df$Basel
mean(d)  # [1] 20.27
sd(d)    # [1] 26.2723


"b) They are unpaired samples, the merurments were made in 2 diffrent location, 
we do not know if the mesure devices were the same"


"c) 
H0: d = 0   The daily difference between Zurich and Basel is equal 0
HA: d <> 0  The daily difference between Zurich and Basel is not equal 0
"


"d)"
t.test(d, paired = FALSE)
"	One Sample t-test

data:  d
t = 2.0413, df = 6, p-value = 0.08729
alternative hypothesis: true mean is not equal to 0
95 percent confidence interval:
 -4.027829 44.567829
sample estimates:
mean of x 
    20.27 "
"p-value is bigger then 0.05, we do not reject null hypothesis, so statisticly theres is not significant differecne between Zurich and Basel mdma mearurements"


"e) the  95%  confidence interval is equal [-4.027829, 44.567829] which means the border values are -4.03 on the left and 44.57 on the right site"


"f) estimated mean equal 20.27 is containted in confidence interval"
wilcox.test(d, paired = FALSE, conf.level = 0.95)
