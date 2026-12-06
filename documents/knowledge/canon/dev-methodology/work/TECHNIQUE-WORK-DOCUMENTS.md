# WORK-DOCUMENTS開発技法

- updated_at: 2026-12-06-14-38-05

**Workドキュメントは、一件のWorkの現在地・固有の知識・原記録を管理する文書群である。** WORK-DOCUMENTS開発技法は、担当者が作業を再開し、判断の根拠を辿れるように、何をどこに保存・更新するかを定める。文書群は管理用リポジトリのGitで管理し、GitHubで共有する。Work Issueの本文から、そのWorkの索引へ直接リンクする。[WORK-ISSUE開発技法](TECHNIQUE-WORK-ISSUE.md)・[AODの技法一覧](../ai-oriented-documentation/INDEX.md)

## Workドキュメントに書くこと

担当者やAIが替わっても、同じ版の文書から一件のWorkを引き継げるよう、管理用リポジトリの `documents/works/<work-type>/<work-name>/` に作業文書を置く。直下の `INDEX.md` にはWork Identity、目的、達成条件と共通の前提を読み先の判断に必要な範囲で示す。対象範囲の詳細や条件ごとの判断理由は、該当する `context/` の本文に置く。

座標ずれを直すWorkの `INDEX.md` なら、Work Issueから来たAIに次の入口を示せる。

```markdown
# fix/character-position

- updated_at: 2026-12-06-10-00-00

Correct the enemy's landing position on the reported step. The displayed feet must match the collision position immediately after landing.

- [State](STATE.md) — Verified scenes, remaining checks and the next action.
- [Context](context/INDEX.md) — Coordinate conventions and decisions about the affected scenes.
- [Records](records/INDEX.md) — Original reports, test output and the discussion that set the scope.
```

**`STATE.md`** に確認済みの結果、残件、誰に何を依頼しているか、次に行う作業を書く。返答が得られたら結論を該当箇所に反映し、確認待ちの項目を外す。たとえば「旧形式のセーブで初回読み込みを確認する」が済んだら、確認した版と結果を示し、次の作業に更新する。入口には再開時の読み先を示せば、進捗の変更は一か所で共有できる。

**`context/`** には、Work固有の前提・判断・未決事項を置く。本文から、その判断に関係する既存のプロジェクト仕様や原記録の該当箇所を参照できるようにする。

AIが使う作業文書の正本にはNotation技法を適用する。索引、`STATE.md`、判断に使う `context/` の文書にはVersioning技法で版を示す。たとえば達成条件をプロジェクトの仕様書に基づいて変更した場合、判断を記す作業文書には仕様書への参照と参照時の `updated_at` を残す。Gitで管理する作業文書の改訂はHistory技法に従い、旧版をGitの履歴から辿れるようにする。Gitで共有する版を更新したら、後任にその版と次の作業を伝える。[Notation技法](../ai-oriented-documentation/TECHNIQUE-NOTATION.md)・[Versioning技法](../ai-oriented-documentation/TECHNIQUE-VERSIONING.md)・[History技法](../ai-oriented-documentation/TECHNIQUE-HISTORY.md)・[担当交代時の共有](LIFECYCLE.md#担当が替わるときに引き継ぐ)

人が進捗を尋ねたら、AIは作業文書から要点を伝える。文書群の全文を日本語版として提供する場合は、Translation技法に従う。[Translation技法](../ai-oriented-documentation/TECHNIQUE-TRANSLATION.md)

## コンテキストを構造化し、ラベルから読む

Work直下と、その中で文書をまとめる各フォルダにはNAVIGATION技法を適用する。`context/INDEX.md` では直下の文書や子フォルダについて、そこで得られる知識の範囲をLabel技法で示す。本文やフォルダの名前と分割・統合の境界は、そのWorkを担う主体がSERA哲学に従って決める。[NAVIGATION技法](../ai-oriented-documentation/TECHNIQUE-NAVIGATION.md)・[Label技法](../ai-oriented-documentation/TECHNIQUE-LABEL.md)

## Work Recordsに原記録を保存する

**Work Recordsは、一件のWorkの発言・資料・検証出力を、AOD方法論のRECORDS技法に従って当時の形で保全する原記録である。** 管理用リポジトリの `documents/works/<work-type>/<work-name>/records/` に置き、Workの終了後も同じ場所で保管する。取り込む範囲の決定、原記録の保存と照合には、[AODの取り込み手順](../ai-oriented-documentation/TECHNIQUE-RECORDS.md#記録を始めて取り込む)を用いる。

Work方法論は、取り込み回の配置に `records/<thread-name>/YYYY-MM-DD-NN-<short-name>/` を採用する。日付は取り込み日、連番はそのスレッドの同日分を `01` から数え、末尾にその回の内容を表す短い英語名を付ける。各回はAODの階層例に従い、出典と範囲に `RECORD.md`、対話に `DIALOGUE.md`、資料に `files/` を使う。[採用したAODの階層例](../ai-oriented-documentation/TECHNIQUE-RECORDS.md#旧セーブの互換性を追うthreadの例)

記録者が書く索引や出典・収録範囲の注記にはNotation・Versioningを適用する。収録する対話や検証出力は当時の表現・形式を保つ。[RECORDS技法の原記録保全](../ai-oriented-documentation/TECHNIQUE-RECORDS.md#原記録を保つ)
