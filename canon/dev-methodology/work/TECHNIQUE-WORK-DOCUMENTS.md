# WORK-DOCUMENTS技法

- updated_at: 2026-12-15-00-07-27

**WORK-DOCUMENTS技法は、Workの契約、履行に必要な情報、履行の経過と結果を文書として記録・保全し、継続して利用できるようにする技法である。** 一件のWorkについて、これらの情報をWork Identityに結び付けて管理する文書群をWorkドキュメントと呼ぶ。

担当者は、何を引き受け、どの判断に基づいてどこまで進めたかを後から確かめられる。関係者が契約の内容を参照できるように文書を共有すれば、その相手への公布にもなる。

## 採用条件と採用依存

- **採用条件**　Work方法論を適用するすべてのWorkで、立ち上げ時から記録・保全を必須とする。
- **採用依存**　GitとAOD方法論（参照：`dev-methodology/ai-oriented-documentation/INDEX.md`）。Gitで版と履歴を管理し、文書の作成・参照・保全にAOD方法論を用いる。

## Workドキュメントに書くこと

プロジェクトの規則や合意に従い、記録を保管できる場所と、各資料を共有できる相手を確かめる。個人で進める調査も、保管が認められた管理用リポジトリに記録する。共有する場合は、原記録を含め、その共有先の閲覧者に開示できる内容だけを反映する。

共有先への書き込みが制限されている場合も、認められた保管先で記録を続ける。保管先を確保できない場合は、制約と保全できていない範囲を明らかにし、プロジェクトの権限に従って保管先を整える。

**現行の `documents/works/` に一件のWorkが存在することは、そのWorkが未終了であることを表す。** 中断・回答待ち・終了処理中の一件も含む。

担当者やAIが替わっても、同じ版の文書から一件のWorkを引き継げるよう、管理用リポジトリの `documents/works/<work-type>/<work-name>/` に作業文書を置く。`documents/works/INDEX.md` では `## ./feature/` のように種類を見出しにし、`./feature/recommendation/INDEX.md` のように一件ごとの入口をラベルで案内する。

一件のWork直下の `INDEX.md` にはWork Identity、目的、達成条件と共通の前提を読み先の判断に必要な範囲で示す。Work直下と、その中で文書をまとめるフォルダの索引は、AOD-NAVIGATION技法に従って整備する。AOD-NAVIGATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md`）・Issue本文と索引の達成条件が食い違う場合（参照：`dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#達成条件の食い違いを解決する`）

座標ずれを直すWorkの `INDEX.md` なら、作業を再開する担当者に次の入口を示せる。

```markdown
# fix/character-position

- updated_at: 2026-12-06-10-00-00

Correct the enemy's landing position on the reported step. The displayed feet must match the collision position immediately after landing.

- [State](./STATE.md) — Verified scenes, remaining checks and the next action.
- [Context](./context/INDEX.md) — Coordinate conventions and decisions about the affected scenes.
- [Records](./records/INDEX.md) — Original reports, test output and the discussion that set the scope.
```

**`STATE.md`** に確認済みの結果、残件、誰に何を依頼しているか、次に行う作業を書く。返答が得られたら結論を該当箇所に反映し、確認待ちの項目を外す。たとえば「旧形式のセーブで初回読み込みを確認する」が済んだら、確認した版と結果を示し、次の作業に更新する。入口には再開時の読み先を示せば、進捗の変更は一か所で共有できる。検証を依頼する相手に対象の版と確認内容を伝える例（参照：`dev-methodology/work/LIFECYCLE.md#作業の一部を依頼する`）

**`context/`** には、Work固有の前提・判断・未決事項を置く。知識の整理・参照・更新には、WORK-DOCUMENTS技法の子技法であるWORK-CONTEXT技法を使う。WORK-CONTEXT技法（参照：`dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md`）

**`records/`** には、このWorkの対話・資料・検証出力の原記録を置く。保存と参照にはAOD-RECORDS技法を用いる。作業を再開する担当者が、要約では読み取れない合意の範囲や検証条件に立ち返るためにも使う。AOD-RECORDS技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md`）・WORK-CONTEXT技法での再開手順（参照：`dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md#共有された版から作業を再開する`）

AIが使う作業文書の正本にはAOD-NOTATION技法を適用する。索引、`STATE.md`、`context/` の文書を含む作業文書の版は、AOD-VERSIONING技法の適用範囲に従って示す。たとえば達成条件をプロジェクトの仕様書に基づいて変更した場合、判断を記す作業文書には仕様書への参照と参照時の `updated_at` を残す。Gitで管理する作業文書の改訂はAOD-HISTORY技法に従い、旧版をGitの履歴から辿れるようにする。Gitで共有する版を更新したら、後任にその版と次の作業を伝える。AOD-NOTATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md`）・AOD-VERSIONING技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-VERSIONING.md`）・AOD-HISTORY技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-HISTORY.md`）・担当交代時の共有（参照：`dev-methodology/work/LIFECYCLE.md#担当が替わるときに引き継ぐ`）

