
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

where <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;f_0&space;=&space;(f(x_1),&space;\dots,&space;f(x_n))^\top" title="\mathbf f_0 = (f_0(x_1), \dots, f_0(x_n))^\top" /> and <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H" title="\mathbf H" /> is the covariance kernel. Typically, and in the `iprior` package, <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;f_0" title="\mathbf f_0" /> is set to zero. The covariance kernel is an <img src="https://latex.codecogs.com/gif.latex?\inline&space;n&space;\times&space;n" title="n \times n" /> symmetric, positive definite matrix with <img src="https://latex.codecogs.com/gif.latex?\inline&space;(i,j)" title="(i,j)" /> elements <img src="https://latex.codecogs.com/gif.latex?\inline&space;h_\phi(x_i,&space;x_j)" title="h_\phi(x_i, x_j)" />, where <img src="https://latex.codecogs.com/gif.latex?\inline&space;h_\phi" title="h_\phi" /> is a kernel function which may depend on some parameters <img src="https://latex.codecogs.com/gif.latex?\inline&space;\phi" title="\phi" />. These kernels are explained [here](https://github.com/haziqjamil/iprior/wiki/Kernel-functions).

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

The I-prior framework allows us to estimate GPR models. All we have to do is work with the root covariance kernels <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H^{1/2}" title="\mathbf H^{1/2}" />, and define <img src="https://latex.codecogs.com/gif.latex?\inline&space;\tilde\lambda&space;=&space;\lambda^2/\sigma^2&space;=&space;\lambda^2\psi" title="\tilde\lambda = \lambda^2/\sigma^2 = \lambda^2\psi" /> and we arrive at the same parameterisation as the GPR model. As of version `0.6.4.9002`, the package can accommodate GPR models through an optional `model` setting `rootkern = TRUE`. This is illustrated as follows:

``` r
# GPR with linear kernel
(mod.fit <- iprior(stack.loss ~ ., stackloss, model = list(rootkern = TRUE, one.lam = TRUE)))
## Iteration 0:    Log-likelihood = -270.17007 .......
## Iteration 100:  Log-likelihood = -58.961132 ........
## Iteration 200:  Log-likelihood = -58.900623 .......
## Iteration 300:  Log-likelihood = -58.900244 .
## Iteration 308:  Log-likelihood = -58.900243 
## EM complete.
## 
## Call:
## iprior(formula = stack.loss ~ ., data = stackloss)
## 
## GPR with Canonical covariance kernel.
## 
## Parameter estimates:
## (Intercept)      lambda       sigma 
##  17.5238095   0.6586727   3.1554258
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
## (Intercept)   17.524  0.113 155.121   <2e-16 ***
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

> **WARNING**. Since the package was intended mainly to fit I-prior models, minimal GPR support is offered. In particular, only GPR models with a single scale parameter (with option `one.lam = TRUE`) makes sense to be fitted using the package. The main reason for this is the EM was not designed with GPR models in mind - the posterior distribution of the random effects is different in GPR and in I-prior models.

For multiple GP priors with multiple covariance kernels which require multiple lambdas, direct maximisation would be required. The following is one such way to do this, but has not been verified

``` r
# Load covariance kernels into mod. There are 3 lambda parameters and 1 psi to 
# estimate. Use optim to minimise deviance
mod <- kernL(y ~ x1 + x2 + x3, data, model = list(rootkern = TRUE))
res <- optim(par = c(1, 1, 1, 1), fn = deviance, object = mod,
             method = "L-BFGS", lower = c(-Inf, -Inf, -Inf, 1e-9))
