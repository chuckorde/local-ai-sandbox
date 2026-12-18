## Local AI Sandbox

*sharp tools for my sharp friends*

Everything runs on your machine. No API keys, no cloud, nothing leaves your laptop.

Nine notebooks — start to finish, from talking to a model through generating
an investment memo. The comments explain everything. Break stuff — you
can always [recover](notebooks/08-git-basics.ipynb).

### What's running

- **Open WebUI** — chat interface at http://localhost:8080
- **Jupyter Lab** — Python notebooks at http://localhost:8888
- **Ollama** — the model runtime, runs locally
- **Python** — pandas, numpy, matplotlib, pdfplumber, chromadb, pydantic pre-installed

### Setup

Three commands. The first one installs [Nix](https://nixos.org), which handles
all the dependencies — Python, Ollama, Jupyter, everything. It doesn't touch
the rest of your system. When you're done with the sandbox, it's gone.

**1. Install Nix** — open Terminal and paste:

```bash
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
```

Close and reopen Terminal.

**2. Clone the repo:**

```bash
nix-shell -p git --run 'git clone git@github.com:chuckorde/local-ai-sandbox'
```

**3. Start it:**

```bash
cd local-ai-sandbox
nix develop
```

First run downloads everything — few minutes. After that it's seconds.
Type `exit` to shut it all down.

### Notebooks

Open http://localhost:8888. Work through them in order. Each one builds on the last.
If you've never written Python, start with 00. Comments explain every line.

| # | What you'll do |
|---|----------------|
| 00 | Python basics — variables, lists, dicts, loops, functions |
| 01 | Talk to a local AI model |
| 02 | Get structured JSON back instead of free text |
| 03 | Feed a document to the model, ask questions about it |
| 04 | Search by meaning instead of keywords |
| 05 | Run the same question through two models, compare results |
| 06 | Give the model tools — calculator, data lookup — and let it decide when to use them |
| 07 | Generate a full investment memo with verified numbers |
| 08 | Git — save your work, undo mistakes, never lose anything |

Shift+Enter runs a cell. Some cells take 30-60 seconds — the model is thinking.

### Bigger models

Default model is small and fast. Bigger ones are smarter but use more RAM.

```bash
ollama pull qwen2.5:14b    # 9 GB — good all-rounder
ollama pull gemma2:27b     # 16 GB — better reasoning
ollama pull qwen2.5:32b    # 18 GB — best quality, needs most of your RAM
```

Select the model in Open WebUI's dropdown, or change the model name in the notebooks.

### Troubleshooting

**Can't connect** — services take 10-15 seconds. Refresh.

**Slow** — close other apps. The model needs RAM.

**Start over** — delete `.venv/` and run `nix develop` again.
