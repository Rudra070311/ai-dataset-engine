module Engine

using ..TopicParser
using ..Generator: generate_examples
using ..Formatter: format_example
using ..Writer: save_jsonl

export run_engine
function run_engine(topic::String)
    subtopics = get_subtopics(topic)
    final_data = []
    total_examples = 0

    for sub in subtopics
        examples = generate_examples(sub)
        println("Subtopic: $sub, Examples generated: $(length(examples))")
        total_examples += length(examples)

        for (user, assistant) in examples
            formatted = format_example(user, assistant)
            push!(final_data, formatted)
        end
    end

    println("Total examples: $total_examples")
    println("Final data array size: $(length(final_data))")
    save_jsonl(final_data)

    println("Dataset generated successfully!")
end

end