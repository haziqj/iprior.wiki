
The main syntax to fit an I-prior model is by calling the function `iprior()`. However, it is also possible to fit the model in two stages. First, load the data into a `ipriorKernel` object, where the data is prepared and stored for further use. This `ipriorKernel` object can then be passed to the `iprior()` function to fit the model using an EM algorithm, or alternatively it is possible to directly maximise the (marginal) log-likelihood of the I-prior model using standard optimisation routines.

The kernel loader
-----------------

To load data into a `ipriorKernel` object, the syntax is exactly the same as fitting an I-prior model. Instead of calling `iprior()`, the user calls `kernL()` instead. Also, there is no `control = list()` options as these are mainly EM algorithm control options. To illustrate this, consider the `stackloss` dataset.

``` r
str(stackloss)
## 'data.frame':    21 obs. of  4 variables:
##  $ Air.Flow  : num  80 80 75 62 62 62 62 62 58 58 ...
##  $ Water.Temp: num  27 27 25 24 22 23 24 24 23 18 ...
##  $ Acid.Conc.: num  89 88 90 87 87 87 93 93 87 80 ...
##  $ stack.loss: num  42 37 37 28 18 18 19 20 15 14 ...
```

To load the model `stack.loss ~ Air.Flow + Water.Temp + Acid.Conc.` into an `ipriorKernel` object, run the following code.

``` r
(mod1 <- kernL(stack.loss ~ ., data = stackloss))
## 
## Sample size =  21 
## Number of x variables, p =  3 
## Number of scale parameters, l =  3 
## Number of interactions =  0 
## 
## Info on H matrix:
## 
## List of 3
##  $ Air.Flow  : Canonical [1:21, 1:21] 383 383 285.2 30.8 30.8 ...
##  $ Water.Temp: Canonical [1:21, 1:21] 34.87 34.87 23.06 17.15 5.34 ...
##  $ Acid.Conc.: Canonical [1:21, 1:21] 7.37 4.65 10.08 1.94 1.94 ...
```

Some basic information on the loaded kernel matrices are shown, such as the sample size, number of explanatory variables used, the number of unique scale parameters in the model and whether there are any interactions or not. Other `model = list()` control options which are used for the `iprior()` function can be used here as well. The information shown will adjust accordingly depending on what model options were chosen. This can be useful for verifying the correct model before fitting it.

To fit this model, simply call the `iprior()` function.

``` r
mod1.fit <- iprior(mod1)
## Iteration 0:    Log-likelihood = -111.91943 .......
## Iteration 100:  Log-likelihood = -56.348071 .......
## Iteration 182:  Log-likelihood = -56.347910 
## EM complete.
(mod1.sum <- summary(mod1.fit))
## 
## Call:
## iprior(formula = stack.loss ~ ., data = stackloss)
## 
## RKHS used:
## Canonical (Air.Flow, Water.Temp, Acid.Conc.) 
## with multiple scale parameters.
## 
## Residuals:
##    Min. 1st Qu.  Median 3rd Qu.    Max. 
## -7.4230 -1.7040 -0.3864  1.8700  5.7680 
## 
##                 Estimate    S.E.      z P[|Z>z|]    
## (Intercept)      17.5238  0.6709 26.119   <2e-16 ***
## lam1.Air.Flow     0.0407  0.0249  1.634    0.102    
## lam2.Water.Temp   0.2223  0.1369  1.623    0.105    
## lam3.Acid.Conc.  -0.0123  0.0104 -1.181    0.238    
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 182
## Standard deviation of errors: 3.075 with S.E.: 0.5045
## T2 statistic: 1.842 on ??? degrees of freedom.
## Log-likelihood value: -56.34791
```

Any of the `control` options will work even for fitting an `ipriorKernel` object.

Maximising the marginal log-likelihood
--------------------------------------

One of the advantages of having this two step approach to fitting I-prior models is the ability to use other optimisers to find the maximum likelihood estimates of the parameters. Functions such as `logLik()` and `deviance()` also work on `ipriorKernel` objects. Either of these, together with the `ipriorKernel` object is passed to an optimiser to find the ML estimates.

Here we illustrate by minimised the deviance, which is equivalent to maximising the likelihood, by using the built-in function `optim()`.

``` r
(res.optim <- optim(abs(rnorm(4)), fn = deviance, object = mod1, 
                    method = "L-BFGS-B", lower = c(-Inf, -Inf, -Inf, 1e-9)))
## $par
## [1]  0.04081030  0.22250668 -0.01227747  0.10575589
## 
## $value
## [1] 112.6958
## 
## $counts
## function gradient 
##       64       64 
## 
## $convergence
## [1] 0
## 
## $message
## [1] "CONVERGENCE: REL_REDUCTION_OF_F <= FACTR*EPSMCH"

# Compare with EM algorithm
coef(mod1.fit)[-1]  
##     lambda1     lambda2     lambda3         psi 
##  0.04073836  0.22225007 -0.01226054  0.10578916
deviance(mod1.fit)
## [1] 112.6958
```

