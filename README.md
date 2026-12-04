# vhs-article

記事「VHSであなたのGitHubを彩ろう！」のリポジトリです。

- 記事本文: [article.md](article.md)
- 記事内の GIF は `tapes/*.tape` から CI（`.github/workflows/gifs.yml`）が生成し、`images/` に自動コミットします。
- 記事内のコマンド一覧は、CI が `tapes/*.tape` から抜き出して各記事に埋め込みます。

## GIF とコマンド一覧を更新するには

- tape を編集して `main` に push する
- または Actions タブから `gifs` を手動実行する（Run workflow）

## コマンド一覧の埋め込み

記事（ルートにある `README.md` 以外の `*.md`）の次の目印の間は、CI が自動で書き換えます。手で編集しないでください。

```markdown
<!-- BEGIN commands:01-install-zsh -->
<!-- END commands:01-install-zsh -->
```

目印の名前は tape のファイル名（拡張子なし）です。新しい tape を足したら、記事に同じ名前の目印を置けば埋め込まれます。

抜き出すのは、録画している部分（`Hide`〜`Show` の外）の `Type` を `Enter` までつなげたものです。vim の中の入力のように、コマンドではない部分は tape に次のコメントを書いて除外します。

```elixir
# commands: skip-start
（ここは一覧に載らない）
# commands: skip-end
```

ローカルで確認する場合:

```bash
python3 scripts/embed-commands.py          # 記事を書き換える
python3 scripts/embed-commands.py --check  # 書き換えが必要かだけ確認する
```

## 注意

`tapes/01-install-zsh.tape` と `tapes/02-install-vhs.tape` は、実行すると本当に `sudo apt-get` でパッケージを削除・インストールします。CI 専用なので、ローカルでは実行しないでください。

`tapes/03-vhs-demo.tape` はローカルでも動きます（vhs、vim、git が必要）。

```bash
vhs tapes/03-vhs-demo.tape
```
