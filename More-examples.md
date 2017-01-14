
Example 1: Multilevel models
----------------------------

(Normalised) GCSE scores at age 16. 4,059 pupils at 65 inner-London schools. Also have a school-wide regressor, which is the average London reading test for each school taken when the pupils were aged 11. We fit two models: 1) A random intercept model and 2) A random intercept and random slope model. Correspondingly, our I-prior regression function space is a Pearson RKHS and a ANOVA RKHS respectively.

``` r
data(tutorial, package = "R2MLwiN")
str(tutorial[, c("normexam", "school", "avslrt")])
## 'data.frame':    4059 obs. of  3 variables:
##  $ normexam: num  0.261 0.134 -1.724 0.968 0.544 ...
##  $ school  : Factor w/ 65 levels "1","2","3","4",..: 1 1 1 1 1 1 1 1 1 1 ...
##  $ avslrt  : num  0.166 0.166 0.166 0.166 0.166 ...
```

``` r
# Model 1: Pearson RKHS
mod1 <- kernL(normexam ~ school, data = tutorial)
mod1.fit <- iprior(mod1, control = list(silent = TRUE))
summary(mod1.fit) 
## 
## Call:
## iprior(formula = normexam ~ school, data = tutorial)
## 
## RKHS used:
## Pearson (school) 
## with a single scale parameter.
## 
## Residuals:
##      Min.   1st Qu.    Median   3rd Qu.      Max. 
## -3.635000 -0.598400  0.009979  0.640500  3.358000 
## 
##             Estimate    S.E.      z P[|Z>z|]    
## (Intercept)  -0.0001  0.0144 -0.008    0.994    
## lambda        0.0007  0.0001 10.331   <2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 101
## Standard deviation of errors: 0.9206 with S.E.: 0.0103
## T2 statistic: 58.76 on ??? degrees of freedom.
## Log-likelihood value: -5503.85
```

``` r
# Model 2: ANOVA RKHS
mod2 <- kernL(normexam ~ school * avslrt, data = tutorial)
mod2.fit <- iprior(mod2, control = list(progress = "full", maxit = 10))
##                     Log-lik. Pred.log-l. Delta_i,i-1     lambda1     lambda2         psi 
## Iteration 0:      -6468.8804          NA          NA  0.05680911  0.06483809  0.42890422 .
## Iteration 10:     -5681.0094  -5065.4100  5.32384356  0.01921350  0.00733518  1.15967053 
## EM NOT CONVERGED!
summary(mod2.fit) 
## 
## Call:
## iprior(formula = normexam ~ school * avslrt, data = tutorial)
## 
## RKHS used:
## Pearson (school) 
## Canonical (avslrt) 
## with multiple scale parameters.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -3.63500 -0.59970  0.01039  0.64060  3.35800 
## 
##             Estimate    S.E.      z P[|Z>z|]    
## (Intercept)  -0.0001  0.0146 -0.008    0.994    
## lam1.school   0.0192  0.0020  9.512   <2e-16 ***
## lam2.avslrt   0.0073  0.0012  6.335   <2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM failed to converge. No. of iterations: 10
## Standard deviation of errors: 0.9286 with S.E.: 0.0104
## T2 statistic: 0.07634 on ??? degrees of freedom.
## Log-likelihood value: -5681.009
```

Plots to compare the predicted values against standard multilevel models.

![](More-examples_files/figure-markdown_github/plot1-1.png)![](More-examples_files/figure-markdown_github/plot1-2.png)

Example 2: Longitudinal data analysis
-------------------------------------

A longitudinal data set consisting of weights of 60 cows. Each were assigned randomly to two treatment groups A and B, and their body weight recording in kilogram. The animals were weighed 11 times over a 133-day period; the first 10 measurements for each animal were made at two-week intervals and the last measurement was made one week later. Since no observation was missing, it is considered to be a balanced longitudinal dataset. This experiment was reported by Kenward (1987) and is available in the R package `jmcm`.

