
Two ways of implementing interactions in I-prior models
-------------------------------------------------------

``` r
# Parsimonious method
mod1 <- ipriorOptim(kernL(y ~ . ^ 2, simdat), control = list(silent = TRUE))
summary(mod1)
## 
## Call:
## iprior(formula = y ~ .^2, data = simdat)
## 
## RKHS used:
## Pearson (grp) 
## Canonical (x) 
## with multiple scale parameters.
## 
## Residuals:
##    Min. 1st Qu.  Median 3rd Qu.    Max. 
## -0.8230 -0.1519  0.1566  0.4727  1.2690 
## 
##             Estimate   S.E.      z  P[|Z>z|]    
## (Intercept)   1.7449 0.0391 44.684 < 2.2e-16 ***
## lam1.x        0.4684 0.0399 11.725 < 2.2e-16 ***
## lam2.grp      0.0237 0.0013 17.838 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 0.5262 with S.E.: 0.0276
## Log-likelihood value: -255.4544
```

``` r
# Non-parsimonious method
mod2 <- ipriorOptim(kernL(y ~ . ^ 2, simdat, model = list(parsm = FALSE)), 
                    control = list(silent = TRUE))
summary(mod2)
## 
## Call:
## iprior(formula = y ~ .^2, data = simdat)
## 
## RKHS used:
## Pearson (grp) 
## Canonical (x) 
## with multiple scale parameters.
## 
## Residuals:
##    Min. 1st Qu.  Median 3rd Qu.    Max. 
## -0.8253 -0.1514  0.1575  0.4725  1.2680 
## 
##             Estimate   S.E.      z P[|Z>z|]    
## (Intercept)   1.7449 0.0390 44.764   <2e-16 ***
## lam1.x        0.0402 0.0160  2.519    0.012 *  
## lam2.grp      0.0225 0.0033  6.814   <2e-16 ***
## lam3.x:grp    0.0115 0.0017  6.789   <2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 0.5251 with S.E.: 0.0293
## Log-likelihood value: -253.1138
```

Comparison
----------

Look at how different the fitted values are.

``` r
fit1 <- fitted(mod1)
fit2 <- fitted(mod2)
plot(fit1, fit2, 
     xlab = "Fitted values of parsimonious model", 
     ylab = "Fitted values of non-parsimonious model")
abline(0, 1)
```

![](On-interactions-2_files/figure-markdown_github/unnamed-chunk-3-1.png)

``` r
plot(fit1 - fit2, ylab = "Difference between the two models' fitted values")
abline(0, 0)
```

![](On-interactions-2_files/figure-markdown_github/unnamed-chunk-3-2.png)

What is the mean squared error?

``` r
# Parsimonious model
(mean((fit1 - simdat$y) ^ 2))
## [1] 0.221821

# Non-parsimonious model
(mean((fit2 - simdat$y) ^ 2))
## [1] 0.2218011
```
