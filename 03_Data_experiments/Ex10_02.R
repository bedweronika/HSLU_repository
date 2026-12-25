"Hainmueller, Hopkins, and Yamamoto (2014) asked respondents to act 
as immigration officials and to decide which immigrants they would choose 
for admission. Respondents evaluated a total of five pairings. The original 
study used nine attributes. In this exercise, we focus on five attributes: 
gender, education level, profession (Job), language skills, and reasons 
for applying. 
These attributes were randomly chosen to form immigrant profiles. 
The data are in lecture10_immigration.RData. The data set contains one row per 
profile: each respondent completed five choice tasks with two profiles each, 
so every respondent appears in ten rows.
    • CaseID: respondent (i); contest_no: task (k) 
    • Chosen_Immigrant: 1 if the profile was chosen, 0 otherwise 
    • Gender, Education, Language Skills, Job, Reason for Application: 
the attributes" 
load("D:/0_HSLU/GIT/HSLU_repository/03_Data_experiments/Out_Data/lecture10_immigration.RData")
dim(df_immigration ) # [1] 13960     8


"1. You want to explore whether gender and language skills were randomly 
assigned by checking whether the two are independent of each other. You can use 
the following command from the janitor package. What do you observe?"
library(janitor)
df_immigration %>% tabyl(`Language Skills`, Gender) %>% 
  adorn_percentages("all") %>% adorn_pct_formatting(digits = 1) 
"          Language Skills female  male
           fluent English  12.9% 12.8%
           broken English  12.5% 12.2%
 tried English but unable  13.0% 12.0%
         used interpreter  12.7% 11.9%"
# female: 12.9%+12.5%+13.0%+12.7% = 51.1%
# male: 12.8%+12.2%+12.0%+11.9% = 48.9%

# fluent English: 12.9% + 12.8% = 25.7%
# broken English:  12.5% + 12.2% = 24.7%
# tried English but unable:  13.0% + 12.0% = 25%
# used interpreter: 12.7% + 11.9% = 24.6%


"2. Cross-tabulate Education and Job, as you did for Language Skills and 
Gender in task 1. Which combinations never occur? What does this tell you 
about how the researchers randomized the attributes, and why might they 
have done so? "
df_immigration %>% tabyl(Education, Job) %>% 
  adorn_percentages("all") %>% adorn_pct_formatting(digits = 1) 
"Education janitor waiter child care provider gardener financial analyst
        no formal    2.1%   2.0%                2.1%     1.8%              0.0%
        4th grade    1.9%   2.0%                2.3%     2.0%              0.0%
        8th grade    2.1%   2.2%                2.0%     2.0%              0.0%
      high school    1.7%   2.0%                2.3%     2.0%              0.0%
 two-year college    1.3%   1.2%                1.4%     1.2%              1.2%
   college degree    1.4%   1.4%                1.2%     1.4%              1.1%
  graduate degree    1.2%   1.5%                1.2%     1.4%              1.2%
 construction worker teacher computer programmer nurse research scientist doctor
                2.0%    2.0%                0.0%  2.1%               0.0%   0.0%
                2.0%    2.1%                0.0%  2.1%               0.0%   0.0%
                1.8%    2.0%                0.0%  2.1%               0.0%   0.0%
                2.1%    2.1%                0.0%  2.1%               0.0%   0.0%
                1.3%    1.4%                1.2%  1.4%               1.3%   1.3%
                1.3%    1.2%                1.4%  1.3%               1.2%   1.2%
                1.4%    1.3%                1.3%  1.2%               1.4%   1.5%"
# 10 groups of jobs
# 7 groups of education


"3. Estimate the full model using the amce function from the cjoint package and 
show the results in a graph. What are the most important characteristics that 
impact admissions? "
#install.packages('cjoint')
library(cjoint)
res <- amce(Chosen_Immigrant ~ Gender+Education+`Language Skills` + `Job` + 
              `Reason for Application`, data = df_immigration, cluster=TRUE, 
            respondent.id="CaseID")
res
"$estimates
$estimates$Education
           Education4thgrade Education8thgrade Educationhighschool Educationtwoyearcollege Educationcollegedegree
AMCE              0.03191422        0.05736078          0.11856840              0.15462925             0.17828646
Std. Error        0.01538928        0.01552577          0.01551116              0.01607598             0.01617713
           Educationgraduatedegree
AMCE                    0.17023672
Std. Error              0.01614009

$estimates$Gender
             Gendermale
AMCE       -0.026969999
Std. Error  0.008278016

$estimates$Job
              Jobwaiter Jobchildcareprovider Jobgardener Jobfinancialanalyst Jobconstructionworker Jobteacher
AMCE       -0.009713046           0.01023103  0.00839214          0.04134068            0.03464596 0.06394363
Std. Error  0.016917358           0.01685834  0.01711996          0.02615477            0.01714051 0.01707803
           Jobcomputerprogrammer   Jobnurse Jobresearchscientist  Jobdoctor
AMCE                  0.05223531 0.08098239           0.11305178 0.13545298
Std. Error            0.02524230 0.01693299           0.02458623 0.02412379

$estimates$LanguageSkills
           LanguageSkillsbrokenEnglish LanguageSkillstriedEnglishbutunable LanguageSkillsusedinterpreter
AMCE                       -0.05835762                         -0.12682868                   -0.16060981
Std. Error                  0.01165919                          0.01161101                    0.01161119

$estimates$ReasonforApplication
           ReasonforApplicationseekbetterjob ReasonforApplicationescapepersecution
AMCE                            -0.040965282                          -0.001270278
Std. Error                       0.008886538                           0.012992729
"

plot(res , 
     xlab="Change in Pr(Immigrant Preferred for Admission to U.S.)",
     ylim=c(-.3,.3), 
     breaks=c(-.2, 0, .2), 
     labels=c("-.2","0",".2"), text.size=13, 
     plot.theme = theme_bw()) 
# the most imporetant characteristics are Education and Language skills