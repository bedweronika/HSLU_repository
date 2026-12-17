"
You are interested in the impact of years of schooling on earnings.
"

# 1. What could be confounders of this relationship?
"
Z: faimily status
D: years of schooling
Y: earnings
"

"
2. Load the dataset lecture4_schooling_earnings.csv and look at a
scatter plot between years of schooling and earnings. What do you
observe?
"
df <- read.csv('./Out_Data/lecture4_schooling_earnings.csv')
plot(df$years_schooling, df$earnings)
# the scatter plot has linear trend 

"
3. Based on the graph, what slope of the regression curve do you expect?

for 7k earining -> we need to learn 16 years
7000/17 = 411 
"

"
4. Regress earnings on years of schooling using the following command:
summary(lm(earnings~years_schooling,data=df_schooling))
How does this compare to your guess in (3)?
"
summary(lm(earnings~years_schooling,data=df))
"
slope: 339
intercept: 1706
"

"
5. Now, let us assume we have a measure for motivation that you can
control for in the regression using the following command:
summary(lm(earnings~years_schooling+motivation,
data=df_schooling))
How do the results change? Was your estimate in (4) biased? If yes,
was it rather an upward or a downward bias?
"
summary(lm(earnings~years_schooling+motivation,
           data=df))
" impoact of yeard of schooling will increase the salary to about 150 CHF 
and motivation coefficient is 200 CHF.
The estimate in suffered from an upward bias."