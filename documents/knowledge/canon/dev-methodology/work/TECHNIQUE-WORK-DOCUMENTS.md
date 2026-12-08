# WORK-DOCUMENTS開発技法

- updated_at: 2026-12-08-19-15-07

**Workドキュメントは、一件のWorkの現在地・固有の知識・原記録を管理する文書群である。** WORK-DOCUMENTS開発技法は、担当者が作業を再開し、判断の根拠を辿れるように、何をどこに保存・更新するかを定める。文書群は管理用リポジトリのGitで管理し、GitHubで共有する。Work Issueの本文から、そのWorkの索引へ直接リンクする。[WORK-ISSUE開発技法](TECHNIQUE-WORK-ISSUE.md)・[AODの技法一覧](../ai-oriented-documentation/INDEX.md)

## Workドキュメントに書くこと

担当者やAIが替わっても、同じ版の文書から一件のWorkを引き継げるよう、管理用リポジトリの `documents/works/<work-type>/<work-name>/` に作業文書を置く。直下の `INDEX.md` にはWork Identity、目的、達成条件と共通の前提を読み先の判断に必要な範囲で示す。Work直下と、その中で文書をまとめるフォルダの索引は、AOD-NAVIGATION技法に従って整備する。[AOD-NAVIGATION技法](../ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md)・[Issue本文と索引の達成条件が食い違う場合](TECHNIQUE-WORK-ISSUE.md#達成条件の食い違いを解決する)

座標ずれを直すWorkの `INDEX.md` なら、Work Issueから来たAIに次の入口を示せる。

```markdown
# fix/character-position

- updated_at: 2026-12-06-10-00-00

Correct the enemy's landing position on the reported step. The displayed feet must match the collision position immediately after landing.

- [State](STATE.md) — Verified scenes, remaining checks and the next action.
- [Context](context/INDEX.md) — Coordinate conventions and decisions about the affected scenes.
- [Records](records/INDEX.md) — Original reports, test output and the discussion that set the scope.
```

**`STATE.md`** に確認済みの結果、残件、誰に何を依頼しているか、次に行う作業を書く。返答が得られたら結論を該当箇所に反映し、確認待ちの項目を外す。たとえば「旧形式のセーブで初回読み込みを確認する」が済んだら、確認した版と結果を示し、次の作業に更新する。入口には再開時の読み先を示せば、進捗の変更は一か所で共有できる。[検証を依頼する相手に対象の版と確認内容を伝える例](LIFECYCLE.md#作業の一部を依頼する)

**`context/`** には、Work固有の前提・判断・未決事項を置く。知識の整理・参照・更新には、WORK-DOCUMENTSの子技法であるWORK-CONTEXTを使う。[WORK-CONTEXT開発技法](TECHNIQUE-WORK-CONTEXT.md)

**`records/`** には、このWorkの対話・資料・検証出力の原記録を置く。保存と参照にはAOD-RECORDS技法を用いる。作業を再開する担当者が、要約では読み取れない合意の範囲や検証条件に立ち返るためにも使う。[AOD-RECORDS技法](../ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md)・[WORK-CONTEXTでの再開手順](TECHNIQUE-WORK-CONTEXT.md#共有された版から作業を再開する)

AIが使う作業文書の正本にはAOD-NOTATION技法を適用する。索引、`STATE.md`、判断に使う `context/` の文書にはAOD-VERSIONING技法で版を示す。たとえば達成条件をプロジェクトの仕様書に基づいて変更した場合、判断を記す作業文書には仕様書への参照と参照時の `updated_at` を残す。Gitで管理する作業文書の改訂はAOD-HISTORY技法に従い、旧版をGitの履歴から辿れるようにする。Gitで共有する版を更新したら、後任にその版と次の作業を伝える。[AOD-NOTATION技法](../ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md)・[AOD-VERSIONING技法](../ai-oriented-documentation/TECHNIQUE-AOD-VERSIONING.md)・[AOD-HISTORY技法](../ai-oriented-documentation/TECHNIQUE-AOD-HISTORY.md)・[担当交代時の共有](LIFECYCLE.md#担当が替わるときに引き継ぐ)

人が進捗を尋ねたら、AIは作業文書から要点を伝える。文書群の全文を日本語版として提供する場合は、AOD-TRANSLATION技法に従う。[AOD-TRANSLATION技法](../ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md)

## 契約変更前の版を辿れるようにする

Git管理下のWorkドキュメントに記した旧契約は、共有されたGit履歴から参照する。合意済みの条件がまだ手元の文書だけにある場合は、書き換える前にその版をコミットし、後から参照できるようにする。契約変更の根拠となった対話、外部資料、検証出力や、当時の原資料として照合する必要のある特定の版は、AOD-RECORDS技法で `records/` に保全する。[AOD-HISTORY技法](../ai-oriented-documentation/TECHNIQUE-AOD-HISTORY.md#現行文書を改訂する)・[AOD-RECORDS技法](../ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#原記録を保つ)

## 終了後に作業文書を削除する

1. **削除前の版を確かめる。** 終了手順2で必要と判断した資料や知識がプロジェクト文書に反映され、終了時点の作業文書が共有先のGitコミットから開けることを確認する。[Workの終了手順](LIFECYCLE.md#成果を確かめ仕事を終える)
2. **原記録を移管する。** 管理用リポジトリの原記録の保管先を `records/` と表す。Workの `documents/works/<work-type>/<work-name>/records/` の内容を、同じWork Identityに対応する `records/works/<work-type>/<work-name>/` の直下に移す。原文・添付資料・出典・収録範囲を保ち、リポジトリ本体の索引からWorkの索引、thread、各取り込み回を順に辿れるようにする。移管先に同名の記録があれば双方を識別できる配置にし、移管元と照合する。移管を確認できるまでは作業文書の削除を保留する。収録した原記録がない場合は、そのまま次へ進む。[AOD-RECORDS技法](../ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md)

   たとえば `fix/character-position` の原記録の索引 `documents/works/fix/character-position/records/INDEX.md` は、移管後は `records/works/fix/character-position/INDEX.md` になる。各threadはこの索引と同じ階層に置く。

3. **残りの作業文書を削除する。** `documents/works/<work-type>/<work-name>/` に残る `INDEX.md`、`STATE.md`、`context/` などは別の場所に複製せず、フォルダごと削除する。削除したパスを案内する現行の索引・文書を更新し、移管と削除とともにGitの共有先へ反映する。Work Issue本文の参照も更新する。Work Issueから終了時の版を、リポジトリ本体の索引から移管した原記録を開けることを確認する。[Work Issueの本文を更新する](TECHNIQUE-WORK-ISSUE.md#work-issueの本文を更新する)
