#!/usr/bin/env bash
set -euo pipefail

cat <<'MESSAGE'

エージェント オーケストレーション: AI ドリーム チームを作成するへようこそ。

Codespace の準備ができました。このターミナルはエディター領域に開くため、
GitHub Copilot CLI をすぐに操作できます。

演習で必要な広い権限を使用して CLI を起動します。

  copilot --allow-all --enable-all-github-mcp-tools

確認メッセージが表示されたら、Copilot CLI 内で /login を実行してください。
続いて、演習 Issue に表示される Mona の現在の手順に従ってください。

MESSAGE

exec copilot --allow-all --enable-all-github-mcp-tools