``` r
data(cattle, package = "jmcm")
cattle$id <- as.factor(cattle$id)
str(cattle)
## 'data.frame':    660 obs. of  4 variables:
##  $ id    : Factor w/ 60 levels "1","2","3","4",..: 1 1 1 1 1 1 1 1 1 1 ...
##  $ day   : num  0 14 28 42 56 70 84 98 112 126 ...
##  $ group : Factor w/ 2 levels "A","B": 1 1 1 1 1 1 1 1 1 1 ...
##  $ weight: int  233 224 245 258 271 287 287 287 290 293 ...
```

``` r
# Model 1: weight ~ f(time)
mod1 <- kernL(weight ~ day, data = cattle, 
              model = list(kernel = "FBM", Hurst = 0.3))
mod1.fit <- ipriorOptim(mod1)
## Iteration 0:    Log-likelihood = -11141.527 
## Iteration 1:    Log-likelihood = -5671.1061 ........
## Iteration 2:    Log-likelihood = -5084.4733 .......
## Iteration 3:    Log-likelihood = -4655.0629 .......
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## iter   10 value 2800.027247
## iter   20 value 2792.873353
## final  value 2792.873352 
## converged
## 
## Preparing iprior output... DONE.
summary(mod1.fit) 
## 
## Call:
## iprior(formula = weight ~ day, data = cattle)
## 
## RKHS used:
## Fractional Brownian Motion with Hurst coef. 0.3 (day) 
## with a single scale parameter.
## 
## Residuals:
##    Min. 1st Qu.  Median 3rd Qu.    Max. 
## -59.220  -9.715   1.172  10.500  47.090 
## 
##             Estimate     S.E.       z  P[|Z>z|]    
## (Intercept) 283.4727   0.6278 451.511 < 2.2e-16 ***
## lambda        4.4088   1.1502   3.833 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 16.23 with S.E.: 0.4395
## T2 statistic: 8.756 on ??? degrees of freedom.
## Log-likelihood value: -2792.803
plot(mod1.fit, plots = "fitted")
```

![](More-examples_files/figure-markdown_github/iprior2.1-1.png)

``` r
# Model 2: weight ~ f(time) + f(treatment) + f(time dependent treatment)
mod2 <- kernL(weight ~ day + group + group:day, data = cattle, 
              model = list(kernel = "FBM", Hurst = 0.3))
mod2.fit <- ipriorOptim(mod2)
## Iteration 0:    Log-likelihood = -91339.694 
## Iteration 1:    Log-likelihood = -18457.456 ........
## Iteration 2:    Log-likelihood = -15223.958 .......
## Iteration 3:    Log-likelihood = -12779.444 .......
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## iter   10 value 2843.545551
## final  value 2843.545551 
## stopped after 10 iterations
## 
## Preparing iprior output... DONE.
summary(mod2.fit) 
## 
## Call:
## iprior(formula = weight ~ day + group + group:day, data = cattle)
## 
## RKHS used:
## Pearson (group) 
## Fractional Brownian Motion with Hurst coef. 0.3 (day) 
## with multiple scale parameters.
## 
## Residuals:
##    Min. 1st Qu.  Median 3rd Qu.    Max. 
## -60.510  -9.541   1.083  10.310  47.110 
## 
##             Estimate     S.E.       z P[|Z>z|]    
## (Intercept) 283.4727   0.5887 481.527   <2e-16 ***
## lam1.day      1.0631   0.4343   2.448    0.014 *  
## lam2.group    0.1262   0.1981   0.637    0.524    
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 15.16 with S.E.: 0.4163
## T2 statistic: 111.3 on ??? degrees of freedom.
## Log-likelihood value: -2840.402
plot(mod2.fit, plots = "fitted")
```

![](More-examples_files/figure-markdown_github/iprior2.2-1.png)

