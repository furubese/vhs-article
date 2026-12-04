# VHS のインストール画面を録画する（Charm 公式の apt リポジトリを使う）
#
# 注意: CI（GitHub Actions の ubuntu-latest）専用。
# ローカルで実行すると、本当に apt リポジトリを追加して VHS をインストールする。
Output images/02-install-vhs.gif

Require sudo
Require apt-get
Require curl
Require gpg

Set Shell "bash"
Set FontFamily "JetBrains Mono"
Set FontSize 20
Set Width 1400
Set Height 800
Set Padding 24
Set TypingSpeed 40ms
Set Theme "Catppuccin Mocha"

# --- 準備（録画しない） ---------------------------------------------
# PATH を素の Ubuntu と同じにして、録画用に vhs-action が入れた VHS が見えないようにする。
Hide
Type `export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin && clear`
Enter
Sleep 500ms
Show

# --- 1. まだ VHS は無い ----------------------------------------------
Type "vhs --version"
Enter
Sleep 1.5s

# --- 2. Charm の apt リポジトリを追加する ------------------------------
Type "sudo mkdir -p /etc/apt/keyrings"
Enter
Wait@30s

Type@20ms `curl -fsSL https://repo.charm.sh/apt/gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/charm.gpg`
Enter
Wait@60s

Type@20ms `echo "deb [signed-by=/etc/apt/keyrings/charm.gpg] https://repo.charm.sh/apt/ * *" | sudo tee /etc/apt/sources.list.d/charm.list`
Enter
Wait@30s
Sleep 1s

# --- 3. インストール（ttyd と ffmpeg も必要） --------------------------
Type "sudo apt-get update"
Enter
Wait@180s

# ffmpeg は依存パッケージが多く、ここが一番長い。
# GIF が長すぎる場合は Set PlaybackSpeed 2 などで全体を早送りにする。
Type "sudo apt-get install -y vhs ttyd ffmpeg"
Enter
Wait@600s
Sleep 1s

# --- 4. 入ったことを確認 ----------------------------------------------
Type "vhs --version"
Enter
Sleep 3s
