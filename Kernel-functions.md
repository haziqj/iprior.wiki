
Short introduction to I-prior models
------------------------------------

For <img src="https://latex.codecogs.com/gif.latex?\inline&space;i&space;=&space;1,&space;\dots,&space;n" title="i = 1, \dots, n" />, consider the regression model

<!-- $$ -->
<!-- \begin{gathered} -->
<!-- y_i = \alpha + f(\mathbf x_i) + \epsilon_i \\ -->
<!-- (\epsilon_1, \dots, \epsilon_n) \sim \text{N}(\mathbf 0, \psi^{-1}\mathbf I_n) -->
<!-- \end{gathered} -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?\begin{gathered}&space;y_i&space;=&space;\alpha&space;&plus;&space;f(\mathbf&space;x_i)&space;&plus;&space;\epsilon_i&space;\\&space;(\epsilon_1,&space;\dots,&space;\epsilon_n)&space;\sim&space;\text{N}(\mathbf&space;0,&space;\psi^{-1}\mathbf&space;I_n)&space;\end{gathered}" title="\begin{gathered} y_i = \alpha + f(\mathbf x_i) + \epsilon_i \\ (\epsilon_1, \dots, \epsilon_n) \sim \text{N}(\mathbf 0, \psi^{-1}\mathbf I_n) \end{gathered}" />

<!-- where $f \in \mathcal F$, $y_i \in \mathbb R$, and $\mathbf x_i = (x_{i1}, \dots, x_{ip}) \in \mathcal X$. Let $\mathcal F$ be a reproducing kernel Hilbert space (RKHS) with kernel $h: \mathcal X \times \mathcal X \rightarrow \mathbb R$. Then, assuming it exists, the Fisher information $I[f]$ for the function $f$ is given by -->
where <img src="https://latex.codecogs.com/gif.latex?\inline&space;f&space;\in&space;\mathcal&space;F" title="f \in \mathcal F" />, <img src="https://latex.codecogs.com/gif.latex?\inline&space;y_i&space;\in&space;\mathbb&space;R" title="y_i \in \mathbb R" />, and <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;x_i&space;=&space;(x_{i1},&space;\dots,&space;x_{ip})&space;\in&space;\mathcal&space;X" title="\mathbf x_i = (x_{i1}, \dots, x_{ip}) \in \mathcal X" />. Let <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathcal&space;F" title="\mathcal F" /> be a reproducing kernel Hilbert space (RKHS) with kernel <img src="https://latex.codecogs.com/gif.latex?\inline&space;h:&space;\mathcal&space;X&space;\times&space;\mathcal&space;X&space;\rightarrow&space;\mathbb&space;R" title="h: \mathcal X \times \mathcal X \rightarrow \mathbb R" />. Then, assuming it exists, the Fisher information <img src="https://latex.codecogs.com/gif.latex?\inline&space;I[f]" title="I[f]" /> for the function <img src="https://latex.codecogs.com/gif.latex?\inline&space;f" title="f" /> is given by