``` r
# Model 3: weight ~ f(time) + f(cow index) + f(time dependent cow index)
mod3 <- kernL(weight ~ day + id + id:day, data = cattle, 
              model = list(kernel = "FBM", Hurst = 0.3))
mod3.fit <- ipriorOptim(mod3)
## Iteration 0:    Log-likelihood = -5210.4161 
## Iteration 1:    Log-likelihood = -3375.2717 ........
## Iteration 2:    Log-likelihood = -2834.4458 .......
## Iteration 3:    Log-likelihood = -2556.0101 .......
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## iter   10 value 2267.084195
## final  value 2266.393380 
## converged
## 
## Preparing iprior output... DONE.
summary(mod3.fit) 
## 
## Call:
## iprior(formula = weight ~ day + id + id:day, data = cattle)
## 
## RKHS used:
## Pearson (id) 
## Fractional Brownian Motion with Hurst coef. 0.3 (day) 
## with multiple scale parameters.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -7.63300 -0.86670  0.02238  0.91400  6.24400 
## 
##             Estimate     S.E.        z  P[|Z>z|]    
## (Intercept) 283.4727   0.1062 2670.319 < 2.2e-16 ***
## lam1.day      0.3806   0.0357   10.677 < 2.2e-16 ***
## lam2.id       0.1634   0.0178    9.174 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 2.727 with S.E.: 0.2263
## T2 statistic: 481.1 on ??? degrees of freedom.
## Log-likelihood value: -2266.393
plot(mod3.fit, plots = "fitted")
```

![](More-examples_files/figure-markdown_github/iprior2.3-1.png)

``` r
# Model 4: weight ~ f(time) + f(cow index) +  f(treatment) 
#                   + f(time dependent cow index) 
#                   + f(time dependent treatment)
mod4 <- kernL(weight ~ day + id + group + id:day + group:day, data = cattle,
              model = list(kernel = "FBM", Hurst = 0.3))
mod4.fit <- ipriorOptim(mod4)
## Iteration 0:    Log-likelihood = -12051.772 
## Iteration 1:    Log-likelihood = -10926.036 ........
## Iteration 2:    Log-likelihood = -9814.7783 .......
## Iteration 3:    Log-likelihood = -8738.8979 .......
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## iter   10 value 2242.445836
## iter   20 value 2242.299107
## final  value 2242.299107 
## converged
## 
## Preparing iprior output... DONE.
summary(mod4.fit) 
## 
## Call:
## iprior(formula = weight ~ day + id + group + id:day + group:day, 
##     data = cattle)
## 
## RKHS used:
## Pearson (id, group) 
## Fractional Brownian Motion with Hurst coef. 0.3 (day) 
## with multiple scale parameters.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -6.33500 -0.91050  0.06261  0.88290  5.68300 
## 
##             Estimate     S.E.        z P[|Z>z|]    
## (Intercept) 283.4727   0.0976 2903.228   <2e-16 ***
## lam1.day      0.3595   0.0335   10.732   <2e-16 ***
## lam2.id       0.1518   0.0168    9.042   <2e-16 ***
## lam3.group    0.4052   0.1351    2.999    0.003 ** 
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 2.508 with S.E.: 0.2168
## T2 statistic: 489.9 on ??? degrees of freedom.
## Log-likelihood value: -2242.299
plot(mod4.fit, plots = "fitted")
```

![](More-examples_files/figure-markdown_github/iprior2.4-1.png)

