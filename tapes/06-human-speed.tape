# 「まずは測ってみよう」の比較用
#
# 冒頭の GIF（03-vhs-demo）の最初の部分を、一般的な大人（約40wpm）の速さで打つ。
# 40wpm = 1分で200文字 = 1文字あたり 300ms
Output images/06-human-speed.gif

Require vhs
Require vim

Set Shell "bash"
Set FontFamily "JetBrains Mono"
Set FontSize 24
Set Width 1200
Set Height 600
Set Theme "Catppuccin Mocha"
Set TypingSpeed 300ms

# 準備（録画しない）: 一時ディレクトリに移動する
Hide
Type `cd "$(mktemp -d)" && clear`
Enter
Sleep 500ms
Show

# 1. tape の雛形を作る
Type "vhs new demo.tape"
Enter
Sleep 1s

# 2. vim を開いて、雛形を消して書き始める
Type "vim demo.tape"
Enter
Sleep 1s
Type "ggdG"
Sleep 300ms
Type "i"
Sleep 300ms

# 冒頭の GIF ではここを 30ms で打っている。40wpm だとこれだけでこの時間がかかる
Type "# demo.tape"
Enter
Type "Output demo.gif"
Enter
Sleep 2s
