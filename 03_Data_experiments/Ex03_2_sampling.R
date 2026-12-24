df <- read.csv("./Out_Data/lecture3_survey.csv")
head(df)

'1. What is the mean value of support for this referendum in the
population?'
mean(df$support)   #  [1] 0.5984

'2. You want to draw a simple random sample of 1,000 individuals
from the population and conduct a survey about their responses.
Use the command simple_ra(N = N, prob=0.01) from the
package randomizr to create a simple random sample of 1,000
individuals (prob argument is 0.01 as 1,000/100,000). What is
the mean in your sample?'
# install.packages("randomizr")
library(randomizr)
library(janitor)


N <- dim(df)[1]
N
df$sample <- simple_ra(N = N, prob=0.01)
df %>% tabyl(sample)
" sample     n percent
      0 99051 0.99051
      1   949 0.00949"
mean(df$support[df$sample==1])  # [1] 0.5890411

'3. A friend tells you that he has access to a list of car drivers, those
with a value 1 in your variable car. Take a random sample of
1,000 individuals and calculate the mean support. What do you
observe?'
# install.packages("dplyr")
library(dplyr)
df_car <- df %>% filter(df$car == c("Yes"))
df_car <- df_car %>%  mutate(car_sample=simple_ra(N = dim(df_car)[1], prob=0.01 ))
df_car
mean(df_car$support[df_car$car_sample==1])   # [1] 0.4695122
# mean support fo people with car is smaller then for whole population sample 


"  4. You want to take a clustered sample for 20 municipalities. Use
the following code to take a random sample of municipalities:
  sample(unique(df$municipality), size = 20). Restrict the
data to this sample and then calculate the mean support in these
municipalities. How does it compare to the findings in (2)?"
sampled_clusters <- sample(unique(df$municipality), size = 20)
sampled_clusters  # [1]  889 1066 1514 1086  194 1870 1480 1843 1599 1207  291  598 1561  359  419 1270 1603  967  987  933
df_cluster <- df %>% filter(municipality %in% sampled_clusters) 
mean(df_cluster$support)  # [1] 0.5800604
# both means are similar


"  5. Generate a stratified sample by car. You should first save two
datasets, one including individuals owning a car and one including
those with no car. Then take a random sample in each of the two
datasets. Once you have this, you can append the datasets using
the command bind_rows and calculate the mean support. How
does this compare to the overall support in the population?"
df_car_no <- df %>%  filter(car=="No")
df_car_no <- df_car_no %>%  mutate(sample=simple_ra(N = dim(df_car_no)[1], prob=0.01 ))

df_car_yes <- df %>% filter(car=="Yes") 
df_car_yes <- df_car_yes %>% mutate(sample=simple_ra(N = dim(df_car_yes)[1], prob=0.01 ))

df_stratified <- df_car_yes %>%  bind_rows(df_car_no) %>% filter(sample==1)
mean(df_stratified$support) # [1] 0.5928934
dim(df_stratified)  # [1] 985   7
mean(df$support)  # [1] 0.5984

# mean for the population and for stratified is almost the same, but population is smaller

dim(df) # 100000      7