``` r
# Model 5: weight ~ f(time:cow:treatment)
mod5 <- kernL(weight ~ day + id + group + id:day + group:day + id:group:day, 
              data = cattle,
              model = list(kernel = "FBM", Hurst = 0.3))
mod5.fit <- ipriorOptim(mod5)
## Iteration 0:    Log-likelihood = -9815.9408 
## Iteration 1:    Log-likelihood = -8905.4267 ........
## Iteration 2:    Log-likelihood = -8026.3999 .......
## Iteration 3:    Log-likelihood = -7191.6031 .......
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## iter   10 value 2267.075719
## iter   20 value 2242.387136
## final  value 2242.299112 
## converged
## 
## Preparing iprior output... DONE.
summary(mod5.fit) 
## 
## Call:
## iprior(formula = weight ~ day + id + group + id:day + group:day + 
##     id:group:day, data = cattle)
## 
## RKHS used:
## Pearson (id, group) 
## Fractional Brownian Motion with Hurst coef. 0.3 (day) 
## with multiple scale parameters.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -6.33400 -0.91040  0.06263  0.88280  5.68200 
## 
##             Estimate     S.E.        z P[|Z>z|]    
## (Intercept) 283.4727   0.0976 2903.555   <2e-16 ***
## lam1.day      0.3595   0.0261   13.789   <2e-16 ***
## lam2.id       0.1518   0.0124   12.276   <2e-16 ***
## lam3.group    0.4054   0.1350    3.002    0.003 ** 
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 2.508 with S.E.: 0.1946
## T2 statistic: 489.9 on ??? degrees of freedom.
## Log-likelihood value: -2242.299
plot(mod5.fit, plots = "fitted")
```

![](More-examples_files/figure-markdown_github/iprior2.5-1.png)

A table comparing the 5 I-prior models fitted.

    ##                             Log-likelihood Error s.d. No. of lambda
    ## mod1 (time)                      -2792.803  16.225212             1
    ## mod2 (time, treat)               -2840.402  15.159775             2
    ## mod3 (time, cow)                 -2266.393   2.727224             2
    ## mod4 (time:treat, time:cow)      -2242.299   2.508428             3
    ## mod5 (time:cow:treat)            -2242.299   2.508200             3

Example 3: Regression with functional covariate
-----------------------------------------------

Consider the `caret::tecator` dataset, which contains samples spectrometric curve of absorbances of 215 pieces of finely chopped meat, along with their water, fat and protein content. Absorption data has not been measured continuously, but instead 100 distinct wavelengths were obtained. The following figure shows a sample of 10 such spectrometric curves.

![](More-examples_files/figure-markdown_github/dataset3-1.png)

We will fit an I-prior curve on this dataset to predict fat content. The six models are 1) Canonical (linear), 2) Canonical (quadratic), 3) Canonical (cubic), 4) FBM (Hurst = 0.5), 5) FBM (Hurst = 0.62), and 6) FBM (Hurst = 0.99). First differences of the wavelengths were taken and fitted. First differences are taken.

``` r
# Prepare data for iprior
# n = 215, use first 160 for training
absorpTrain <- -t(diff(t(absorp)))  # this takes first differences using diff()
absorpTest <- absorpTrain[161:215,]
absorpTrain <- absorpTrain[1:160,]

# Responses
fatTrain <- endpoints$fat[1:160]
fatTest <- endpoints$fat[161:215]
```

``` r
# Model 1: Canonical RKHS (linear)
mod1 <- kernL(y = fatTrain, absorpTrain)
mod1 <- ipriorOptim(mod1)
## Iteration 0:    Log-likelihood = -10481.696 
## Iteration 1:    Log-likelihood = -479.33976 ........
## Iteration 2:    Log-likelihood = -468.86104 .......
## Iteration 3:    Log-likelihood = -463.19805 .......
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## iter   10 value 459.661705
## iter   20 value 416.071473
## iter   30 value 409.324264
## final  value 409.324211 
## converged
## 
## Preparing iprior output... DONE.
summary(mod1)
## 
## Call:
## iprior(y = fatTrain, absorpTrain)
## 
## RKHS used:
## Canonical (absorpTrain) 
## with a single scale parameter.
## 
## Residuals:
##      Min.   1st Qu.    Median   3rd Qu.      Max. 
## -10.42000  -1.59200   0.08525   1.81100   7.39400 
## 
##             Estimate     S.E.      z P[|Z>z|]    
## (Intercept)   17.293    0.225 76.870   <2e-16 ***
## lambda      3860.446 1244.659  3.102    0.002 ** 
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 2.846 with S.E.: 0.1622
## T2 statistic: 5.481 on ??? degrees of freedom.
## Log-likelihood value: -409.3242
```

