## Step 2: Orchestrator と Planner を使用して Project Pulse を計画する

エージェントチームとの初回作業、お疲れさまです！ :sparkles:

次に、Orchestrator に Planner を参加させ、Mona の Project Pulse ダッシュボードの実装計画を作成してもらいます。

### なぜ構築前に計画するのですか?

中級レベルのエージェントワークフローでは、実装前に Orchestrator が計画を依頼すると効果的です。Planner は、作成するファイル、タスク間の依存関係、並行して実行できる作業、ダッシュボードの完成を確認する検証を特定する必要があります。

Project Pulse で想定される app ファイルは次のとおりです。

- `app/index.html`
- `app/styles.css`
- `app/project-data.json`
- `.vscode/launch.json`

### :keyboard: アクティビティ: 実装計画を作成する

1. Codespace ターミナルに戻ります。

2. Copilot CLI が起動していない場合は、次を実行します。

> [!NOTE]
> Copilot CLI のインタラクティブモードをまだ使用していない場合は、このコマンドを実行します。

   ```bash
   copilot --allow-all --enable-all-github-mcp-tools
   ```

3. Copilot CLI で run `/agent`, select **Orchestrator** を実行し、次のプロンプトを貼り付けます。

   > ![Static Badge](https://img.shields.io/badge/-Prompt-text?style=social&logo=github%20copilot)
   >
   > ```prompt
   > Ask the Planner to create an implementation plan for the Project Pulse dashboard.
   >
   > Save the plan in docs/project-pulse-plan.md.
   >
   > Include app/index.html, app/styles.css, app/project-data.json,
   > and .vscode/launch.json in the file assignments.
   >
   > Include Designer and Coder responsibilities.
   >
   > Include dependencies.
   >
   > Include parallel work decisions.
   >
   > Include validation expectations.
   > ```

4. `docs/project-pulse-plan.md` を確認します。

5. 計画に次の項目が含まれていることを確認します。

   - Project Pulse の目標。
   - 実装フェーズ。
   - `app/index.html`、`app/styles.css`、`app/project-data.json`、`.vscode/launch.json` のファイル割り当て。
   - Designer と Coder の責任。
   - ファイル間の依存関係。
   - parallel work decisions。
   - validation の基準。

6. Copilot CLI に作業のステージング、コミット、プッシュを依頼します。Copy and paste this prompt into the Copilot CLI interactive mode:

   > ![Static Badge](https://img.shields.io/badge/-Prompt-text?style=social&logo=github%20copilot)
   >
   > ```prompt
   > docs/project-pulse-plan.md をステージしてください。
   >
   > メッセージ「Plan the Project Pulse dashboard」でコミットしてください。
   >
   > コミットをプッシュしてください。
   > ```

7. Mona が作業を確認し、次のレッスンを投稿します。

<details>
<summary>問題が発生していますか? 🤷</summary><br/>

- `docs/project-pulse-plan.md` を作成したことを確認してください。
- `Project Pulse`、`Designer`、`Coder`、3 つの app ファイル、`.vscode/launch.json`、`parallel`、`validation` を含めてください。
- コミットをプッシュしたことを確認してください。

</details>
