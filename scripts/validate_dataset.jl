using JSON3

function main()
    path = joinpath(@__DIR__, "..", "data", "final", "dataset.jsonl")

    total = 0
    valid = 0
    invalid = 0
    empty_assistant = 0
    reasoning_like = 0

    open(path, "r") do io
        for raw in eachline(io)
            line = strip(raw)
            isempty(line) && continue

            total += 1
            obj = nothing
            ok = true

            try
                obj = JSON3.read(line)
                valid += 1
            catch
                invalid += 1
                ok = false
            end

            ok || continue

            msgs = haskey(obj, "messages") ? obj["messages"] : Any[]
            assistant_text = ""

            for m in msgs
                if haskey(m, "role") && String(m["role"]) == "assistant"
                    assistant_text = haskey(m, "content") ? String(m["content"]) : ""
                    break
                end
            end

            if isempty(strip(assistant_text))
                empty_assistant += 1
            end

            low = lowercase(assistant_text)
            if occursin("thinking process", low) || occursin("analyze the request", low)
                reasoning_like += 1
            end
        end
    end

    println("TOTAL=", total)
    println("VALID=", valid)
    println("INVALID=", invalid)
    println("EMPTY_ASSISTANT=", empty_assistant)
    println("REASONING_LIKE=", reasoning_like)
end

main()
