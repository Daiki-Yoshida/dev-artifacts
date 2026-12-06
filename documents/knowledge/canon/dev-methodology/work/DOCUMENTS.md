# Workの連絡と作業文書

- updated_at: 2026-12-06-14-28-44

Work Issueの本文から、現在の作業を再開できる文書へ直接リンクする。Work方法論は、一件の仕事について何をどこで管理するかを定める。作業文書の書き方・読み方・原記録の保全には、その場面に該当するAODの技法を使う。[AODの技法一覧](../ai-oriented-documentation/INDEX.md)

## Work Issueの本文に書くこと

本文の必須項目は次の三つである。タイトルが `[WorkIssue] 段差で敵が浮いて見える不具合を修正する` の場合を例にする。

| 項目 | 書く内容 | 記入例 |
| --- | --- | --- |
| Work Identityと目的 | 名前を明記し、誰のどの欲求に応えるために、何を引き受けたかを書く。 | `fix/character-position`。プレイヤーが敵の着地位置を見た目で判断できるように、報告された段差の表示ずれを直す。 |
| 達成条件 | どのような状態になれば、引き受けた成果を達成したと判断できるかを書く。 | 報告された段差を敵が下りた直後、画面上の足元と実際の着地位置が一致する。 |
| Workドキュメントの入口 | このWorkの `INDEX.md` へのリンクを一つ置く。そこから現在地・残件・次の作業を辿れる。 | 「現在の作業・検証手順・記録」のリンクから、このWorkの作業文書を開ける。 |

起点となった報告Issueがある場合は、その参照を添える。対象範囲や制約も、省くと引き受けた仕事の意味が変わる場合に明記する。個別の検証手順や調査資料は、Workドキュメントの入口から用件に応じて辿れるようにする。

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

AIが使う作業文書の正本にはNotation技法を適用する。索引、`STATE.md`、判断に使う `context/` の文書にはVersioning技法で版を示す。たとえば達成条件をプロジェクトの仕様書に基づいて変更した場合、判断を記す作業文書には仕様書への参照と参照時の `updated_at` を残す。Gitで共有する版を更新したら、後任にその版と次の作業を伝える。[Notation技法](../ai-oriented-documentation/TECHNIQUE-NOTATION.md)・[Versioning技法](../ai-oriented-documentation/TECHNIQUE-VERSIONING.md)・[担当交代時の共有](LIFECYCLE.md#担当が替わるときに引き継ぐ)

人が進捗を尋ねたら、AIは作業文書から要点を伝える。文書群の全文を日本語版として提供する場合は、Translation技法に従う。[Translation技法](../ai-oriented-documentation/TECHNIQUE-TRANSLATION.md)

## コンテキストを構造化し、ラベルから読む

Work直下と、その中で文書をまとめる各フォルダにはNAVIGATION技法を適用する。`context/INDEX.md` では直下の文書や子フォルダについて、そこで得られる知識の範囲をLabel技法で示す。本文やフォルダの名前と分割・統合の境界は、そのWorkを担う主体がSERA哲学に従って決める。[NAVIGATION技法](../ai-oriented-documentation/TECHNIQUE-NAVIGATION.md)・[Label技法](../ai-oriented-documentation/TECHNIQUE-LABEL.md)

## Work Recordsに原記録を保存する

**Work Recordsには、一件のWorkの発言・資料・検証出力を保存するために、AOD方法論のRECORDS技法を適用する。** 管理用リポジトリの `documents/works/<work-type>/<work-name>/records/` に置き、Workの終了後も同じ場所で保管する。取り込む範囲の決定、原記録の保存と照合には、[AODの取り込み手順](../ai-oriented-documentation/TECHNIQUE-RECORDS.md#記録を始めて取り込む)を用いる。

Work方法論は、取り込み回の配置に `records/<thread-name>/YYYY-MM-DD-NN-<short-name>/` を採用する。日付は取り込み日、連番はそのスレッドの同日分を `01` から数え、末尾にその回の内容を表す短い英語名を付ける。各回はAODの階層例に従い、出典と範囲に `RECORD.md`、対話に `DIALOGUE.md`、資料に `files/` を使う。[採用したAODの階層例](../ai-oriented-documentation/TECHNIQUE-RECORDS.md#旧セーブの互換性を追うthreadの例)

記録者が書く索引や出典・収録範囲の注記にはNotation・Versioningを適用する。収録する対話や検証出力は当時の表現・形式を保つ。[RECORDS技法の原記録保全](../ai-oriented-documentation/TECHNIQUE-RECORDS.md#原記録を保つ)

## Work Issueの本文を更新する

本文を書き換えるのは、引き受けた仕事の内容や参照先が変わったときである。「報告された段差の検証が済んだ」という進捗はWorkドキュメントに記す。「同じ変換処理を使う全ステージを対象にする」と合意したら、Issue本文の対象範囲と達成条件を書き換える。現在の契約と必要な留保を直接示す。撤回した条件への言及を残すかはComposition技法のNALの規則に従う。[Composition技法](../ai-oriented-documentation/TECHNIQUE-COMPOSITION.md#否定不採用撤回を本文に残す場合)

Gitで管理する作業文書の改訂はHistory技法に従い、旧版をGitの履歴から辿れるようにする。GitHub上のIssue本文そのものを後で照合する必要があるときは、書き換える前にWork Recordsに取り込む。現在の作業文書には変更理由と、根拠となった合意の原文への参照を記す。たとえば対象範囲を見直した議論なら、`records/scope-review/2026-12-04-01-scope-revision/files/` に当時のIssue本文を保存し、その回の `RECORD.md` にIssueの所在と取得時点を記す。終了後もWork Issueの入口から成果と履歴を辿れるようにする。[History技法](../ai-oriented-documentation/TECHNIQUE-HISTORY.md)・[Work終了時の保存確認](LIFECYCLE.md#成果を確かめ仕事を終える)

## コメントで伝えること

Work Issueのコメントは、関係者に届ける進捗報告や例外的な連絡に使う。たとえば「修正版で表示ずれの解消を確認しました。統合版での確認手順はこちらです」と、相手に関係する変化と該当文書へのリンクを短く書ける。通常の検証を続けられない障害を知らせる場合は、影響と必要な対応を伝える。

連絡がその後の作業に影響するときは、担当者が現在の作業文書に未解決の問いや成立した判断を反映する。Issue本文に関わる変更は本文にも反映する。AIが通常の作業を再開する際は、Issue本文、作業文書の入口、今回の作業に必要な箇所の順で読む。特定の発言を確認する場合だけ、そのコメントを直接開く。
