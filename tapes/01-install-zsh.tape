# zsh のインストール画面を録画する
#
# 注意: CI（GitHub Actions の ubuntu-latest）専用。
# ローカルで実行すると、本当に sudo apt-get で zsh を削除・インストールする。
Output images/01-install-zsh.gif

Require sudo
Require apt-get

Set Shell "bash"
Set FontFamily "JetBrains Mono"
Set FontSize 22
Set Width 1200
Set Height 720
Set Padding 24
Set TypingSpeed 50ms
Set Theme "Catppuccin Mocha"

# --- 準備（録画しない） ---------------------------------------------
# PATH を素の Ubuntu と同じにして、録画用に vhs-action が入れたツールが見えないようにする。
# ランナーに zsh が最初から入っていた場合に備えて一度消し、パッケージ一覧を更新しておく。
Hide
Type `export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin`
Enter
Type `sudo apt-get purge -y zsh zsh-common >/dev/null 2>&1; sudo apt-get update -qq && clear`
Enter
Wait@180s
Show

# --- 1. まだ zsh は無い ----------------------------------------------
Type "zsh --version"
Enter
Sleep 1.5s

# --- 2. インストール ---------------------------------------------------
Type "sudo apt-get install -y zsh"
Enter
Wait@180s
Sleep 1s

# --- 3. 入ったことを確認 ----------------------------------------------
Type "zsh --version"
Enter
Sleep 3s
