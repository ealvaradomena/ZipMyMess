# Changelog

Notable changes to ZipMyMess are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [1.4.0] — Pending release

### Added

- Support for the short command `zmm` alongside `zipmymess`.
- Configurable individual-file and total-source-payload size limits.
- Custom filename exclusions through environment variables.
- Expanded credential filename and directory exclusions.
- Explicit recognition of credential templates.
- Automatic pruning of PatchMyMess backup directories.
- Recognition of additional extensionless source files.
- Checks for conflicting reserved metadata paths and unsupported output paths.
- Expanded regression, Unicode, and cross-platform tests.
- Installation, updating, removal, and integrated workflow documentation.

### Changed

- Standardized working directory inventory and file map using shell-escaped relative paths, without absolute project paths.
- Improved source selection and exclusion rules.
- Removed default pruning of `old/` and `api_runs/`.
- Pruned generated subdirectories within `renv/` instead of the entire directory.
- Standardized reporting of included files, source payload size, and archive size using exact byte counts instead of compression percentages.
- Adopted platform-specific ZIP creation tools to improve Unicode compatibility.
- Expanded documentation of security safeguards and limitations.

### Fixed

- Unicode filename handling across supported platforms.
- Shell escaping compatibility with macOS Bash 3.2.
- Preservation of existing output archives when archive creation fails.
- Handling of invalid configuration values and exclusion patterns.
- Detection of certain source file changes during copying.

## [1.3.0] — Historical local version

### Added

- Working directory inventory through `wd_view.txt`.
- Configurable additional directory exclusions.
- Configurable source file count limit.

### Changed

- Pruned generated and runtime directories before source selection.
- Applied the same pruning policy to the working directory inventory.
- Removed full working directory size measurement to reduce processing overhead.

## [1.0.0] — First public release

### Added

- Structure-preserving ZIP packaging of selected project files.
- Default exclusion of common dependencies, caches, build outputs, and `.env` files.
- Relative-path file manifest.
- Working directory and archive size reporting.
- macOS, Linux, and Windows Git Bash support.
- Command-line help and version reporting.
- Cross-platform GitHub Actions tests.
- MIT license.

See [RELEASE_NOTES_v1.0.0.md](RELEASE_NOTES_v1.0.0.md) for the original release notes.

## Historical coverage

This changelog records documented milestones. It does not attempt to reconstruct undocumented intermediate versions or release dates.
