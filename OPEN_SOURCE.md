# AI Dataset Engine

## What is this?

This is a dataset generator that uses the HuggingFace API to create dataset examples in `.jsonl` format. It's built with Julia and Python. **This is my first Julia project**, so the code might be rough around the edges, but it works!

## How does it work?

1. Give it a topic/subtopic
2. Set your HuggingFace API token in `.env.local`
3. Pick a model and run the pipeline
4. In 2-3 runs you'll get 30-50 dataset samples
5. Tweak the token counts if you want

It's pretty simple. If you're learning Julia, this could be a good reference.

## Project Structure

```
ai-dataset-engine/
├── src/              # Main source code
│   ├── main.jl
│   ├── config/
│   ├── core/
│   ├── formatting/
│   ├── generation/   # HuggingFace integration
│   ├── inputs/
│   ├── prompts/
│   ├── storage/
│   └── utils/
├── scripts/          # Run these to generate datasets
│   ├── run_pipeline.jl
│   ├── validate_dataset.jl
│   ├── test_writer.jl
│   └── hf_probe.jl
├── api/
│   └── server.jl
├── data/
│   ├── raw/
│   ├── improved/
│   └── final/        # Your generated datasets go here
└── examples/
```

## Quick Setup

1. **Clone it**
   ```bash
   git clone https://github.com/yourusername/ai-dataset-engine.git
   cd ai-dataset-engine
   ```

2. **Install Julia dependencies**
   ```julia
   julia
   ] activate .
   ] instantiate
   ```

3. **Set up your HuggingFace token**
   - Get a token from https://huggingface.co/settings/tokens
   - Copy `.env.example` to `.env.local`
   - Add your token to `.env.local`
   
   **Important**: The `.env.local` file is needed because `setx` and `$env` weren't working for me in the terminal.

4. **Run it**
   ```julia
   julia scripts/run_pipeline.jl
   ```

## What You Get

Each run generates 30-50 dataset samples in `.jsonl` format. Look in `data/final/dataset.jsonl` for your output.

## Tech Used

- Julia (my first Julia project!)
- Python
- HuggingFace API
- HTTP.jl and JSON3.jl for Julia

## Scripts

- `run_pipeline.jl` - Main script to generate datasets
- `validate_dataset.jl` - Simple validation of generated data
- `test_writer.jl` - Tests the writer functionality
- `hf_probe.jl` - Tests HuggingFace API connection

## Future Plans

- Add a web UI
- Better error handling
- Support more models
- Improve code quality

## Got Ideas or Found Bugs?

Feel free to open an issue or submit a PR. I'm still learning Julia, so any feedback helps!