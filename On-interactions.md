


> This section describing the ANOVA RKKS is incomplete.

In an I-prior model, an interaction between two variables is essentially the Hadamard product between the two kernel matrices. We are typically interested in interactions between a set of data `x1` which induces a Canonical RKHS of functions, and `x2` which induces a Pearson RKHS of functions. This interaction effect is akin to modelling "varying slopes and intercept" in a multilevel model - without the interaction then it would be like fitting a "varying intercepts" model. Technically, the set of `x1` and `x2` (with the interactions) induces a reproducing kernel Krein (RKKS) space of functions, and this space is called the ANOVA RKKS. 

The next section describes the treatment of the scale parameters for each of the RKHS for `x1` and `x2`. Note that for simplicity we only describe two variables, but of course there can be as many variables as needed with two-way interactions between any meaninful pair of variables.

## Two ways of implementing interactions in I-prior models

There are two ways we can model interactions. The first, is the *non-parsimonious method*, whereby additional scale parameters are added for the interaction terms. For instance, given variables `x1, ..., xp`, the scale for `xi:xj` is given by `lambdaij`, say. Thus, the maximum number of scale parameters is `p + p(p-1)/2`. 

The second method is the *parsimonious method*. Here, the scale parameter for the interaction term between `xi` and `xj` is the product between the two scale parameters, i.e. `lambdai*lambdaj`. Therefore, a model with variables `x1, ..., xp` with every two-way interactions possible included has at most `p` scale parameters. There are potentially a much smaller number of parameters to estimate as compared to the first method.

The `iprior()` function can handle both of these methods, either through a formula or  non-formula call to the function:

```r
# These are all equivalent calls using formula input
iprior(y ~ (x1 + x2) ^ 2, data)
iprior(y ~ x1 + x2 + x1:x2, data)
iprior(y ~ x1 * x2, data)
iprior(y ~ . ^ 2, data)

# This is how to call interactions not using formula
iprior(y, x1, x2, model = list(interactions = c("1:2")))
```
The parsimonious interactions method is called by default, but if one wishes to do the  non-parsimonious method, one simply needs to add to the model option list `parsm = FALSE`.

## Example 1 (non-parsimonious method)

A multi-level dataset (j=20 groups, 10 observations per group, thus n=200) was simulated from the following random effects model:

<img src="On-interactions_files/figure-html/re-model.png" width="350">

with `beta0=5`, `beta1=-2`, `phi0=2`, `phi1=0.75` and `phi01=1.2`. The error standard deviation was `sigma=0.5`. This dataset is available in the R/iprior package, and it is called `simdat`. 


```r
data(simdat, package="iprior")
summary(simdat)
```

```
##        y                 x                grp     
##  Min.   :-7.4622   Min.   :0.02336   1      : 10  
##  1st Qu.:-0.1204   1st Qu.:1.19668   2      : 10  
##  Median : 2.2546   Median :2.12091   3      : 10  
##  Mean   : 1.7449   Mean   :2.04055   4      : 10  
##  3rd Qu.: 3.9488   3rd Qu.:2.93540   5      : 10  
##  Max.   :10.9593   Max.   :3.99497   6      : 10  
##                                      (Other):140
```

We can fit an I-prior model to this data set as follows:
```r
mod.iprior <- iprior(y ~ x + grp + x:grp, data=simdat, parsm=F, report.int=500)
```

Calling `summary(mod.iprior)` reveals the following output:
```r
> summary(mod.iprior)

Call:
iprior(formula = y ~ x + grp + x:grp, data = simdat, parsm = F)

RKHS used:
Canonical (x) 
Pearson (grp) 
with multiple scale parameters.

Residuals:
   Min. 1st Qu.  Median 3rd Qu.    Max. 
-0.8252 -0.1515  0.1574  0.4726  1.2680 

            Estimate   S.E.      z P[|Z>z|]    
(Intercept)   1.7449 0.0458 38.118   <2e-16 ***
lam1.x        0.0385 0.0237  1.626    0.104    
lam2.grp      0.0224 0.0040  5.660   <2e-16 ***
lam3.x:grp    0.0114 0.0020  5.608   <2e-16 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

EM converged to within 1e-07 tolerance. No. of iterations: 4267
Standard deviation of errors: 0.5243 with S.E.: 0.0344
T2 statistic: 38.6 on ??? degrees of freedom.
Log-likelihood value: -253.1099 

```

The following code plots the fitted I-prior lines to the dataset.
```r
attach(simdat)
yhat <- fitted(mod.iprior)
grp <- as.numeric(grp)
plot(x, y, type="n", main="I-prior fitted lines")
for(i in unique(grp)){
	text(x[grp==i], y[grp==i], i, col=i)
	lines(x[grp==i], yhat[grp==i], col=i, lwd=1.5)
}
detach(simdat)
```

