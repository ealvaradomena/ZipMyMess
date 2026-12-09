# ZipMyMess

**Give your LLM the source code it needs, without the clutter.**

ZipMyMess is a lightweight Bash utility that turns a source-heavy working directory into a compact, structure-preserving ZIP archive for AI-assisted development and code inspection.

```bash
zmm
```

It selects programming, configuration, markup, and documentation files; preserves their original relative paths; skips common dependencies, caches, builds, and generated output; and creates `zipmymess.zip`.

> **CAUTION: INSPECT `zipmymess.zip` BEFORE UPLOADING OR SHARING IT.**
>
> ZipMyMess excludes many common credential files and directories, but it cannot guarantee that the archive contains no secrets or sensitive information. Credentials can live inside source code, Markdown, JSON, YAML, notebooks, or ordinary text files. ZipMyMess is a convenience tool, not a secret scanner.

## Why ZipMyMess?

Real working directories often contain far more than an LLM needs: dependency libraries, caches, rendered websites, build artifacts, datasets, and generated output.

ZipMyMess retains the code-oriented context while leaving common clutter behind. It also provides a working directory inventory so that an LLM can understand aspects of the project structure beyond the files included in the archive.

Example output:

```text
$ zmm
Files included: 5
Source payload: 60 bytes
Archive size: 3460 bytes
Complete: zipmymess.zip
```

The source payload is the combined uncompressed size of the selected source files. The archive size reflects ZIP compression, generated metadata, and archive overhead.

Neither measurement directly represents LLM token consumption.

## What the archive contains

ZipMyMess preserves the original relative paths of selected files.

```text
zipmymess/
├── ZIPMYMESS_FILE_MAP.txt
├── ZIPMYMESS_README.txt
├── wd_view.txt
├── R/
├── scripts/
├── styles/
└── ...
```

The archive includes three generated metadata files:

| File | Purpose |
|---|---|
| `ZIPMYMESS_FILE_MAP.txt` | Lists the project-relative paths of included source files. |
| `wd_view.txt` | Provides an inventory of the working directory, including included and excluded files, directories, pruned directories, and symbolic links. |
| `ZIPMYMESS_README.txt` | Records the ZipMyMess version, source file count, payload size, and custom exclusion counts. |

The file map and working directory inventory use Bash shell-escaped paths to represent filenames containing spaces, special characters, and other unusual characters.

Directories that are pruned are listed without their descendants. Paths matching recognized credential exclusion rules are omitted from the inventory. Other filenames and directory structures may still reveal sensitive information.

## Supported environments

ZipMyMess is designed for:

- macOS
- Linux
- Windows through Git Bash

The implementation supports Bash 3.2 and later.

Archive creation uses different utilities depending on the operating system:

| Platform | Archive utility |
|---|---|
| macOS | `tar` with ZIP format support |
| Linux | `bsdtar` |
| Windows Git Bash | `zip` |

On Debian-based Linux distributions, `bsdtar` is available through the `libarchive-tools` package.

ZipMyMess requires Bash 3.2 or later and the following command-line utilities: `find`, `sort`, `cp`, `mkdir`, `mktemp`, `wc`, `mv`, `rm`, `head`, `grep`, `tr`, `xargs`, `cmp`, and `uname`.

The archive creation utility depends on the operating system, as described above. Additional utilities, such as `stat` and `tar`, may be used to accelerate file processing where supported.

ZipMyMess checks for required command-line utilities before packaging files. Python is not required to run ZipMyMess, although it is used by parts of the automated test suite.

## What it includes

The default selection rules recognize a broad range of source and project files.

| Category | Examples |
|---|---|
| Data science and statistics | R, Python, Julia, SAS, Stata, Stan, Jupyter notebooks |
| General-purpose programming | C, C++, C#, Java, Kotlin, Go, Rust, Swift, Ruby, PHP |
| Functional programming | Haskell, OCaml, F#, Elixir, Erlang, Clojure |
| Web development | JavaScript, TypeScript, Vue, Svelte, Astro, HTML, CSS |
| Configuration | JSON, JSONC, YAML, TOML, INI |
| Shell scripting | Bash, Zsh, Fish, PowerShell, Windows batch files |
| Databases and query languages | SQL, GraphQL, SPARQL, Cypher |
| Infrastructure | Terraform, HCL, Nix, Bicep, Dockerfiles |
| Documentation and publishing | Markdown, Quarto, R Markdown, LaTeX, BibTeX, Typst, AsciiDoc |
| Semantic technologies | RDF, OWL, Turtle, JSON-LD, SHACL |
| Microsoft Power Platform | Power Query, DAX, Power Fx, TMDL, Power BI project files |
| Diagrams and testing | Mermaid, PlantUML, Graphviz, Gherkin, Robot Framework |

Common project files, configuration files, and recognized dependency lockfiles are also included.

