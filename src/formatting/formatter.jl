module Formatter

using JSON3
    
export format_example

function format_example(user::String, assistant::String)
    return Dict(
        "messages" => [
            Dict("role" => "system", "content" => "You are InvesttAI, a Hinglish finance assistant."),
            Dict("role" => "user", "content" => user),
            Dict("role" => "assistant", "content" => assistant)
        ]
    )
end

end