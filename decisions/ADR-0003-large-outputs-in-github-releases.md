# ADR-0003: Large outputs go in GitHub Releases, not Git LFS

| | |
|---|---|
| Status | Proposed |
| Date | 2026-12-07 |
| Deciders | Chris (decision), Claude (research and recommendation) |

## Context

- [Version Control Practices](../version-control-practices.md) section 6 left an open question: where do CAD files, firmware images and other large binaries go? Until now the rule was "nothing over 10 MB".
- The new [Output Files](../output-files.md) standard puts every output in a repo. Most outputs are small: a typical enclosure STL is 0.1 to 5 MB, a STEP file under 5 MB, an ESP32 firmware image about 1 to 2 MB.
- GitHub limits (checked 2026-12-07): Git warns at 50 MiB and blocks files over 100 MiB; repositories should stay under 1 GB ([large files](https://docs.github.com/en/repositories/working-with-files/managing-large-files/about-large-files-on-github)). Release assets must each be under 2 GiB, up to 1,000 per release, with no total size or bandwidth limit ([releases](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases)). GitHub Free includes 10 GiB of Git LFS storage and 10 GiB of LFS bandwidth a month ([Git LFS billing](https://docs.github.com/en/billing/concepts/product-billing/git-lfs)).

## Decision

1. **Commit outputs under 10 MB** in the owning repo's `release/` folder.
2. **Firmware images are never committed.** They are attached to the GitHub Release for the version tag (already the rule in Version Control Practices section 7).
3. **Outputs from 10 MB to 2 GB** are attached to the GitHub Release for the version tag and linked from the README.
4. **Photos and video** go in Google Drive, linked from the README.
5. **No Git LFS** for now.

## Alternatives considered

- **Git LFS.** Keeps big files in the tree, but every PC that clones needs `git lfs install`, and every download counts against the 10 GiB monthly bandwidth. Our files are small, so LFS solves a problem we do not have (principle 9: a stated need drives change). Revisit if a repo needs large files that change often.
- **Google Drive for all outputs.** Easy to browse, but separates the file from its version, PR and README, which is the problem this standard fixes.
- **Commit everything regardless of size.** Fine until the first 200 MB scan or video; history can never shrink without a rewrite.

## Consequences

- Almost every output is one click away in the repo, next to its README, and GitHub shows STL files as a 3D preview.
- A large output needs a version tag and a Release before it has a link. Claude creates the Release when it delivers the file.
- Repos stay well under 1 GB.

## Links

- [Output Files](../output-files.md)
- [Version Control Practices](../version-control-practices.md) sections 6 and 7
