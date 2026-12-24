using ARMCmdStanPlutoSupport, Documenter

makedocs(
    sitename = "ARMCmdStanPlutoSupport.jl",
    authors = "Rob J Goedman and contributors.",
    # ARMModeling.jl's CmdStan extension: the Functions page shows its docstrings too.
    modules = [ARMCmdStanPlutoSupport, Base.get_extension(ARMModeling, :CmdStanExt)],
    checkdocs = :exports,
    repo = Remotes.GitHub("ARMModelingJulia", "ARMCmdStanPlutoSupport.jl"),
    format = Documenter.HTML(prettyurls = haskey(ENV, "GITHUB_ACTIONS"), edit_link = "main"),
    pages = ["Home" => "index.md", "Contents" => "contents.md", "Example" => "example.md",
        "Functions" => "functions.md"],
)

deploydocs(
    repo = "github.com/ARMModelingJulia/ARMCmdStanPlutoSupport.jl.git",
    devbranch = "main",
    push_preview = true,
)
