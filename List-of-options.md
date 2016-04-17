The full list of available options are given below.

- `parsm=T` Option to model interactions parsimonious way or non-parsimonious way (set `parsm=F`). Obviously only works when interactions are present, and this option is ignored when there aren't any interactions present.

- `one.lam=F` Option to set only a single scale parameter instead of one scale parameter for each covariate.

- `kernel` *(Optional)* To specify the kernel used for I-prior modelling for continuous variables (i.e. numeric data types in R). The options are
    - `kernel="Canonical"` *(Default)* Produces straight lines curves.
    - `kernel="FBM"` Produces smooth curves for non-linear data.

- `gam=0.5` *(Optional)* Only to be used when FBM kernel is called. This is the user-specified value for the Hurst coefficient. `gam` can be any value between 0 and 1.

- `maxit=50000` The maximum number of iterations the EM will run. The EM will stop either when the stopping criterion is met, or the maximum iterations is met.

- `stop.crit=1e-7` The stopping criterion, which is the (absolute) difference between successive log-likelihood values.

- `progress` *(Optional)* This option lets the user choose how the EM should report. Available options are:
    - `progress="lite"` *(Default)* The EM reports the log-likelihood value every `report.int` iterations, including the very beginning and very end, i.e. the zeroth and last EM iteration.
    - `progress="full"` This prints the log-likelihood value, the predicted log-likelihood value at that iteration, and the progress of the parameter estimates.
    - `progress="predloglik"` This prints only the log-likelihood value and predicted log-likelihood value. Suggest to do this when the number of scale parameters is large.
    - `progress="none"` Completely silent and no reporting of the EM.

- `report.int=100` This sets how often the EM should report back to the user. By default, it is every 100 EM steps.

- `alpha` *(Optional)* The initial value for the intercept. Defaults to `rnorm(1)`.

- `lambda` *(Optional)* The initial value(s) for the scale parameters. By default, this is set to `NULL` and `iprior()` automatically estimates the correct number of scale parameters. Wrong misspecification results in an error message.

- `psi` *(Optional)* The initial value for the precision parameter. Defaults to `10`.

- `invmethod` *(Optional)* The inversion method for matrices. Choices are either `eigen` (default) or `chol`. Inverse by Cholesky decomposition is slightly faster, but less stable.