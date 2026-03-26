module HFClient

using HTTP
using JSON3
using ..Config

export generate_text

const HF_URL = "https://router.huggingface.co/v1/chat/completions"

function generate_text(prompt::String)
    if isempty(Config.HF_API_KEY)
        error("HF_API_KEY is missing")
    end

    headers = [
        "Authorization" => "Bearer $(Config.HF_API_KEY)",
        "Content-Type" => "application/json"
    ]

    body = JSON3.write(Dict(
        "model" => Config.MODEL,
        "messages" => [
            Dict("role" => "user", "content" => prompt),
        ],
        "temperature" => 0.7,
        "max_tokens" => 300,
        "stream" => false
    ))

    println("\n=== HF REQUEST ===")
    println(prompt)

    response = HTTP.post(HF_URL, headers, body; status_exception=false)
    raw_response = String(response.body)

    println("=== STATUS === ", response.status)
    println("=== RAW RESPONSE ===")
    println(raw_response)

    if response.status != 200
        if response.status == 401 || response.status == 403
            error("HF API auth failed with status $(response.status). Ensure HF_API_KEY is a fine-grained token with 'Make calls to Inference Providers' permission.")
        elseif response.status == 404
            error("HF API returned 404. Model '$(Config.MODEL)' may be unavailable on the selected providers. Try a model listed by GET https://router.huggingface.co/v1/models")
        end

        error("HF API failed with status $(response.status)")
    end

    result = JSON3.read(raw_response)

    if result isa AbstractDict && haskey(result, "choices")
        choices = result["choices"]
        if choices isa AbstractVector && !isempty(choices)
            first_choice = choices[1]
            if first_choice isa AbstractDict && haskey(first_choice, "message")
                message = first_choice["message"]
                if message isa AbstractDict
                    content = get(message, "content", "")
                    if !isempty(content)
                        return String(content)
                    elseif haskey(message, "reasoning")
                        reasoning = message["reasoning"]
                        if !isempty(reasoning)
                            return String(reasoning)
                        end
                    end
                end
            end
        end
    end

    if result isa AbstractDict && haskey(result, "error")
        error("HF API error: $(result["error"])")
    end

    error("Unexpected HF response format")
end

end