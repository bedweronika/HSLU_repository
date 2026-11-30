"
Problem 7.4
A U.S. magazine, Consumer Reports, conducted an investigation into the calorie and
salt content of various hot dog brands. There were three different types of hot dogs:
beef, “meat” (beef, pork, mixed poultry) and poultry.
The results below list the calorie content of different brands of beef and poultry hot
dogs.
Beef hot dog:
186, 181, 176, 149, 184, 190, 158, 139, 175, 148, 152, 111, 141, 153, 190, 157, 131, 149, 135, 132
Poultry hot dog:
129, 132, 102, 106, 94, 102, 87, 99, 170, 113, 135, 142, 86, 143, 152, 146, 144

Do the two types of hot dog have a significantly different calorie content? We answer
this question with a hypothesis test.
(∗) a) Is it a paired or unpaired test? Justify your answer.
(∗∗) b) Is it a one- or two-sided test? Justify your answer.
(∗) c) Formulate null and alternative hypothesis.
(∗) d) Calculate the means of the two datasets. What is your assumption?
(∗∗) e) Which test would you choose, a t-test or Wilcoxon-test? Justify your answer.
(∗∗) f) Perform the corresponding test with R. Interpret the p-value.
"


"a) The are upaired samples, the size of groups is diffrent"

"b) two-side samples - we want to know the diffent"

"c) 
H0: miu_hb = miu_hp   no diffrence in calories
HA: miu_hb <> miu_hp  diffrecnce in calories"

"d) "
hb <- c(186, 181, 176, 149, 184, 190, 158, 139, 175, 148, 152, 111, 141, 153, 190, 157, 131, 149, 135, 132)
hp <- c(129, 132, 102, 106, 94, 102, 87, 99, 170, 113, 135, 142, 86, 143, 152, 146, 144)

mean(hb)  # [1] 156.85
mean(hp)  # [1] 122.4706
" the mean of callories for beef is bigger then poultry"

"e) We do not know the disribution, we should provide Wilcoxon test"

"f)"
wilcox.test(hb, hp, paired = FALSE, alternative = "two.sided")


"Wilcoxon rank sum exact test

data:  hb and hp
W = 285.5, p-value = 0.0002291
alternative hypothesis: true location shift is not equal to 0"
"p-value is less then 0.05 we reject null hyphothesis, there is the diffrence 
between calories in beef hotdog and poultry hotdog"



