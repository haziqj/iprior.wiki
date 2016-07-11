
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
mod1.fit <- iprior(mod1, control = list(silent = TRUE, maxit = 10, report = 1))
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
##    Min. 1st Qu.  Median 3rd Qu.    Max. 
## -3.6340 -0.5984  0.0107  0.6406  3.3560 
## 
##             Estimate    S.E.      z P[|Z>z|]    
## (Intercept)  -0.0001  0.0146 -0.008    0.994    
## lambda        0.1185  0.0124  9.574   <2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM failed to converge. No. of iterations: 10
## Standard deviation of errors: 0.9285 with S.E.: 0.0104
## T2 statistic: 0.002107 on ??? degrees of freedom.
## Log-likelihood value: -5797.303
```

``` r
# Model 2: ANOVA RKHS
mod2 <- kernL(normexam ~ school * avslrt, data = tutorial)
mod2.fit <- iprior(mod2, control = list(silent = TRUE, maxit = 10, report = 1))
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
## -3.63500 -0.60050  0.01078  0.64020  3.35800 
## 
##             Estimate    S.E.      z P[|Z>z|]    
## (Intercept)  -0.0001  0.0146 -0.008    0.994    
## lam1.school   0.0267  0.0028  9.554   <2e-16 ***
## lam2.avslrt   0.0014  0.0006  2.348    0.019 *  
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM failed to converge. No. of iterations: 10
## Standard deviation of errors: 0.9284 with S.E.: 0.0104
## T2 statistic: 0.04101 on ??? degrees of freedom.
## Log-likelihood value: -5701.876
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
mod1.fit <- iprior(weight ~ day, data = cattle, model = list(kernel = "FBM"),
                   control = list(silent = TRUE))
summary(mod1.fit) 
## 
## Call:
## iprior(formula = weight ~ day, data = cattle)
## 
## RKHS used:
## Fractional Brownian Motion with Hurst coef. 0.5 (day) 
## with a single scale parameter.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -60.0700  -9.5470   0.8237  10.3500  48.2200 
## 
##             Estimate     S.E.       z P[|Z>z|]    
## (Intercept) 283.4727   0.6355 446.081   <2e-16 ***
## lambda        0.8353   0.2730   3.059    0.002 ** 
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 1633
## Standard deviation of errors: 16.33 with S.E.: 0.4522
## T2 statistic: 6.278 on ??? degrees of freedom.
## Log-likelihood value: -2789.23
plot(mod1.fit, plots = "fitted")
```

![](More-examples_files/figure-markdown_github/iprior2.1-1.png)

``` r
## Model 2: weight ~ f(time) + f(treatment) + f(time dependent treatment)
mod2.fit <- iprior(weight ~ day + group + group:day, data = cattle, 
                   model = list(kernel = "FBM"),
                   control = list(silent = TRUE))
summary(mod2.fit) 
## 
## Call:
## iprior(formula = weight ~ day + group + group:day, data = cattle)
## 
## RKHS used:
## Pearson (group) 
## Fractional Brownian Motion with Hurst coef. 0.5 (day) 
## with multiple scale parameters.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -60.3600  -9.7850   0.9071  10.3200  47.9400 
## 
##             Estimate     S.E.       z P[|Z>z|]    
## (Intercept) 283.4727   0.6353 446.223   <2e-16 ***
## lam1.day      0.8350   0.2729   3.060    0.002 ** 
## lam2.group    0.0191   0.0493   0.386    0.699    
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 1648
## Standard deviation of errors: 16.32 with S.E.: 0.4525
## T2 statistic: 6.588 on ??? degrees of freedom.
## Log-likelihood value: -2789.201
plot(mod2.fit, plots = "fitted")
```

![](More-examples_files/figure-markdown_github/iprior2.2-1.png)

``` r
# Model 3: weight ~ f(time) + f(cow index) + f(time dependent cow index)
mod3.fit <- iprior(weight ~ day + id + id:day, data = cattle, 
                   model = list(kernel = "FBM"),
                   control = list(silent = TRUE))
