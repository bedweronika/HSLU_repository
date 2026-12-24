"4. Load the dataset lecture2_math.csv. Explore whether there is a
difference in the number of countries visited in the last 12 months
(countries) for men and women (gender)."

df <- read.csv('./Out_Data/lecture2_math.csv')
head(df)
"  id gender math_points gym_visits countries class_rating
1  1   male       130.1         10         4    very good
2  2 female       100.5          2         7          bad
3  3 female        90.9          0         1       medium
4  4 female       141.7         14         5         good
5  5   male       120.5         12         1     very bad
6  6 female        92.8          0         9       medium"

max(df[c('countries')])    # [1] 10
min(df[c('countries')])    # [1] 0


library(janitor)    ## execute install.packages("janitor", dependencies=TRUE)
library(tidyverse)    ## execute install.packages("tidyverse", dependencies=TRUE)

df_cont_gen <- df %>% group_by(gender) %>% summarize(countries_mean=mean(countries))
df_cont_gen
"# A tibble: 2 × 2
  gender countries_mean
  <chr>           <dbl>
1 female           4.29
2 male             3.59"

"5. What is the drawback of using a scatter plot in the example
above? What does it hide?"
ggplot(data=df, aes(x=gender, y=countries)) + geom_point() + theme_bw()
# scatter plot does not show numerical data for our case

"6. Do the number of gym visits in the last month (gym_visits)
differ by gender?"
df_gym_gend <- df %>%  filter(gym_visits > 0) %>% group_by(gender) %>% summarize(gym_visits_mean=mean(gym_visits))
df_gym_gend
"# A tibble: 2 × 2
  gender gym_visits_mean
  <chr>            <dbl>
1 female           12.2 
2 male              9.78"

"7. Look at a scatter plot between the number of countries visited
(countries) and academic performance (math_points)."
plot(df$countries, df$math_points)
# I do not see any relationship between the observations

"8. Look at a scatter plot between the number of gym visits
(gym_visits) and academic performance (math_points)."
plot(df$gym_visits, df$math_points)
# there is a relationship between gymvisits and math points

