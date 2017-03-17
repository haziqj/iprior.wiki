
Fitting Gaussian process regression models
------------------------------------------

Consider the regression model

<!-- $$ -->
<!-- y_i = f(x_i) + \epsilon_i \\ -->
<!-- \epsilon_i \sim \text{N} (0, \sigma^2) \\ -->
<!-- i = 1,\dots,n -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?\begin{gathered}&space;y_i&space;=&space;f(x_i)&space;&plus;&space;\epsilon_i&space;\\&space;\epsilon_i&space;\sim&space;\text{N}&space;(0,&space;\sigma^2)&space;\\&space;i&space;=&space;1,\dots,n&space;\end{gathered}" title="\begin{gathered} y_i = f(x_i) + \epsilon_i \\ \epsilon_i \sim \text{N} (0, \sigma^2) \\ i = 1,\dots,n \end{gathered}" />

A Gaussian process regression (GPR) is the above regression model with a Gaussian process prior on <img src="https://latex.codecogs.com/gif.latex?\inline&space;f" title="f" />, i.e.

<!-- $$ -->
<!-- (f(x_1), \dots, f(x_n))^\top \sim \text{N}(\mathbf f_0, \mathbf H) -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?(f(x_1),&space;\dots,&space;f(x_n))^\top&space;\sim&space;\text{N}(\mathbf&space;f_0,&space;\mathbf&space;H)" title="(f(x_1), \dots, f(x_n))^\top \sim \text{N}(\mathbf f_0, \mathbf H)" />

where <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;f_0&space;=&space;(f(x_1),&space;\dots,&space;f(x_n))^\top" title="\mathbf f_0 = (f(x_1), \dots, f(x_n))^\top" /> and <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H" title="\mathbf H" /> is the covariance kernel. Typically, and in the `iprior` package, <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;f_0" title="\mathbf f_0" /> is set to zero. The covariance kernel is an <img src="https://latex.codecogs.com/gif.latex?\inline&space;n&space;\times&space;n" title="n \times n" /> symmetric, positive definite matrix with <img src="https://latex.codecogs.com/gif.latex?\inline&space;(i,j)" title="(i,j)" /> elements <img src="https://latex.codecogs.com/gif.latex?\inline&space;h_\phi(x_i,&space;x_j)" title="h_\phi(x_i, x_j)" />, where <img src="https://latex.codecogs.com/gif.latex?\inline&space;h_\phi" title="h_\phi" /> is a kernel function which may depend on some parameters <img src="https://latex.codecogs.com/gif.latex?\inline&space;\phi" title="\phi" />. These kernels are explained [here](https://github.com/haziqjamil/iprior/wiki/Kernel-functions).

Comparison to I-priors
----------------------

An I-prior on <img src="https://latex.codecogs.com/gif.latex?\inline&space;f" title="f" /> is

<!-- $$ -->
<!-- (f(x_1), \dots, f(x_n))^\top \sim \text{N}(\mathbf f_0, \sigma^{-2}\mathbf H^2) -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?(f(x_1),&space;\dots,&space;f(x_n))^\top&space;\sim&space;\text{N}(\mathbf&space;f_0,&space;\sigma^{-2}\mathbf&space;H^2)" title="(f(x_1), \dots, f(x_n))^\top \sim \text{N}(\mathbf f_0, \sigma^{-2}\mathbf H^2)" />

The joint marginal distribution of the <img src="https://latex.codecogs.com/gif.latex?\inline&space;y_i" title="y_i" />s is multivariate normal some mean <img src="https://latex.codecogs.com/gif.latex?\inline&space;\boldsymbol\alpha" title="\boldsymbol\alpha" /> and variance <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;V_y" title="\mathbf V_y" />. For simplicity, assume one kernel is used, and it is scaled by a scaling parameter <img src="https://latex.codecogs.com/gif.latex?\inline&space;\lambda" title="\lambda" />, i.e. the kernel matrix is <img src="https://latex.codecogs.com/gif.latex?\inline&space;\lambda&space;\mathbf&space;H" title="\lambda \mathbf H" />. Under a GP prior,

