import Pkg
Pkg.activate(joinpath(@__DIR__, ".."))

include("config/config.jl")
include("inputs/topic_parser.jl")
include("prompts/builder.jl")
include("generation/hf_client.jl")
include("generation/generator.jl")
include("formatting/formatter.jl")
include("storage/writer.jl")
include("core/engine.jl")

using .Engine

topic = "Saving Money"

run_engine(topic)

using .Engine

topic = "Saving Money"

run_engine(topic)