[[https://github.com/haziqjamil/iprior/blob/master/images/Rplot5.jpg]]

We can also look at how the I-prior fitted values compare against the fitted values from a random effects model. The random effects model was fitted in R using the package `lme4`, although many other packages offer multi-level modelling.
```r
mod.re <- lme4::lmer(y ~ 1 + x + (1 + x | grp), data=simdat)
yhat.re <- fitted(mod.re)
plot(yhat.re, yhat, type="n", xlab="Random effects model predicted values", ylab="I-prior fitted values", main="Comparison between I-prior and random effects model predicted values")
text(yhat.re, yhat, grp, col=grp, cex=1)
abline(a=0, b=1)
```

[[https://github.com/haziqjamil/iprior/blob/master/images/Rplot6.jpg]]

Of note, we did also try using the parsimonious method. In this simple example, there is virtually no difference between the two methods. The second example uses the parsimonious method on a real-world dataset.

## Example 2 (parsimonious method)
The High School and Beyond is a national longitudinal survey of of students from public and private high schools in the United States, with information such as students' cognitive and non-cognitive skills, high school experiences, work experiences and future plans collected. Papers such as Raudenbush and Bryk (2002) and Raudenbush et. al. (2004) had analyzed this particular dataset, as mentioned in Rabe-Hesketh and Skrondal (2008). 

This dataset contains the variables `mathach`, a measure of mathematics achievement; `ses`, the socioeconomic status of the students based on parental education, occupation and income; and `schoolid`, the school identifier for the students. The original dataset contains 160 groups with varying number of observations per group (n=7185 in total). However, this smaller set contains only 16 randomly selected schools, such that the total sample size is n=661. This was mainly done for computational reasons to illustrate this example.

Begin by loading the dataset and viewing a summary.
```r
data(hsbsmall, package="iprior")
summary(hsb.small)
summary(hsb.small$schoolid)
```

We can then fit an I-prior model, with the aim of predicting mathematics achievement `mathach` from the `ses` variable, with the assumption that students' `ses` varied from school to school. In other words, there is an interaction effect between `ses` and `schoolid`.
```r
mod.iprior <- iprior(mathach ~ ses + schoolid + ses:schoolid, data=hsb.small) #parsimonious method by default
```

The summary screen shows us the following:
```r
> summary(mod.iprior)

Call:
iprior(formula = mathach ~ ses + schoolid + ses:schoolid, data = hsb.small)

RKHS used:
Canonical (ses) 
Pearson (schoolid) 
with multiple scale parameters.

Residuals:
    Min.  1st Qu.   Median  3rd Qu.     Max. 
-17.3100  -4.1930   0.2063   4.4230  15.5600 

              Estimate    S.E.      z P[|Z>z|]    
(Intercept)    13.7376  0.2385 57.611   <2e-16 ***
lam1.ses        0.4199  0.1636  2.567     0.01 ** 
lam2.schoolid   0.1324  0.0271  4.889   <2e-16 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

EM converged to within 1e-07 tolerance. No. of iterations: 55
Standard deviation of errors: 5.976 with S.E.: 0.1707
T2 statistic: 17.03 on ??? degrees of freedom.
Log-likelihood value: -2137.773 

```

We can produce a plot of fitted lines using the following code, which clearly shows different regression lines for each school:
```r
attach(hsb.small)
yhat <- fitted(mod.iprior)
grp <- as.numeric(schoolid)
plot(ses, mathach, type="n", main="I-prior fitted lines")
for(i in unique(grp)){
	text(ses[grp==i], mathach[grp==i], unique(schoolid)[i], col=i, cex=0.55)
	lines(ses[grp==i], yhat[grp==i], col=i, lwd=2.5)
}
detach(hsb.small)
```

[[https://github.com/haziqjamil/iprior/blob/master/images/Rplot3.jpg]]

Traditionally, one could also model this dataset using a random effects (random intercept and random slope) model. Let's compare the fitted values of the I-prior model against the random effects model.
```r
mod.re <- lmer(mathach ~ 1 + ses + (1 + ses | schoolid), data=hsb.small)
yhat.re <- fitted(mod.re)
plot(yhat.re, yhat, type="n", xlab="Random effects model predicted values", ylab="I-prior fitted values", main="Comparison between I-prior and random effects model predicted values")
text(yhat.re, yhat, as.character(hsb.small$schoolid), col=grp, cex=0.55)
abline(a=0, b=1)
```

[[https://github.com/haziqjamil/iprior/blob/master/images/Rplot4.jpg]]

This plot indicates a good agreement between the two models, except perhaps at two particular schools: `schoolid=1433` and `schoolid=7688`, as evidenced by the skewed points at the top right of the plot. The root mean squared error (RMSE) for the I-prior model is slightly higher than that of the random effects model, 151.7 versus 151.5, respectively.
