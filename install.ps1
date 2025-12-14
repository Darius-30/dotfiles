# ==========================================
#  Dotfiles Installer (Auto-Admin)
# ==========================================

$currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "You are not running this script as an Administrator" -ForegroundColor Yellow
   
    Write-Host "Re-launching with elevated permissions..." -ForegroundColor Yellow
    Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

Write-Host "Running as Administrator!!" -ForegroundColor Green
Write-Host "--------------------------------"


$dotfiles = "$HOME\dotfiles"

function Link-File {
    param($Source, $Dest)

if (Test-Path $Dest) {
        $item = Get-Item $Dest
        if ($item.LinkType -eq "SymbolicLink" -and $item.Target -eq $Source) {
            Write-Host "OK (Already linked): $Dest" -ForegroundColor DarkGray
            return
        }
        Remove-Item $Dest -Recurse -Force
    }

    $parent = Split-Path $Dest
    if (-not (Test-Path $parent)) { 
        New-Item -ItemType Directory -Path $parent | Out-Null 
    }
    
    New-Item -ItemType SymbolicLink -Path $Dest -Target $Source | Out-Null
    Write-Host "LINKED: $Dest -> $Source" -ForegroundColor Cyan
}


# 1. GlazeWM
Link-File "$dotfiles\glazewm\config.yaml" "$HOME\.glzr\glazewm\config.yaml"

# 2. Neovim 
Link-File "$dotfiles\nvim" "$HOME\AppData\Local\nvim"

# 3. Yazi - still have problems with running yazi 
Link-File "$dotfiles\yazi\yazi.toml" "$HOME\AppData\Roaming\yazi\config\yazi.toml"
Link-File "$dotfiles\yazi\theme.toml" "$HOME\AppData\Roaming\yazi\config\theme.toml"

# 4. PowerShell Profile
Link-File "$dotfiles\powershell\profile.ps1" $PROFILE

# 5. Starship
Link-File "$dotfiles\starship\starship.toml" "$HOME\.config\starship.toml"

Write-Host "--------------------------------"
Write-Host "Done! All files are Linked" -ForegroundColor Green
Read-Host "Press enter to exit..."
