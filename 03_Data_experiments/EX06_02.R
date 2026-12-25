"You have randomized a treatment and now you explore the balance of covariates 
between the treatment and control group. The dataset lecture6_balance_table.csv 
contains the treatment variable and 50 covariates (X1 to X50)."
df <- read.csv('./Out_Data/lecture6_balance_table.csv')
dim(df) # [1] 1246   52


"1. Perform a t-test for the covariate X1 using the following command 
t.test(X1 ~ treatment, data = df_balance) 
How do you interpret the result? 
Do you have to reject your research design based on those results?"
t_test1 <- t.test(X1 ~ treatment, data = df)
t_test1
# mean for control group: 0.08, mean for treated group 0.46
# CI for 95% is: -0.58 -0.34
# t-value = -7.67,  p-value = almost 0, degreed of freedom 1236.7 (Welch) (classical df = n-2 ~ 1244)
# I reject null hypothesis


"2. Save the t-test as an object (t_test1) and then try to find where 
the means of the groups (0.0079 and 0.4645) and the 
p-value (0.00000000000003) are stored. You can use View(t_test1) 
to find those."
View(t_test1)


"3. Use the packages crosstable and flextable to create a balance table:
library(crosstable)
library(flextable)
my_table <- crosstable(df_balance %>% select(-id), by='treatment', test=TRUE, unique_numeric = 1, funs=c(mean=mean, 'std error'=sd)) %>% as_flextable() 
print(my_table)"
# install.packages("crosstable")
# install.packages("flextable")
library(crosstable)
library(flextable)
library(dplyr)
my_table <- crosstable(df %>% 
                       select(-id),
                       by="treatment", 
                       test=TRUE, 
                       unique_numeric = 1,
                       funs=c(mean=mean, "std error"=sd)) %>% as_flextable()
print(my_table)


"4. Calculate the rejection rates at the 10% and at the 5% significance level. 
Did your randomization work? "
df_my_table <- crosstable(df %>% 
                         select(-id),
                       by="treatment", 
                       test=TRUE, 
                       unique_numeric = 1,
                       funs=c(mean=mean, "std error"=sd))
library(stringr)
ptxt <- as.character(df_my_table$test)
pvals <- str_match(ptxt, "p value:\\s*<?\\s*([0-9.eE-]+)")[, 2] |> as.numeric()
pvals[grepl("<", ptxt)] <- 0
length(pvals[pvals <= 0.10])*100/50 # 8
length(pvals[pvals <= 0.05])*100/50 # 4


