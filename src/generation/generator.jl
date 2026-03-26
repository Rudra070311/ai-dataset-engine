module Generator

using ..HFClient
using ..PromptBuilder

export generate_examples

function generate_examples(subtopic::String)
    prompts = build_prompt(subtopic)
    results = Tuple{String, String}[]

    for p in prompts
        output = generate_text(p)
        push!(results, (p, output))
    end

    return results
end

end