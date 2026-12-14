# 登录 shell 的 PATH。每段都先判断目录存在，没装对应 Python 的电脑会自动跳过。

# Prefer Homebrew Python 3.10 for login shells.
if [ -d /opt/homebrew/opt/python@3.10/libexec/bin ]; then
  path=(/opt/homebrew/opt/python@3.10/libexec/bin ${path:#/opt/homebrew/opt/python@3.10/libexec/bin})
  export PATH
fi

# Setting PATH for Python 3.13（后执行，所以在 PATH 里排在 3.10 前面）
if [ -d /Library/Frameworks/Python.framework/Versions/3.13/bin ]; then
  PATH="/Library/Frameworks/Python.framework/Versions/3.13/bin:${PATH}"
  export PATH
fi
