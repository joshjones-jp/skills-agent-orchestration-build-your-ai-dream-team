# エージェント オーケストレーション: AI ドリーム チームを作成する

_GitHub Copilot CLI のカスタム エージェントを使用して、小規模なダッシュボードを計画、デザイン、作成、検証します。_

## ようこそ

GitHub Copilot CLI は、エージェント型コーディング アシスタントをターミナルに直接取り込みます。この演習では、Codespaces のあらかじめ用意されたカスタム エージェントを使って、Mona の Project Pulse ダッシュボードの計画、デザイン、コーディング、検証を調整します。

- **対象者**: GitHub と GitHub Copilot の基本的な使い方に慣れており、ターミナルから専門エージェントを調整する方法を学びたい開発者。
- **学習内容**: Codespaces で GitHub Copilot CLI を使用し、カスタム エージェントを確認し、Orchestrator に専門エージェントの協力を依頼し、実装フェーズを計画し、小規模なダッシュボードを作成し、最終結果を検証する方法。
- **作成物**: `app/index.html`、`app/styles.css`、`app/project-data.json`、`.vscode/launch.json` を含む実行可能な Project Pulse ダッシュボードに加え、`docs/` に計画メモと引き継ぎメモ。
- **前提条件**:
  - GitHub Copilot を利用できる GitHub アカウント。
  - GitHub Codespaces を利用できる環境。
  - リポジトリ、コミット、Markdown の基本的な知識。
  - 統合ターミナルで作業できること。

- **所要時間**: この演習の所要時間は 1 時間未満です。

この演習では、次の作業を行います。

1. GitHub Copilot CLI を主要な操作環境として使用する Codespace を開始します。
1. `.github/agents/` 配下の Orchestrator、Planner、Coder、Designer の各ファイルを確認します。
1. Orchestrator と Planner を使って Project Pulse の実装計画を作成します。
1. Orchestrator を使ってダッシュボードのデザインとコーディング作業を委任します。
1. ダッシュボードのファイルと VS Code の起動構成を作成し、ダッシュボードを実行して結果を検証します。
1. 最終的な連携内容をまとめます。

## 関連情報

- モデルの選択とオーケストレーションについては、[GitHub Copilot Fusion](https://docs.github.com/ja/copilot/concepts/models/copilot-fusion) を参照してください。

### 演習の開始方法

演習を自分のアカウントにコピーし、お気に入りの Octocat (Mona) が最初のレッスンを準備するまで **約 20 秒**待ってから、**ページを更新**してください。

[![](https://img.shields.io/badge/Copy%20Exercise-%E2%86%92-1f883d?style=for-the-badge&logo=github&labelColor=197935)](https://github.com/new?template_owner=skills&template_name=agent-orchestration-build-your-ai-dream-team&owner=%40me&name=skills-agent-orchestration-build-your-ai-dream-team&description=Exercise:+Agent+Orchestration:+Build+Your+AI+Dream+Team&visibility=public)

<details>
<summary>問題が発生した場合 🤷</summary><br/>

演習をコピーする場合は、次の設定を推奨します。

- **オーナー**には、リポジトリをホストする個人アカウントまたは組織を選択します。

- 非公開リポジトリでは Actions の実行時間を消費するため、公開リポジトリを作成することを推奨します。

演習の準備が 20 秒経っても完了しない場合は、[Actions](../../actions) タブを確認してください。

- ジョブが実行中かどうかを確認してください。処理に通常より時間がかかる場合があります。

- ページに失敗したジョブが表示された場合は、Issue を送信してください。バグを見つけましたね！ 🐛

</details>

---

&copy; 2026 GitHub &bull; [行動規範](https://www.contributor-covenant.org/version/2/1/code_of_conduct/code_of_conduct.md) &bull; [MIT ライセンス](https://gh.io/mit)
