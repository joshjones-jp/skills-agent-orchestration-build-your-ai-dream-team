## Step 1: エージェントチームを確認する

**Agent Orchestration: Build Your AI Dream Team** へようこそ！ :robot:

Mona のチームには、小規模な **Project Pulse** ダッシュボードが必要です。GitHub Copilot CLI を使用して、ダッシュボードの計画、設計、コーディング、検証を行える組み込み済みのカスタムエージェントチームを連携させます。

### 目標は何ですか?

目標は、1つのプロンプトですべてのファイルを作成することではありません。連携の実践が目的です。

- **Orchestrator** はリクエストを調整します。
- **Planner** は実装フェーズとファイルの担当範囲を作成します。
- **Designer** はダッシュボードのエクスペリエンスを指示します。
- **Coder** は静的アプリのファイルを実装します。

カスタムエージェントの定義はすでに `.github/agents/` で利用できます。まずはチームを確認し、その活用方法を文書化してください。

### :keyboard: アクティビティ: Codespace を開いて Copilot CLI を起動する

1. 次のボタンを右クリックし、新しいタブで **Create Codespace** ページを開きます。

   [![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/{{full_repo_name}}?quickstart=1)

2. **Repository** フィールドで演習のコピーを選択し、**Create Codespace** を選択します。

   - ✅ あなたのコピー: `/{{full_repo_name}}`
   - ❌ オリジナル: `/skills/agent-orchestration-build-your-ai-dream-team`

3. Codespace の読み込みが完了するまで待ちます。

4. Codespace はエディター領域でターミナルを開き、演習用の広い権限で GitHub Copilot CLI を起動します。

> [!NOTE]
> Copilot CLI のインタラクティブモードをまだ使用していない場合は、このコマンドを実行します。

   ```bash
   copilot --allow-all --enable-all-github-mcp-tools
   ```

5. プロンプトが表示されたら、`/login` を使用して認証します。

> [!NOTE]
> Codespace ターミナルでは、ブラウザー標準のショートカットでコピーと貼り付けを行えます。テキストを選択すると自動的にコピーされ、ターミナルを右クリックして貼り付けられます。複数行の入力が使いにくい場合は、Copilot CLI 内で `/terminal-setup` を実行します。

### :keyboard: アクティビティ: カスタムエージェントを確認する

1. Copilot CLI にエージェント定義の確認を依頼します。

   > ![Static Badge](https://img.shields.io/badge/-Prompt-text?style=social&logo=github%20copilot)
   >
   > ```prompt
   > .github/agents/ を確認し、
   > Mona の Project Pulse ダッシュボード構築に使用する
   > カスタムエージェントチームを要約してください。
   >
   > `docs/agent-team.md` 内の置換テキストを更新してください。
   > ```

1. `docs/agent-team.md` を次の内容で更新します。

   - Orchestrator、Planner、Coder、Designer。
   - 各エージェントに割り当てられているモデル。
   - 各エージェントの役割。
   - 各エージェントの `.github/agents/` ファイル。
   - チームが協力して Project Pulse を構築する方法。

1. ファイルを保存します。

1. Copilot CLI に作業のステージング、コミット、プッシュを依頼します。Copy and paste this prompt into the Copilot CLI interactive mode:

   > ![Static Badge](https://img.shields.io/badge/-Prompt-text?style=social&logo=github%20copilot)
   >
   > ```prompt
   > docs/agent-team.md をステージしてください。
   >
   > メッセージ「Document the Project Pulse agent team」でコミットしてください。
   >
   > コミットをプッシュしてください。
   > ```

1. Mona が作業を確認し、次のレッスンを投稿します。

### その他の情報

- モデルの選択と連携については、[GitHub Copilot Fusion](https://docs.github.com/en/copilot/concepts/models/copilot-fusion) を参照してください。

<details>
<summary>問題が発生していますか? 🤷</summary><br/>

- `docs/agent-team.md` を更新したことを確認してください。
- ファイルから `.github/agents/` を参照していることを確認してください。
- ファイルに4つのエージェント名がすべて含まれていることを確認してください。
- ファイルに更新後のモデル Opus 5.5、GPT-5.5、Gemini 3.7 Flash が使用されていることを確認してください。
- コミットをプッシュしたことを確認してください。

</details>
