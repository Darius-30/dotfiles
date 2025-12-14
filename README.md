# 🔧 Windows Dotfiles

<div align="center">
  <img src="https://img.shields.io/badge/OS-Windows_11-blue?style=for-the-badge&logo=windows" />
  <img src="https://img.shields.io/badge/Editor-Neovim-green?style=for-the-badge&logo=neovim" />
  <img src="https://img.shields.io/badge/Shell-PowerShell-5391FE?style=for-the-badge&logo=powershell" />
  <img src="https://img.shields.io/badge/WM-GlazeWM-orange?style=for-the-badge" />
</div>


## 🎨 Aesthetic & Theme
Everything is unified under the **[Catppuccin Mocha](https://github.com/catppuccin/catppuccin)** color palette.

## 🛠️ Tech Stack

| Component           | Tool                                          | Description                        |
| ------------------- | --------------------------------------------- | ---------------------------------- |
| **OS**              | Windows 11 Pro                                | With Hyper-V enabled               |
| **Window Manager**  | [GlazeWM](https://github.com/glzr-io/glazewm) | Tiling WM for Windows              |
| **Package Manager** | [Scoop](https://scoop.sh/)                    | Command line installer             |
| **Terminal**        | Windows Terminal                              | Running PowerShell 7               |
| **Shell Prompt**    | [Starship](https://starship.rs/)              | Cross-shell prompt                 |
| **Editor**          | [Neovim](https://neovim.io/)                  | LazyVim distribution               |
| **File Manager**    | [Yazi](https://github.com/sxyazi/yazi)        | Blazing fast terminal file manager |
| **Font**            | FiraCode                                      | Patched for icons                  |

## 🚀 Installation

### 1. Prerequisites
You need to install **Git** and **Scoop** manually first. Open PowerShell as Administrator:

```powershell
# Allow script execution
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser

# Install Scoop
irm get.scoop.sh | iex
scoop bucket add extras
scoop install git

2. Clone the Repository
Clone this repo into your home directory:

git clone https://github.com/Darius-30/dotfiles.git $HOME/dotfiles
cd $HOME/dotfiles
```

### 2. Clone the Repository

Clone this repo into your home directory:
``` powershell 
git clone https://github.com/Darius-30/dotfiles.git $HOME/dotfiles
cd $HOME/dotfiles
```
### 3. Install Packages

Restore all applications using the exported scoopfile:
``` PowerShell
scoop import scoopfile.json
```
### 4. Apply Configurations (Symlinks)

Run the automated installer script. It will ask for Administrator privileges to create symbolic links.
```PowerShell
.\install.ps1
```

## 📂 Structure

- **`glazewm/`** - Tiling window manager config.
    
- **`nvim/`** - Neovim setup (LazyVim based).
    
- **`yazi/`** - File manager settings & theme.
    
- **`powershell/`** - Shell profile & aliases.
    
- **`starship/`** - Prompt configuration.
    
- **`install.ps1`** - Deployment script for Windows.

License: MIT
