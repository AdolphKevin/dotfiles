#!/bin/bash
# dotfiles 安装脚本：可重复执行。
#   ./install.sh                 安装依赖 + 建软链接
#   ./install.sh --rex-settings  另外应用 Rex App 设置（需先退出 Rex）
set -euo pipefail
DOT="$(cd "$(dirname "$0")" && pwd)"
TS=$(date +%Y%m%d%H%M%S)

# 仓库文件 → 目标位置
LINKS=(
  "zsh/.zshrc:$HOME/.zshrc"
  "zsh/.p10k.zsh:$HOME/.p10k.zsh"
  "zsh/.zprofile:$HOME/.zprofile"
  "rex/init.lua:$HOME/.config/rex/init.lua"
  "helix/config.toml:$HOME/.config/helix/config.toml"
  "helix/languages.toml:$HOME/.config/helix/languages.toml"
)

link() {
  local src="$DOT/$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "  ok      $dst"; return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "$dst.bak.$TS"; echo "  backup  $dst -> $dst.bak.$TS"
  fi
  ln -s "$src" "$dst"; echo "  link    $dst -> $src"
}

clone_if_missing() {
  [ -d "$2" ] && { echo "  ok      $2"; return; }
  git clone --depth=1 "$1" "$2"
}

echo "==> oh-my-zsh / powerlevel10k / 插件"
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  echo "  ok      $HOME/.oh-my-zsh"
fi
C="$HOME/.oh-my-zsh/custom"
clone_if_missing https://github.com/romkatv/powerlevel10k.git      "$C/themes/powerlevel10k"
clone_if_missing https://github.com/zsh-users/zsh-autosuggestions   "$C/plugins/zsh-autosuggestions"
clone_if_missing https://github.com/zsh-users/zsh-syntax-highlighting "$C/plugins/zsh-syntax-highlighting"

echo "==> 软链接"
for pair in "${LINKS[@]}"; do link "${pair%%:*}" "${pair#*:}"; done

if [ "${1:-}" = "--rex-settings" ]; then
  echo "==> Rex App 设置"
  if pgrep -xq Rex; then echo "  请先退出 Rex 再运行 ./install.sh --rex-settings"; exit 1; fi
  "$DOT/rex/settings.sh"; echo "  已应用，启动 Rex 生效"
fi

echo "==> 外部依赖检查"
for c in hx goimports macism; do
  command -v "$c" >/dev/null && echo "  ok      $c" || echo "  missing ${c}（见 README「外部依赖」）"
done

command -v rex >/dev/null && rex config check >/dev/null 2>&1 && rex config reload >/dev/null 2>&1 && echo "==> Rex 配置已重新加载" || true
echo "完成。执行 exec zsh 重新加载 shell。"
