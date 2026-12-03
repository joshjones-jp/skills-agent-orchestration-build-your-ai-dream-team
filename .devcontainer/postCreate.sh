#!/usr/bin/env bash
set -euo pipefail

echo "エージェント オーケストレーション: AI ドリーム チームを作成するをセットアップしています..."

export PATH="$HOME/.local/bin:$PATH"

if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI が見つかりません。開発コンテナー イメージに gh が含まれている必要があります。"
  exit 1
fi

if ! command -v copilot >/dev/null 2>&1; then
  echo "GitHub Copilot CLI をインストールしています..."
  curl -fsSL https://gh.io/copilot-install | PREFIX="$HOME/.local" bash
else
  echo "GitHub Copilot CLI は既にインストールされています。"
fi

if ! command -v copilot >/dev/null 2>&1; then
  echo "GitHub Copilot CLI のインストールは完了しましたが、copilot が PATH にありません。"
  echo "想定されるインストール先: $HOME/.local/bin/copilot"
  exit 1
fi

copilot --version

if ! grep -q '# COPILOT_CLI_PATH' "$HOME/.bashrc"; then
  {
    echo ''
    echo '# COPILOT_CLI_PATH'
    echo 'export PATH="$HOME/.local/bin:$PATH"'
  } >> "$HOME/.bashrc"
fi

mkdir -p app docs

if [ ! -f docs/agent-team.md ]; then
  cat > docs/agent-team.md <<'EOF'
# エージェント チーム

Mona の Project Pulse ダッシュボードを作成するために使用するカスタム エージェントの概要を、このスターター テキストと置き換えて記載します。

次の内容を含めます。

- 各エージェント名
- 各エージェントに割り当てるモデル
- 各エージェントの担当範囲
- リポジトリのエージェント フォルダー内にあるエージェント定義の場所
- Codespace で GitHub Copilot CLI を使用して作業を調整する旨
EOF
fi

echo ""
echo "セットアップが完了しました。"
echo "最後のターミナルはエディター領域に開きます。"
echo "ターミナルでは次のコマンドで Copilot CLI を起動します: copilot --allow-all --enable-all-github-mcp-tools"
echo "確認メッセージが表示されたら、Copilot CLI 内で /login を実行してください。"
