# vhs new で tape を作り、vim で書いて、vhs で GIF にするまでを録画する
#
# GitHub Actions の ubuntu-latest で動かす前提。
# vim と git はランナーに最初から入っている。vhs / ttyd / ffmpeg は vhs-action が入れる。
Output images/03-vhs-demo.gif

Require vhs
Require vim
Require git

Set Shell "bash"
Set FontFamily "JetBrains Mono"
Set FontSize 24
Set Width 1200
Set Height 600
Set Theme "Catppuccin Mocha"
Set TypingSpeed 50ms

# 準備（録画しない）: 一時ディレクトリに移動する。
# 中で作る demo.tape / demo.gif が、リポジトリを汚さないようにするため。
Hide
Type `cd "$(mktemp -d)" && clear`
Enter
Sleep 500ms
Show

# 1. tape の雛形を作る
Type "vhs"
Sleep 500ms
Type " new demo.tape"
Enter
Sleep 500ms
Type "ls"
Enter
Sleep 1s

# 2. vim で中身を書き換える
Type "vim demo.tape"
Enter
Sleep 1s

# ここから :wq までは vim の中の入力なので、記事のコマンド一覧には載せない
# commands: skip-start

Set TypingSpeed 30ms
# 雛形を全部消して、挿入モードに入る
Type "ggdG"
Sleep 300ms
Type "i"
Sleep 300ms

# ここから記事の demo.tape と同じ内容を打ち込む
Type "# demo.tape"
Enter
Type "Output demo.gif"
Enter
Enter
Type "Require git"
Enter
Enter
Type `Set Shell "bash"`
Enter
Type "Set FontSize 28"
Enter
Type "Set Width 1200"
Enter
Type "Set Height 600"
Enter
Type `Set Theme "Catppuccin Mocha"`
Enter
Type "Set TypingSpeed 60ms"
Enter
Enter
Type `Type "git --version"`
Enter
Type "Sleep 500ms"
Enter
Type "Enter"
Enter
Type "Sleep 2s"
Sleep 500ms

Set TypingSpeed 50ms
# 挿入モードを抜けて保存
Escape
Type ":wq"
Enter
Sleep 1s
# commands: skip-end

# 3. 中身を確認して実行する
Type "cat demo.tape"
Enter
Sleep 2s
Type "vhs demo.tape"
Enter
Wait@120s
Sleep 500ms
Type "ls"
Enter
Sleep 2s
