
The predicted log likelihood feature is a built-in feature into the EM reporting of the `iprior()` function. The purpose is to give an indication to the user of how long the EM has left to converge. The increase in successive log-likelihood values are assumed to follow a geometric progression. The previous three log-likelihood values are used to calculate the common ratio, and this is used to calculate the predicted log-likelihood value. See the formula below:

``` r
At iteration i,
    dloglik <- log.lik_i - log.lik_(i-1)
    dloglikold <- log.lik_(i-1) - log.lik_(i-2)
    a <- ifelse(0 < dloglik < dloglikold, dloglik/dloglikold, 0)
    predloglik <- log.lik_(i-1) + dloglik/(1-a)
```

Part of this feature is also the ability to track the progression of the parameter estimates. However, when there are a lot of scale parameters, the EM feedback can get quite messy, so there is an option to turn this off. More on this in the section below.

Also included is a separate function which allows the user to retrieve and manipulate the output of the predicted log-likelihood table and the parameter estimates. This is achieved by storing all the relevant values for each iteration. Thus far, it is not known whether this would impact the speed of the programme, although this might be the case for large sample sizes.

Using the predicted log-likelihood feature
------------------------------------------

The feature is activated by including `progress = "full"` in the list of `control`. An example of the feature in action is given below.

``` r
data(cats, package = "MASS")
mod.iprior <- iprior(Hwt ~ Bwt + Sex, data = cats, control = list(progress = "full"))
##                     Log-lik. Pred.log-l. Delta_i,i-1     lambda1     lambda2         psi 
## Iteration 0:      -566.54630          NA          NA  0.00833121  0.10527778  1.34248827 .......
## Iteration 100:    -260.46782  -260.35895  0.00319779  0.72238929  -0.0023325  0.48061117 ........
## Iteration 200:    -260.35306  -260.33707  0.00031731  0.88124663  -0.0024694  0.47846524 .......
## Iteration 300:    -260.33884  -260.33584  5.1771e-05  0.94644071  -0.0024754  0.47787867 ........
## Iteration 400:    -260.33635  -260.33574  9.9369e-06  0.97531998  -0.0024720  0.47765551 .......
## Iteration 500:    -260.33586  -260.33573  2.0368e-06  0.98846797  -0.0024694  0.47756032 ........
## Iteration 600:    -260.33575  -260.33573  4.2968e-07  0.99452293  -0.0024680  0.47751775 .......
## Iteration 695:    -260.33573  -260.33573  9.9177e-08  0.99723067  -0.0024673  0.47749896 
## EM complete.
```

The table shows the log-likelihood and predicted log-likelihood values, given by the columns `Log-lik.` and `Pred.log-l.` respectively. The column `Delta_i,i-1` gives the increase in log-likelihood value from that iteration and the previous one. For example, the difference between the log-likelihood value at iteration 100 and iteration 99 is given in the table as `0.00263415`. The remaining columns are the estimates for the scale parameters `lambda` and precision parameter `psi`. To be clear, `psi = 1 / sigma ^ 2`, where `sigma` is the standard deviation of the errors.

Suppressing the parameter estimates
-----------------------------------

As mentioned, the EM feedback can get very messy when the number of `lambda` parameters is large. To suppress the parameter estimates from the reporting, use the option `progress = "predloglik"`.

``` r
mod.iprior <- iprior(Hwt ~ Bwt + Sex, data = cats, control = list(progress = "predloglik"))
##                     Log-lik. Pred.log-l. Delta_i,i-1 
## Iteration 0:      -539.79424          NA          NA .......
## Iteration 100:    -260.47744  -260.36127  0.00348234 ........
## Iteration 200:    -260.35401  -260.33718  0.00033612 .......
## Iteration 300:    -260.33900  -260.33584  5.4424e-05 ........
## Iteration 400:    -260.33638  -260.33574  1.0416e-05 .......
## Iteration 500:    -260.33586  -260.33573  2.1324e-06 ........
## Iteration 600:    -260.33575  -260.33573  4.4959e-07 .......
## Iteration 698:    -260.33573  -260.33573  9.9063e-08 
## EM complete.
```

Note that by default, the predicted log-likelihood feature is turned off (i.e. `progress = "lite"`). In this case, only the log-likelihood values are reported at every iteration. To turn the programme completely silent, use `progress = "none"`. Another way of completely turning off this feature is by using `silent = TRUE`.

Controlling the number of feedback lines
----------------------------------------

The number of feedback lines reported is determined by the report interval option `report`. By default, this is set to every 100 iterations, but this can be changes as in the example below.

``` r
mod.iprior <- iprior(Hwt ~ Bwt + Sex, data = cats, control = list(progress = "full", report = 1, maxit = 5))
##                     Log-lik. Pred.log-l. Delta_i,i-1     lambda1     lambda2         psi 
## Iteration 0:      -359.15572          NA          NA  0.05555280  0.07617445  1.07868529 
## Iteration 1:      -323.63278          NA  35.5229399  0.07373934  0.06415980  0.85387694 ........
## Iteration 2:      -302.42336  -270.99576  21.2094215  0.09527597  0.05051727  0.72531205 .......
## Iteration 3:      -289.42976  -268.87992  12.9936031  0.11789785  0.03614776  0.64881295 .......
## Iteration 4:      -280.87075  -264.35141  8.55900707  0.13995077  0.02302862  0.60012208 ........
## Iteration 5:      -275.11203  -263.26936  5.75872028  0.16028400  0.01312935  0.56767642 ........
## EM NOT CONVERGED!
```

The function `progress()`
-------------------------

There is also a separate function for which the user can extract the table, regardless of whether the progress option was called in running the I-prior model. The function `progress()` takes two arguments:

-   `object` being the fitted I-prior model (an object of class `ipriorMod`); and
-   `interval` being an optional argument to specify how many lines the table should be reporting on. Available options are
    -   `interval = "auto"` *(default)* The table will be trimmed to show a maximum of 10 lines, including the zeroth and last iteration.
    -   `interval = "all"` As the name implies, the full table will be shown.
    -   `interval = c` where `c` is any numeric number. This displays the table at every `c`th iteration.

Here's an example of how to use this function.

``` r
mod.iprior <- iprior(Hwt ~ Bwt + Sex, data = cats, control = list(progress = "none"))
progress(mod.iprior, 250)
##                Log-likelihood Pred.log-lik. Delta(i,i-1)    lambda1
## Iteration 0:        -345.4825            NA           NA 0.04449667
## Iteration 250:      -260.3432     -260.3361 1.289448e-04 0.91923036
## Iteration 500:      -260.3359     -260.3357 2.103759e-06 0.98828720
## Iteration 697:      -260.3357     -260.3357 9.927334e-08 0.99722945
##                     lambda2       psi
## Iteration 0:    0.010745622 0.7488034
## Iteration 250: -0.002475386 0.4781084
## Iteration 500: -0.002469415 0.4775616
## Iteration 697: -0.002467324 0.4774990
```

Even though the I-prior function was called without the `progress` option, the user is still able retrieve the progress table. Here, the `interval` option was set to 500, so every 500th iteration is reported. Because there was only a maximum of 684 iterations, there were only 3 lines to display. This `interval` option can of course be changed as required. This is useful to produce plots such as these:

![](The-predicted-log-likelihood-feature_files/figure-markdown_github/ex5-1.png)
