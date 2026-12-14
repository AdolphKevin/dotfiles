-- Rex 个人快捷键配置
--
-- 本文件只写与 Rex 默认不同的地方，没提到的快捷键都是 Rex 自带默认。
-- 原则：重复的快捷键尽量去掉；行编辑以 shell 原生（Linux / readline）键为准，
-- 另保留常用的 Mac 习惯键 cmd+← / cmd+→ 和 option+← / option+→。
--
-- 新电脑上使用：
--   1. 把本文件放到 ~/.config/rex/init.lua
--   2. Rex 正在运行就执行 `rex config reload`，没运行则下次启动自动读取
--   3. `rex config check` 检查语法
--
-- App 设置（存在 macOS 偏好设置里，不在本文件，换电脑要手动开一次）：
--   - 选中自动复制：rex do client.setting.terminal.selection.copy_on_select value=true
--     （或 Settings > Terminal > Selection > Copy on selection）
--
-- shell 依赖：
--   - ctrl+a / ctrl+e / ctrl+u 由 shell 自己处理，zsh、bash 默认键位即可。
--   - fn+delete（向前删除）需要 shell 绑定 ^[[3~。oh-my-zsh 已绑定；
--     不用 oh-my-zsh 时在 ~/.zshrc 加：bindkey '^[[3~' delete-char
--
-- 下面的 unbind 按 Rex for Mac 的默认快捷键写。单独运行 `rex keymap` 会对
-- 每条 unbind 报 "is not bound to" 警告，因为它看不到 App 自带的默认键，可忽略。


------------------------------------------------------------------------
-- 一、新增 / 改写的快捷键
------------------------------------------------------------------------

-- cmd+k 清屏（Rex 默认是切换 session）；切换 session 挪到 shift+cmd+k。
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

-- shift+enter 发送 ctrl+j：在 Claude Code 等终端程序里换行而不提交。
rex.bind("shift+enter", "pane.send_key", { key = "ctrl+j" })

-- option+⌫ 删除光标前一个单词：发送 shell 原生的 ctrl+w（zsh 里与 Linux 的
-- alt+backspace 同为 backward-kill-word），不依赖 Option 键是否设成 Alt。
rex.bind("alt+backspace", "pane.send_key", { key = "ctrl+w" })

-- option+fn+⌫（全尺寸键盘上的 option+⌦）删除光标后一个单词：发送 alt+d，
-- 即 zsh 的 kill-word。
rex.bind("alt+delete", "pane.send_key", { key = "alt+d" })


------------------------------------------------------------------------
-- 二、去掉的重复默认快捷键（一个功能只留一组）
-- unbind 带上动作名：只有该键确实绑着这个动作时才移除，不会误删别的绑定。
------------------------------------------------------------------------

-- 删整行：只留 shell 原生的 ctrl+u。
-- 行首 / 行尾的 cmd+← / cmd+→（发送 ctrl+a / ctrl+e）和按单词移动的
-- option+← / option+→（发送 alt+b / alt+f）保留 Rex 默认。
rex.unbind("cmd+backspace", "pane.send_key")

-- 分屏：只留 cmd+d（向右）和 shift+cmd+d（向下）。
rex.unbind("shift+cmd+right", "pane.split.right")
rex.unbind("shift+cmd+down", "pane.split.down")
rex.unbind("shift+cmd+left", "pane.split.left")
rex.unbind("shift+cmd+up", "pane.split.up")
rex.unbind("cmd+enter", "pane.split.auto")

-- 上一个 / 下一个标签页：只留 shift+cmd+[ / shift+cmd+]。
rex.unbind("ctrl+tab", "client.tab.next")
rex.unbind("ctrl+shift+tab", "client.tab.previous")

-- 放大字体：只留 cmd+=。
rex.unbind("shift+cmd+=", "client.font.increase")
