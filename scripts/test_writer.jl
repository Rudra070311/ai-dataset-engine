using JSON3

data = [
    Dict("messages" => [
        Dict("role" => "system", "content" => "You are InvesttAI, a Hinglish finance assistant."),
        Dict("role" => "user", "content" => "Test prompt"),
        Dict("role" => "assistant", "content" => "This is a test response with reasoning content")
    ])
]

open("test.jsonl", "w") do io
    for item in data
        println(io, JSON3.write(item))
    end
end

# Check what was written
lines = readlines("test.jsonl")
println("Lines written: ", length(lines))
if !isempty(lines)
    println("First line length: ", length(lines[1]))
    println("First 100 chars: ", lines[1][1:min(100, length(lines[1]))])
end

rm("test.jsonl")
