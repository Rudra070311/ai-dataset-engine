module Writer

using JSON3

export save_jsonl

function save_jsonl(data, path="data/final/dataset.jsonl")
    open(path, "a") do io
        for item in data
            println(io, JSON3.write(item))
        end
    end
end

end