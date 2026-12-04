# 「人間らしく打たせてみる」の GIF
#
# 平均的な大人くらいの速さ（約 230ms/文字）で、わざとタイポしてから打ち直す。
Output images/04-human-typing.gif

Require git

Set Shell "bash"
Set FontFamily "JetBrains Mono"
Set FontSize 28
Set Width 1200
Set Height 600
Set Theme "Catppuccin Mocha"

# 準備（録画しない）: 空の git リポジトリを作って、git status の出力を毎回同じにする
Hide
Type `cd "$(mktemp -d)" && git init -q && clear`
Enter
Sleep 500ms
Show

# --- ここから記事のコードと同じ ---------------------------------------
Set TypingSpeed 230ms

# 打ち始める前に、ちょっと考える
Sleep 1.5s

# わざとタイポする
Type "gti"
Sleep 800ms

# 気づいて消す
Backspace 3
Sleep 300ms

# 打ち直す
Type "git status"
Enter
# --- ここまで ---------------------------------------------------------

# 結果を見せる
Sleep 3s
