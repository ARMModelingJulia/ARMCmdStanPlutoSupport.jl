# Example

The regression of a child's test score on the mother's IQ score, from section 3.1:

```julia
using CairoMakie
using ARMCmdStanPlutoSupport     # ARMModeling.jl and CmdStan.jl

kidiq = CSV.read(arm_datadir("KidIQ", "kidiq.csv"), DataFrame)

m3_1 = StanModel("m3_1", "
data { int N; vector[N] mom_iq; vector[N] kid_score; }
parameters { real a; real b; real<lower=0> sigma; }
model { kid_score ~ normal(a + b * mom_iq, sigma); }")

fit = stan(m3_1, Sample(); data = (N = nrow(kidiq), mom_iq = kidiq.mom_iq, kid_score = kidiq.kid_score))
fit_summary(fit, [:a, :b, :sigma])

post = posterior_df(fit)
model_summary(post, [:a, :b, :sigma])
trankplot(post, "b")
```
