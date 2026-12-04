# (vhs)VHSであなたのGitHubを彩ろう！

あなたのGit、記事、なんでも、簡素でつまらないなぁって思ったこと…ありませんか？
そう。

世の中のGithubに落ちているOSSたちはCoolなgifや画像がいっぱいでCoolです。
我々もCoolでなくてはならない。Are We Cool ?略してAWC

この記事ではあなたがCoolになる手段を提供します。

---

![この記事の冒頭 GIF](images/03-vhs-demo.gif)

突然ですが、上の GIF を見てください。

`vhs new demo.tape` と打って、vim を開いて、設定を十数行ズババババッバババッッッッッツツッツと書いて、保存して、実行。

……速くないですか？

GitHub で CLI ツールの README を眺めていると、こういうデモ GIF によく出会います。そして、そのたびに思うんです。

**「タイピング速すぎない？」**

しかも、ただ速いだけではありません。

- タイポしない
- 迷わない
- 途中で`ls`とか挟まない
- 打ち始める前に一瞬止まって考えたりもしない

私ならコマンド叩くたびにlsするでしょう。あと途中でコマンド忘れて検索するかman見る。
「Error…あれ？オプションなんだっけな～（録画中）」なんてなんどやったか。

心当たり、ありますよね？

私は README のデモ GIF を見るたびに、完璧主義者がまた完璧な録画してるぜ！って叫んでいました。ｱｰｵ!!
今日はこの **「デモGIFのタイピング、人間にしては速すぎがち」** 問題に、向き合ってみたいと思います。

## まずは測ってみよう

冒頭のGIFのタイピング速度を計測してみます。

嘘です。

実はこのGIFは私です。知っています。
vim の中で打っている部分は**1文字あたり 30ミリ秒**です。

タイピング速度の単位`wpm`を、「5文字くらいで1単語」とすると、

```
1文字 30ms
→ 1秒で 約33文字
→ 1分で 2,000文字
→ 2,000 ÷ 5 = 400 wpm
```

あなたのタイピングは何 wpm（1分あたりの単語数）でしょうか？

`400`wpmこれがどれくらいの数字なのか、人間と比較してみましょう…

| 誰 | 速さ |
| --- | --- |
| 一般的な大人 | 約40wpm |
|ポケモンPCトレーニングのクリアに必要な速度| 約60wpm |
|e-typing S級| 約70wpm |
| 寿司打で200皿平らげる職人| 約150wpm|
| 世界トップのタイピニスト | 約250wpm |
| **冒頭のGIF** | **400 wpm** |

世界トップクラスの人の速さを軽く1.5倍以上上回っていて、しかも400 wpmを保ったままタイポなし。
なんということだ…！

参考までに、冒頭の GIF の最初の部分を一般的な大人（約40wpm）の速さで打つとこうなります。

![40wpm で打った場合](images/06-human-speed.gif)

## 仮説

では、なぜこんなことができるのか。考えられる説を10コ用意しました。

**説1：超人エンジニア説**

世の中には、とんでもなく速くて正確なエンジニアがいる。READMEを書いているのは、そういう選ばれし人たちである。

**説2：早送り説**

普通の速さで録画したあと、動画編集で早送りしたりミスをカットしている。

**説3：複数人並列で打っている説**

10人くらいで打つ。担当者ごとに単語をあらかじめ決めておき、一生懸命に練習すればいける。

**説4：テレビの人が速記キーボードで打っている説**

テレビの局の人がリアルタイム字幕入力するときに使う速記専用キーボードでとんでもない速さで打っている。

**説5：時間を止められる説**

速度を亜光速に近づけることで数秒間世界の時間を止めている。その能力を活用してタイピングをしている。

**説6：未来の技術説**

GIF自体が過去にむかって作られた逆因果的技術革新によるであり、未来の人類では400wpmが標準となっている。

**説7：実は我々が認識できていない説**

冒頭のGIFがなんらかの知覚異常を引き起こし、タイポや速度を"見えていても見ていない"状態を作り出している。

**説8：GIFは生きている説**

