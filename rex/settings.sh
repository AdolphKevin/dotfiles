#!/bin/bash
# 由 export-settings.sh 生成，勿手改。应用前请先退出 Rex（install.sh --rex-settings 会提示）。
set -euo pipefail
D=com.superlogical.rex
defaults write $D Workspace.appearance -string dark
defaults write $D Workspace.darkThemeID -string basalt-shore
defaults write $D Workspace.lightThemeID -string buttercream-diner
defaults write $D Workspace.interfaceStyle -string system
defaults write $D Workspace.sidebarPosition -string right
defaults write $D Workspace.sidebarShowsActivity -bool false
defaults write $D Workspace.sidebarCollapsed -bool false
defaults write $D Workspace.tabBarEdge -string top
defaults write $D Workspace.tabStyle -string horizontal
defaults write $D Workspace.tabIconTintMode -string off
defaults write $D Workspace.paneHeaderVisibility -string always
defaults write $D Workspace.showsPaneHeaders -bool true
defaults write $D Workspace.toolbarBehavior -string alwaysShow
defaults write $D Workspace.terminalCopyOnSelect -bool true
defaults write $D Workspace.terminalSmoothScrolling -bool true
defaults write $D Workspace.cursorShadersEnabled -bool false
defaults write $D Workspace.appIcon -string shell
defaults write $D Workspace.appIconVisibility -string dockOnly
defaults write $D Workspace.activityGrouping -string priority
defaults write $D Workspace.showsWindowOnLaunch -bool false