<!-- $$ -->
<!-- \mathbf V_y = \lambda \mathbf H + \sigma^2 \mathbf I_n -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?\mathbf&space;V_y&space;=&space;\lambda&space;\mathbf&space;H&space;&plus;&space;\sigma^2&space;\mathbf&space;I_n" title="\mathbf V_y = \lambda \mathbf H + \sigma^2 \mathbf I_n" />

while under an I-prior,

<!-- $$ -->
<!-- \mathbf V_y = \lambda^2\sigma^{-2} \mathbf H^2 + \sigma^2 \mathbf I_n -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?\mathbf&space;V_y&space;=&space;\lambda^2\sigma^{-2}&space;\mathbf&space;H^2&space;&plus;&space;\sigma^2&space;\mathbf&space;I_n" title="\mathbf V_y = \lambda^2\sigma^{-2} \mathbf H^2 + \sigma^2 \mathbf I_n" />

Estimating GPR models
---------------------

The I-prior framework allows us to estimate GPR models. All we have to do is work with the root covariance kernels <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H^{1/2}" title="\mathbf H^{1/2}" />, and define <img src="https://latex.codecogs.com/gif.latex?\inline&space;\tilde\lambda&space;=&space;\lambda^2/\sigma^2" title="\tilde\lambda = \lambda^2/\sigma^2" /> and we arrive at the same parameterisation as the GPR model. As of version `0.6.4.9002`, the package can accommodate GPR models through an optional `model` setting `rootkern = TRUE`. This is illustrated as follows:

``` r
# GPR with linear kernel
(mod.fit <- iprior(stack.loss ~ ., stackloss, model = list(rootkern = TRUE, one.lam = TRUE)))
## Iteration 0:    Log-likelihood = -263.23967 .......
## Iteration 100:  Log-likelihood = -58.957395 ........
## Iteration 200:  Log-likelihood = -58.900601 .......
## Iteration 300:  Log-likelihood = -58.900244 .
## Iteration 306:  Log-likelihood = -58.900243 
## EM complete.
## 
## Call:
## iprior(formula = stack.loss ~ ., data = stackloss)
## 
## GPR with Canonical covariance kernel.
## 
## Parameter estimates:
## (Intercept)      lambda       sigma 
##   17.523810    0.658651    3.155419
```

``` r
# GPR with FBM kernel
mod <- kernL(stack.loss ~ ., stackloss, 
             model = list(kernel = "FBM", rootkern = TRUE, one.lam = TRUE))
mod.fit <- fbmOptim(mod, silent = TRUE)
summary(mod.fit)
## 
## Call:
## iprior(y = y, x, model = mod)
## 
## GPR covariance kernel:
## Fractional Brownian Motion with Hurst coef. 0.44603 (Air.Flow + Water.Temp + Acid.Conc.) 
## 
## Residuals:
##      Min.   1st Qu.    Median   3rd Qu.      Max. 
## -0.501500 -0.038530 -0.001505  0.027340  0.498500 
## 
##             Estimate   S.E.       z P[|Z>z|]    
## (Intercept)   17.524  0.113 155.120   <2e-16 ***
## lambda        12.371 12.819   0.965    0.335    
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Routine converged via EM and direct optimisation.
## Standard deviation of errors: 1.39 with S.E.: 5.0029
## Log-likelihood value: -60.31451
```

All the usual methods associated with `ipriorMod` or `ipriorKernel` objects should be preserved. This includes `fitted()`, `predict()`, `logLik()`, `coef()` etc.

Note that the coefficients from `coef()` would give the `lambda` in the correct GPR parameterisation, whereas extracting manually from `mod.fit$lambda` would give the `lambda` in the I-prior parameterisation. In other words,

``` r
coef(mod.fit)["lambda"] == mod.fit$lambda ^ 2 * mod.fit$psi == mod.fit$lambda ^ 2 / mod.fit$sigma ^ 2
```

and the standard errors in `summary()` have been adjusted accordingly (using the delta method).
