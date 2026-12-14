# dotfiles

Rex 快捷键 + zsh（oh-my-zsh / powerlevel10k / 插件）+ Rex App 外观设置 + Helix 编辑器配置。

| 仓库文件 | 链接到 |
|---|---|
| `zsh/.zshrc` | `~/.zshrc` |
| `zsh/.p10k.zsh` | `~/.p10k.zsh` |
| `zsh/.zprofile` | `~/.zprofile` |
| `rex/init.lua` | `~/.config/rex/init.lua` |
| `helix/config.toml` | `~/.config/helix/config.toml` |
| `helix/languages.toml` | `~/.config/helix/languages.toml` |

本机专属的 alias、路径、密钥不进仓库：放在各电脑自己的 `~/.bash_profile` 或 `~/.zshrc.local`，`.zshrc` 存在就加载。

## 外部依赖

`install.sh` 会检查，缺了只提示不自动装：

| 程序 | 用途 | 安装 |
|---|---|---|
| `hx` | Helix 编辑器 | `brew install helix` |
| `goimports` | Helix 里 Go 保存时格式化 | `go install golang.org/x/tools/cmd/goimports@latest` |
| `macism` | Helix 按 Esc 时切回英文输入法 | `brew install laishulu/homebrew/macism` |

## 新电脑

```bash
git clone https://github.com/AdolphKevin/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh                  # 依赖 + 软链接；已有文件会备份为 .bak.<时间>
# 退出 Rex 后：
./install.sh --rex-settings   # 应用 Rex 主题、侧栏、标签栏等设置
exec zsh
```

## 日常同步

本机改了配置（文件都是软链接，直接改的就是仓库）：

```bash
cd ~/dotfiles && git pull --rebase && git add -A && git commit -m "..." && git push
```

在 Rex Settings 界面改了外观：先 `./rex/export-settings.sh`，再 commit。

别的电脑有更新：

```bash
cd ~/dotfiles && git pull
rex config reload             # init.lua 变了
./install.sh --rex-settings   # rex/settings.sh 变了（先退出 Rex）
exec zsh                      # zsh 配置变了
```
