# dotfiles

## Bash and zsh

Both shells use this repository's `.shrc`. Add the following block to `~/.bashrc`
for Bash or `~/.zshrc` for zsh, replacing any previous dotfiles loader:

```sh
managed_dotfiles_shrc="$HOME/Projects/dotfiles/.shrc"
if [ -n "${MSYSTEM:-}" ]; then
  managed_dotfiles_shrc=/d/Projects/dotfiles/.shrc
fi
if [ -f "$managed_dotfiles_shrc" ]; then
  . "$managed_dotfiles_shrc"
fi
unset managed_dotfiles_shrc
```

## PowerShell (`pwsh`)

Add this to `$PROFILE`. If the profile file does not exist, create it with
`New-Item -Path $PROFILE -ItemType File -Force`.

```powershell
$dotfilesProfile = if ($IsWindows) {
    'D:\Projects\dotfiles\powershell\profile.ps1'
} else {
    Join-Path $HOME 'Projects/dotfiles/powershell/profile.ps1'
}
if (Test-Path -LiteralPath $dotfilesProfile) {
    . $dotfilesProfile
}
```

Set `$env:KB` or `$env:PROJS` before loading the profile to override the defaults.
The command names match the Bash aliases. On Windows, `duh` uses `du` and `sort`
from Git for Windows and requires `git` on `PATH`. On macOS and Linux, PowerShell
can expand wildcards forwarded by a function. To pass a literal pattern, quote it
when calling the underlying command directly.
