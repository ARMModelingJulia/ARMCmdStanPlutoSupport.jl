# ARMCmdStanPlutoSupport.jl

The support package of the [ARMCmdStanPluto.jl](https://github.com/ARMModelingJulia/ARMCmdStanPluto.jl) notebooks, which work through Gelman and Hill's *Data Analysis Using Regression and Multilevel/Hierarchical Models* with Stan, through [CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7, and [Pluto](https://plutojl.org). It re-exports [ARMModeling.jl](https://github.com/ARMModelingJulia/ARMModeling.jl), the shared base of the ARM notebook projects, and CmdStan.jl.

To work through the book, you don't install this package yourself: use the notebook project, which depends on it.

* [Contents](@ref): what the package gives a notebook;
* [Example](@ref): the first regression of chapter 3;
* [Functions](@ref): the docstrings.

## License

The code in this package is released under the [MIT License](https://github.com/ARMModelingJulia/ARMCmdStanPlutoSupport.jl/blob/main/LICENSE.md). The datasets come with ARMModeling.jl and remain under the terms of their original sources.
