module PromptBuilder

export build_prompt

function build_prompt(subtopic::String)
    return [
        "Explain $subtopic in simple Hinglish for a teenager.",
        "Give a real-life scenario about $subtopic in Hinglish.",
        "Give a common misconception about $subtopic and correct it in Hinglish.",
        "User asks something unsafe. Refuse and redirect to finance in Hinglish."
    ]
end

end