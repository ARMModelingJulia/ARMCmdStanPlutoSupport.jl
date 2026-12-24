# ARMCmdStanPlutoSupport.jl

![Lifecycle](https://img.shields.io/badge/lifecycle-active-green.svg)
[![Docs stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://armmodelingjulia.github.io/ARMCmdStanPlutoSupport.jl/stable)
[![Docs dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://armmodelingjulia.github.io/ARMCmdStanPlutoSupport.jl/dev)
[![CI](https://github.com/ARMModelingJulia/ARMCmdStanPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/ARMModelingJulia/ARMCmdStanPlutoSupport.jl/actions/workflows/CI.yml)
[![Coverage](https://codecov.io/gh/ARMModelingJulia/ARMCmdStanPlutoSupport.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/ARMModelingJulia/ARMCmdStanPlutoSupport.jl)

The support package of the [ARMCmdStanPluto.jl](https://github.com/ARMModelingJulia/ARMCmdStanPluto.jl) notebooks, which work through Gelman and Hill's *Data Analysis Using Regression and Multilevel/Hierarchical Models* with Stan, through [CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7, and [Pluto](https://plutojl.org). It re-exports [ARMModeling.jl](https://github.com/ARMModelingJulia/ARMModeling.jl), the shared base of the ARM notebook projects, and CmdStan.jl. It is a thin wrapper: one `using ARMCmdStanPlutoSupport` gives a notebook both.

## Usage

To work through the book, you don't install this package yourself: use the [ARMCmdStanPluto.jl](https://github.com/ARMModelingJulia/ARMCmdStanPluto.jl) notebooks. Their project depends on this package, and each notebook loads it with one `using` line.

## Installation (for updates or maintenance)

The package is not registered yet. It expects ARMModeling.jl in the folder next to it, as in `~/.julia/dev/ARMModeling` and `~/.julia/dev/ARMCmdStanPlutoSupport`:

```julia
using Pkg
Pkg.develop(path = expanduser("~/.julia/dev/ARMModeling"))
Pkg.develop(path = expanduser("~/.julia/dev/ARMCmdStanPlutoSupport"))
```

Julia 1.11 or later. Sampling also needs a [CmdStan](https://mc-stan.org/docs/cmdstan-guide/installation.html) installation (≥ 2.40), with the environment variable `CMDSTAN` set to its folder.

## Documentation

* [Contents](https://armmodelingjulia.github.io/ARMCmdStanPlutoSupport.jl/dev/contents/): what the package gives a notebook;
* [Example](https://armmodelingjulia.github.io/ARMCmdStanPlutoSupport.jl/dev/example/): the first regression of chapter 3;
* [Functions](https://armmodelingjulia.github.io/ARMCmdStanPlutoSupport.jl/dev/functions/): `cmdstan_info` and the CmdStan extension's functions.

## License

The code in this package is released under the [MIT License](LICENSE.md). The datasets come with ARMModeling.jl and remain under the terms of their original sources.

## Questions and issues

Please open an [issue](https://github.com/ARMModelingJulia/ARMCmdStanPlutoSupport.jl/issues) for problems or questions. Pull requests are welcome.
