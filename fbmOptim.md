
This describes how to obtain the optimum Hurst coefficient for an FBM I-prior model. The function `fbmOptim()` performs a golden section search in `(0,1)` in order to minimise the profiled deviance `d(gamma) = d(lambda, psi, gamma)` where the parameters `lambda` and `psi` both depend on the Hurst coefficient `gamma`. We illustrate this with the Tecator data set.

``` r
mod <- kernL(y = fatTrain, absorpTrain, model = list(kernel = "FBM"))
(mod.fit <- fbmOptim(mod))
## Hurst =  0.381966 
## Hurst =  0.618034 
## Hurst =  0.236068 
## Hurst =  0.4200966 
## Hurst =  0.4957019 
## Hurst =  0.5514668 
## Hurst =  0.5200985 
## Hurst =  0.4668232 
## Hurst =  0.4846713 
## Hurst =  0.5050206 
## Hurst =  0.4914886 
## Hurst =  0.4992613 
## Hurst =  0.4940926 
## Hurst =  0.4930979 
## Hurst =  0.4924832 
## Hurst =  0.4934779 
## Hurst =  0.4928631 
## Hurst =  0.4932431 
## Hurst =  0.4930083 
## Hurst =  0.4931534 
## Hurst =  0.4930572 
## Hurst =  0.4930979 
## Optimum Hurst coefficient found.
## 
## Preparing iprior output... DONE.
## 
## Call:
## iprior(y = y, x, model = mod)
## 
## RKHS used: Fractional Brownian Motion with Hurst coef. 0.4931, with a single scale parameter.
## 
## 
## Parameter estimates:
##  (Intercept)       lambda          psi 
## 1.729312e+01 4.617036e-02 3.378684e+05
```

The optimum value for the Hurst coefficient is 0.4931. The value of the Hurst coefficient for each stage of the search is reported. To silence the reporting, use the option `silent = TRUE`.

Now the question is whether or not the profiled deviance is unimodal in `gamma`? If it is not, then perhaps the golden section search should be replaced with something like a non-linear optimiser. Although we have not looked at it analytically, we could do a rough plot of the deviance value given some gamma values. This is plotted below for the Tecator data set.

![](fbmOptim_files/figure-markdown_github/plotgam-1.png)
