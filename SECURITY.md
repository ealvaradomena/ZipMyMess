# Security Policy

## Supported versions

This policy describes ZipMyMess 1.4.0. Users are encouraged to use the latest release.

## Read this before sharing an archive

**ZipMyMess is not a secret scanner.**

ZipMyMess excludes many common credential files and directories, but included source and documentation files can still contain credentials, tokens, personal information, proprietary material, or other sensitive content.

The working directory inventory may also reveal sensitive information through filenames and directory structures.

Recognized credential templates are eligible for inclusion and must be inspected before sharing.

**Always inspect `zipmymess.zip` before uploading or sharing it.**

## Security model

ZipMyMess:

- Reads filenames and selected files under the current working directory.
- Copies selected files into a temporary staging directory.
- Generates metadata describing the selected files and project structure.
- Creates `zipmymess.zip`.
- Replaces an existing output archive only after successful archive creation.
- Rejects conflicting reserved metadata paths and unsupported output paths.
- Does not intentionally follow or package symbolic links.

ZipMyMess does not:

- Make network requests.
- Upload files.
- Call an AI service.
- Execute files from the project.
- Intentionally modify or delete source files.

## Credential exclusions

Credential exclusions are based on recognized filename and directory patterns, not semantic analysis of file contents.

Custom exclusions can narrow the default selection but cannot override mandatory credential exclusions.

ZipMyMess applies its own selection rules independently of `.gitignore`.

Neither the default exclusions nor additional user-defined exclusions guarantee that an archive contains no sensitive information.

## Resource safeguards

ZipMyMess limits the number of selected source files, the size of individual source files, and their combined uncompressed size.

These limits are configurable through environment variables documented in [README.md](README.md).

Generated metadata is not included in the source payload limits.

The safeguards do not establish comprehensive limits on disk consumption, directory traversal, memory usage, or execution time.

## Temporary files and concurrent modifications

ZipMyMess uses temporary staging files and attempts to remove them when the script exits or receives supported interruption signals.

Unexpected process termination, power loss, or filesystem failures may leave temporary files behind.

Avoid modifying the project while ZipMyMess is running. Source size checks can detect certain changes during copying but cannot detect every concurrent modification.

ZipMyMess does not provide a transactionally consistent filesystem snapshot.

## User responsibilities

Users should:

- Obtain the script from a trusted source.
- Inspect the script and verify its published checksum before installation.
- Review the archive contents, including generated metadata, before sharing.
- Use a Unicode-aware archive inspection utility.
- Ensure that sharing the selected material complies with applicable confidentiality and data protection requirements.
- Maintain independent backups of important project files.

ZipMyMess is not a backup utility, a secret scanner, or a complete filesystem snapshot tool.

## Reporting a vulnerability

Please use GitHub's private vulnerability-reporting or security-advisory features for the ZipMyMess repository, where available, rather than posting vulnerability details publicly.

Include the affected version, operating system, a description of the issue, and reproducible steps where possible.

Do not include real credentials, confidential project files, or other sensitive information in vulnerability reports.
