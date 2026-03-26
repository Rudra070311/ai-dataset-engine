module TopicParser

export get_subtopics

function get_subtopics(topic::String)
    return [
        "basics of $topic",
        "common mistakes in $topic", 
        "real life examples of $topic",
        "advanced understanding in $topic"
    ]
end

end