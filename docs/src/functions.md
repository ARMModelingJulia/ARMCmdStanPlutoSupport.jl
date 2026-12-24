```@meta
CurrentModule = ARMCmdStanPlutoSupport
```

# Functions

The function this package adds, and the methods of ARMModeling.jl's CmdStan extension.

```@docs
ARMCmdStanPlutoSupport
cmdstan_info
posterior_df(::CmdStan.StanResult)
distr(::CmdStan.QuapResult)
```

`fit_summary(fit, [:a, :b])` returns the `stan_summary` rows of those variables, and
`loglik(fit)` the `log_lik` columns of the draws.
