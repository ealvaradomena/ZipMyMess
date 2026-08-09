# ZipMyMess

**Save tokens and processing time by giving your LLM only the code it needs.**

ZipMyMess is a lightweight Bash utility that turns a source-heavy working directory into a compact, structure-preserving ZIP for AI-assisted code inspection.

```bash
zipmymess
```

It selects common programming, configuration, markup, and documentation files; preserves their original relative paths; skips common dependencies, caches, builds, and rendered output; and creates `zipmymess.zip`.

> [!CAUTION]
> **INSPECT `zipmymess.zip` BEFORE UPLOADING OR SHARING IT.**
>
> ZipMyMess excludes `.env` files and many common non-source directories, but **it cannot guarantee that the archive contains no secrets or sensitive information**. Credentials can live inside source code, Markdown, JSON, YAML, notebooks, or ordinary text files. ZipMyMess is a convenience tool, not a secret scanner.

## Why ZipMyMess?

Real working directories often contain far more than an LLM needs: dependency libraries, caches, rendered websites, build artifacts, datasets, and generated output.

ZipMyMess keeps the code-oriented context while leaving common clutter behind.

Example output:

```text
$ zipmymess
Zipping your mess...

Files included:      86
Working directory:   684.2 MB
ZipMyMess ZIP:       428.0 KB
Relative size:       0.06%
Reduction:           99.94%
Size factor:         1637.1x smaller

Done: zipmymess.zip
```

The reported reduction reflects both file selection and ZIP compression.

## What the archive contains

ZipMyMess preserves the original directory structure:

```text
zipmymess/
├── ZIPMYMESS_FILE_MAP.txt
├── ZIPMYMESS_README.txt
├── R/
├── scripts/
├── styles/
└── ...
```

`ZIPMYMESS_FILE_MAP.txt` lists the exact original relative path of every included source file.

## Supported environments

ZipMyMess is designed for:

- macOS
- Linux
- Windows through Git Bash

The script checks for the command-line tools it requires before packaging anything. In particular, `zip` must be installed and available on `PATH`.

## What it includes

The default rules recognize a broad set of source and project files, including:

- R, R Markdown, and Quarto
- Python and Jupyter notebooks
- Lua, Julia, Ruby, PHP, and Perl
- Java, Kotlin, Scala, and Groovy
- Go, Rust, Swift, C, C++, and C#
- JavaScript, TypeScript, JSX, TSX, Vue, and Svelte
- CSS, Sass, Less, HTML, XML, and SVG
- YAML, JSON, TOML, INI, and configuration files
- Bash, shell, PowerShell, and Windows batch files
- SQL, GraphQL, and Protocol Buffers
- Markdown, reStructuredText, TeX, and plain text
- common project files such as `Dockerfile`, `Makefile`, `package.json`,
  `pyproject.toml`, `requirements.txt`, `renv.lock`, and `Cargo.toml`

## What it skips

Common dependency, cache, build, and rendered-output directories are pruned, including:

```text
.git/
.Rproj.user/
node_modules/
__pycache__/
.venv/
venv/
renv/
.quarto/
_site/
dist/
build/
target/
vendor/
coverage/
.next/
.nuxt/
```

`.env` files are excluded by default.

## Installation

### 1. Download and inspect the script

Download the `zipmymess` file from the **Assets** section of the latest GitHub release and save it to your Downloads folder.

**Before installing it, open the file and read it.** ZipMyMess is intentionally a plain-text Bash script so its behavior is visible.

### 2. Put it in `~/bin`

Open a terminal and move to your Downloads folder:

```bash
cd ~/Downloads
```

Then create `~/bin`, copy the script there, and make it executable:

```bash
mkdir -p ~/bin
cp zipmymess ~/bin/zipmymess
chmod +x ~/bin/zipmymess
```

### 3. Put `~/bin` on your PATH if necessary

The configuration file depends on your shell and operating system.

#### macOS with zsh

```bash
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

#### macOS with Bash

```bash
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bash_profile
source ~/.bash_profile
```

#### Linux with Bash

```bash
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

#### Windows with Git Bash

```bash
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

Verify:

```bash
which zipmymess
zipmymess --version
```

You should see the path to the installed script and:

```text
ZipMyMess 1.0.0
```

Open a new terminal and run the verification commands once more to confirm that the PATH change persists.

## Usage

From the root of the project you want to package:

```bash
zipmymess
```

Each run replaces an existing `zipmymess.zip` in that directory.

Useful commands:

```bash
zipmymess --help
zipmymess --version
```

## Security and trust

ZipMyMess is deliberately simple and inspectable.

It:

- runs entirely on your machine;
- makes no network requests;
- does not call an AI API;
- does not upload anything;
- does not execute files from the project being packaged;
- does not modify or delete your source files;
- only replaces its own `zipmymess.zip` output.

Read [SECURITY.md](SECURITY.md) for the full security model.

## Verify the download

The GitHub release includes `SHA256SUMS`. A SHA-256 checksum is a fingerprint of a file: if your downloaded `zipmymess` script produces the same fingerprint as the published one, you have the exact release file.

macOS:

```bash
shasum -a 256 zipmymess
```

Linux:

```bash
sha256sum zipmymess
```

Compare the resulting string with `SHA256SUMS`.

## Tests

The included GitHub Actions workflow runs the test suite on Ubuntu, macOS, and Windows. Windows support means **Git Bash with the required Unix-style command-line utilities available**.

To run the tests locally:

```bash
bash tests/test.sh
```

## Author

Edwin Alvarado-Mena

Visit AlvaradoCSS.com | PolicyDataScience.com

## License

MIT. See [LICENSE](LICENSE).
