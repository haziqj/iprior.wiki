
> This section describing the ANOVA RKKS is not yet complete.

In an I-prior model, an interaction between two variables is essentially the Hadamard product between the two kernel matrices. We are typically interested in interactions between a set of data `x1` which induces a Canonical RKHS of functions, and `x2` which induces a Pearson RKHS of functions. This interaction effect is akin to modelling "varying slopes and intercept" in a multilevel model - without the interaction then it would be like fitting a "varying intercepts" model. Technically, the set of `x1` and `x2` (with the interactions) induces a reproducing kernel Krein (RKKS) space of functions, and this space is called the ANOVA RKKS.

The next section describes the treatment of the scale parameters for each of the RKHS for `x1` and `x2`. Note that for simplicity we only describe two variables, but of course there can be as many variables as needed with two-way interactions between any meaninful pair of variables.

Two ways of implementing interactions in I-prior models
-------------------------------------------------------

There are two ways we can model interactions. The first, is the *non-parsimonious method*, whereby additional scale parameters are added for the interaction terms. For instance, given variables `x1, ..., xp`, the scale for `xi:xj` is given by `lambdaij`, say. Thus, the maximum number of scale parameters is `p + p(p-1)/2`.

The second method is the *parsimonious method*. Here, the scale parameter for the interaction term between `xi` and `xj` is the product between the two scale parameters, i.e. `lambdai*lambdaj`. Therefore, a model with variables `x1, ..., xp` with every two-way interactions possible included has at most `p` scale parameters. There are potentially a much smaller number of parameters to estimate as compared to the first method.

The `iprior()` function can handle both of these methods, either through a formula or non-formula call to the function:

``` r
# These are all equivalent calls using formula input
iprior(y ~ (x1 + x2) ^ 2, data)
iprior(y ~ x1 + x2 + x1:x2, data)
iprior(y ~ x1 * x2, data)
iprior(y ~ . ^ 2, data)

# This is how to call interactions not using formula
iprior(y, x1, x2, model = list(interactions = c("1:2")))
```

The parsimonious interactions method is called by default, but if one wishes to do the non-parsimonious method, one simply needs to add to the model option list `parsm = FALSE`.

Illustrated example with simulated dataset
------------------------------------------

A multi-level dataset (20 groups, 10 observations per group, thus sample size is 200) was simulated from the following random effects model:

<img src="On-interactions_files/figure-markdown_github/re-model.png" width="350">

with `beta0 = 5`, `beta1 = -2`, `phi0 = 2`, `phi1 = 0.75` and `phi01 = 1.2`. The error standard deviation was `sigma = 0.5`. This dataset is available in the R/iprior package, and it is called `simdat`.

``` r
data(simdat, package = "iprior")
str(simdat)
## 'data.frame':    200 obs. of  3 variables:
##  $ y  : num  3.53 3.44 4.15 4.91 5.13 ...
##  $ x  : num  2.556 1.592 0.875 0.804 1.888 ...
##  $ grp: Factor w/ 20 levels "1","2","3","4",..: 1 1 1 1 1 1 1 1 1 1 ...
```

We can fit an I-prior model to this data set using the command below.

``` r
mod.iprior1 <- iprior(y ~ x + grp + x:grp, data = simdat, 
                      model = list(parsm = FALSE))
```

We can call `summary(mod.iprior)` to see inspect the model fit, and `plot(mod.iprior)` to look at the fitted regression lines on the dataset.

