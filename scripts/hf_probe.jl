include(joinpath(@__DIR__, "..", "src", "config", "config.jl"))
using .Config
using HTTP
using JSON3

models = [
    "mistralai/Mistral-7B-Instruct-v0.3",
    "google/gemma-2-2b-it",
    "Qwen/Qwen2.5-7B-Instruct-1M",
    "Qwen/Qwen3.5-9B",
]

headers = [
    "Authorization" => "Bearer $(Config.HF_API_KEY)",
    "Content-Type" => "application/json",
]

body = JSON3.write(Dict(
    "inputs" => "Hello",
    "parameters" => Dict(
        "max_new_tokens" => 16,
        "return_full_text" => false,
    ),
))

for model in models
    url = "https://router.huggingface.co/hf-inference/models/$model"
    resp = HTTP.post(url, headers, body; status_exception=false)
    println(model, " => ", resp.status)
end
