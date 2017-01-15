
Short introduction to I-prior models
------------------------------------

For *i* = 1, …, *n*, consider the regression model

<!-- $$ -->
<!-- \begin{gathered} -->
<!-- y_i = \alpha + f(\mathbf x_i) + \epsilon_i \\ -->
<!-- (\epsilon_1, \dots, \epsilon_n) \sim \text{N}(\mathbf 0, \psi^{-1}\mathbf I_n) -->
<!-- \end{gathered} -->
<!-- $$ -->
<a href="https://www.codecogs.com/eqnedit.php?latex=\begin{gathered}&space;y_i&space;=&space;\alpha&space;&plus;&space;f(\mathbf&space;x_i)&space;&plus;&space;\epsilon_i&space;\\&space;(\epsilon_1,&space;\dots,&space;\epsilon_n)&space;\sim&space;\text{N}(\mathbf&space;0,&space;\psi^{-1}\mathbf&space;I_n)&space;\end{gathered}" target="_blank"><img src="https://latex.codecogs.com/gif.latex?\begin{gathered}&space;y_i&space;=&space;\alpha&space;&plus;&space;f(\mathbf&space;x_i)&space;&plus;&space;\epsilon_i&space;\\&space;(\epsilon_1,&space;\dots,&space;\epsilon_n)&space;\sim&space;\text{N}(\mathbf&space;0,&space;\psi^{-1}\mathbf&space;I_n)&space;\end{gathered}" title="\begin{gathered} y_i = \alpha + f(\mathbf x_i) + \epsilon_i \\ (\epsilon_1, \dots, \epsilon_n) \sim \text{N}(\mathbf 0, \psi^{-1}\mathbf I_n) \end{gathered}" /></a>

where $f \\in \\mathcal F$, $y\_i \\in \\mathbb R$, and $\\mathbf x\_i = (x\_{i1}, \\dots, x\_{ip}) \\in \\mathcal X$. Let $\\mathcal F$ be a reproducing kernel Hilbert space (RKHS) with kernel $h\_{\\boldsymbol\\lambda}: \\mathcal X \\times \\mathcal X \\rightarrow \\mathbb R$. Then, assuming it exists, the Fisher information *I*\[*f*\] for the function *f* is given by

$$
I\[f(\\mathbf x\_i), f(\\mathbf x\_i')\] = \\sum\_{k=1}^n \\sum\_{l=1}^n \\psi h\_{\\boldsymbol\\lambda}(\\mathbf x\_i, \\mathbf x\_k) h\_{\\boldsymbol\\lambda}(\\mathbf x\_i', \\mathbf x\_l).
$$
 Let *π* be a Gaussian distribution on the random vector *f* with mean *f*<sub>0</sub> and covariance kernel *I*\[*f*\]. Then *π* is called an I-prior for *f*. From this definition, the I-prior for *f* has the following random-effect representation

$$
\\begin{gathered}
f(\\mathbf x\_i) = f\_0(\\mathbf x\_i) + \\sum\_{k=1}^n \\psi h\_{\\boldsymbol\\lambda}(\\mathbf x\_i, \\mathbf x\_k)w\_k \\\\
(w\_1, \\dots, w\_n) \\sim \\text{N}(\\mathbf 0, \\psi\\mathbf I\_n)
\\end{gathered}
$$

Typically, choose some prior mean for the function, such as *f*<sub>0</sub> = 0.

Function spaces and kernels
---------------------------

The results of the Moore-Aronszajn Theorem gives us a bijection between the set of all positive-definite functions (i.e. reproducing kernels) and the set of all RKHS. By choosing a RKHS of functions to work with, we can achieve different modelling effects. Some commonly used models can be achieved using just the following kernels, or a combination of them.

### Canonical kernel

-   Effect: "Straight line" functions.
-   Vector space: Canonical (`model` option `kernel = "Canonical"`).
-   Kernel function:
    -   Non-centred: *h*(*x*<sub>*i*</sub>, *x*<sub>*k*</sub>)=*x*<sub>*i*</sub>*x*<sub>*k*</sub>
    -   Centred: $h(x\_i, x\_k) = (x\_i-\\bar x)(x\_k - \\bar x)$ *(used in package)*
-   Accessed through function `fnH2()`.

Example: Suppose we have covariate `x` of length `5` and we wish to find all entries of the matrix *H*(*i*, *j*)=*h*(*x*<sub>*i*</sub>, *x*<sub>*j*</sub>), for *i*, *j* = 1, …, 5.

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