``` r
# Model 2: Canonical RKHS (quadratic)
mod2 <- kernL(y = fatTrain, absorpTrain, absorpTrain ^ 2, 
               model = list(order = c("1", "1^2")))
mod2 <- ipriorOptim(mod2)
## Iteration 0:    Log-likelihood = -9456.9672 
## Iteration 1:    Log-likelihood = -542.98608 ........
## Iteration 2:    Log-likelihood = -512.24657 .......
## Iteration 3:    Log-likelihood = -502.41893 .......
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## iter   10 value 498.027599
## iter   20 value 282.166375
## iter   30 value 279.638628
## final  value 279.638628 
## converged
## 
## Preparing iprior output... DONE.
summary(mod2)
## 
## Call:
## iprior(y = fatTrain, absorpTrain, absorpTrain^2, model = list(order = c("1", 
##     "1^2")))
## 
## RKHS used:
## Canonical (absorpTrain, absorpTrain^2) 
## with a single scale parameter.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -2.31200 -0.41330  0.02037  0.43340  2.14900 
## 
##              Estimate      S.E.       z  P[|Z>z|]    
## (Intercept)   17.2931    0.0568 304.285 < 2.2e-16 ***
## lambda      8292.2248  279.0411  29.717 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 0.7189 with S.E.: 0.0521
## T2 statistic: 31.65 on ??? degrees of freedom.
## Log-likelihood value: -279.6386
```

``` r
# Model 3: Canonical RKHS (cubic) 
mod3 <- kernL(y = fatTrain, absorpTrain, absorpTrain ^ 2, absorpTrain ^ 3,
               model = list(order = c("1", "1^2", "1^3")))
mod3 <- ipriorOptim(mod3)
## Iteration 0:    Log-likelihood = -4082.6506 
## Iteration 1:    Log-likelihood = -638.91098 ........
## Iteration 2:    Log-likelihood = -538.42808 .......
## Iteration 3:    Log-likelihood = -505.02277 .......
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## iter   10 value 498.264723
## iter   20 value 464.624641
## iter   30 value 300.867692
## final  value 300.867552 
## converged
## 
## Preparing iprior output... DONE.
summary(mod3)
## 
## Call:
## iprior(y = fatTrain, absorpTrain, absorpTrain^2, absorpTrain^3, 
##     model = list(order = c("1", "1^2", "1^3")))
## 
## RKHS used:
## Canonical (absorpTrain, absorpTrain^2, absorpTrain^3) 
## with a single scale parameter.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -3.04400 -0.50810  0.03052  0.48740  2.16100 
## 
##              Estimate      S.E.      z  P[|Z>z|]    
## (Intercept)   17.2931    0.0684 252.76 < 2.2e-16 ***
## lambda      2920.4302  252.1970  11.58 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 0.8654 with S.E.: 0.0655
## T2 statistic: 31.58 on ??? degrees of freedom.
## Log-likelihood value: -300.8676
```

