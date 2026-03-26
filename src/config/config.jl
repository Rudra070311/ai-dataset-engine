module Config

export HF_API_KEY, MODEL

const PROJECT_ROOT = normpath(joinpath(@__DIR__, "..", ".."))
const DOTENV_PATH = joinpath(PROJECT_ROOT, ".env")
const DOTENV_LOCAL_PATH = joinpath(PROJECT_ROOT, ".env.local")

function _strip_wrapping_quotes(value::AbstractString)
	if length(value) >= 2
		if (startswith(value, '"') && endswith(value, '"')) || (startswith(value, "'") && endswith(value, "'"))
			return value[2:end-1]
		end
	end

	return value
end

function _load_dotenv!(path::String)
	isfile(path) || return

	for raw_line in eachline(path)
		line = strip(raw_line)

		isempty(line) && continue
		startswith(line, "#") && continue

		if startswith(line, "export ")
			line = strip(line[8:end])
		end

		sep = findfirst(==('='), line)
		sep === nothing && continue

		key = strip(line[1:sep-1])
		value = strip(line[sep+1:end])

		isempty(key) && continue

		value = _strip_wrapping_quotes(value)

		isempty(value) || (ENV[key] = value)
	end
end

_load_dotenv!(DOTENV_PATH)
_load_dotenv!(DOTENV_LOCAL_PATH)

const HF_API_KEY = get(ENV, "HF_API_KEY", get(ENV, "HF_TOKEN", ""))
const MODEL = get(ENV, "HF_MODEL", "mistralai/Mistral-7B-Instruct-v0.3")

end