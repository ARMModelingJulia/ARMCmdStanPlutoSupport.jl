using ARMCmdStanPlutoSupport
using Test

@testset "ARMCmdStanPlutoSupport" begin
    @testset "Re-exports" begin
        for f in (:arm_datadir, :posterior_df, :fit_summary, :model_summary, :summary_value,
                  :jitter, :stan, :StanModel, :Sample, :CSV, :DataFrame)
            @test isdefined(@__MODULE__, f)
        end
        @test Base.get_extension(ARMModeling, :CmdStanExt) !== nothing
        @test isfile(arm_datadir("radon", "radon.csv"))
    end

    @testset "cmdstan_info" begin
        info = cmdstan_info()
        @test info.armmodeling >= v"0.1"
        @test info.cmdstan_jl >= v"7"
        @test info.support isa VersionNumber
        if haskey(ENV, "CMDSTAN")
            @test info.cmdstan_home == ENV["CMDSTAN"]
            @test info.cmdstan_version isa VersionNumber
        end
    end

    if haskey(ENV, "CMDSTAN")
        @testset "Section 3.1: kid_score ~ mom_iq" begin
            kidiq = CSV.read(arm_datadir("KidIQ", "kidiq.csv"), DataFrame)
            m = StanModel("armsupport_kidiq", "
                data { int N; vector[N] mom_iq; vector[N] kid_score; }
                parameters { real a; real b; real<lower=0> sigma; }
                model { kid_score ~ normal(a + b * mom_iq, sigma); }")
            fit = stan(m, Sample(); seed = 1,
                data = (N = nrow(kidiq), mom_iq = kidiq.mom_iq, kid_score = kidiq.kid_score))
            post = posterior_df(fit)
            @test names(post) == ["a", "b", "sigma"]
            # The book's fit: 26 + 0.6 mom_iq, residual sd 18.3
            @test mean(post.a) ≈ 25.8 atol = 1.0
            @test mean(post.b) ≈ 0.61 atol = 0.02
            @test mean(post.sigma) ≈ 18.3 atol = 0.3
            @test fit_summary(fit, [:b]).name == ["b"]
        end
    else
        @info "CMDSTAN not set: skipping the CmdStan.jl tests"
    end
end