Extensionless scripts can be selected when they begin with a recognized interpreter declaration (shebang).

Selection is based on filename patterns, recognized project filenames, and shebang detection. ZipMyMess does not analyze the semantic contents of source files.

## What it skips

Common dependency, cache, build, and rendered-output directories are pruned, including:

```text
.git/
.svn/
.hg/
.Rproj.user/
node_modules/
__pycache__/
.venv/
venv/
.quarto/
_freeze/
_site/
_book/
dist/
build/
target/
vendor/
coverage/
.next/
.nuxt/
.terraform/
_patchmymess/
```

Generated subdirectories within `renv/`, such as `renv/library/` and `renv/cache/`, are pruned without excluding the entire `renv/` directory.

Minified JavaScript and CSS, source maps, temporary files, editor backups, and common generated LaTeX files are excluded.

Datasets, images, fonts, binary documents, and other files outside the supported selection rules are generally not packaged.

Directories named `old/` are not automatically excluded. They may contain legitimate project source files.

Symbolic links are represented in the working directory inventory but are not intentionally followed or packaged.

### Credential exclusions

ZipMyMess excludes many common sensitive filenames and directories, including:

- Environment files such as `.env`.
- Private keys and certificate containers.
- Common credential and secret configuration files.
- SSH, AWS, Azure, and Kubernetes configuration directories.
- Google Cloud configuration under `.config/gcloud/`.
- Terraform state and variable files.
- Package registry authentication files.
- Shell and interpreter history files.
- Password database files.

Recognized credential templates, such as `.env.example`, `.env.sample`, and `credentials.example.json`, are eligible for inclusion.

These templates must also be inspected before sharing.

ZipMyMess applies its own selection and exclusion rules independently of `.gitignore`.

## Installation

Before installing ZipMyMess, check whether `zipmymess` or `zmm` is already installed or used by another application. Inspect and preserve any existing installation before replacing files or creating command links or launchers.

### 1. Download and inspect the script

Download the `zipmymess` file from the Assets section of the latest GitHub release and save it to your Downloads folder.

Before installing it, open the file and read it. ZipMyMess is intentionally distributed as a plain-text Bash script so its behavior is visible.

Verify its checksum using the instructions below.

### 2. Install the script

From Bash, including Git Bash on Windows:

```bash
cd ~/Downloads
mkdir -p ~/bin
cp zipmymess ~/bin/zipmymess
chmod +x ~/bin/zipmymess
```

### 3. Enable the short command

On macOS and Linux:

```bash
ln -s zipmymess ~/bin/zmm
```

On Windows Git Bash, create a small launcher:

```bash
cat > ~/bin/zmm <<'EOF'
#!/usr/bin/env bash
exec "$HOME/bin/zipmymess" "$@"
EOF

chmod +x ~/bin/zmm
```

Both command names invoke the same underlying implementation.

### 4. Configure PATH if necessary

Check whether `~/bin` is already on your PATH:

```bash
echo "$PATH"
```

If necessary, add the following line to the appropriate shell configuration file:

```bash
export PATH="$HOME/bin:$PATH"
```

| Environment | Typical configuration file |
|---|---|
| macOS with Zsh | `~/.zshrc` |
| macOS with Bash | `~/.bash_profile` |
| Linux with Bash | `~/.bashrc` |
| Windows Git Bash | `~/.bashrc` |

Ensure that your login shell loads the selected configuration file.

Avoid adding duplicate PATH entries.

### 5. Verify the installation

Open a new terminal and execute:

```bash
command -v zmm
command -v zipmymess

zmm --version
zipmymess --version
```

Both commands should report:

```text
ZipMyMess 1.4.0
```

## Usage

From the root of the project you want to package:

```bash
zmm
```

The original command remains supported:

```bash
zipmymess
```

Useful commands:

```bash
zmm --help
zmm --version
```

Each successful run creates or replaces `zipmymess.zip` in the current working directory.

The existing archive is retained until a new archive has been successfully created.

The following names are reserved for generated metadata at the project root:

```text
ZIPMYMESS_FILE_MAP.txt
ZIPMYMESS_README.txt
wd_view.txt
```

ZipMyMess stops if any of these paths already exists rather than silently overwriting or excluding it.

## Configuration

ZipMyMess supports optional configuration through environment variables. No configuration file is required.

### Additional exclusions

| Variable | Purpose |
|---|---|
| `ZIPMYMESS_EXTRA_EXCLUDES` | Colon-separated literal directory basenames. |
| `ZIPMYMESS_EXTRA_FILE_EXCLUDES` | Colon-separated filename glob patterns. |

For example:

```bash
ZIPMYMESS_EXTRA_EXCLUDES='experiments:reports' \
ZIPMYMESS_EXTRA_FILE_EXCLUDES='*.generated.py:*.draft.md' \
zmm
```

