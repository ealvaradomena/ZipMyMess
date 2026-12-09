# ZipMyMess v1.4.0

**A more reliable, configurable, and portable way to package project source files.**

ZipMyMess remains a lightweight Bash utility for creating compact, structure-preserving source archives for code inspection and AI-assisted development.

## Highlights

- Use `zmm` or the original `zipmymess` command.
- Improved credential exclusions and source file selection.
- Configurable directory and filename exclusions.
- Configurable file count, individual file size, and total source payload limits.
- Improved Unicode filename handling across macOS, Linux, and Windows Git Bash.
- Preservation of existing output archives until successful archive creation.
- Automatic exclusion of PatchMyMess backup directories.
- Expanded documentation and automated tests.

## Resource safeguards

The default limits are:

| Parameter | Default |
|---|---:|
| Maximum source files | 5,000 |
| Maximum individual file size | 10 MB |
| Maximum total source payload | 100 MB |

These limits can be adjusted through environment variables.

## Compatibility

- macOS with Bash 3.2 or later.
- Linux with Bash and `bsdtar`.
- Windows with Git Bash and `zip`.

Additional command-line dependencies are documented in the README.

## Upgrading

Existing users can replace their installed ZipMyMess script with the new version.

The original command remains supported. The optional short command requires a symbolic link or launcher, as described in the README.

## Changes to default exclusions

Compared with version 1.3.0:

- Directories named `old/` and `api_runs/` are no longer automatically pruned.
- Generated subdirectories within `renv/` are pruned instead of excluding the entire directory.
- PatchMyMess backup directories (`_patchmymess/`) are automatically pruned.

These changes may affect which files are included in an archive. Users can restore additional directory exclusions through `ZIPMYMESS_EXTRA_EXCLUDES`.

## Working with PatchMyMess

ZipMyMess can be used alongside PatchMyMess to inspect a project, apply reviewed ZIP patches, and generate updated source snapshots without including PatchMyMess backups.

Both utilities remain independently usable.

## Security

**Always inspect `zipmymess.zip` before sharing it.**

ZipMyMess is not a secret scanner. Filename exclusions cannot guarantee that included files or generated metadata contain no sensitive information.

Consult `SECURITY.md` for the security model and limitations.

## Verification

Verify the downloaded script against the published `SHA256SUMS` file before installation.

## License

MIT.
