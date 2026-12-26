# Local settings template for the engineering-standards repo.
#
# HOW TO USE
#   1. Copy this file to config.local.psd1 in the same folder (repo root).
#   2. Edit the values in config.local.psd1. It is git-ignored: never commit it.
#
# Used by tools\New-AopRepo.ps1. No passwords or tokens go here: GitHub CLI
# keeps its own sign-in.
@{
    # Your personal GitHub user name. The script stops if gh is signed in as
    # anyone else. Change it only if the account is renamed.
    # Example: 'octocat'
    GitHubLogin = ''

    # Full path to the AOP-Engineering folder on the DAS, as this PC sees it.
    # Only needed with -IncludeDasFolder. Change it if the drive letter changes.
    # Example: (the drive, then \AOP-Engineering)
    DasRoot = ''
}
