"""
    ARMCmdStanPlutoSupport

The package the ARMCmdStanPluto notebooks load (Gelman and Hill, *Data Analysis Using
Regression and Multilevel/Hierarchical Models*, using Stan through CmdStan.jl and Pluto).

It re-exports ARMModeling.jl (the datasets and the functions the notebook projects share)
and CmdStan.jl. Loading CmdStan.jl activates ARMModeling.jl's CmdStan extension:
`posterior_df`, `fit_summary`, `distr` and `loglik` for `StanResult` and `QuapResult`.
"""
module ARMCmdStanPlutoSupport

using Reexport

@reexport using ARMModeling
@reexport using CmdStan

"""
    cmdstan_info()

The versions of ARMModeling.jl, CmdStan.jl and this package, and the CmdStan
installation CmdStan.jl uses, as a NamedTuple; e.g. for a bug report.

`cmdstan_home` and `cmdstan_version` are `nothing` when no CmdStan installation
is set (see `cmdstan_home()` of CmdStan.jl).

```julia
julia> cmdstan_info()
(armmodeling = v"0.1.0", cmdstan_jl = v"7.0.3", support = v"0.1.0",
 cmdstan_home = "/Users/me/cmdstan-2.40.0", cmdstan_version = v"2.40.0")
```
"""
function cmdstan_info()
    home = try cmdstan_home() catch; nothing end
    (armmodeling = pkgversion(ARMModeling),
     cmdstan_jl = pkgversion(CmdStan),
     support = pkgversion(@__MODULE__),
     cmdstan_home = home,
     cmdstan_version = isnothing(home) ? nothing : cmdstan_version(home))
end

export cmdstan_info

end # module
