## Introduction

The predicted log likelihood feature is a built-in feature into the EM reporting of the `iprior()` function. The purpose is to give an indication to the user of how long the EM has left to converge. The increase in successive log-likelihood values are assumed to follow a geometric progression. The previous three log-likelihood values are used to calculate the common ratio, and this is used to calculate the predicted log-likelihood value. See the formula below:

```r
At iteration i,
    dloglik <- log.lik_i - log.lik_(i-1)
    dloglikold <- log.lik_(i-1) - log.lik_(i-2)
    a <- ifelse(0 < dloglik < dloglikold, dloglik/dloglikold, 0)
    predloglik <- log.lik_(i-1) + dloglik/(1-a)
```

Part of this feature is also the ability to track the progression of the parameter estimates. However, when there are a lot of scale parameters, the EM feedback can get quite messy, so there is an option to turn this off. More on this in the section below.

Also included is a separate function which allows the user to retrieve and manipulate the output of the predicted log-likelihood table and the parameter estimates. This is achieved by storing all the relevant values for each iteration. Thus far, it is not known whether this would impact the speed of the programme, although this might be the case for large sample sizes.

### Using the predicted log-likelihood feature

The feature is activated by calling the option `progress="full"`, as detailed in the wiki [here](https://github.com/haziqjamil/iprior/wiki/List-of-options). An example of the feature in action is given below.

```r
> mod.iprior <- iprior(Hwt ~ Bwt + Sex, data=cats, progress="full")
                    Log-lik. Pred.log-l. Delta_i,i-1     lambda1     lambda2         psi 
Iteration 0:      -82136.515          NA          NA  0.01643479  0.05898128  10.0000000 ...............
Iteration 100:    -260.44633  -260.35455  0.00263415  0.74169168  -0.0023669  0.47749215 ...............
Iteration 200:    -260.35047  -260.33682  0.00026940  0.89000967  -0.0024735  0.47748873 ...............
Iteration 300:    -260.33837  -260.33581  4.4096e-05  0.95063266  -0.0024759  0.47748494 ...............
Iteration 400:    -260.33625  -260.33573  8.4230e-06  0.97735984  -0.0024720  0.47748313 ...............
Iteration 500:    -260.33583  -260.33573  1.7126e-06  0.98946595  -0.0024693  0.47748230 ...............
Iteration 600:    -260.33575  -260.33573  3.5780e-07  0.99501154  -0.0024679  0.47748191 .............
Iteration 683:    -260.33573  -260.33573  9.8500e-08  0.99725727  -0.0024674  0.47748176 
EM complete.
```

The table shows the log-likelihood and predicted log-likelihood values, given by the columns `Log-lik.` and `Pred.log-l.` respectively. The column `Delta_i,i-1` gives the increase in log-likelihood value from that iteration and the previous one. For example, the difference between the log-likelihood value at iteration 100 and iteration 99 is given in the table as `0.00263415`. The remaining columns are the estimates for the scale parameters `lambda` and precision parameter `psi`. To be clear, `psi = 1/sigma^2`, where `sigma` is the standard deviation of the errors.

### Suppressing the parameter estimates

As mentioned, the EM feedback can get very messy when the number of `lambda` parameters is large. To suppress the parameter estimates from the reporting, use the option `progress="predloglik"`.

```r
> mod.iprior <- iprior(Hwt ~ Bwt + Sex, data=cats, progress="predloglik")
                    Log-lik. Pred.log-l. Delta_i,i-1 
Iteration 0:      -81859.874          NA          NA ...............
Iteration 100:    -260.42773  -260.35033  0.00211457 ...............
Iteration 200:    -260.34850  -260.33661  0.00023081 ...............
Iteration 300:    -260.33805  -260.33580  3.8490e-05 ...............
Iteration 400:    -260.33619  -260.33573  7.4052e-06 ...............
Iteration 500:    -260.33582  -260.33573  1.5103e-06 ...............
Iteration 600:    -260.33575  -260.33573  3.1597e-07 ............
Iteration 675:    -260.33573  -260.33573  9.8527e-08 
EM complete.
```

Note that by default, the predicted log-likelihood feature is turned off (i.e. `progress="lite"`). In this case, only the log-likelihood values are reported at every iteration. To turn the programme completely silent, use `progress="none"`.

### Controlling the number of feedback lines

The number of feedback lines reported is determined by the report interval option `report.int`. By default, this is set to every 100 iterations. Changing this value also changes the number of feedback lines. For example,

```r
> mod.iprior <- iprior(Hwt ~ Bwt + Sex, data=cats, progress="full", report.int=1, maxit=5)
                    Log-lik. Pred.log-l. Delta_i,i-1     lambda1     lambda2         psi 
Iteration 0:      -74560.293          NA          NA  0.06658201  0.09601270  10.0000000 
Iteration 1:      -315.24339          NA  74245.0494  0.06675280  0.06514711  0.48066578 ...............
Iteration 2:      -284.93101  -284.91863  30.3123820  0.13581695  0.04546397  0.42628094 ...............
Iteration 3:      -275.04325  -270.25648  9.88776392  0.17828273  0.02745166  0.44260994 ...............
Iteration 4:      -270.13977  -265.31578  4.90348132  0.20670495  0.01426528  0.45946940 ...............
Iteration 5:      -267.70867  -265.31817  2.43109751  0.22744869  0.00692466  0.46906413 ...............
EM NOT CONVERGED!
```

### The function `progress()`

There is also a separate function for which the user can extract the table, regardless of whether the progress option was called in running the I-prior model. The function `progress()` takes two arguments:
- `x` being the stored I-prior model; and
- `interval` being an optional argument to specify how many lines the table should be reporting on. Available options are
    - `interval="auto" *(Default)* The table will be trimmed  to show a maximum of 10 lines, including the zeroth and last iteration.
    - `interval="all" As the name implies, the full table will be shown.
    - `interval=c` where `c` is any numeric number. This displays the table at every `c`th iteration.

Here's an example of how to use this function.

```r
> mod.iprior <- iprior(Hwt ~ Bwt + Sex, data=cats, progress="none")
> progress(mod.iprior, 500)
               Log-likelihood Pred.log-lik. Delta(i,i-1)    lambda1      lambda2        psi
Iteration 0:      -72263.6606            NA           NA 0.06404084  0.042876037 10.0000000
Iteration 500:      -260.3358     -260.3357 1.755188e-06 0.98934068 -0.002469356  0.4774823
Iteration 684:      -260.3357     -260.3357 9.935985e-08 0.99724644 -0.002467361  0.4774818
```

Even though the I-prior function was called without the `progress` option, the user is still able retrieve the progress table. Here, the `interval` option was set to 500, so every 500th iteration is reported. Because there was only a maximum of 684 iterations, there were only 3 lines to display. This `interval` option can of course be changed as required. This is useful to produce plots such as these:

![](https://github.com/haziqjamil/iprior/blob/pred-loglik/images/predloglik1.jpg)