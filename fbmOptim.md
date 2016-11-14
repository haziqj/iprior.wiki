
This describes how to obtain the optimum Hurst coefficient for an FBM I-prior model. The function `fbmOptim()` performs a golden section search in `(0,1)` in order to minimise the profiled deviance `d(gamma) = d(lambda, psi, gamma)` where the parameters `lambda` and `psi` both depend on the Hurst coefficient `gamma`. We illustrate this with the Tecator data set.

``` r
mod <- kernL(y = fatTrain, absorpTrain, model = list(kernel = "FBM"))
(mod.fit <- fbmOptim(mod))
## Hurst =  0.381966 
## Hurst =  0.618034 
## Hurst =  0.236068 
## Hurst =  0.421476 
## Hurst =  0.4929078 
## Hurst =  0.5407017 
## Hurst =  0.57024 
## Hurst =  0.5224461 
## Hurst =  0.5519843 
## Hurst =  0.5371891 
## Hurst =  0.5407424 
## Hurst =  0.5450365 
## Hurst =  0.5423826 
## Hurst =  0.541581 
## Hurst =  0.5433963 
## Hurst =  0.5440228 
## Hurst =  0.5430091 
## Hurst =  0.5436356 
## Hurst =  0.5432484 
## Hurst =  0.5434877 
## Hurst =  0.5433398 
## Hurst =  0.543437 
## Hurst =  0.5433963 
## Optimum Hurst coefficient found.
## 
## Preparing iprior output... DONE.
## 
## Call:
## iprior(y = y, x, model = mod)
## 
## RKHS used: Fractional Brownian Motion with Hurst coef. 0.5434, with a single scale parameter.
## 
## 
## Parameter estimates:
##  (Intercept)       lambda          psi 
## 1.729312e+01 7.065825e-02 6.139198e+05 
```

The optimum value for the Hurst coefficient is 0.5434. The value of the Hurst coefficient for each stage of the search is reported. To silence the reporting, use the option `silent = TRUE`.

Now the question is whether or not the profiled deviance is unimodal in `gamma`? If it is not, then perhaps the golden section search should be replaced with something like a non-linear optimiser. Although we have not looked at it analytically, we could do a rough plot of the deviance value given some gamma values. This is plotted below for the Tecator data set.

![](fbmOptim_files/figure-markdown_github/plotgam-1.png)