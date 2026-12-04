#!/usr/bin/env python3
"""tapes/*.tape から実行コマンドを抜き出し、記事（ルートの *.md、README.md 以外）の目印の間に埋め込む。

記事には、tape ごとに次の目印を置いておく:

    <!-- BEGIN commands:01-install-zsh -->
    <!-- END commands:01-install-zsh -->

抜き出すルール:
- 録画している部分（Hide〜Show の間以外）の Type を、Enter までつなげて1行のコマンドにする
- tape 内の `# commands: skip-start` 〜 `# commands: skip-end` の間は無視する
  （vim の中で打つ文字など、コマンドではない入力を除くため）
- Ctrl+C を押したら、その行は捨てる

使い方:
    python3 scripts/embed-commands.py          # 記事を書き換える
    python3 scripts/embed-commands.py --check  # 書き換えが必要なら終了コード 1
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TAPES = ROOT / "tapes"

TYPE_RE = re.compile(r"""^Type(?:@\S+)?\s+(["'`])(.*)\1\s*$""")


def extract_commands(tape: Path) -> list[str]:
    commands: list[str] = []
    buf = ""
    visible = True
    skipping = False

    for raw in tape.read_text(encoding="utf-8").splitlines():
        line = raw.strip()

        if line == "# commands: skip-start":
            skipping = True
            continue
        if line == "# commands: skip-end":
            skipping = False
            buf = ""
            continue
        if not line or line.startswith("#"):
            continue

        if line == "Hide":
            visible = False
            continue
        if line == "Show":
            visible = True
            buf = ""
            continue
        if not visible or skipping:
            continue

        m = TYPE_RE.match(line)
        if m:
            buf += m.group(2)
        elif line.split()[0] == "Enter":
            if buf.strip():
                commands.append(buf)
            buf = ""
        elif line.startswith("Ctrl+C"):
            buf = ""

    return commands


def render(commands: list[str]) -> str:
    return "```bash\n" + "\n".join(commands) + "\n```"


def embed(article: Path, check: bool) -> bool:
    """記事1本を処理する。書き換えが必要だった（または書き換えた）ら True。"""
    original = article.read_text(encoding="utf-8")
    text = original

    for tape in sorted(TAPES.glob("*.tape")):
        name = tape.stem
        pattern = re.compile(
            rf"(<!-- BEGIN commands:{re.escape(name)} -->\n).*?(\n?<!-- END commands:{re.escape(name)} -->)",
            re.DOTALL,
        )
        if not pattern.search(text):
            continue
        block = render(extract_commands(tape))
        text = pattern.sub(lambda m: m.group(1) + block + "\n" + m.group(2).lstrip("\n"), text)

    if text == original:
        print(f"{article.name} is up to date")
        return False
    if check:
        print(f"{article.name} needs update: run python3 scripts/embed-commands.py")
        return True
    article.write_text(text, encoding="utf-8")
    print(f"{article.name} updated")
    return True


def main() -> int:
    check = "--check" in sys.argv[1:]
    articles = sorted(p for p in ROOT.glob("*.md") if p.name != "README.md")
    changed = [embed(a, check) for a in articles]
    return 1 if check and any(changed) else 0


if __name__ == "__main__":
    sys.exit(main())
