
This section of the wiki describes available features inside the R/iprior package. Details are also available in the help files of the package, which can be accessed via `?iprior`.

Model fitting
-------------

The package was designed to mimic the `lm()` linear model in R. As such, many of the functionalities that come with `lm()` are also available with `iprior()`. Firstly, the basic syntax to regress the response variable `y` against the explanatory variable `x = data.frame(x1, x2, x3)` using an I-prior model is:

``` r
# Formula fit
iprior(y ~ ., data = x)
iprior(y ~ x1 + x2 + x3, data = x)

# Non-formula fit
iprior(y, x$x1, x$x2, x$x3)
```

The above are all equivalent calls to fit the same model. Several model options can be called to give fit more complex models. These are summarised in the two tables below (one for formula syntax, and the other for non-formula):

#### Formula fit syntax

<table>
<colgroup>
<col width="38%" />
<col width="25%" />
<col width="35%" />
</colgroup>
<thead>
<tr class="header">
<th align="left">Model</th>
<th align="left">Formula syntax</th>
<th align="left">Options</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td align="left"><p><code>y = lam1*H1 + lam2*H2 + lam3*H3 + eps</code></p></td>
<td align="left"><p><code>y ~ x1 + x2 + x3</code></p></td>
<td align="left"><p>None</p></td>
</tr>
<tr class="even">
<td align="left"><p><code>y = lam(H1 + H2 + H3) + eps</code></p></td>
<td align="left"><p><code>y ~ x1 + x2 + x3</code></p></td>
<td align="left"><p><code>model = list(one.lam = TRUE)</code></p></td>
</tr>
<tr class="odd">
<td align="left"><p><code>y = lam1*H1 + lam2*H2 + lam1*lam2*H1*H2</code></p></td>
<td align="left"><p><code>y ~ x1 + x2 + x1:x2</code></p></td>
<td align="left"><p>None</p></td>
</tr>
<tr class="even">
<td align="left"><p><code>y = lam1*H1 + lam2*H2 + lam3*H12</code></p></td>
<td align="left"><p><code>y ~ x1 + x2 + x1:x2</code></p></td>
<td align="left"><p><code>model = list(parsm = FALSE)</code></p></td>
</tr>
<tr class="odd">
<td align="left"><p><code>y = lam1*H1 + lam1^2 * H1^2 + lam2*H2 + eps</code></p></td>
<td align="left"><p><code>y ~ x1 + I(x1^2) + x2</code></p></td>
<td align="left"><p><code>model = list(order = c(&quot;1&quot;, &quot;1^2&quot;, &quot;2&quot;)</code></p></td>
</tr>
<tr class="even">
<td align="left"><p><code>y = lam1*H1 + lam2 * H1^2 + lam3*H2 + eps</code></p></td>
<td align="left"><p><code>y ~ x1 + I(x1^2) + x2</code></p></td>
<td align="left"><p>None</p></td>
</tr>
<tr class="odd">
<td align="left"><p><code>y = lam1(H1 + H2) + lam2*H3 + eps</code></p></td>
<td align="left"><p><em>unable to fit using formula</em></p></td>
<td align="left"><p>N/A</p></td>
</tr>
</tbody>
</table>

#### Non-formula fit syntax

<table>
<colgroup>
<col width="35%" />
<col width="23%" />
<col width="41%" />
</colgroup>
<thead>
<tr class="header">
<th align="left">Model</th>
<th align="left">Non-formula syntax</th>
<th align="left">Options</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td align="left"><p><code>y = lam1*H1 + lam2*H2 + lam3*H3 + eps</code></p></td>
<td align="left"><p><code>y, x[, 1], x[, 2], x[, 3]</code></p></td>
<td align="left"><p>None</p></td>
</tr>
<tr class="even">
<td align="left"><p><code>y = lam(H1 + H2 + H3) + eps</code></p></td>
<td align="left"><p><code>y, x</code></p></td>
<td align="left"><p>None</p></td>
</tr>
<tr class="odd">
<td align="left"><p><code>y = lam1*H1 + lam2*H2 + lam1*lam2*H1*H2</code></p></td>
<td align="left"><p><code>y, x[, 1], x[, 2]</code></p></td>
<td align="left"><p><code>model = list(interactions = c(&quot;1:2&quot;)</code></p></td>
</tr>
<tr class="even">
<td align="left"><p><code>y = lam1*H1 + lam2*H2 + lam3*H12</code></p></td>
<td align="left"><p><code>y, x[, 1], x[, 2]</code></p></td>
<td align="left"><p><code>model = list(interactions = c(&quot;1:2&quot;), parsm = FALSE)</code></p></td>
</tr>
<tr class="odd">
<td align="left"><p><code>y = lam1*H1 + lam1^2 * H1^2 + lam2*H2 + eps</code></p></td>
<td align="left"><p><code>y, x[, 1], x[, 1]^2, x[, 2]</code></p></td>
<td align="left"><p><code>model = list(order = c(&quot;1&quot;, &quot;1^2&quot;, &quot;2&quot;)</code></p></td>
</tr>
<tr class="even">
<td align="left"><p><code>y = lam1*H1 + lam2 * H1^2 + lam3*H2 + eps</code></p></td>
<td align="left"><p><code>y, x[, 1], x[, 1]^2, x[, 2]</code></p></td>
<td align="left"><p>None</p></td>
</tr>
<tr class="odd">
<td align="left"><p><code>y = lam1(H1 + H2) + lam2*H3 + eps</code></p></td>
<td align="left"><p><code>y, x[, c(1, 2)], x[, 2]</code></p></td>
<td align="left"><p>None</p></td>
</tr>
</tbody>
</table>

Advanced usage to fit complex models
------------------------------------

There are three types of kernel functions supported in the current version of the package: Pearson RKHS, Canonical RKHS and Fractional Brownian Motion (FBM) with Hurst coefficient `gamma`. The first kernel is specifically used for categorical variables, and in R this is used automatically if the object is of type `factor`. The other two kernels are meant to be used with continuous variables.

By default, continuous variables are applied the Canonical RKHS. To use the FBM RKHS instead, the syntax is as follows:

``` r
iprior(y ~ x1 + x2 + x3, model = list(kernel = "FBM", Hurst = <value>))
```

where `<value>` is any number between `0` and `1`. The Hurst coefficient defaults to `0.5` without specifying it explicitly. In the above example, there are three explanatory variables but only a single definition of `"FBM"` was required. It is also possible to specify a specific kernel to each individual variable. For example,

``` r
iprior(y ~ x1 + x2 + x3, model = list(kernel = c("FBM", "Canonical", "FBM")))
```

will set the FBM kernel to variables `x1` and `x3`, and the Canonical kernel to `x2`. Note that at present, it is not possible to set different Hurst coefficients for different variables, although it is not clear whether this is beneficial or not.

If the third variable happens to be a categorical variable for which a Pearson RKHS applies, then either of the following calls will work.

``` r
iprior(y ~ x1 + x2 + x3, model = list(kernel = c("FBM", "Canonical", "Pearson")))
iprior(y ~ x1 + x2 + x3, model = list(kernel = c("FBM", "Canonical")))  # not explicitly specifying the last kernel
```

General-purpose functions built in
----------------------------------

Suppose an I-prior model was fit into the R object `mod`. A summary of the model fit can be obtained by calling `summary(mod)`. Other useful functions are:

-   `coef(mod)` Gets the coefficients of the I-prior model. Individual parameters can be obtained too: `mod$alpha`, `mod$lambda`, and `mod$psi`.
-   `sigma(mod)` Gets the residual standard deviation `sigma` (which is `1 / sqrt(mod$psi)`).
-   `fitted(mod)` Gets the predicted `y` values, i.e. the posterior estimates of the I-prior model for the responses.
-   `resid(mod)` Gets the residuals of the I-prior model.
-   `predict(mod, newdata)` Obtain predicted values at `newdata`. Note that `newdata` has to be a similarly structured dataframe as the dataframe used to fit the I-prior model, if using formula. Otherwise, this is a list if using non-formula.
-   `plot(mod)` Produces plot of fitted regression curve, plot of fitted vs. residuals, and a QQ-plot of the residuals.
-   `logLik(mod)` Retrieves the log-likelihood value of the last parameter values of the EM algorithm.
-   `deviance(mod)` Retrieves the deviance, i.e. minus twice the log-likelihood.