In this case we can see that either method gives the same results. Any optimiser can be used, as long as 1) it does not require a gradient function to be supplied, and 2) parameter constraints can be specified. The `optim` with `method = "L-BFGS-B"` is one such method. The only constraint required on the parameters is that `psi` must not be zero - otherwise, the variance parameter will be infinite. We can't exactly let psi reach zero, so setting this to a very small number (such as `1e-9`) avoids any numerical problems.

As for timing, the two methods are pretty similar in run time, with `optim` probably being slightly faster. Typically, the EM takes more iterations to reach convergence than a direct optimisation, but generally each EM iteration is faster than an each evaluation of the function in `optim`.

``` r
microbenchmark(
  EM    = iprior(mod1, control = list(silent = TRUE)),
  optim = optim(par = abs(rnorm(4)), fn = deviance, object = mod1, 
                method = "L-BFGS-B", lower = c(-Inf, -Inf, -Inf, 1e-9))
)
## Unit: milliseconds
##   expr       min       lq     mean   median       uq      max neval cld
##     EM 108.23799 199.0932 233.1874 223.4914 261.4552 370.6602   100   b
##  optim  80.11447 147.4948 183.3832 178.3223 218.3209 315.0009   100  a
```

The observed Fisher information matrix for the parameters is the Hessian matrix evaluated at the ML estimates. This is done by calling `optimHess()`. The squar root of the diagonals of the negative inversed observed Fisher matrix gives the standard errors of the parameters.

``` r
Fish.matrix <- optimHess(par = res.optim$par, logLik, object = mod1)
(se <- sqrt(diag(solve(-Fish.matrix))))
## [1] 0.02442077 0.14497080 0.01868089 0.03396964
```

The standard errors as obtained by the EM algorithm are

``` r
mod1.sum$coefficients[, 2][-1]
##   lam1.Air.Flow lam2.Water.Temp lam3.Acid.Conc. 
##          0.0249          0.1369          0.0104
mod1.sum$psi.and.se[2]
##            
## 0.03471597
```

which are slightly different, but not too far off. This is likely due to the Hessian computed being an approximation, whereas with the EM, the standard errors are calculated using an exact formula.

The `ipriorOptim()` function
----------------------------

The EM algorithm implemented in the `iprior` package is more suited to estimating an I-prior model compared to a direct maximisation of the (marginal) likelihood, in that a direct maximisation of the I-prior likelihood may sometimes result in ill-conditioned variance matrices due to the nature of the parameterisation of the I-prior model. However, the downside of the EM algorithm is that it can be very slow to converge for certain and large datasets.

The `ipriorOptim()` function combines the EM algorithm with a direct maximisation of the likelihood. First, the EM algorithm is performed for a maximum of five iterations. This is mainly to get a fairly stable set of parameter values which are then passed to `optim()` to minimise the negative log-likelihood. The method used for optim is `"L-BFGS-B"`, as the `psi` parameter of the I-prior model needs to be contrained to be greater than zero.

The `ipriorOptim()` function is used in conjunction with the kernel loader.

``` r
data(hsbsmall)
mod <- kernL(mathach ~ ses * schoolid, hsbsmall)
mod.fit <- ipriorOptim(mod)
## Iteration 0:    Log-likelihood = -12261.048 
## Iteration 1:    Log-likelihood = -3348.2905 ........
## Iteration 2:    Log-likelihood = -2380.0985 .......
## Iteration 3:    Log-likelihood = -2198.8822 .......
## Iteration 4:    Log-likelihood = -2156.0595 ........
## Iteration 5:    Log-likelihood = -2144.6129 ........
## EM NOT CONVERGED!
## 
## Now switching to optim...
## 
## final  value 2137.812398 
## converged
## 
## Preparing iprior output... DONE.
```

The output is an `ipriorMod` object which is indifferentiable from calling `iprior()`. That is, all the methods available for `iprior()` is also available for the `ipriorOptim()` function.

``` r
summary(mod.fit)
## 
## Call:
## iprior(formula = mathach ~ ses * schoolid, data = hsbsmall)
## 
## RKHS used:
## Pearson (schoolid) 
## Canonical (ses) 
## with multiple scale parameters.
## 
## Residuals:
##    Min. 1st Qu.  Median 3rd Qu.    Max. 
## -17.270  -4.175   0.271   4.479  15.600 
## 
##               Estimate    S.E.      z P[|Z>z|]    
## (Intercept)    13.6833  0.2372 57.675   <2e-16 ***
## lam1.ses        0.3962  0.1396  2.837    0.005 ** 
## lam2.schoolid   0.1340  0.0267  5.015   <2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM failed to converge. No. of iterations: 1
## Standard deviation of errors: 5.97 with S.E.: 0.1667
## T2 statistic: 16.92 on ??? degrees of freedom.
## Log-likelihood value: -2137.809
```

For most models, just running the EM algorithm should be sufficient. However, the kernel loader feature provides a flexible alternative to fitting the model, and the `ipriorOptim()` a convenient wrapper for `iprior()` and `optim()`.
