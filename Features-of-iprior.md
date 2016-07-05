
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

General-purpose functions built in
----------------------------------

Suppose an I-prior model was fit into the R object `mod`. A summary of the model fit can be obtained by calling `summary(mod)`. Other useful functions are:

-   `coef(mod)` Gets the coefficients of the I-prior model. Individual parameters can be obtained too: `mod$alpha`, `mod$lambda`, `mod$psi`, and `mod$sigma` (which is `1 / sqrt(mod$psi)`).
-   `fitted(mod)` Gets the predicted `y` values, i.e. the posterior estimates of the I-prior model for the responses.
-   `resid(mod)` Gets the residuals of the I-prior model.
-   `predict(mod, newdata)` Obtain predicted values at `newdata`. Note that `newdata` has to be a similarly structured dataframe as the dataframe used to fit the I-prior model, if using formula. Otherwise, this is a list if using non-formula.
-   `plot(mod)` Produces plot of fitted regression curve, plot of fitted vs. residuals, and a QQ-plot of the residuals.
-   `logLik(mod)` Retrieves the log-likelihood value of the last parameter values of the EM algorithm.
-   `deviance(mod)` Retrieves the deviance, i.e. minus twice the log-likelihood.