GIFは電子データでありながら生物であり、成長している可能性。成長しきったGIFは、我々では計り知ることができない。

**説9：宇宙から来た未知のデータ説**

宇宙人が作ったデータであり、宇宙人だから手がいっぱいあって早い。

**説10：猿がシェイクスピア作品を完成させた説**

サルが無限にタイプライターを叩き続けて偶然400wpmのGIFができた説。



あなたはどれだと思いますか？

有力なのは説2ですね。私もいままでは説2だと思っていました。

<details>
<summary>答え（開く前に一度考えてみてください）</summary>

意外！答えは1～10どれでもありません。

説1は、いくら超人でも400wpmでタイポゼロという時点で無理があります。
説2は、一見ありえそうですが。いやありえるな。でも間違いということにしておきます。
説3は、10人くらいで打ってもミスは生まれます。それにオーケストレータが超人でないと400wpmは不可能でしょう。
説4は、テレビの局の人が使っているのは日本語用で、すべてのテレビの局の人が英単語に対して400wpmを出せるとは限りません。
説5は、この場合止まるのは世界ではなく自分自身です。また、指がキーに触れた瞬間入力デバイス側が原子レベルで崩壊する上に大爆発を伴います。
説6は、過去を改変した証跡なく、未来の人類はキーボードを使っているとは考えにくい。
説7は、その場合人間の目線からするとGIFを見るたびに時間が飛びます。指から血を垂らして落ちた数の変化を数えることで時が飛ばされたかどうかを確認してみてください。
説8は、GIFは生物の定義に当てはまりません。また、何度見ても同じ速度のため、成長しているとは言い難い。
説9は、一見それっぽいですが、中身がバリバリの地球生まれの言語です。宇宙人だから宇宙語であるはずです。
説10は、宇宙の寿命では時間が足りないと数学的にも証明されています。不可能である可能性が高いです。

では答えを次の節で見てみましょう。

</details>

## コンピュータによるタイピング

GIFを作ったタイパーの正体を明かします。
そう。コンピュータです。
あれは、次のようなテキストファイルから作られています。

```elixir
Output demo.gif

Set TypingSpeed 30ms

Type "vhs new demo.tape"
Enter
Sleep 500ms
Type "vim demo.tape"
Enter
```

`Type` で文字を打ち、`Enter` でエンターを押し、`Sleep` で待つ。1文字あたりの速さは `Set TypingSpeed 30ms`。

ハイ。400 wpmは **`Set TypingSpeed 30ms`** と定義していました。

