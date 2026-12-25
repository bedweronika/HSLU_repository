"You are interested in the impact of a high restaurant rating on revenues and 
you conduct an experiment in which you randomize the binary rating variable 
(1= high rating, 0= low rating). We have the following table of eight observations:"


"1. Randomly assign the treatment using the Bernoulli assignment (simple_ra 
command from the randomizr package). "
library(randomizr)
simple_ra(N = 8, prob=0.5)  # [1] 1 0 1 1 1 1 1 0


"2. Randomly assign the treatment using the completely randomized design 
(complete_ra command).We observe an indicator for high quality (Xi) as a covariate."
library(randomizr)
set.seed(1235)
simple_ra(N = 8, prob=0.5)  # [1] 0 1 0 1 1 0 1 1


"3. Use the stratified randomization for Xi to assign the treatment to our eight 
units. You can use the command strata_rs and the dataset 
lecture11_ratings_revenues.csv for this. "
df <- read.csv('./Out_Data/lecture11_ratings_revenues.csv')
df
"   Restaurant High_Quality Y_0 Y_1
1        Mensa            0   5   7
2        Kebab            0   4   4
3   PizzaStore            1   6   7
5     Montagna            1   7   8
6      Palazzo            1   9  11
7     DesAlpes            0   8   9
8 MadissonBlue            0   4   8"

strata_rs(strata = df$High_Quality) # [1] 1 0 1 0 0 1 0 1


"4. What is the advantage of the stratified randomization compared to the other 
schemes, particularly when having a small number of observations? "
"Description
strata_rs draws a sample separately within each of several groups (strata) 
defined by covariates, using complete random sampling inside every stratum. 
For example, 50 of 100 men and 75 of 200 women might be sampled. Stratifying 
guarantees how much of the sample comes from each group, which keeps small 
groups from being underrepresented by chance."