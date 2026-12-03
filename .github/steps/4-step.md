## Step 4: ダッシュボードを検証して引き継ぐ

Project Pulse を構築できました。続いて、連携の流れを完了しましょう。 :rocket:

### Orchestrator はどのような内容を報告する必要がありますか?

Orchestrator の役割は、作業を割り当てるだけではありません。次の内容を説明する必要があります。

- どのエージェントが参加したか。
- 計画をどのように使用したか。
- Designer が何を担当したか。
- Coder が何を実装したか。
- どの検証を完了したか。
- 最終的な成果物。

### :keyboard: アクティビティ: 検証して要約する

1. Codespace ターミナルに戻ります。

2. 必要に応じて Copilot CLI を起動します。

> [!NOTE]
> Copilot CLI のインタラクティブモードをまだ使用していない場合は、このコマンドを実行します。

   ```bash
   copilot --allow-all --enable-all-github-mcp-tools
   ```

3. Copilot CLI で run `/agent`, select **Orchestrator** を実行し、次のプロンプトを貼り付けます。

   > ![Static Badge](https://img.shields.io/badge/-Prompt-text?style=social&logo=github%20copilot)
   >
   > ```prompt
   > Review docs/agent-team.md, docs/project-pulse-plan.md, the files in app/,
   > and .vscode/launch.json.
   >
   > Validate the Project Pulse dashboard.
   >
   > Write a final handoff in docs/final-handoff.md.
   >
   > Include these exact agent names: Orchestrator, Planner, Designer, and Coder.
   >
   > Include these exact file paths: app/index.html, app/styles.css,
   > and app/project-data.json.
   >
   > Include the exact launch name "Run Project Pulse Dashboard".
   >
   > Include the exact launch file path .vscode/launch.json.
   >
   > Include a section heading that contains the lowercase word "validation".
   >
   > Include a section heading that contains the lowercase word "handoff".
   > ```

4. `docs/final-handoff.md` を確認します。

5. 引き継ぎ情報に次の項目が含まれていることを確認します。

   - Orchestrator、Planner、Designer、Coder。
   - Project Pulse の最終結果。
   - 作成された app ファイル。
   - 起動ファイル `.vscode/launch.json`。
   - 起動構成 **Run Project Pulse Dashboard**。
   - 小文字の `validation` を含むセクション見出し。
   - 小文字の `handoff` を含むセクション見出し。
   - 次の手順または制限事項。

6. Copilot CLI に作業のステージング、コミット、プッシュを依頼します。Copy and paste this prompt into the Copilot CLI interactive mode:

   > ![Static Badge](https://img.shields.io/badge/-Prompt-text?style=social&logo=github%20copilot)
   >
   > ```prompt
   > Stage docs/final-handoff.md.
   >
   > Commit it with the message "Validate and hand off Project Pulse".
   >
   > Push the commit.
   > ```

7. Mona が作業を確認し、演習を完了します。

<details>
<summary>問題が発生していますか? 🤷</summary><br/>

- `docs/final-handoff.md` を作成したことを確認してください。
- 4 つのエージェント名をすべて含めてください。
- `Project Pulse`、`validation`、app ファイル名、`.vscode/launch.json` を含めてください。
- コミットをプッシュしたことを確認してください。

</details>
