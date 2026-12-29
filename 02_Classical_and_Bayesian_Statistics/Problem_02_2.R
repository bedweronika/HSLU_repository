'We will use the InsectSprays data set that is already contained in R.'
head(InsectSprays)


"a) First we want to determine the average values of the individual sprays. 
For this purpose we use the R command tapply(...)"
tapply(InsectSprays[, 'count'], InsectSprays[, 'spray'], FUN=mean)
"        A         B         C         D         E         F 
14.500000 15.333333  2.083333  4.916667  3.500000 16.666667 "

# b) Now we want to make a box plot of the data. Since the data is ordered by the column spray, 
# R requires the input boxplot(y ~ x), where y are the values of which R is to take the box plot and x are the names by which the values are to be ordered.
boxplot(count ~ spray, data = InsectSprays, 
        col=c("orange", "blue", "darkseagreen", "deeppink", "brown", "aquamarine")
)
grid()
