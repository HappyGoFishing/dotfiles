function ctutil {
    irm "https://christitus.com/win" | iex
}

Clear-Host

Write-Output "Current profile: $PROFILE"

$config = Join-Path $HOME "repos\dotfiles\fastfetch\neofetch.jsonc"

fastfetch -c $config