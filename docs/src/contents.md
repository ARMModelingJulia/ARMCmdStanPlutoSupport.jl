# Contents

* Everything ARMModeling.jl exports: `arm_datadir` and the datasets, `model_summary`, `link`, `lppd`, `psisloo`, `waic`, `notebook_layout`, ….
* CmdStan.jl: `StanModel`, `stan`, `Sample`, `quap`, ….
* `cmdstan_info()`: the versions of the packages and the CmdStan installation in use, e.g. for a bug report.
* Because CmdStan.jl is loaded, ARMModeling.jl's CmdStan extension is active:

  | Function | Does |
  |---|---|
  | `posterior_df(fit)` | draws as a DataFrame, one column per variable element, no `chain`/`draw`/`__` columns |
  | `posterior_df(q)` | the draws of a `quap` result |
  | `fit_summary(fit, [:a, :b])` | `stansummary` rows for those variables (`:b` selects `b[1]`, `b[2]`, …) |
  | `distr(q)` | `Normal` (one parameter) or `MvNormal` from a `quap` result |
  | `loglik(fit)` | the `log_lik` columns, for `lppd`, `psisloo` and `waic` |