summary(mod3.fit) 
## 
## Call:
## iprior(formula = weight ~ day + id + id:day, data = cattle)
## 
## RKHS used:
## Pearson (id) 
## Fractional Brownian Motion with Hurst coef. 0.5 (day) 
## with multiple scale parameters.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -13.1800  -1.6620   0.1389   1.6530  11.6200 
## 
##             Estimate     S.E.        z  P[|Z>z|]    
## (Intercept) 283.4727   0.1432 1979.021 < 2.2e-16 ***
## lam1.day      0.0885   0.0089    9.895 < 2.2e-16 ***
## lam2.id       0.2032   0.0193   10.509 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 2957
## Standard deviation of errors: 3.68 with S.E.: 0.1569
## T2 statistic: 333.5 on ??? degrees of freedom.
## Log-likelihood value: -2295.164
plot(mod3.fit, plots = "fitted")
```

![](More-examples_files/figure-markdown_github/iprior2.3-1.png)

``` r
# Model 4: weight ~ f(time) + f(cow index) +  f(treatment) 
#                   + f(time dependent cow index) 
#                   + f(time dependent treatment)
mod4 <- kernL(weight ~ day + id + group + id:day + group:day, data = cattle,
              model = list(kernel = "FBM"))
mod4.fit <- ipriorOptim(mod4, control = list(silent = TRUE))
summary(mod4.fit) 
## 
## Call:
## iprior(formula = weight ~ day + id + group + id:day + group:day, 
##     data = cattle)
## 
## RKHS used:
## Pearson (id, group) 
## Fractional Brownian Motion with Hurst coef. 0.5 (day) 
## with multiple scale parameters.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -10.9900  -1.4820   0.1279   1.6400  10.3200 
## 
##             Estimate     S.E.        z P[|Z>z|]    
## (Intercept) 283.4727   0.1319 2149.427   <2e-16 ***
## lam1.day      0.0852   0.0085    9.999   <2e-16 ***
## lam2.id       0.1873   0.0178   10.521   <2e-16 ***
## lam3.group    1.0195   0.3016    3.381    0.001 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 1
## Standard deviation of errors: 3.388 with S.E.: 0.1477
## T2 statistic: 344.9 on ??? degrees of freedom.
## Log-likelihood value: -2270.851
plot(mod4.fit, plots = "fitted")
```

![](More-examples_files/figure-markdown_github/iprior2.4-1.png)

``` r
# Model 5: weight ~ f(time) + f(cow index) +  f(treatment) 
#                   + f(time dependent cow index) 
#                   + f(time dependent treatment)
#                   + f(time dependent and treatment dependent cow index)
mod5 <- kernL(weight ~ (day + id + group)^2, data = cattle,
              model = list(kernel = "FBM"))