# Convert to GPR parameterisation
lambda.tilde <- res$par[1:3] * res$par[4]
sigma <- 1 / sqrt(res$par[4])
```

Prediction
----------

With a normal zero mean and covariance <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;A" title="\mathbf A" /> on <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;f" title="\mathbf f" />, the posterior mean of <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;f" title="\mathbf f" /> is given by the equation

<!-- $$ -->
<!-- \hat{\mathbf f} = (\hat f(x_1), \dots, \hat f(x_n))^\top = \mathbf A(\mathbf A + \sigma^2 \mathbf I_n)^{-1}\mathbf y -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?\hat{\mathbf&space;f}&space;=&space;(\hat&space;f(x_1),&space;\dots,&space;\hat&space;f(x_n))^\top&space;=&space;\mathbf&space;A(\mathbf&space;A&space;&plus;&space;\sigma^2&space;\mathbf&space;I_n)^{-1}\mathbf&space;y" title="\hat{\mathbf f} = (\hat f(x_1), \dots, \hat f(x_n))^\top = \mathbf A(\mathbf A + \sigma^2 \mathbf I_n)^{-1}\mathbf y" />

where the responses are centred. In particular, for the GPR model, <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;A&space;=&space;\tilde\lambda\mathbf&space;H&space;=&space;\lambda^2\psi\mathbf&space;H" title="\mathbf A = \tilde\lambda\mathbf H = \lambda^2\psi\mathbf H" />, where <img src="https://latex.codecogs.com/gif.latex?\inline&space;\psi&space;=&space;1/\sigma^2" title="\psi = 1/\sigma^2" /> is the error precision. For prediction of new data points <img src="https://latex.codecogs.com/gif.latex?\inline&space;x^*&space;=&space;(x^*_1,&space;\dots,&space;x^*_m)" title="x^* = (x^*_1, \dots, x^*_m)" />, replace the kernel matrix <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H" title="\mathbf H" /> in the first occurence of <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;A" title="\mathbf A" /> in the formula above with the <img src="https://latex.codecogs.com/gif.latex?\inline&space;m&space;\times&space;n" title="m \times n" /> <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H^*" title="\mathbf H^*" />, where the <img src="https://latex.codecogs.com/gif.latex?\inline&space;(i,j)" title="(i,j)" /> entries of this matrix are

<!-- $$ -->
<!-- \mathbf H^*(i,j) = h_\phi(x^*_i, x_j) -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?\mathbf&space;H^*(i,j)&space;=&space;h_\phi(x^*_i,&space;x_j)" title="\mathbf H^*(i,j) = h_\phi(x^*_i, x_j)" />

That is, the predicted data points are <!-- $$ --> <!-- \hat{\mathbf f}^* = (\hat f(x_1^*), \dots, \hat f(x_m^*))^\top =  \hat\lambda^2\hat\psi \mathbf H^*\left(\lambda^2\psi\mathbf H + \frac{1}{\psi} \mathbf I_n\right)^{-1}\mathbf y --> <!-- $$ -->

<img src="https://latex.codecogs.com/gif.latex?\hat{\mathbf&space;f}^*&space;=&space;(\hat&space;f(x_1^*),&space;\dots,&space;\hat&space;f(x_m^*))^\top&space;=&space;\hat\lambda^2\hat\psi&space;\mathbf&space;H^*\left(\lambda^2\psi\mathbf&space;H&space;&plus;&space;\frac{1}{\psi}&space;\mathbf&space;I_n\right)^{-1}\mathbf&space;y" title="\hat{\mathbf f}^* = (\hat f(x_1^*), \dots, \hat f(x_m^*))^\top = \hat\lambda^2\hat\psi \mathbf H^*\left(\lambda^2\psi\mathbf H + \frac{1}{\psi} \mathbf I_n\right)^{-1}\mathbf y" />

and again note that the estimates <img src="https://latex.codecogs.com/gif.latex?\inline&space;\hat\lambda" title="\hat\lambda" /> and <img src="https://latex.codecogs.com/gif.latex?\inline&space;\hat\psi" title="\hat\psi" /> are the ones from the I-prior parameterisation, i.e. extracted from `mod.fit$lambda$` and `mod.fit$psi` respectively.