Directory exclusions apply to matching directory basenames throughout the project. File exclusions apply to matching filenames.

Custom directory basenames and filename glob patterns are case-sensitive.

Custom exclusions must use individual basenames or filename patterns rather than directory paths. Nonempty exclusion lists must not contain empty components, forward slashes, carriage returns, or newline characters. The components `.` and `..` are not permitted. Filename patterns containing an opening bracket must also contain a subsequent closing bracket.

Custom exclusions narrow the default selection. They cannot override mandatory credential exclusions or force otherwise unsupported files into the archive.

### Resource safeguards

| Variable | Default |
|---|---:|
| `ZIPMYMESS_MAX_FILES` | 5,000 files |
| `ZIPMYMESS_MAX_FILE_BYTES` | 10,000,000 bytes |
| `ZIPMYMESS_MAX_TOTAL_BYTES` | 100,000,000 bytes |

The limits apply to selected source files and their uncompressed contents.

If a limit is exceeded, ZipMyMess stops rather than silently producing an incomplete source snapshot.

For example, to permit a larger source payload:

```bash
ZIPMYMESS_MAX_TOTAL_BYTES=200000000 zmm
```

Values must be positive decimal integers without leading zeros and must not exceed 15 digits.

Generated metadata is not included in the source payload limits.

## Working with PatchMyMess

ZipMyMess can be used independently or alongside PatchMyMess, a companion utility for applying project-relative ZIP patches.

A typical AI-assisted development workflow is:

1. Run `zmm` from the project root.
2. Inspect `zipmymess.zip` before sharing it.
3. Provide the archive to your AI assistant for code inspection.
4. Receive and inspect a ZIP containing the proposed changes.
5. Preview the patch using PatchMyMess.
6. Apply the patch.
7. Run `zmm` again to generate an updated snapshot.

For example:

```bash
pmm --dry-run pmm-example.zip
pmm pmm-example.zip
zmm
```

PatchMyMess stores replaced files in `_patchmymess/`, which ZipMyMess automatically prunes from subsequent snapshots.

Both tools remain independently usable. Neither requires an AI API or a connection to an AI service.

## Security and trust

ZipMyMess is deliberately simple and inspectable.

It:

- Runs entirely on your machine.
- Makes no network requests.
- Does not call an AI API.
- Does not upload anything.
- Does not execute files from the project being packaged.
- Does not intentionally modify or delete source files.
- Creates its archive using temporary staging files.
- Replaces its output archive only after successful archive creation.

ZipMyMess is not a backup utility, a secret scanner, or a complete filesystem snapshot tool.

Avoid modifying the project while ZipMyMess is running. Source size checks can detect certain changes during copying but cannot detect every concurrent modification.

Some older archive inspection utilities may display Unicode filenames incorrectly. Use a Unicode-aware ZIP utility when inspecting such archives.

Read [SECURITY.md](SECURITY.md) for additional security considerations.

## Verify the download

The GitHub release includes `SHA256SUMS`.

A SHA-256 checksum is a fingerprint of a file. Comparing your downloaded script's checksum with the published checksum verifies that its bytes match the release file.

macOS:

```bash
shasum -a 256 zipmymess
```

Linux and Windows Git Bash:

```bash
sha256sum zipmymess
```

Compare the resulting checksum with the value in `SHA256SUMS`.

## Updating

Download and inspect the new release script, verify its checksum, and replace the installed implementation:

```bash
cd ~/Downloads
cp zipmymess ~/bin/zipmymess
chmod +x ~/bin/zipmymess
```

Existing short-command links and launchers continue to reference the same implementation.

Verify both commands:

```bash
zmm --version
zipmymess --version
```

## Uninstalling

Remove the installed script and its short-command link or launcher:

```bash
rm ~/bin/zmm
rm ~/bin/zipmymess
```

Only remove these files if they belong to your ZipMyMess installation.

There is no need to remove `~/bin` from your PATH if other applications use it.

Uninstalling ZipMyMess does not remove previously generated archives.

## Tests

The GitHub Actions workflow runs smoke and Unicode tests on Ubuntu, macOS, and Windows. Additional regression and extended tests run on Linux.

The automated tests use Python 3.13.

To run the smoke tests locally from the repository root:

```bash
bash tests/test.sh
```

To run the Unicode tests on macOS or Linux:

```bash
python3 tests/test_unicode.py
```

On Windows Git Bash:

```bash
ZMM_TEST_BASH="$(cygpath -w "$BASH")" \
python tests/test_unicode.py
```

Additional Linux tests:

```bash
bash tests/test_regression.sh
python3 tests/test_extended.py
```

## Author

Edwin Alvarado-Mena

Visit AlvaradoCSS.com | PolicyDataScience.com

## License

MIT. See [LICENSE](LICENSE).
