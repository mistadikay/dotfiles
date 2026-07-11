#!/usr/bin/env bash

echo "└── Installing Homebrew"
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# add brew to PATH
echo >> /Users/deniskoltsov/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> /Users/deniskoltsov/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv bash)"

brew upgrade

echo "└── Installing brew packages"
brew install asdf
brew install awscli
brew install bat
brew install bun
brew install --HEAD colima
brew install coreutils
brew install ctop
brew install docker-buildx
brew install docker-compose
brew install eza
brew install fish
brew install gh
brew install git
brew install gnupg
brew install helm
brew install k6
brew install kubernetes-cli
brew install m-cli
brew install mas
brew install ollama
brew install opentofu
brew install pinentry-mac
brew install plexamp
brew install protobuf
brew install rg
brew install starship
brew install sst/tap/opencode
brew install stats
brew install tailscale
brew install telnet
brew install tflint
brew install tmux

echo "└── Installing brew casks"
brew install --cask 1password
brew install --cask anki
brew install --cask appcleaner
brew install --cask bartender
brew install --cask bruno
brew install --cask chatgpt
brew install --cask claude
brew install --cask docker
brew install --cask figma
brew install --cask firefox
brew install --cask garmin-express
brew install --cask jetbrains-toolbox
brew install --cask lm-studio
brew install --cask mullvad-vpn
brew install --cask obsidian
brew install --cask raycast
brew install --cask slack
brew install --cask steam
brew install --cask telegram
brew install --cask vivaldi
brew install --cask vscodium
brew install --cask wezterm
brew install --cask yubico-yubikey-manager

echo "└── Starting brew services"
brew services start ollama
