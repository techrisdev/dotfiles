#!/bin/bash

# ==============================================================================
# DOCK
# ==============================================================================

# Automatically hide menu bar
defaults write NSGlobalDomain _HIHideMenuBar -bool true


# Automatically hide Dock
defaults write com.apple.dock autohide -bool true

# Remove Dock hiding delay
defaults write com.apple.dock autohide-delay -float 0

# Hide recently used applications
defaults write com.apple.dock show-recents -bool false

# Minimize windows into application icons
defaults write com.apple.dock minimize-to-application -bool true

# Use scale effect instead of Genie
defaults write com.apple.dock mineffect -string "scale"


# ==============================================================================
# FINDER
# ==============================================================================

# Show file extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Show path bar
defaults write com.apple.finder ShowPathbar -bool true

# Show status bar
defaults write com.apple.finder ShowStatusBar -bool true

# Search in current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Disable extension change warning
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false


# ==============================================================================
# KEYBOARD
# ==============================================================================

# Disable press-and-hold accent menu (enables key repeat)
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
# ==============================================================================
# SCREENSHOTS
# ==============================================================================
# Remove screenshot shadows
defaults write com.apple.screencapture disable-shadow -bool true


# ==============================================================================
# GENERAL UI
# ==============================================================================

# Expand Save and Print dialogs
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true

# Always show scrollbars
defaults write NSGlobalDomain AppleShowScrollBars -string "Always"

# Window corner radius
defaults write -g NSConvolutionOverride1 -float 1

# navigate with tab
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3


# ==============================================================================
# RESTART AFFECTED SERVICES
# ==============================================================================

killall Dock 2>/dev/null
killall Finder 2>/dev/null
killall SystemUIServer 2>/dev/null

echo "macOS defaults applied."

