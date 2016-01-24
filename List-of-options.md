The full list of available options are given below.

- `parsm=T`. Option to model interactions parsimonious way or non-parsimonious way (set `parsm=F`). Obviously only works when interactions are present, and this option is ignored when there aren't any interactions present.
- `one.lam=F`. Option to set only a single scale parameter instead of one scale parameter for each covariate.
- `maxit=50000`. The maximum number of iterations the EM will run. The EM will stop either when the stopping criterion is met, or the maximum iterations is met.
- `stop.crit=0.001`. The stopping criterion. This is the difference between successive log-likelihood values.
- `report.int=100`. This sets how often the EM should report back to the user. By default, it is every 100 EM steps.
- `silent=F`. This lets the `iprior()` function run without any reporting, useful when using in a simulation scenario.
- `alpha.init=rnorm(1)`. The initial value for the intercept.
- `lambda.init=NULL`. The initial value(s) for the scale parameters. By default, this is set to `NULL` and `iprior()` automatically estimates the correct number of scale parameters. Wrong misspecification results in an error message.
- `psi.init`. The initial value for the precision parameter.