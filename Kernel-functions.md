
Short introduction to I-prior models
------------------------------------

For *i* = 1, …, *n*, consider the regression model

$$
\\begin{gathered}
y\_i = \\alpha + f(\\mathbf x\_i) + \\epsilon\_i \\\\
(\\epsilon\_1, \\dots, \\epsilon\_n) \\sim \\text{N}(\\mathbf 0, \\psi^{-1}\\mathbf I\_n)
\\end{gathered}
$$
 <!-- <img src="https://latex.codecogs.com/gif.latex?\begin{gathered}&space;y_i&space;=&space;\alpha&space;&plus;&space;f(\mathbf&space;x_i)&space;&plus;&space;\epsilon_i&space;\\&space;(\epsilon_1,&space;\dots,&space;\epsilon_n)&space;\sim&space;\text{N}(\mathbf&space;0,&space;\psi^{-1}\mathbf&space;I_n)&space;\end{gathered}" title="\begin{gathered} y_i = \alpha + f(\mathbf x_i) + \epsilon_i \\ (\epsilon_1, \dots, \epsilon_n) \sim \text{N}(\mathbf 0, \psi^{-1}\mathbf I_n) \end{gathered}" /> -->

where $f \\in \\mathcal F$, $y\_i \\in \\mathbb R$, and $\\mathbf x\_i = (x\_{i1}, \\dots, x\_{ip}) \\in \\mathcal X$. Let $\\mathcal F$ be a reproducing kernel Hilbert space (RKHS) with kernel $h: \\mathcal X \\times \\mathcal X \\rightarrow \\mathbb R$. Then, assuming it exists, the Fisher information *I*\[*f*\] for the function *f* is given by

