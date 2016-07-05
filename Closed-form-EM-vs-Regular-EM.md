
For simple models which are of the form `y = lam1*H1 + ... + lamp*Hp + <any interaction terms>`, the M-step involves a system of linear equations for which the closed form epxressions for the scale parameter `lambda` exists. Thus, each EM iteration is simply an updating routine of the parameters. This *closed form EM* procedure is well known and applies when the likelihood is of an exponential family form (which the I-prior model is, for such models).

For more complex models, such as models which contain *higher order terms*, then closed form expressions of the M-step do not generally exist. Even if they do, it involves solving a system of polynomials in `lambda` which are of order two or greater. By higher order terms, we mean models of the form `y = lam1*H(1) + lam1^2 * H(1^2) + ... + <any interaction terms>` or similar. In this example, this model has a second order term for the scale parameter `lam1`. One could also specify even higher order terms, such as cubic or quartic terms, and add in any interactions - which would make the I-prior model very complex indeed. Note that `H(1)` is the kernel matrix for variable 1, and the term `H(1^2)` refers to the kernel matrix for the squared elements of variable 1 - and not the square of the matrix `H(1)`.

In order to fit such models, then a *regular EM* is employed, whereby the E-step is maximised by way of a built-in optimised in R. This is built into the current version of the package, and there is even an option for the user to force the `iprior()` function to use the regular EM if they so wish.

We will use the `stackloss` dataset to illustrate the difference between the closed form EM and the regular EM.

``` r
mod.cf <- iprior(stack.loss ~ ., stackloss)
mod.r  <- iprior(stack.loss ~ ., stackloss, control = list(force.regEM = TRUE))
```

``` r
summary(mod.cf)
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
## -7.4240 -1.7040 -0.3861  1.8700  5.7690 
## 
##                 Estimate    S.E.      z P[|Z>z|]    
## (Intercept)      17.5238  0.6711 26.113   <2e-16 ***
## lam1.Air.Flow     0.0408  0.0250  1.634    0.102    
## lam2.Water.Temp   0.2226  0.1371  1.623    0.105    
## lam3.Acid.Conc.  -0.0123  0.0104 -1.182    0.237    
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 297
## Standard deviation of errors: 3.075 with S.E.: 0.5046
## T2 statistic: 1.835 on ??? degrees of freedom.
## Log-likelihood value: -56.34791

summary(mod.r)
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
## -7.4230 -1.7040 -0.3868  1.8700  5.7680 
## 
##                 Estimate    S.E.      z P[|Z>z|]    
## (Intercept)      17.5238  0.6708 26.122   <2e-16 ***
## lam1.Air.Flow     0.0407  0.0243  1.677    0.094 .  
## lam2.Water.Temp   0.2220  0.1443  1.538    0.124    
## lam3.Acid.Conc.  -0.0123  0.0186 -0.657    0.511    
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 320
## Standard deviation of errors: 3.074 with S.E.: 0.4935
## T2 statistic: 1.845 on ??? degrees of freedom.
## Log-likelihood value: -56.34792
```

We do expect similar, if not identical, results from both methods. The parameter estimates are comparable and the log-likelihood value differs by a minute amount (by 1 at the 5th decimal place). The explanation for the differing standard errors is that the regular EM will calculate these by inverting the negative Hessian evaluated at the maximum likelihood estimates, which is found by an approximation method, while the closed form EM uses an exact formula.

In terms of timing, it is obvious that the closed form EM outperforms the regular EM by a factor of about 10:

``` r
microbenchmark(
  closed_form = iprior(stack.loss ~ ., stackloss, control = list(silent = TRUE)),
  regular     = iprior(stack.loss ~ ., stackloss, control = list(silent = TRUE, force.regEM = TRUE)),
  times       = 10
)
## Unit: milliseconds
##         expr       min        lq      mean    median        uq       max
##  closed_form  126.0828  152.7584  182.3719  169.6184  205.4529  251.2198
##      regular 1904.9669 2435.5047 2554.2197 2599.7577 2851.8800 3030.2858
##  neval cld
##     10  a 
##     10   b
```
