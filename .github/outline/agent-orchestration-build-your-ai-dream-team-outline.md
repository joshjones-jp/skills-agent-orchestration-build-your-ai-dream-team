# 演習のアウトライン: Agent Orchestration: Build Your AI Dream Team

## 演習の概要

- **タイトル**: Agent Orchestration: Build Your AI Dream Team
- **リポジトリ名**: `agent-orchestration-build-your-ai-dream-team`
- **対象**: GitHub と GitHub Copilot の基本的な知識があり、ターミナルから専門エージェントを連携させる方法を学びたい開発者。
- **難易度**: 中級
- **想定所要時間**: 1 時間未満
- **主要環境**: GitHub Codespaces
- **主要インターフェイス**: 統合ターミナルの GitHub Copilot CLI

## 概要

受講者は、GitHub Copilot CLI に組み込み済みのカスタムエージェントを使用して、Mona の Project Pulse ダッシュボードを計画、設計、構築、検証、引き継ぎます。この演習では、受講者がエージェント定義を手動で作成するのではなく、Orchestrator を使用して Planner、Designer、Coder の各エージェントを連携させることに重点を置きます。

## 学習目標

この演習を終了すると、受講者は次のことができるようになります。

1. マルチエージェントワークフローにおける Orchestrator エージェントの役割を説明する。
1. `.github/agents/` に組み込み済みのカスタムエージェント定義を確認する。
1. 演習で使用するエージェントのモデル割り当てを特定する。
   - Orchestrator: Opus 5.5
   - Planner: Opus 5.5
   - Coder: GPT-5.5
   - Designer: Gemini 3.7 Flash
1. Codespace ターミナルの GitHub Copilot CLI を主要インターフェイスとして使用する。
1. 実装前に Planner を参加させるよう Orchestrator に依頼する。
1. 設計作業とコーディング作業を分離する。
1. HTML、CSS、JSON を使用して小規模な静的ダッシュボードを構築する。
1. ダッシュボードを検証し、Orchestrator の最終引き継ぎ情報を作成する。

## 前提条件

- GitHub アカウント。
- GitHub Codespaces へのアクセス。
- GitHub Copilot および GitHub Copilot CLI へのアクセス。
- リポジトリ、コミット、Markdown の基本的な知識。
- 統合ターミナルで作業できること。

## 受講者が作成するもの

受講者は組み込み済みのエージェント定義を使用し、次の成果物を作成します。

- `docs/agent-team.md`: カスタムエージェントチームとモデル割り当ての概要。
- `docs/project-pulse-plan.md`: Planner が作成する Project Pulse の実装計画。
- `app/index.html`: Project Pulse ダッシュボードページ。
- `app/styles.css`: ダッシュボードのスタイル。
- `app/project-data.json`: ダッシュボードのデータ。
- `.vscode/launch.json`: ダッシュボードをプレビューするために受講者が作成する VS Code の起動構成。
- `docs/final-handoff.md`: Orchestrator による最終検証と引き継ぎ情報。

## Codespaces と dev container のセットアップ

リポジトリには次のファイルが含まれます。

- `.devcontainer/devcontainer.json`
- `.devcontainer/postCreate.sh`
- `.devcontainer/postStart.sh`
- `.vscode/tasks.json`

dev container では、次のことを行います。

- GitHub Copilot CLI が利用可能か確認またはインストールする。
- GitHub CLI が利用可能か確認する。
- セットアップ後、エディター領域でターミナルを開く。
- `copilot --allow-all --enable-all-github-mcp-tools` を使用して GitHub Copilot CLI を起動する。
- ターミナルのコピー/貼り付け操作を最適化する。
- Codespaces 外のローカルデスクトップツールを受講者がインストールする必要をなくす。

## シナリオ

Mona のチームには、プロジェクト名、担当者、ステータス、最近のアクティビティ、優先度、貢献者向けの概要を表示する軽量な **Project Pulse** ダッシュボードが必要です。受講者は、GitHub Copilot CLI とカスタムエージェントを使用して作業を連携させます。Planner が計画を作成し、Designer がユーザーエクスペリエンスを指示し、Coder が静的ファイルを構築し、Orchestrator が最終的な実行可能なダッシュボードを検証して報告します。

## 手順 1: エージェントチームを確認する

### 理論

GitHub Copilot CLI は、`.github/agents/` に保存されたカスタムエージェントを使用できます。この演習ではエージェントがあらかじめ定義されているため、受講者はエージェントファイルの作成ではなく、連携と利用に集中できます。

### アクティビティ

1. Codespaces で演習を開きます。
1. エディター領域で開いたターミナルを使用します。
1. GitHub Copilot CLI が起動していない場合は、`copilot --allow-all --enable-all-github-mcp-tools` を実行します。
1. Copilot CLI に `.github/agents/` を確認するよう依頼します。
1. 各エージェント、モデル、役割、ソースファイル、およびチームが Project Pulse を構築する方法を `docs/agent-team.md` に記載します。
1. インタラクティブモードから、変更をステージング、コミット、プッシュするよう Copilot CLI に依頼します。

### アクション トリガー

- イベント: `push`
- パスフィルター: `docs/agent-team.md`

### 採点項目

- `docs/agent-team.md` が存在する。
- ファイルに `Orchestrator`、`Planner`、`Coder`、`Designer` が含まれる。
- ファイルに `Opus 5.5`、`GPT-5.5`、`Gemini 3.7 Flash` が含まれる。
- ファイルから `.github/agents/` と Project Pulse を参照できる。

## 手順 2: Project Pulse を計画する

### 理論

実装前に、Orchestrator が Planner に実用的な計画を依頼します。計画には、ファイルの割り当て、依存関係、設計とコーディングの担当範囲、検証の基準を含めます。