$$
I\[f(\\mathbf x\_i), f(\\mathbf x\_i')\] = \\sum\_{k=1}^n \\sum\_{l=1}^n \\psi h\_{\\boldsymbol\\lambda}(\\mathbf x\_i, \\mathbf x\_k) h\_{\\boldsymbol\\lambda}(\\mathbf x\_i', \\mathbf x\_l).
$$
 <!-- <img src="https://latex.codecogs.com/gif.latex?I[f(\mathbf&space;x_i),&space;f(\mathbf&space;x_i')]&space;=&space;\sum_{k=1}^n&space;\sum_{l=1}^n&space;\psi&space;h_{\boldsymbol\lambda}(\mathbf&space;x_i,&space;\mathbf&space;x_k)&space;h_{\boldsymbol\lambda}(\mathbf&space;x_i',&space;\mathbf&space;x_l)." title="I[f(\mathbf x_i), f(\mathbf x_i')] = \sum_{k=1}^n \sum_{l=1}^n \psi h_{\boldsymbol\lambda}(\mathbf x_i, \mathbf x_k) h_{\boldsymbol\lambda}(\mathbf x_i', \mathbf x_l)." /> -->

Let *π* be a Gaussian distribution on the random vector *f* with mean *f*<sub>0</sub> and covariance kernel *I*\[*f*\]. Then *π* is called an I-prior for *f*. From this definition, the I-prior for *f* has the following random-effect representation

$$
\\begin{gathered}
f(\\mathbf x\_i) = f\_0(\\mathbf x\_i) + \\sum\_{k=1}^n \\psi h(\\mathbf x\_i, \\mathbf x\_k)w\_k \\\\
(w\_1, \\dots, w\_n) \\sim \\text{N}(\\mathbf 0, \\psi\\mathbf I\_n)
\\end{gathered}
$$
 <!-- <img src="https://latex.codecogs.com/gif.latex?\begin{gathered}&space;f(\mathbf&space;x_i)&space;=&space;f_0(\mathbf&space;x_i)&space;&plus;&space;\sum_{k=1}^n&space;\psi&space;h_{\boldsymbol\lambda}(\mathbf&space;x_i,&space;\mathbf&space;x_k)w_k&space;\\&space;(w_1,&space;\dots,&space;w_n)&space;\sim&space;\text{N}(\mathbf&space;0,&space;\psi\mathbf&space;I_n)&space;\end{gathered}" title="\begin{gathered} f(\mathbf x_i) = f_0(\mathbf x_i) + \sum_{k=1}^n \psi h_{\boldsymbol\lambda}(\mathbf x_i, \mathbf x_k)w_k \\ (w_1, \dots, w_n) \sim \text{N}(\mathbf 0, \psi\mathbf I_n) \end{gathered}" /> -->

Typically, choose some prior mean for the function, such as *f*<sub>0</sub> = 0.

### The RKHS scale parameter

The scale of an RKHS $\\mathcal F$ over a set $\\mathcal X$ with kernel *h* may be arbitrary. To resolve this, a scale parameter $\\lambda \\in \\mathbb R$ is introduced, resulting in the RKHS denoted by $\\mathcal F\_\\lambda$ with kernel *h*<sub>*λ*</sub> = *λ**h*. These scale parameters are estimated by maximum likelihood in the `iprior` package.

Function spaces and kernels
---------------------------

The results of the Moore-Aronszajn Theorem gives us a bijection between the set of all positive-definite functions (i.e. reproducing kernels) and the set of all RKHS. By choosing a RKHS of functions to work with, we can achieve different modelling effects. Some commonly used models can be achieved using just the following kernels, or a combination of them.

### Canonical kernel

-   Covariates: Real valued.
-   Effect: "Straight line" functions.
-   Vector space: Canonical (`model` option `kernel = "Canonical"`).
-   Kernel function:
    -   Non-centred: *h*(*x*<sub>*i*</sub>, *x*<sub>*k*</sub>)=*x*<sub>*i*</sub>*x*<sub>*k*</sub>
    -   Centred: $h(x\_i, x\_k) = (x\_i-\\bar x)(x\_k - \\bar x)$ *(used in package)*
-   Accessed through function `fnH2()`.

Example: Suppose we have covariate `x` of length `5` and we wish to find all entries of the matrix $\\mathbf H (i,j) = h(x\_i, x\_j)$, for *i*, *j* = 1, …, 5.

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
    -   Non-centred: *h*(*x*<sub>*i*</sub>, *x*<sub>*k*</sub>)=|*x*<sub>*i*</sub>|<sup>2*γ*</sup> + |*x*<sub>*k*</sub>|<sup>2*γ*</sup> − |*x*<sub>*i*</sub> − *x*<sub>*k*</sub>|<sup>2*γ*</sup>
    -   Centred: $h(x\_i, x\_k) = -\\frac{1}{2n} \\sum\_{l=1}^n \\sum\_{l'=1}^n |x\_i-x\_k|^{2\\gamma} - |x\_i-x\_l|^{2\\gamma} - |x\_k-x\_{l'}|^{2\\gamma} + |x\_l-x\_{l'}|^{2\\gamma}$ *(used in package)*

    with *γ* ∈ (0, 1). Note that when *γ* = 1, the FBM kernel reduces to the Canonical kernel.
-   Accessed through function `fnH3()`.

Example: Suppose we have covariate `x` of length `5` and we wish to find all entries of the matrix $\\mathbf H(i,j) = h(x\_i, x\_j)$, for *i*, *j* = 1, …, 5 using the FBM kernel with Hurst coefficient 0.5.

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
    -   $h(x\_i, x\_k) = \\frac{\\mathbb I\[x\_1 = x\_k\]}{p\_i} - 1$, where $p\_i = \\mathbb P\[X = x\_i\]$. Typically use the empirical value *p*<sub>*i*</sub> = *n*<sub>*i*</sub>/*n*, where *n*<sub>*i*</sub>= number of *X* equal to value of *x*<sub>*i*</sub>.
-   Accessed through function `fnH1()`.

Example: Suppose we have covariate `x` of length `5` with only two unique values, and we wish to find all entries of the matrix $\\mathbf H (i,j) = h(x\_i, x\_j)$, for *i*, *j* = 1, …, 5.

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

Let $\\mathbf x\_i$ be the *p*-dimensional vector of covariate relating to observation *i*. To calculate the kernel $h\_\\lambda(\\mathbf x\_i)$, just add the *p* individual kernels together, as follows:

$$
h\_\\lambda(\\mathbf x\_i, \\mathbf x\_k) = \\lambda\_1h\_1(x\_{i1}, x\_{k1}) + \\cdots + \\lambda\_ph\_p(x\_{ip}, x\_{kp}),
$$

where *h*<sub>1</sub>, …, *h*<sub>*p*</sub> can be one of the Canonical, FBM or Pearson kernels stated above. Note that unless all the variabels are on the same scale, or the variables had been standardised already, then it is more apt to introduce *p* different scale parameters, one for each RKHS.

### Interaction effects

Commonly applicable to multilevel models - an interaction between a real variable *x* (e.g. Canonical effect) with a nominal variable *j* (e.g. group indices using Pearson effect) signifies that the effect *x* varies between groups. The kernel in this case is calculated as

$$
h\_\\lambda(\\mathbf x\_i, \\mathbf x\_k) = \\lambda\_1 h\_1(x\_{i}, x\_{k}) +  \\lambda\_2 h\_2(j, j') + \\lambda\_1\\lambda\_2 h\_1(x\_{i}, x\_{k})h\_2(j, j')
$$

In matrix form, $\\mathbf H\_\\lambda = \\lambda\_1 \\mathbf H\_1 + \\lambda\_2 \\mathbf H\_2 + \\lambda\_1 \\lambda\_2 \\mathbf H\_{12}$, where the interaction kernel matrix $\\mathbf H\_{12}$ is simply the [Hadamard product](https://en.wikipedia.org/wiki/Hadamard_product_(matrices)) between $\\mathbf H\_1$ and $\\mathbf H\_2$.
