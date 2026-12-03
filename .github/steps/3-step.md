## Step 3: Project Pulse ダッシュボードを構築する

計画が完成しました。 :tada:

これから Orchestrator を使用して設計とコーディング作業を委任し、Project Pulse を洗練されたフロントエンドを持つ実際の静的ダッシュボードにします。

### ダッシュボードにはどのような要素を含める必要がありますか?

ダッシュボードは、貢献者が Mona のチームプロジェクトをすばやく把握できるようにします。次の要素を含めてください。

- 明確な Project Pulse タイトル。
- 複数のプロジェクト用カードまたはセクション。
- プロジェクト名、担当者、ステータス、最近のアクティビティ、優先度またはリスク情報。
- ステータスバッジと明確な視覚的階層を備えた洗練されたカードベース UI。
- アクセシブルなマークアップと読みやすいスタイル。
- `app/project-data.json` のデータ。
- **Run Project Pulse Dashboard** 起動構成による実行中のプレビュー。

### :keyboard: アクティビティ: 設計とコーディング作業を委任する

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
   > Use the plan in docs/project-pulse-plan.md.
   >
   > Delegate visual and accessibility decisions to Designer.
   >
   > Have Designer create a polished frontend dashboard, not a plain page.
   >
   > Delegate implementation to Coder.
   >
   > Build the Project Pulse dashboard in app/index.html, app/styles.css,
   > and app/project-data.json.
   >
   > In app/index.html, use the exact title "Project Pulse".
   >
   > In app/index.html, reference styles.css and project-data.json.
   >
   > In app/index.html, render visible project cards from the projects data.
   >
   > Use the class name project-card for each project card.
   >
   > Show each project's status, recentActivity, and priority in the UI.
   >
   > In app/styles.css, include a .dashboard selector.
   >
   > In app/styles.css, include a .project-card selector.
   >
   > Make the UI polished with border-radius, box-shadow, and responsive layout.
   >
   > In app/project-data.json, use a top-level "projects" key.
   >
   > For each project, include name, owner, status, recentActivity, and priority.
   >
   > Create .vscode/launch.json as strict JSON with no comments.
   >
   > Add a launch configuration named "Run Project Pulse Dashboard".
   >
   > In launch.json, configure the launch to serve from the app directory.
   >
   > Use this command: python3 -m http.server 5500.
   >
   > Add serverReadyAction so it opens
   > http://localhost:%s/index.html.
   >
   > Make the launch configuration open the dashboard frontend,
   > not a directory listing.
   > ```

4. 生成されたファイルを確認します。

5. 次の項目を確認します。

   - `app/index.html` に `Project Pulse` が含まれている。
   - `app/index.html` から `styles.css` にリンクしている。
   - `app/index.html` が `project-data.json` を読み込むか参照している。
   - `app/index.html` が `project-card` クラスのプロジェクトカードをレンダリングする。
   - `app/index.html` に `status`、`recentActivity`、`priority` の値が表示される。
   - `app/styles.css` に `.dashboard` セレクターが含まれる。
   - `app/styles.css` に `.project-card`、`border-radius`、`box-shadow` が含まれる。
   - `app/project-data.json` が JSON として解析でき、トップレベルに `projects` キーがある。
   - 各プロジェクトに `name`、`owner`、`status`、`recentActivity`、`priority` が含まれる。
   - `.vscode/launch.json` が存在し、**Run Project Pulse Dashboard** を含む。
   - `.vscode/launch.json` が `app/` を配信元として `index.html` を開く。
   - `.vscode/launch.json` が `http://localhost:%s/index.html` を開く。

6. ダッシュボードを実行します。

   - 左側のアクティビティバーで **Run and Debug** を開きます。
   - **Run Project Pulse Dashboard** を選択します。
   - 緑色の再生ボタンを押します。
   - ブラウザーで `app/index.html` が開き、Project Pulse ダッシュボードが表示されることを確認します。
   - 続行する前にプレビューサーバーを停止します。

7. Copilot CLI に作業のステージング、コミット、プッシュを依頼します。Copy and paste this prompt into the Copilot CLI interactive mode:

   > ![Static Badge](https://img.shields.io/badge/-Prompt-text?style=social&logo=github%20copilot)
   >
   > ```prompt
   > Stage app/index.html, app/styles.css, app/project-data.json,
   > and .vscode/launch.json.
   >
   > Commit them with the message "Build the Project Pulse dashboard".
   >
   > Push the commit.
   > ```

8. Mona が作業を確認し、次のレッスンを投稿します。

<details>
<summary>問題が発生していますか? 🤷</summary><br/>

- 3 つの app ファイルがすべて存在することを確認してください。
- `app/index.html` が `styles.css` と `project-data.json` を参照していることを確認してください。
- `app/index.html` がディレクトリ一覧ではなくプロジェクトカードを表示することを確認してください。
- `app/styles.css` に洗練されたカードスタイルが追加されていることを確認してください。
- `.vscode/launch.json` がディレクトリルートではなく `index.html` を開くことを確認してください。
- `app/project-data.json` にプロジェクトデータが含まれていることを確認してください。
- **Run Project Pulse Dashboard** がブラウザーでアプリを開くことを確認してください。
- コミットをプッシュしたことを確認してください。

</details>