Workの索引、`STATE.md`、`context/` を含む作業文書の日本語版をAOD-TRANSLATION技法に従って維持する。Work内の `records/` 配下は翻訳対象外である。人が進捗を尋ねたら、AIは作業文書の正本から要点を伝える。翻訳の適用範囲（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md#翻訳の適用範囲`）

## 契約変更前の版を辿れるようにする

Git管理下のWorkドキュメントに記した旧契約は、管理用リポジトリのGit履歴から参照する。合意済みの条件がまだ手元の文書だけにある場合は、書き換える前にその版をコミットし、後から参照できるようにする。契約変更の根拠となった対話、外部資料、検証出力や、当時の原資料として照合する必要のある特定の版は、AOD-RECORDS技法で `records/` に保全する。AOD-HISTORY技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-HISTORY.md#現行文書を改訂する`）・AOD-RECORDS技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#原記録を保つ`）

## 終了時に作業文書を引き継ぎ、撤去する

Workの終了手順（参照：`dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える`）の手順3で行う。**引継ぎや保全を確認できない間は、作業文書と一覧のラベルを維持する。** 確認できていない点を `STATE.md` に残し、再開時にその箇所から確かめる。移管済みの原記録は移管先から辿り、追加の記録や判断が生じた場合は差分を反映して保全する版を再確認する。

### 最終版をGitで保全する

手順1・2で確定した結果と引継ぎ先、原記録を含む作業文書一式を、管理用リポジトリのGit履歴に残す。終了後も維持するブランチの履歴や保持するタグからそのコミットを特定し、当時のパスで `INDEX.md`、`STATE.md`、必要な `context/` と根拠を開けることを確かめる。共有する場合は、閲覧を認められた相手が利用できる保管先でも確認する。AOD-HISTORY技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-HISTORY.md#現行文書を改訂する`）

たとえば、Workの作成から撤去までを一つのコミットにまとめて統合する場合、統合先の履歴には撤去直前の文書が残らない。作業ブランチの削除後も最終版を辿れるよう、プロジェクトの規則に従って最終版のコミットを保持するか、最終版の反映と撤去を別々に統合する。

### 原記録を移管する

管理用リポジトリ本体の原記録の置き場を `records/` と表す。Workに収録した原記録があれば、次の順で移管する。原記録がない場合は、現行文書の参照の確認に進む。

1. 移管先の保管・共有範囲を確認し、Workの `documents/works/<work-type>/<work-name>/records/` の内容を、同じWork Identityに対応する `records/works/<work-type>/<work-name>/` の直下に移す。同名の記録があれば双方を識別できるようにする。
2. 対話・添付資料の原文を保ち、ファイルの内容、各threadと取り込み回の対応、出典・収録範囲を最終版と照合する。移動の影響を受けた記録者の索引や出典案内を直し、本体の原記録の入口からWork Identity、thread、取り込み回を経て実物まで辿れるようにする。AOD-RECORDS技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#原記録を保つ`）
3. 次節に従って現行の参照を更新する。撤去までの間もWorkの索引から移管先を案内し、移管と参照の変更を一緒にコミットする。共有が必要な場合はその共有先でも原記録を開けることを確かめる。

たとえば、本体の原記録が `documents/records/` にある場合、`documents/works/fix/character-position/records/INDEX.md` の移管先は `documents/records/works/fix/character-position/INDEX.md` となる。各threadはこの索引と同じ階層に置く。

### 現行文書から引継ぎ先を確かめる

Work Identityと作業文書のパスを手掛かりに、このWorkを参照する現行文書を探す。関連するSituation、他のWork、プロジェクト文書のそれぞれで、何を確かめるための参照かに応じて更新する。

- 現在の仕様や判断には、手順2で引き継いだ管理先の該当箇所を示す。原記録を根拠にする場合は、移管先の取り込み回や資料を示す。
- 当時の契約や検証結果を示す必要があれば、Work Identityと関係を記し、保全したGitの版と当時のパスから辿れるようにする。
- 専用Issueを利用する場合は、WORK-ISSUE技法（参照：`dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#work-issueを閉じる`）に従って本文の参照先を更新する。

たとえば、調査のWorkが終わっても不具合を追うSituationが残るなら、`SITUATION.md` から確認済みの再現条件と移管先の検証出力を辿る。調査時の `context/` にしか書かれていない判断の前提があれば、手順2に戻って引き継ぐ。

### 現行の一覧と作業文書から一件を外す

引継ぎ先の文書と訳文を開き、現行ツリーから撤去するパスへの依存が残っていないことを確かめる。専用資源の整理と、適用時の専用IssueのCloseを済ませたら、対象の `documents/works/<work-type>/<work-name>/` と対応する訳文を撤去する。`documents/works/INDEX.md` とその訳文から一件のラベルを外し、該当する種類に一件も残らなければその見出しも外す。全件が終了しても一覧の入口は維持する。

撤去と索引の更新を一緒にコミットする。作業文書を共有している場合は、日常の作業調整に使う基準ブランチにも反映する。撤去後の版で、現行の文書から引継ぎ先と根拠を辿れ、Gitから終了時の作業文書を開けることを確かめる。AOD-NAVIGATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md#内容と案内を一緒に更新する`）・AOD-TRANSLATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md#作成と照合`）
