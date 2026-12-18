{
  description = "Local AI Sandbox";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    system = "aarch64-darwin";
    pkgs = nixpkgs.legacyPackages.${system};
  in
  {
    devShells.${system}.default = pkgs.mkShell {
      packages = [
        pkgs.python312
        pkgs.ollama
      ];

      shellHook = ''
        # ── Python packages ──────────────────────────────────────────
        # All pip packages live here so notebooks just import them.
        # Delete .venv/ and re-run `nix develop` to rebuild.
        if [ ! -d .venv ]; then
          echo "Creating Python environment..."
          python3 -m venv .venv
          .venv/bin/pip install \
            jupyterlab ollama requests pandas numpy matplotlib \
            open-webui pdfplumber chromadb scikit-learn pydantic
          echo "Python packages installed."
        fi
        source .venv/bin/activate

        echo "Starting services..."

        # ── Ollama models ────────────────────────────────────────────
        # All model pulls live here so notebooks just use them.
        # llama3.2        — chat model used in notebooks 01-07
        # nomic-embed-text — embedding model used in notebook 04
        # mistral          — second chat model used in notebook 05
        ollama serve &>/tmp/ollama.log &
        sleep 2

        pull_model() {
          if ! ollama list 2>/dev/null | grep -q "$1"; then
            echo "Pulling $1 (first time only)..."
            ollama pull "$1" 
          fi
        }

        pull_model llama3.2
        pull_model nomic-embed-text
        pull_model mistral

        open-webui serve --port 8080 &>/tmp/openwebui.log &
        jupyter lab --no-browser --port=8888 --NotebookApp.token="" &>/tmp/jupyter.log &
        sleep 3

        echo ""
        echo "  Chat UI:  http://localhost:8080"
        echo "  Jupyter:  http://localhost:8888"
        echo "  Ollama:   http://localhost:11434"
        echo ""
        echo "  pip install <package>  — add a Python package"
        echo "  exit                   — stop everything"
        echo ""


        cleanup() {
          echo "Stopping services..."
          pkill -f "ollama serve" 2>/dev/null
          pkill -f "open-webui" 2>/dev/null
          pkill -f "jupyter-lab" 2>/dev/null
        }
        trap cleanup EXIT
      '';
    };
  };
}
