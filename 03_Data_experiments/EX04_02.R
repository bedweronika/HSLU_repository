"You are interested in the impact of years of schooling on earnings."


"# 1. What could be confounders of this relationship?
Z: faimily status
D: years of schooling
Y: earnings"


"2. Load the dataset lecture4_schooling_earnings.csv and look at a
scatter plot between years of schooling and earnings. What do you
observe?"
df <- read.csv('./Out_Data/lecture4_schooling_earnings.csv')
plot(df$years_schooling, df$earnings)
# the scatter plot has linear trend 


"3. Based on the graph, what slope of the regression curve do you expect?
for 7k earining -> we need to learn 16 years
7000/17 = 411 "


"4. Regress earnings on years of schooling using the following command:
summary(lm(earnings~years_schooling,data=df_schooling))
How does this compare to your guess in (3)?"
summary(lm(earnings~years_schooling,data=df))
# slope: 339  intercept: 1706
# the earnings for schooling=0 is 1709, and for each 1 year of school we will earn 339 more
# do for 16 years of school is 1706+339*16 = 7130


" 5. Now, let us assume we have a measure for motivation that you can
control for in the regression using the following command:
summary(lm(earnings~years_schooling+motivation,
data=df_schooling))
How do the results change? Was your estimate in (4) biased? If yes,
was it rather an upward or a downward bias?"
summary(lm(earnings~years_schooling+motivation, data=df))
# the  earnings for schooling=0 and motivation=0 is  1500
# and each 1 year of school we will earn 150 more if motivation is constant
# and each motivation point we will earn more 200 if schooling  is constant
" impact of yeard of schooling will increase the salary to about 150 CHF 
and motivation coefficient is 200 CHF.
The estimate in suffered from an upward bias."
# How do the results change?   the base decrease to 1500, schooling decrees to 150, motivation is +200
# Was your estimate in (4) biased?   The coefficient for schooling in 4 was 339 so year, was biased. 
# If yes, was it rather an upward or a downward bias?"  4. schooling cooficient was 339, 5. schooling coefficient is 150 so was biased upward