``` r
summary(mod.iprior1)
## 
## Call:
## iprior(formula = y ~ x + grp + x:grp, data = simdat)
## 
## RKHS used:
## Pearson (grp) 
## Canonical (x) 
## with multiple scale parameters.
## 
## Residuals:
##    Min. 1st Qu.  Median 3rd Qu.    Max. 
## -0.8252 -0.1515  0.1574  0.4726  1.2680 
## 
##             Estimate   S.E.      z P[|Z>z|]    
## (Intercept)   1.7449 0.0389 44.840   <2e-16 ***
## lam1.x        0.0385 0.0155  2.486    0.013 *  
## lam2.grp      0.0224 0.0033  6.812   <2e-16 ***
## lam3.x:grp    0.0114 0.0017  6.788   <2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 4040
## Standard deviation of errors: 0.5243 with S.E.: 0.0292
## T2 statistic: 38.6 on ??? degrees of freedom.
## Log-likelihood value: -253.1099

plot(mod.iprior1, plots = "fitted")
```

<img src="On-interactions_files/figure-markdown_github/sum.mod1-1.png" style="display: block; margin: auto;" />

We can also look at how the I-prior fitted values compare against the fitted values from a random effects model. The random effects model was fitted in R using the package `lme4`, although there exists other packages to perform multi-level modelling.

``` r
attach(simdat)
plotColours <- rainbow(length(unique(grp)))
mod.re <- lme4::lmer(y ~ 1 + x + (1 + x | grp))
yhat.re <- fitted(mod.re)
plot(yhat.re, fitted(mod.iprior1), type = "n", 
     xlab = "Random effects model predicted values", 
     ylab = "I-prior fitted values", 
     main = "Comparison between I-prior and random effects model predicted values")
text(yhat.re, fitted(mod.iprior1), grp, col = plotColours[as.numeric(grp)], cex = 0.8)
abline(a = 0, b = 1)
```

<img src="On-interactions_files/figure-markdown_github/mod.mixed1-1.png" style="display: block; margin: auto;" />

``` r
detach(simdat)
```

We can see look at the same model with parsimonious interactions. Note that the parsimonious option is called by default, so we do not need to specify it explicitly in the model call.

``` r
mod.iprior2 <- iprior(y ~ x + grp + x:grp, data = simdat)
```

``` r
summary(mod.iprior2)
## 
## Call:
## iprior(formula = y ~ x + grp + x:grp, data = simdat)
## 
## RKHS used:
## Pearson (grp) 
## Canonical (x) 
## with multiple scale parameters.
## 
## Residuals:
##    Min. 1st Qu.  Median 3rd Qu.    Max. 
## -0.8229 -0.1519  0.1566  0.4727  1.2690 
## 
##             Estimate   S.E.      z  P[|Z>z|]    
## (Intercept)   1.7449 0.0390 44.696 < 2.2e-16 ***
## lam1.x        0.4690 0.0400 11.739 < 2.2e-16 ***
## lam2.grp      0.0236 0.0013 17.866 < 2.2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## EM converged to within 1e-07 tolerance. No. of iterations: 2150
## Standard deviation of errors: 0.526 with S.E.: 0.0276
## T2 statistic: 37.55 on ??? degrees of freedom.
## Log-likelihood value: -255.4543
```

There is virtually no difference between the two models for this simple example, although for more complex models there might be. Of note, the standard deviation of errors in `mod.iprior2` is comparable to that of `mod.iprior1`.

And to illustrate the fact that having no interactions is similar to modelling varying intercepts only, we do the following:

``` r
mod.iprior3 <- iprior(y ~ x + grp, data = simdat)
```

``` r
plot(mod.iprior3, plots = "fitted")
```

<img src="On-interactions_files/figure-markdown_github/plot.mod3-1.png" style="display: block; margin: auto;" />

which is definitely not a good fit for this dataset.

Using the FBM kernel
--------------------

One of the advantages of using I-prior models over the "classical" mixed models is that we can easily swap the Canonical kernel for the Fractional Brownian Motion kernel, which in effect does one-dimensional smoothing over the set of points. This could provide better predictive abilities. The plot of the fitted regression curve for a "multilevel one-dimensional smoothing" model using I-priors is shown below.

<img src="On-interactions_files/figure-markdown_github/plot.mod4-1.png" style="display: block; margin: auto;" />