mod5.fit <- ipriorOptim(mod5, control = list(silent = TRUE))
summary(mod5.fit) 
## 
## Call:
## iprior(formula = weight ~ (day + id + group)^2, data = cattle)
## 
## RKHS used:
## Pearson (id, group) 
## Fractional Brownian Motion with Hurst coef. 0.5 (day) 
## with multiple scale parameters.
## 
## Residuals:
##      Min.   1st Qu.    Median   3rd Qu.      Max. 
## -12.75000  -1.70300   0.07933   1.82200  12.48000 
## 
##             Estimate     S.E.       z  P[|Z>z|]    
## (Intercept) 283.4727   1.0178 278.523 < 2.2e-16 ***
## lam1.day      0.1390   0.0146   9.538 < 2.2e-16 ***
## lam2.id       0.0989   0.0104   9.537 < 2.2e-16 ***
## lam3.group    1.4933   0.2489   5.999 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 4
## Standard deviation of errors: 3.767 with S.E.: 0.1493
## T2 statistic: 272.3 on ??? degrees of freedom.
## Log-likelihood value: -2250.877
plot(mod5.fit, plots = "fitted")
```

![](More-examples_files/figure-markdown_github/iprior2.5-1.png)

A table comparing the 5 I-prior models fitted.

    ##                          Log-likelihood Error s.d. No. of lambda
    ## mod1 (time)                   -2789.230  16.325610             1
    ## mod2 (time & treat)           -2789.201  16.320424             2
    ## mod3 (time & cow)             -2295.164   3.679874             2
    ## mod4 (time, cow & treat)      -2270.851   3.388163             3
    ## mod5 (time & cow:treat)       -2250.877   3.766853             3

Example 3: Regression with functional covariate
-----------------------------------------------

Consider the `caret::tecator` dataset, which contains samples spectrometric curve of absorbances of 215 pieces of finely chopped meat, along with their water, fat and protein content. Absorption data has not been measured continuously, but instead 100 distinct wavelengths were obtained. The following figure shows a sample of 10 such spectrometric curves.

![](More-examples_files/figure-markdown_github/dataset3-1.png)

We will fit an I-prior curve on this dataset to predict fat content. The six models are 1) Canonical (linear), 2) Canonical (quadratic), 3) Canonical (cubic), 4) FBM (Hurst = 0.5), 5) FBM (Hurst = 0.62), and 6) FBM (Hurst = 0.99). First differences of the wavelengths were taken and fitted. First differences are taken.

``` r
# Prepare data for iprior
# n = 215, use first 160 for training
absorp2 <- absorp ^ 2  # squared terms
absorp3 <- absorp ^ 3  # cubic terms
absorpTrain <- -t(diff(t(absorp)))  # this takes first differences using diff()
absorpTest <- absorpTrain[161:215,]
absorpTrain <- absorpTrain[1:160,]

# Quadratic terms
absorpTrain2 <- -t(diff(t(absorp2)))
absorpTest2 <- absorpTrain2[161:215,]
absorpTrain2 <- absorpTrain2[1:160,]

# Cubic terms
absorpTrain3 <- -t(diff(t(absorp3)))
absorpTest3 <- absorpTrain3[161:215,]
absorpTrain3 <- absorpTrain3[1:160,]

# Responses
fatTrain <- endpoints$fat[1:160]
fatTest <- endpoints$fat[161:215]
```

``` r
# Model 1: Canonical RKHS (linear)
mod1 <- iprior(y = fatTrain, absorpTrain, control = list(progress = "none"))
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
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -10.4200  -1.5940   0.0858   1.8110   7.3940 
## 
##             Estimate     S.E.      z P[|Z>z|]    
## (Intercept)   17.293    0.225 76.867   <2e-16 ***
## lambda      3846.042 1240.493  3.100    0.002 ** 
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 3536
## Standard deviation of errors: 2.846 with S.E.: 0.1622
## T2 statistic: 5.494 on ??? degrees of freedom.
## Log-likelihood value: -409.3242
```

``` r
# Model 2: Canonical RKHS (quadratic)
mod2 <- iprior(y = fatTrain, absorpTrain, absorpTrain2, 
               model = list(order = c("1", "1^2")),
               control = list(progress = "none"))
summary(mod2)
## 
## Call:
## iprior(y = fatTrain, absorpTrain, absorpTrain2, model = list(order = c("1", 
##     "1^2")))
## 
## RKHS used:
## Canonical (absorpTrain, absorpTrain2) 
## with multiple scale parameters.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -22.6900  -2.3750   0.1057   2.6040  11.4200 
## 
##             Estimate     S.E.      z P[|Z>z|]    
## (Intercept)  17.2931   0.3454 50.060   <2e-16 ***
## lambda      -11.3952   3.7660 -3.026    0.002 ** 
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 2454
## Standard deviation of errors: 4.37 with S.E.: 0.2628
## T2 statistic: 5.051 on ??? degrees of freedom.
## Log-likelihood value: -476.7665
```

``` r
# Model 3: Canonical RKHS (cubic) 
mod3 <- iprior(y = fatTrain, absorpTrain, absorpTrain2, absorpTrain3,
               model = list(order = c("1", "1^2", "1^3")),
               control = list(progress = "none"))
