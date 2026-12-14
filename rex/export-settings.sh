#!/bin/bash
# 把本机 Rex App 设置（macOS 偏好设置里的 Workspace.* 外观/界面项）导出成 rex/settings.sh。
# 在 Rex Settings 界面改过设置后运行，然后 git commit。
set -euo pipefail
D=com.superlogical.rex
OUT="$(cd "$(dirname "$0")" && pwd)/settings.sh"
KEYS=(
  Workspace.appearance Workspace.darkThemeID Workspace.lightThemeID Workspace.interfaceStyle
  Workspace.sidebarPosition Workspace.sidebarShowsActivity Workspace.sidebarCollapsed
  Workspace.tabBarEdge Workspace.tabStyle Workspace.tabIconTintMode
  Workspace.paneHeaderVisibility Workspace.showsPaneHeaders Workspace.toolbarBehavior
  Workspace.terminalCopyOnSelect Workspace.terminalSmoothScrolling Workspace.cursorShadersEnabled
  Workspace.appIcon Workspace.appIconVisibility Workspace.activityGrouping
  Workspace.showsWindowOnLaunch
)
{
  echo '#!/bin/bash'
  echo '# 由 export-settings.sh 生成，勿手改。应用前请先退出 Rex（install.sh --rex-settings 会提示）。'
  echo 'set -euo pipefail'
  echo "D=$D"
  for k in "${KEYS[@]}"; do
    t=$(defaults read-type "$D" "$k" 2>/dev/null | awk '{print $NF}') || continue
    v=$(defaults read "$D" "$k")
    case "$t" in
      boolean) [ "$v" = 1 ] && b=true || b=false; echo "defaults write \$D $k -bool $b" ;;
      integer) echo "defaults write \$D $k -int $v" ;;
      *)       printf 'defaults write $D %s -string %q\n' "$k" "$v" ;;
    esac
  done
} > "$OUT"
chmod +x "$OUT"
echo "已导出到 $OUT"
