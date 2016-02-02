## Introduction

The `update()` function is used to re-run the EM algorithm on the model. This is especially useful when you start off with a model with either a small `maxit` or loose stopping criteria, such that the model has not reached convergence. Then the `update()` automatically uses the last known parameter estimates and re-runs the model again. Several options can be supplied to make it even more useful. Some use cases are described below.

### Use case 1: Model not yet reached convergence

Suppose we have fitted a model which has not yet reached convergence, such as

```r
> mod.iprior <- iprior(stack.loss ~ ., data=stackloss, maxit=100)
Iteration 0:    Log-likelihood = -29764.182 ...............
Iteration 100:  Log-likelihood = -56.348287 
EM NOT CONVERGED!
```

There are two ways of re-running this model. The tedious way would be to extract the parameter values from the stored `mod.iprior`, and supply it to the `iprior()` function, i.e. doing 

```r
> Alpha <- mod.iprior$alpha; Alpha
[1] 17.52381
> Lambda <- mod.iprior$lambda; Lambda
[1]  0.0414242  0.2248451 -0.0123189
> Psi <- mod.iprior$psi; Psi
[1] 0.1057157
> mod.iprior <- iprior(stack.loss ~ ., data=stackloss, alpha=Alpha, lambda=Lambda, psi=Psi)
[Output omitted]
```

The `update()` function streamlines this process, and one simply has to call `update(mod.iprior)` to get it working.

```r
> update(mod.iprior)
Updating mod.iprior with the following call: 

iprior(formula = stack.loss ~ ., data = stackloss, maxit = 100, 
    alpha = 17.5238095238095, lambda = c(0.0414242001390975, 
    0.224845094298094, -0.0123189031850132), psi = 0.105715707172772)

Iteration 0:    Log-likelihood = -56.348287 ..............
Iteration 89:   Log-likelihood = -56.347910 
EM complete.
```

The `update()` function automatically re-runs the I-prior model and stores it in the original model - in the case above, it was `mod.iprior`. There is no need for a separate assignment such as `mod.iprior <- update(mod.iprior)`.

It is important to note that the updated model inherits the options of the previous I-prior model. For example, `maxit` has not changed from 100 (by default, this is 50,000). The exception to this rule is the `progress` option - it will always default to `progress="lite"`. 

### Use case 2: Re-running the EM with different options

You can supply the `update()` function with any of the `iprior()` [options](https://github.com/haziqjamil/iprior/wiki/List-of-options). For example, you might like to loosen the stopping criterion if the EM is taking too long.

```r
> mod.iprior <- iprior(mathach ~ ses + schoolid + ses:schoolid, data=hsb.small, maxit=10)
Iteration 0:    Log-likelihood = -627052.67 ..
Iteration 10:   Log-likelihood = -2138.1594 
EM NOT CONVERGED!
> update(mod.iprior, stop.crit=0.01, maxit=100)
Updating mod.iprior with the following call: 

iprior(formula = mathach ~ ses + schoolid + ses:schoolid, data = hsb.small, 
    maxit = 100, alpha = 13.7221307776466, lambda = c(0.314430876923908, 
    0.123641031980811), psi = 0.0279750663351799, stop.crit = 0.01)

Iteration 0:    Log-likelihood = -2138.1594 ..
Iteration 10:   Log-likelihood = -2137.8062 
EM complete.
```

If there is ever a case where you would like to re-run the EM from a specific set of starting values, this is possible, by simply supplying the `update()` function with the arguments `alpha`, `lambda`, and `psi`.

### Use case 3: Re-running a model with the `parsm` option changed

Perhaps you have run a model with the `parsm` option toggled to `TRUE`, but instead you desired a non-parsimonious model to be fitted. Of course you can re-run the model using the regular `iprior()` function, but `update()` works as well.

```r
> update(mod.iprior, parsm=F)
Lambda was reset because parsimonious option changed.
Updating mod.iprior with the following call: 

iprior(formula = mathach ~ ses + schoolid + ses:schoolid, data = hsb.small, 
    maxit = 100, alpha = 13.7326944307416, psi = 0.0280089999438082, 
    stop.crit = 0.01, parsm = F)

Iteration 0:    Log-likelihood = -2155.2754 ...
Iteration 17:   Log-likelihood = -2137.6221 
EM complete.
```

In this case, only the parameter values for `alpha` and `psi` are kept at the previous values. `lambda` values will be reset, since the number of `lambda` parameters are likely to change so keeping the previous value will result in a mismatch in the dimension of `lambda`. A message will inform the user thusly.

### Use case 4: Changing formula

Suppose the following model was fitted:

```r
mod.iprior <- iprior(Hwt ~ Bwt + Sex, data=cats)
```

The `update()` function allows the user to update the formula as follows:

```r
update(mod.iprior, formula=Hwt ~ Bwt + Sex + Bwt:Sex) #this adds the interaction term
update(mod.iprior, formula=Hwt ~ .^2)                 #same as above
update(mod.iprior, formula= ~ .^2)                    #same as above
update(mod.iprior, formula= ~ . - Sex)                #model Hwt ~ Bwt only
```

For more information, consult R's `update.formula()` [help file](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/update.formula.html).

### Use case 5: Changing `x` or `y` values

Although not recommended, the `iprior()` can be fitted from data frames `x` and vectors `y`. An example of this would be

```r
> x <- data.frame(cats$Bwt, cats$Sex)
> y <- cats$Hwt
> mod.iprior <- iprior(x=x, y=y)
[Output omitted]
```

Suppose we have updated values for `cats$Bwt`, given by `x[,1] <- cats$Bwt + rnorm(144)`. We can then update the model as follows:

```r
> update(mod.iprior, x=x)
Updating mod.iprior with the following call: 

iprior(x = new.x, y = y, alpha = 10.6305555555556, lambda = c(0.997244394666367, 
-0.00246736157640577), psi = 0.477481760045151)

Iteration 0:    Log-likelihood = -367.95530 ...............
Iteration 100:  Log-likelihood = -316.19889 .
Iteration 105:  Log-likelihood = -316.19889 
EM complete.
```