このファイルを動画にしてくれるのが、 **[VHS](https://github.com/charmbracelet/vhs)** です。
変人ターミナル界隈で有名な [Charm](https://charm.sh/) が作っていて、2022年10月に公開されました。

VHSはシンプルにターミナル操作を台本として（`.tape` ファイルとして）書いておけばVHS が上から順次実行し、録画します。

これで400wpmが出るわけです。

## VHSを使ってみよう！

### インストール

VHS 本体のほかに、`ttyd`と`ffmpeg` が必要です。Ubuntu / Debian なら、Charm 公式の apt リポジトリから入れられます。

私はnixosなので、`nix-shell -p vhs`です。どれも一般的なインストール方法で入れることができるでしょう。

![ubuntu-latest で VHS をインストールする様子](images/02-install-vhs.gif)

```bash
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://repo.charm.sh/apt/gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/charm.gpg
echo "deb [signed-by=/etc/apt/keyrings/charm.gpg] https://repo.charm.sh/apt/ * *" | sudo tee /etc/apt/sources.list.d/charm.list
sudo apt-get update
sudo apt-get install -y vhs ttyd ffmpeg
```

ほかのインストール方法は、[公式 README](https://github.com/charmbracelet/vhs#installation)を見てください。

### 最初のtapeを書いてみよう！

`vhs new demo.tape` で雛形ができます。中身をこう書き換えてみましょう。

```elixir
# demo.tape
Output demo.gif

Require git

Set Shell "bash"
Set FontSize 28
Set Width 1200
Set Height 600
Set Theme "Catppuccin Mocha"
Set TypingSpeed 60ms

Type "git --version"
Sleep 500ms
Enter
Sleep 2s
```

`vhs demo.tape` を実行すれば、`demo.gif` のできあがりです。

![demo.tape を実行した結果](images/05-first-tape.gif)

大まかに以下のようなコマンドがあります。
今回はgifにしてみましたが、webmなども選べるため公開するプラットフォームに最良なフォーマットを選びましょう。gifは重いからね

| コマンド | やること |
| --- | --- |
| `Output demo.gif` | 出力先。`.mp4` や `.webm` も選べる |
| `Require git` | `git` が無ければ、録画を始める前にエラーにする |
| `Set ...` | フォント、サイズ、テーマ、打つ速さなどの設定 |
| `Type "..."` | 文字を打つ |
| `Enter` / `Backspace` / `Ctrl+C` | キーを押す。`Backspace 3` のように回数も指定できる |
| `Sleep 1s` | 何もせず待つ |
| `Wait` | 画面に文字が出るまで待つ |
| `Hide` / `Show` | 録画を一時停止・再開する |

### 人間らしく打たせてみる

私たちはカンニングしたとき、あえて間違えるということをします。

vhsはターミナル操作を記録してそれをベースにすることもできますが、今回は書いてみましょう。

```elixir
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
```

わざとタイポしてみました。

![わざとタイポして打ち直す様子](images/04-human-typing.gif)

ちゃんとREADMEとかでやるなら`TypingSpeed` を `50ms`〜`100ms` くらいにして、速いけど目で追える あたりを狙うのがおすすめです。

## CIに取り込む

録画だとできないこと・面倒なことがあります。
オプション名が変わっていたり、出力の見た目が新しくなっていたり。そのたびに一からすべて撮りなおさなくちゃいけない。
そいうの嫌ですよね？

でもVHSならパパっとコマンド1つで撮り直せます！！！！！！

そして、コマンドでできる → それ即ちGitHub Actionsにできます。

### GitHub Actions で勝手に最新にする

というのも実は公式でもオススメされておりまして、[vhs-action](https://github.com/charmbracelet/vhs-action)を使うと、台本（tape）を変えるだけで、GIFの撮り直しからコミットまでを自動でやってくれます。

```yaml
# .github/workflows/vhs.yml
name: vhs

on:
  push:
    branches: [main]
    paths:
      - "tapes/*.tape"
  workflow_dispatch:

permissions:
  contents: write

jobs:
  vhs:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v5

      - uses: charmbracelet/vhs-action@v2
        with:
          version: v0.12.1
          path: tapes/demo.tape

      - uses: stefanzweifel/git-auto-commit-action@v5
        with:
          commit_message: "docs: update demo gif"
          file_pattern: "images/*.gif"
```

1. tape を書き換えてpush。
2. GitHub Actions上でGIFが記録。
3. 新しい GIF をボットがコミット。

1.のtapeを書き換えてpushをしたら2と3が自動で行われるようにできちゃいます！
![2が動いているときの画像](images/actions-running.png)

これに記事とか連携させれば常に最新を保ったコマンドが埋め込みできます。素晴らしい。
![gifが埋め込まれた記事](images/article-with-gif.png)

## 結論

あるある
**「デモGIFのタイピング、人間にしては速すぎがち」**
についての〆の言葉を残します。ｲﾖｫ~

私はタイポせず、迷わず、ls もせず、400 wpm で駆け抜けるまで録画と撮りなおしをキメる狂った人たちがいると思っていました。

しかしそうではなかったのです。
彼ら（もしくは彼女らもしくはthey/them）は予め用意していたのです。コマンドリストを。
最高にCoolなGIFを。

あなたの Gitや記事もこれを取り入れてみませんか？
READMEに動く画像があるだけで、リポジトリの第一印象はイかしたCoolに変わるでしょう。

### Are We Cool ?

冒頭で私は問いかけました。AWC？と。

もう一度最後に、読んでくれたあなたに聞きましょう。

Are We Cool？