``` r
# Model 4: FBM RKHS (Hurst = 0.5) 1.8467 265.2988
mod4 <- kernL(y = fatTrain, absorpTrain, model = list(kernel = "FBM"))
mod4 <- ipriorOptim(mod4)
## Iteration 0:    Log-likelihood = -4876.5938 
## Iteration 1:    Log-likelihood = -1032.2183 ........
## Iteration 2:    Log-likelihood = -750.51333 .......
## Iteration 3:    Log-likelihood = -655.39362 .......
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## iter   10 value 264.226375
## iter   20 value 256.124039
## iter   30 value 240.727046
## iter   40 value 223.805775
## iter   50 value 207.956827
## iter   60 value 197.419591
## final  value 197.419591 
## converged
## 
## Preparing iprior output... DONE.
summary(mod4)
## 
## Call:
## iprior(y = fatTrain, absorpTrain, model = list(kernel = "FBM"))
## 
## RKHS used:
## Fractional Brownian Motion with Hurst coef. 0.5 (absorpTrain) 
## with a single scale parameter.
## 
## Residuals:
##       Min.    1st Qu.     Median    3rd Qu.       Max. 
## -3.091e-05 -4.693e-06 -2.120e-08  3.865e-06  3.564e-05 
## 
##             Estimate    S.E.         z  P[|Z>z|]    
## (Intercept)  17.2931  0.0002 1.048e+05 < 2.2e-16 ***
## lambda        0.0603  0.0121 4.995e+00 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 0.002037 with S.E.: 4e-04
## T2 statistic: 138 on ??? degrees of freedom.
## Log-likelihood value: -197.1388
```

``` r
# Model 5: FBM RKHS (Hurst = 0.62)
mod5 <- kernL(y = fatTrain, absorpTrain, 
               model = list(kernel = "FBM", Hurst = 0.62))
mod5 <- ipriorOptim(mod5, control = list(silent = TRUE))
summary(mod5)
## 
## Call:
## iprior(y = fatTrain, absorpTrain, model = list(kernel = "FBM", 
##     Hurst = 0.62))
## 
## RKHS used:
## Fractional Brownian Motion with Hurst coef. 0.62 (absorpTrain) 
## with a single scale parameter.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -0.75900 -0.14490  0.01323  0.12090  0.59150 
## 
##             Estimate    S.E.       z  P[|Z>z|]    
## (Intercept)  17.2931  0.0315 549.547 < 2.2e-16 ***
## lambda       39.7735  4.6499   8.554 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 0.398 with S.E.: 0.0441
## T2 statistic: 97.38 on ??? degrees of freedom.
## Log-likelihood value: -258.5089
```

``` r
## Model 6: FBM RKHS (Hurst = 0.99)
mod6 <- kernL(y = fatTrain, absorpTrain, 
               model = list(kernel = "FBM", Hurst = 0.99))
mod6 <- ipriorOptim(mod6)
## Iteration 0:    Log-likelihood = -960.38598 
## Iteration 1:    Log-likelihood = -686.06674 ........
## Iteration 2:    Log-likelihood = -614.00145 .......
## Iteration 3:    Log-likelihood = -537.11231 .......
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## final  value 414.332800 
## converged
## 
## Preparing iprior output... DONE.
summary(mod6)
## 
## Call:
## iprior(y = fatTrain, absorpTrain, model = list(kernel = "FBM", 
##     Hurst = 0.99))
## 
## RKHS used:
## Fractional Brownian Motion with Hurst coef. 0.99 (absorpTrain) 
## with a single scale parameter.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -10.6500  -1.5940   0.1645   1.9450   7.5200 
## 
##              Estimate      S.E.      z P[|Z>z|]    
## (Intercept)   17.2931    0.2166 79.832   <2e-16 ***
## lambda      1029.9182  371.5321  2.772    0.006 ** 
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 2.74 with S.E.: 0.1556
## T2 statistic: 21.05 on ??? degrees of freedom.
## Log-likelihood value: -414.2445
```

This table summarises the six models.

    ##                Log-lik    Training      Test
    ## Linear       -409.3242 2.845641147 3.2403907
    ## Quadratic    -279.6386 0.718875093 1.2297309
    ## Cubic        -300.8676 0.865404879 1.6657501
    ## FBM gam=0.50 -197.1388 0.002036619 0.8581545
    ## FBM gam=0.62 -258.5089 0.398042012 0.7701600
    ## FBM gam=0.99 -414.2445 2.740059796 3.2992553