<!-- $$ -->
<!-- I[f(\mathbf x_i), f(\mathbf x_i')] = \sum_{k=1}^n \sum_{l=1}^n \psi h_{\boldsymbol\lambda}(\mathbf x_i, \mathbf x_k) h_{\boldsymbol\lambda}(\mathbf x_i', \mathbf x_l). -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?I[f(\mathbf&space;x_i),&space;f(\mathbf&space;x_i')]&space;=&space;\sum_{k=1}^n&space;\sum_{l=1}^n&space;\psi&space;h_{\boldsymbol\lambda}(\mathbf&space;x_i,&space;\mathbf&space;x_k)&space;h_{\boldsymbol\lambda}(\mathbf&space;x_i',&space;\mathbf&space;x_l)." title="I[f(\mathbf x_i), f(\mathbf x_i')] = \sum_{k=1}^n \sum_{l=1}^n \psi h_{\boldsymbol\lambda}(\mathbf x_i, \mathbf x_k) h_{\boldsymbol\lambda}(\mathbf x_i', \mathbf x_l)." />

<!-- Let $\pi$ be a Gaussian distribution on the random vector $f$ with mean $f_0$ and covariance kernel $I[f]$. Then $\pi$ is called an I-prior for $f$. From this definition, the I-prior for $f$ has the following random-effect representation  -->
Let <img src="https://latex.codecogs.com/gif.latex?\inline&space;\pi" title="\pi" /> be a Gaussian distribution on the random vector <img src="https://latex.codecogs.com/gif.latex?\inline&space;f" title="f" /> with mean <img src="https://latex.codecogs.com/gif.latex?\inline&space;f_0" title="f_0" /> and covariance kernel <img src="https://latex.codecogs.com/gif.latex?\inline&space;I[f]" title="I[f]" />. Then <img src="https://latex.codecogs.com/gif.latex?\inline&space;\pi" title="\pi" /> is called an I-prior for <img src="https://latex.codecogs.com/gif.latex?\inline&space;f" title="f" />. From this definition, the I-prior for <img src="https://latex.codecogs.com/gif.latex?\inline&space;f" title="f" /> has the following random-effect representation

<!-- $$ -->
<!-- \begin{gathered} -->
<!-- f(\mathbf x_i) = f_0(\mathbf x_i) + \sum_{k=1}^n \psi h(\mathbf x_i, \mathbf x_k)w_k \\ -->
<!-- (w_1, \dots, w_n) \sim \text{N}(\mathbf 0, \psi\mathbf I_n) -->
<!-- \end{gathered} -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?\begin{gathered}&space;f(\mathbf&space;x_i)&space;=&space;f_0(\mathbf&space;x_i)&space;&plus;&space;\sum_{k=1}^n&space;\psi&space;h(\mathbf&space;x_i,&space;\mathbf&space;x_k)w_k&space;\\&space;(w_1,&space;\dots,&space;w_n)&space;\sim&space;\text{N}(\mathbf&space;0,&space;\psi\mathbf&space;I_n)&space;\end{gathered}" title="\begin{gathered} f(\mathbf x_i) = f_0(\mathbf x_i) + \sum_{k=1}^n \psi h(\mathbf x_i, \mathbf x_k)w_k \\ (w_1, \dots, w_n) \sim \text{N}(\mathbf 0, \psi\mathbf I_n) \end{gathered}" />

Typically, choose some prior mean for the function, such as <img src="https://latex.codecogs.com/gif.latex?\inline&space;f_0&space;=&space;0" title="f_0 = 0" />.

### The RKHS scale parameter

<!-- The scale of an RKHS $\mathcal F$ over a set $\mathcal X$ with kernel $h$ may be arbitrary. To resolve this, a scale parameter $\lambda \in \mathbb R$ is introduced, resulting in the RKHS denoted by $\mathcal F_\lambda$ with kernel $h_\lambda = \lambda h$. These scale parameters are estimated by maximum likelihood in the `iprior` package. -->
The scale of an RKHS <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathcal&space;F" title="\mathcal F" /> over a set <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathcal&space;X" title="\mathcal X" /> with kernel <img src="https://latex.codecogs.com/gif.latex?\inline&space;h" title="h" /> may be arbitrary. To resolve this, a scale parameter <img src="https://latex.codecogs.com/gif.latex?\inline&space;\lambda&space;\in&space;\mathbb&space;R" title="\lambda \in \mathbb R" /> is introduced, resulting in the RKHS denoted by <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathcal&space;F_\lambda" title="\mathcal F_\lambda" /> with kernel <img src="https://latex.codecogs.com/gif.latex?\inline&space;h_\lambda&space;=&space;\lambda&space;h" title="h_\lambda = \lambda h" />. These scale parameters are estimated by maximum likelihood in the `iprior` package.

Function spaces and kernels
---------------------------

The results of the Moore-Aronszajn Theorem gives us a bijection between the set of all positive-definite functions (i.e. reproducing kernels) and the set of all RKHS. By choosing a RKHS of functions to work with, we can achieve different modelling effects. Some commonly used models can be achieved using just the following kernels, or a combination of them.

### Canonical kernel

-   Covariates: Real valued.
-   Effect: "Straight line" functions.
-   Vector space: Canonical (`model` option `kernel = "Canonical"`).
-   Kernel function:
    -   Non-centred: <img src="https://latex.codecogs.com/gif.latex?\inline&space;h(x_i,&space;x_k)&space;=&space;x_i&space;x_k" title="h(x_i, x_k) = x_i x_k" />
    -   Centred: <img src="https://latex.codecogs.com/gif.latex?\inline&space;h(x_i,&space;x_k)&space;=&space;(x_i-\bar&space;x)(x_k&space;-&space;\bar&space;x)" title="h(x_i, x_k) = (x_i-\bar x)(x_k - \bar x)" /> *(used in package)*
-   Accessed through function `fnH2()`.

Example: Suppose we have covariate `x` of length `5` and we wish to find all entries of the matrix <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H&space;(i,j)&space;=&space;h(x_i,&space;x_j)" title="\mathbf H (i,j) = h(x_i, x_j)" />, for <img src="https://latex.codecogs.com/gif.latex?\inline&space;i,j=1,\dots,5" title="i,j=1,\dots,5" />.

``` r
x <- 1:5
fnH2(x)
##      [,1] [,2] [,3] [,4] [,5]
## [1,]    4    2    0   -2   -4
## [2,]    2    1    0   -1   -2
## [3,]    0    0    0    0    0
## [4,]   -2   -1    0    1    2
## [5,]   -4   -2    0    2    4
## attr(,"class")
## [1] "Canonical"
```

### Fractional Brownian Motion kernel

-   Covariates: Real valued.
-   Effect: "Smoothed" functions.
-   Vector space: Fractional Brownian Motion with Hurst coefficient `gamma` (`model` option `kernel = "FBM,gamma"`).
-   Kernel function:
    -   Non-centred: <img src="https://latex.codecogs.com/gif.latex?\inline&space;h(x_i,&space;x_k)&space;=&space;|x_i|^{2\gamma}&space;&plus;&space;|x_k|^{2\gamma}&space;-&space;|x_i-x_k|^{2\gamma}" title="h(x_i, x_k) = |x_i|^{2\gamma} + |x_k|^{2\gamma} - |x_i-x_k|^{2\gamma}" />
    -   Centred: <img src="https://latex.codecogs.com/gif.latex?h(x_i,&space;x_k)&space;=&space;-\frac{1}{2n}&space;\sum_{l=1}^n&space;\sum_{l'=1}^n&space;|x_i-x_k|^{2\gamma}&space;-&space;|x_i-x_l|^{2\gamma}&space;-&space;|x_k-x_{l'}|^{2\gamma}&space;&plus;&space;|x_l-x_{l'}|^{2\gamma}" title="h(x_i, x_k) = -\frac{1}{2n} \sum_{l=1}^n \sum_{l'=1}^n |x_i-x_k|^{2\gamma} - |x_i-x_l|^{2\gamma} - |x_k-x_{l'}|^{2\gamma} + |x_l-x_{l'}|^{2\gamma}" /> *(used in package)*

    with <img src="https://latex.codecogs.com/gif.latex?\inline&space;\gamma&space;\in&space;(0,1)" title="\gamma \in (0,1)" />. Note that when <img src="https://latex.codecogs.com/gif.latex?\inline&space;\gamma&space;=&space;1" title="\gamma = 1" />, the FBM kernel reduces to the Canonical kernel.
-   Accessed through function `fnH3()`.

Example: Suppose we have covariate `x` of length `5` and we wish to find all entries of the matrix <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H&space;(i,j)&space;=&space;h(x_i,&space;x_j)" title="\mathbf H (i,j) = h(x_i, x_j)" />, for <img src="https://latex.codecogs.com/gif.latex?\inline&space;i,j=1,\dots,5" title="i,j=1,\dots,5" /> using the FBM kernel with Hurst coefficient 0.5.

``` r
x <- 1:5
fnH3(x, gamma = 0.5)
##      [,1]          [,2]          [,3]          [,4] [,5]
## [1,]  1.2  4.000000e-01 -2.000000e-01 -6.000000e-01 -0.8
## [2,]  0.4  6.000000e-01 -1.110223e-16 -4.000000e-01 -0.6
## [3,] -0.2 -1.110223e-16  4.000000e-01 -1.110223e-16 -0.2
## [4,] -0.6 -4.000000e-01 -1.110223e-16  6.000000e-01  0.4
## [5,] -0.8 -6.000000e-01 -2.000000e-01  4.000000e-01  1.2
## attr(,"class")
## [1] "FBM,0.5"

# Equivalence to Canonical kernel when gamma = 1
str(fnH2(x))
##  Canonical [1:5, 1:5] 4 2 0 -2 -4 2 1 0 -1 -2 ...
str(fnH3(x, gamma = 1))
##  FBM,1 [1:5, 1:5] 4 2 0 -2 -4 2 1 0 -1 -2 ...
```

### Pearson kernel

-   Covariates: Nominal valued.
-   Effect: Grouping.
-   Vector space: Pearson (`model` option `kernel = "Pearson"`; automatically set when objects are of type `factor`).
-   Kernel function:
    -   <img src="https://latex.codecogs.com/gif.latex?\inline&space;h(x_i,&space;x_k)&space;=&space;\frac{\mathbb&space;I[x_1&space;=&space;x_k]}{p_i}&space;-&space;1" title="h(x_i, x_k) = \frac{\mathbb I[x_1 = x_k]}{p_i} - 1" />, where <img src="https://latex.codecogs.com/gif.latex?\inline&space;p_i&space;=&space;\mathbb&space;P[X&space;=&space;x_i]" title="p_i = \mathbb P[X = x_i]" />. Typically use the empirical value <img src="https://latex.codecogs.com/gif.latex?p_i&space;=&space;n_i/n" title="p_i = n_i/n" />, where <img src="https://latex.codecogs.com/gif.latex?\inline&space;n_i" title="n_i" /> is the number of <img src="https://latex.codecogs.com/gif.latex?\inline&space;X" title="X" /> equal to value of <img src="https://latex.codecogs.com/gif.latex?\inline&space;x_i" title="x_i" />.
-   Accessed through function `fnH1()`.

Example: Suppose we have covariate `x` of length `5` with only two unique values, and we wish to find all entries of the matrix <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H&space;(i,j)&space;=&space;h(x_i,&space;x_j)" title="\mathbf H (i,j) = h(x_i, x_j)" />, for <img src="https://latex.codecogs.com/gif.latex?\inline&space;i,j=1,\dots,5" title="i,j=1,\dots,5" />$.

``` r
(x <- factor(c("A", "A", "B", "B", "B")))
## [1] A A B B B
## Levels: A B
fnH1(x)
##      [,1] [,2]       [,3]       [,4]       [,5]
## [1,]  1.5  1.5 -1.0000000 -1.0000000 -1.0000000
## [2,]  1.5  1.5 -1.0000000 -1.0000000 -1.0000000
## [3,] -1.0 -1.0  0.6666667  0.6666667  0.6666667
## [4,] -1.0 -1.0  0.6666667  0.6666667  0.6666667
## [5,] -1.0 -1.0  0.6666667  0.6666667  0.6666667
## attr(,"class")
## [1] "Pearson"
```

### Mixed kernels

<!-- Let $\mathbf x_i$ be the $p$-dimensional vector of covariate relating to observation $i$. To calculate the kernel $h_\lambda(\mathbf x_i)$, just add the $p$ individual kernels together, as follows: -->
Let <img src="https://latex.codecogs.com/gif.latex?\inline&space;x_i" title="x_i" /> be the <img src="https://latex.codecogs.com/gif.latex?\inline&space;p" title="p" />-dimensional vector of covariate relating to observation <img src="https://latex.codecogs.com/gif.latex?\inline&space;i" title="i" />. To calculate the kernel <img src="https://latex.codecogs.com/gif.latex?\inline&space;h_\lambda(\mathbf&space;x_i)" title="h_\lambda(\mathbf x_i)" />, just add the <img src="https://latex.codecogs.com/gif.latex?\inline&space;p" title="p" /> individual kernels together, as follows:

<!-- $$ -->
<!-- h_\lambda(\mathbf x_i, \mathbf x_k) = \lambda_1h_1(x_{i1}, x_{k1}) + \cdots + \lambda_ph_p(x_{ip}, x_{kp}), -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?h_\lambda(\mathbf&space;x_i,&space;\mathbf&space;x_k)&space;=&space;\lambda_1h_1(x_{i1},&space;x_{k1})&space;&plus;&space;\cdots&space;&plus;&space;\lambda_ph_p(x_{ip},&space;x_{kp})," title="h_\lambda(\mathbf x_i, \mathbf x_k) = \lambda_1h_1(x_{i1}, x_{k1}) + \cdots + \lambda_ph_p(x_{ip}, x_{kp})," />

<!-- where $h_1, \dots, h_p$ can be one of the Canonical, FBM or Pearson kernels stated above. Note that unless all the variabels are on the same scale, or the variables had been standardised already, then it is more apt to introduce $p$ different scale parameters, one for each RKHS. -->
where <img src="https://latex.codecogs.com/gif.latex?\inline&space;h_1,&space;\dots,&space;h_p" title="h_1, \dots, h_p" /> can be one of the Canonical, FBM or Pearson kernels stated above. Note that unless all the variabels are on the same scale, or the variables had been standardised already, then it is more apt to introduce <img src="https://latex.codecogs.com/gif.latex?\inline&space;p" title="p" /> different scale parameters, one for each RKHS.

### Interaction effects

Commonly applicable to multilevel models - an interaction between a real variable <img src="https://latex.codecogs.com/gif.latex?\inline&space;x" title="x" /> (e.g. Canonical effect) with a nominal variable <img src="https://latex.codecogs.com/gif.latex?\inline&space;j" title="j" /> (e.g. group indices using Pearson effect) signifies that the effect <img src="https://latex.codecogs.com/gif.latex?\inline&space;x" title="x" /> varies between groups. The kernel in this case is calculated as

<!-- $$ -->
<!-- h_\lambda(\mathbf x_i, \mathbf x_k) = \lambda_1 h_1(x_{i}, x_{k}) +  \lambda_2 h_2(j, j') + \lambda_1\lambda_2 h_1(x_{i}, x_{k})h_2(j, j') -->
<!-- $$ -->
<img src="https://latex.codecogs.com/gif.latex?h_\lambda(\mathbf&space;x_i,&space;\mathbf&space;x_k)&space;=&space;\lambda_1&space;h_1(x_{i},&space;x_{k})&space;&plus;&space;\lambda_2&space;h_2(j,&space;j')&space;&plus;&space;\lambda_1\lambda_2&space;h_1(x_{i},&space;x_{k})h_2(j,&space;j')" title="h_\lambda(\mathbf x_i, \mathbf x_k) = \lambda_1 h_1(x_{i}, x_{k}) + \lambda_2 h_2(j, j') + \lambda_1\lambda_2 h_1(x_{i}, x_{k})h_2(j, j')" />

<!-- In matrix form, $\mathbf H_\lambda = \lambda_1 \mathbf H_1 + \lambda_2 \mathbf H_2 + \lambda_1 \lambda_2 \mathbf H_{12}$, where the interaction kernel matrix $\mathbf H_{12}$ is simply the [Hadamard product](https://en.wikipedia.org/wiki/Hadamard_product_(matrices)) between $\mathbf H_1$ and $\mathbf H_2$. -->
In matrix form, <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H_\lambda&space;=&space;\lambda_1&space;\mathbf&space;H_1&space;&plus;&space;\lambda_2&space;\mathbf&space;H_2&space;&plus;&space;\lambda_1&space;\lambda_2&space;\mathbf&space;H_{12}" title="\mathbf H_\lambda = \lambda_1 \mathbf H_1 + \lambda_2 \mathbf H_2 + \lambda_1 \lambda_2 \mathbf H_{12}" />, where the interaction kernel matrix <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H_{12}" title="\mathbf H_{12}" /> is simply the [Hadamard product](https://en.wikipedia.org/wiki/Hadamard_product_(matrices)) between <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H_1" title="\mathbf H_1" /> and <img src="https://latex.codecogs.com/gif.latex?\inline&space;\mathbf&space;H_2" title="\mathbf H_2" />.
