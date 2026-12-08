if (!$env:PROJS) {
    $env:PROJS = if ($IsWindows) { 'D:\Projects\' } else { "$HOME/Projects/" }
}

if ($null -ne $env:http_proxy) { $env:HTTP_PROXY = $env:http_proxy }
if ($null -ne $env:https_proxy) { $env:HTTPS_PROXY = $env:https_proxy }
$env:no_proxy = 'localhost,127.0.0.1,::1,10.0.0.0/8,192.168.0.0/16,deepseek.com,xiaomimimo.com'
$env:NO_PROXY = $env:no_proxy

function tat { tmux a -t @args }
function uti { uv tool install @args }
function duh {
    if ($IsWindows) {
        # Use the Unix utilities from Git for Windows; Windows sort.exe has different flags.
        $usrBin = Join-Path (git --exec-path) '../../../usr/bin'
        & "$usrBin/du.exe" -hd 1 | & "$usrBin/sort.exe" -hr @args
    } else {
        du -hd 1 | env sort -hr @args
    }
}
function hfc { hgc file clean -r project_default ./ -y @args }
function hfcp {
    $rsiversi = Join-Path $env:PROJS 'rsiversi'
    $psycheval = Join-Path $env:PROJS 'psycheval'
    hgc file clean -r project_default "$rsiversi" "$psycheval" -y @args
}

function cxbp { codex --dangerously-bypass-approvals-and-sandbox @args }
function ocbp { opencode --auto @args }
function ccbp { claude --dangerously-skip-permissions @args }
function gkbp { grok --always-approve @args }
function kmbp { kimi --auto @args }
function qdbp { qodercn --dangerously-skip-permissions @args }
function dvbp { devin --permission-mode Bypass @args }

function dsh { npx --prefer-online '@deepseek-ai/dsh@latest' @args }
function dshw { npx --prefer-online '@deepseek-ai/dsh@latest' web @args }
function dsht { npx --prefer-online '@deepseek-ai/dsh@latest' --profile dsh-tui @args }
