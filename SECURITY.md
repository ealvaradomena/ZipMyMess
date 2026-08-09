# Security Policy

## Read this before sharing an archive

**ZipMyMess is not a secret scanner.**

It excludes `.env` files and common dependency, cache, build, and rendered-output directories, but an included source or documentation file can still contain credentials, tokens, personal information, proprietary material, or other sensitive content.

**Always inspect `zipmymess.zip` before uploading or sharing it.**

## What ZipMyMess does

ZipMyMess:

- reads filenames and selected files under the current working directory;
- copies selected files into a temporary directory;
- creates `zipmymess.zip`;
- deletes its temporary directory;
- replaces a pre-existing `zipmymess.zip`.

## What it does not do

ZipMyMess does not:

- make network requests;
- upload files;
- call an AI service;
- execute files from the project;
- modify source files;
- delete a source directory named `zipmymess`.

## Temporary files

The archive is assembled in a temporary directory created with `mktemp -d`. A shell trap removes that temporary directory when the script exits normally or receives `INT` or `TERM`.

## Reporting a vulnerability

Please use GitHub's private vulnerability-reporting/security-advisory features for the ZipMyMess repository rather than posting exploit details publicly.