summary(mod3)
## 
## Call:
## iprior(y = fatTrain, absorpTrain, absorpTrain2, absorpTrain3, 
##     model = list(order = c("1", "1^2", "1^3")))
## 
## RKHS used:
## Canonical (absorpTrain, absorpTrain2, absorpTrain3) 
## with multiple scale parameters.
## 
## Residuals:
##     Min.  1st Qu.   Median  3rd Qu.     Max. 
## -31.8800  -3.8730  -0.6598   3.3220  16.8400 
## 
##             Estimate    S.E.      z  P[|Z>z|]    
## (Intercept)  17.2931  0.4861 35.572 < 2.2e-16 ***
## lambda        1.8388  0.4152  4.428 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 1217
## Standard deviation of errors: 6.149 with S.E.: 0.3687
## T2 statistic: 5.187 on ??? degrees of freedom.
## Log-likelihood value: -531.1224
```

``` r
# Model 4: FBM RKHS (Hurst = 0.5) 1.8467 265.2988
mod4 <- iprior(y = fatTrain, absorpTrain, model = list(kernel = "FBM"), 
               control = list(progress = "none", maxit = 1000))
mod4 <- ipriorOptim(mod4, control = list(silent = TRUE))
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
## -2.551e-05 -5.296e-06  3.101e-07  5.700e-06  2.406e-05 
## 
##             Estimate    S.E.          z  P[|Z>z|]    
## (Intercept)  17.2931  0.0001 123340.515 < 2.2e-16 ***
## lambda        0.0541  0.0104      5.214 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 64
## Standard deviation of errors: 0.001773 with S.E.: 3e-04
## T2 statistic: 130 on ??? degrees of freedom.
## Log-likelihood value: -195.3932
```

``` r
# Model 5: FBM RKHS (Hurst = 0.62)
mod5 <- iprior(y = fatTrain, absorpTrain, 
               model = list(kernel = "FBM", Hurst = 0.62), 
               control = list(progress = "none", maxit = 1000))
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
##       Min.    1st Qu.     Median    3rd Qu.       Max. 
## -1.021e-04 -4.597e-05 -2.296e-05  3.608e-05  1.927e-04 
## 
##             Estimate    S.E.          z  P[|Z>z|]    
## (Intercept)  17.2931  0.0001 237145.261 < 2.2e-16 ***
## lambda        0.1607  0.0308      5.211 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM failed to converge. No. of iterations: 50000
## Standard deviation of errors: 0.000922 with S.E.: 2e-04
## T2 statistic: 136.3 on ??? degrees of freedom.
## Log-likelihood value: -193.9948
```

``` r
## Model 6: FBM RKHS (Hurst = 0.99)
mod6 <- iprior(y = fatTrain, absorpTrain, 
               model = list(kernel = "FBM", Hurst = 0.99))
mod6 <- ipriorOptim(mod6, control = list(silent = TRUE)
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
##      Min.   1st Qu.    Median   3rd Qu.      Max. 
## -0.884200 -0.182400  0.008321  0.184700  0.776100 
## 
##               Estimate       S.E.       z  P[|Z>z|]    
## (Intercept)     17.293      0.033 524.467 < 2.2e-16 ***
## lambda      -48039.721   5450.539  -8.814 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 12961
## Standard deviation of errors: 0.4171 with S.E.: 0.0336
## T2 statistic: 68.74 on ??? degrees of freedom.
## Log-likelihood value: -261.6297
```

This table summarises the six models.

    ##                Log-lik     Training      Test
    ## Linear       -409.3242 2.8457252399 3.2407702
    ## Quadratic    -476.7665 4.3696270802 4.3196471
    ## Cubic        -531.1224 6.1492525667 5.9178962
    ## FBM gam=0.50 -195.3932 0.0017734653 0.8581557 
    ## FBM gam=0.62 -193.9948 0.0009220163 0.8318510 (not yet converged)
    ## FBM gam=0.99 -261.6297 0.4170764576 0.7075868