### アクティビティ

1. `.github/project-pulse-brief.md` を読みます。
1. `/agent` を使用して Orchestrator を選択します。
1. Orchestrator に、`Ask the Planner to create an implementation plan for the Project Pulse dashboard. Save the plan in docs/project-pulse-plan.md.` と依頼します。
1. `docs/project-pulse-plan.md` を作成します。
1. 計画から `app/index.html`、`app/styles.css`、`app/project-data.json`、`.vscode/launch.json`、Designer の責任、Coder の責任、依存関係、parallel work decisions、validation を参照できるようにします。
1. インタラクティブモードから、変更をステージング、コミット、プッシュするよう Copilot CLI に依頼します。

### アクション トリガー

- イベント: `push`
- パスフィルター: `docs/project-pulse-plan.md`

### 採点項目

- `docs/project-pulse-plan.md` が存在する。
- ファイルに Project Pulse、Designer、Coder、3 つの app ファイル、`.vscode/launch.json`、dependencies、parallel work、validation が含まれる。

## 手順 3: Project Pulse を構築する

### 理論

Orchestrator は、ユーザーエクスペリエンスに関する判断を Designer に、実装を Coder に割り当てることで構築を調整します。受講者は計画を文書化するだけでなく、小規模な静的アプリを作成します。

### アクティビティ

1. `/agent` を使用して Orchestrator を選択します。
1. `docs/project-pulse-plan.md` に基づいて設計とコーディング作業を委任するよう Orchestrator に依頼します。
1. `app/index.html`、`app/styles.css`、`app/project-data.json`、`.vscode/launch.json` を作成します。
1. ダッシュボードのタイトル、洗練されたプロジェクトカード UI、JSON データ、起動プレビューが連携していることを確認します。
1. ディレクトリ一覧ではなく、`app/` を配信元として `index.html` を開くよう `.vscode/launch.json` を構成します。
1. `.vscode/launch.json`から **Run Project Pulse Dashboard** を実行します。
1. インタラクティブモードから、変更をステージング、コミット、プッシュするよう Copilot CLI に依頼します。

### アクション トリガー

- イベント: `push`
- パスフィルター: `app/**` と `.vscode/launch.json`

### 採点項目

- `app/index.html`、`app/styles.css`、`app/project-data.json` が存在する。
- `app/index.html` に Project Pulse が含まれ、`styles.css` と `project-data.json` を参照している。
- `app/index.html` にステータス、recent activity、priority を含むプロジェクトカードが表示される。
- `app/styles.css` に `.dashboard`、`.project-card`、`border-radius`、`box-shadow` が含まれる。
- `app/project-data.json` が JSON として解析でき、`projects`、`owner`、`status`、`recentActivity`、`priority` が含まれる。
- `.vscode/launch.json` が存在し、**Run Project Pulse Dashboard** と `index.html` が含まれる。

## 手順 4: 検証して引き継ぐ

### 理論

Orchestrator は、最終アプリを検証し、各専門エージェントが提供した成果をまとめることで作業を完了します。

### アクティビティ

1. `/agent` を使用して Orchestrator を選択します。
1. `docs/agent-team.md`、`docs/project-pulse-plan.md`、`app/` 内のファイル、`.vscode/launch.json` を確認するよう Orchestrator に依頼します。
1. `docs/final-handoff.md` を作成します。
1. 参加エージェント、最終結果、app ファイル、起動構成、検証メモ、次の手順または制限事項を含めます。
1. インタラクティブモードから、変更をステージング、コミット、プッシュするよう Copilot CLI に依頼します。

### アクション トリガー

- イベント: `push`
- パスフィルター: `docs/final-handoff.md`

### 採点項目

- `docs/final-handoff.md` が存在する。
- ファイルに Project Pulse、4 つのエージェント名、3 つの app ファイル、validation、final result または handoff の内容が含まれる。
- ファイルから `.vscode/launch.json` と **Run Project Pulse Dashboard** を参照できる。

## レビュー内容

レビュー手順では、受講者が次を行ったことを振り返ります。

- Codespaces で GitHub Copilot CLI を使用した。
- 組み込み済みのカスタムエージェントを確認した。
- Orchestrator を使用して Planner、Designer、Coder を参加させた。
- 実装計画を作成した。
- 小規模な静的ダッシュボードを構築してプレビューした。
- 結果を検証し、最終引き継ぎ情報を作成した。

## 参考資料

- GitHub Copilot CLI のドキュメント: https://docs.github.com/copilot/concepts/agents/about-copilot-cli
- GitHub Copilot CLI のヘルプ トピック: `/agent`、`/model`、`/tasks`、`/fleet`、`/terminal-setup`、`/init`、`/skills`、`/mcp`
- マルチエージェントのソース gist: https://gist.github.com/burkeholland/0e68481f96e94bbb98134fa6efd00436#file-three-agent-md
- GitHub Codespaces dev container: https://docs.github.com/en/codespaces/setting-up-your-project-for-codespaces/introduction-to-dev-containers
- Dev Container JSON リファレンス: https://containers.dev/implementors/json_reference/
- ワークフローをトリガーする GitHub Actions イベント: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows

## ブートストラップ メモ

- `.github/agents/` を組み込み済みにして、受講者がエージェントを作成せずに利用できるようにします。
- Step 1～4 のパスフィルターに一致する受講者の成果物ファイルをコミットしないでください。
- `postCreate.sh` は、Step 1 のスターター ファイル `docs/agent-team.md` のみを作成してください。
- 後続のステップでは、受講者が各ステップに到達したときに成果物ファイルを作成してください。
