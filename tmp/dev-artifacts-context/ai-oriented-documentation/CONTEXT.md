# AI指向文書運用方法論の作業コンテキスト

再構成Workでこの方法論の検討を再開するときは[Work側の判断と読み先](../../../documents/works/refactor/rebuild-dev-artifacts/context/self-application/AOD.md)を使う。以下はWork制定前からの検討メモ。

2026-12-03、日本語の正式名を「AI指向文書運用方法論」、英語の正式名を `ai-oriented-documentation` として採用した。開発方法論の下に独立した方法論として本文を置き、Workの `context/` から索引とラベルの共通手順を参照する。旧 `documents-artifacts` の運用は今後の検討材料である。[方法論の入口](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/INDEX.md)・[Workでの適用](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md)

## 本文に含める内容を決めるComposition技法

2026-12-06、読み手と文書の目的に沿って何を書くかを扱う技法名としてCompositionを採用した。具体的な記述規則はRTCのNALを扱う。必要な内容を直接示し、ユーザーが明示した場合や、否定・撤回自体が重要な経緯である場合はその記述を残す。伝える内容を保ったまま記法を選び、表現を圧縮する責務はNotationが担う。[Composition技法](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-COMPOSITION.md)

## AI向けの正本を書くNotation技法

2026-12-06、Notation技法の名称・定義と標準書式を採用した。旧版の英語＋Markdown＋YAMLを土台に、英語を本文の既定言語、Markdownを既定のファイル形式とした。実物と照合する名前は原表記を保つ。各節でAIが行う判断に応じて、短い英文・番号付きリスト・YAML・列名付きCSV・疑似コードを選ぶ。[Notation技法の標準書式とセーブ互換仕様の例](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md)

同じ構造のデータが繰り返される場面でのTOONの採否は未決で、追加候補として残した。書式選定の参考にした公開ベンチマークは構造化データの読み取り、疑似コードを検討した研究は条件推論を扱う。SQLスキーマをファイルから調べる研究では、格納時に短い形式でも、検索の仕方によって実行時の消費が増えた。AODでも、AIが答えに届くまでに読み込む範囲を考慮する。[TOONの公開ベンチマーク](https://github.com/toon-format/toon/blob/main/docs/guide/benchmarks.md)・[条件推論におけるコード表現の比較](https://aclanthology.org/2024.emnlp-main.629/)・[ファイルを参照してSQLを生成する比較研究](https://arxiv.org/abs/2602.05447)

## Gitへの依存とVersioning技法

AOD方法論の共通前提はGit。GitHubはその機能を利用する場面で依存する。[AODの依存先](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/AOD.md#依存先)

2026-12-06、現行版の最終編集時刻を置く場所は、そのファイルのタイトル直後の `updated_at` に統一した。誤字修正も含め、編集した時点の日本標準時（JST、UTC+09:00）を `YYYY-MM-DD-HH-mm-ss` で記録する。Versioning技法とLabel技法は、それぞれ独立して適用できる。検索や直接リンクから来た読み手にも、本文を開いた時点で版が分かる。[Versioning技法の仕様と例](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-VERSIONING.md)

判断記録では参照時のタイムスタンプを保持し、文言そのものが必要ならRECORDSで当時の資料を保全する。

## ユビキタス言語の制定と用語集

ユーザーが重視しているのは、言葉を制定した場にいなかった別の主体も、その文脈で何をその名で呼ぶかを把握できること。作業名をGlossary技法として初稿を置いた。推奨配置は文書置き場直下の `documents/glossary/`（文書置き場が `docs/` なら `docs/glossary/`）。用途や共有範囲を明示的に分けたい場合は、その境界を担う階層に用語集を置ける。各用語集の `INDEX.md` から文脈別のファイルを引き、正式な用語を見出し、定義を本文として記す。別名や他言語表記は必要に応じて添える。[Glossary技法の配置と記入例](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-GLOSSARY.md)

## NAVIGATION技法と子技法であるLabel技法

NAVIGATION技法は `INDEX.md` の配置・記述・利用方法を定める。目的は、調査・修正・追記などで文書群の構造と各部分が扱う情報の範囲を把握できること。個々の参照先をどう案内するかは子技法のLabel技法が担う。AODのRECORDSでは、threadとその配下の各管理フォルダについて、親の索引にラベルを置く。Workの `context/` の索引にもこの親子の技法を適用する。[NAVIGATION技法](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md)・[Label技法](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-LABEL.md)

2026-12-05に整理した定義では、ラベルは主体が対象の内容を知る前に、その存在と、それが何であるかを伝える。名前を初めて見た場所でこれが分かれば、AIも人間も、正体を確かめるために全候補の本文を取り込まずに済む。何を詳しく知るかは読み手が決める。従来の「何について、どんな性質の情報を、どの範囲まで得られるか」は、文書・記録でその対象の実態を伝えるための観点である。[定義を整理した対話](../../../documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-05-01-label-definition/INDEX.md)

MCPのResourcesでは、一覧で名前・URI・説明などを提示し、選んだURIで内容を取得する。AODでは、同じ主題で「今どうするか」「なぜそう決めたか」という問いを用意し、ラベルだけから異なる参照先を選べるか、選んだ範囲に判断に必要な情報が実際にあるかを照合する。[MCPのResources仕様](https://modelcontextprotocol.io/specification/2025-11-25/server/resources)・[Workの現行手順](../../../documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md#仕事の入口を用意する)

## ラベルの標準書式と確認に使った例

Markdownの一覧で使う標準書式を `- [対象名](参照先) — 短い説明` とした。AIがラベルを書き、必要な範囲を読み、案内を確かめて保守する手順をAODの本文にまとめた。具体的な主題の境界と命名は各文書群で判断する。[ラベルの書き方と使い方](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-LABEL.md)

以下は書式と取得範囲を確かめるための例である。

- [Work Issueの作成](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#work-issueを新設する) — 現行の手順。報告Issueを受けてWorkを立てる際の専用Issueの用意と、作業文書への接続。
- [Work Issueの更新](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#work-issueの本文を更新する) — 現行の手順。達成条件が変わったときに書き換える本文と、旧版の保存先。
- [Work Issueの必須化をめぐる草案レビュー](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-03-first-reader-review/files/DIALOGUE.md#a1) — 当時のAIの回答。専用Issueの利用例は確認できたが、全Workに必須とするかは未決だった時点の説明。

「既存の報告Issueを使ってよいか」「達成条件を変えたら旧本文はどこに残すか」「草案段階ですでに必須だったか」の三つの問いで読み先を比較できる。節を指すときは、読み手が見出しを見つけ、その節の終わりまでを取得できることを確かめる。Markdownのアンカーは位置を示す。節の前後を含めて全文を読むツールでは、見出しの位置と範囲を指定できる読み方が別途必要になる。

## 階層索引が案内する範囲（採用）

索引は、その階層の主題を示す見出し、境界が曖昧な場合の範囲説明、直下の項目を選び分けられるラベルの順に書く。フォルダの主題を短く説明できれば索引で完結する。詳しい定義や手順を記述するときは本文を分け、AIが読み先を選ぶ前にそれらをコンテキストに取り込まずに済むようにする。[索引と本文の境界](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md#索引と本文に書く情報を分ける)

セーブ管理とUIの境界は親索引で示し、対応可否と移行手順は子索引のラベルで区別する例を採用した。[親索引と子索引の記入例](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md#セーブ管理の親索引と子索引の記入例)

AODは開発文書と、それをまとめて管理する文書フォルダに適用する。適用範囲は各フォルダの用途で判断する。文書フォルダの `INDEX.md` は直下を案内し、子も文書フォルダなら子の索引を指す。添付資料の置き場を案内する場合はフォルダ自体を指す。子の文書フォルダで扱う範囲が変われば親のラベルも更新し、直下が混み合えばSERAに従って主題のまとまりを見直す。[AODの適用範囲](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/AOD.md#適用範囲)・[索引の規則](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md)

Workの再開なら入口で `STATE.md` を選べる。AOD共通のナビゲーションでは、複数のフォルダを別の観点から探す用途があるとき、その用途の一覧を一つの文書として案内できる。

## records について決めたこと

2026-12-03、AOD方法論に、純粋な原記録を保管する場所として records を取り入れた。保存時にはコンテキスト量やトークン効率を理由に収録範囲の内容を削らず、利用時に必要な箇所を選ぶ。AOD共通のラベルを原文の外に置く。recordsの入口ではthreadの追跡対象を、threadの入口では直下の各取り込みフォルダの収録範囲を案内する。[records の保存と参照](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md)

次のthreadの索引では、方法論の事前調査を扱った回と、方法論の適用範囲を扱った回をフォルダのラベルで選び分けられる。

- [開発方法論の共通規則](../../../documents/knowledge/records/dev-methodology-common-rules/INDEX.md) — 方法論ごとの前提と共通の基盤、実践手順の位置づけをめぐる議論の経過。

2026-12-04、AODのRECORDSでは、thread名に「継続して追う経過」、その直下の取り込みフォルダ名に「取り込み日と、その回に実際に収めた内容」を示すと決めた。このリポジトリでは新規分に `YYYY-MM-DD-NN-<short-name>/` を使う。親の索引のLabelには、フォルダ名で識別した回から具体的に何を取得できるかを書く。[旧セーブ互換性のTreeと各索引の記入例](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#旧セーブの互換性を追うthreadの例)・[命名を決めた対話](../../../documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-04-03-intake-folder-naming/INDEX.md)

2026-12-05、RECORDSの存在理由と汎用性を明文化し、dev-artifacts自身の記録にも適用した。過去のセッションや当時の版の資料をリポジトリで保全し、後の自分や別の人・AIが新しい問いから立ち返れる。既存の取り込み回も内容名で識別できる。保存版の資料に元から含まれる索引は原資料として扱う。[原記録の入口](../../../documents/knowledge/records/INDEX.md)・[このリポジトリの記録規則](../../../documents/knowledge/records/RECORDS.md)

### 記録を始める判断と取り込み手順

2026-12-04、記録のきっかけと取り込み手順を採用した。記録する意思が生まれた時点、原文を確保する時点、収録範囲の始点を区別する。依頼を受けたAIはその場で取り込み、AI自身が必要を認めたときは、上書き前や議論の区切りで原文を確保する。[採用した手順](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#記録を始めて取り込む)・[採用に至る対話と当時の資料](../../../documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-04-01-record-intake-protocol/INDEX.md)

## AOD方法論の議論の起点（整理案）

2026-12-04、AODのRECORDSに会話を取り込むたびに個々の論点や発言にもラベルを付ける案は、ユーザーが却下した。採用したのは、threadとその配下の各フォルダがラベルを持ち、読み手が親の索引で次の読み先を選ぶ構成である。[現在のRECORDSの仕様](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#threadと配下のフォルダを選ぶ)・[訂正に至った対話](../../../documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-04-02-thread-label-scope/INDEX.md)

最初の問いは、**後から来たAIに何を渡せれば、情報を記録し、管理し、利用できたと言えるか**。たとえば「各フォルダに索引を置く」と決めた場面には、当時の発言、現在有効な規則、その規則を見つけるためのラベルがある。これらは同じMarkdownで書けるが、役割も、方針変更時に書き換える箇所も異なる。SERAのRTCが扱う、原本の保持と現在の読者への提示の関係を、この場面で具体化できる。[記録と真実と伝達](../../../documents/knowledge/canon/dev-philosophy/SERA.md#record)

Workから引き継いだのは、問いが生まれる前に知識の範囲を短いラベルで示すこと、必要な本文や節を選んで読むこと、内容と案内を一緒に保守すること。Workの `context/` では各階層の `INDEX.md` が決定済みである。Work Identity・Issue・進捗の `STATE.md` と原記録の `records/` の配置はWork側が担う。これらの配置を他の文書群にも採用するかは別の判断である。

議論の順序案は、①記録・現行の説明・案内がそれぞれ引き受ける役割と更新条件、②役割ごとの保存・表現形式（本文のMarkdown、元の形式で保持する資料など）、③索引が必要な文書群と探索できる単位（フォルダ・ファイル・節）、④内容・参照を保守し、初見のAIが判断に利用できるかを確かめる手順。役割は検討の切り口であり、必須のファイル分類ではない。自身の文書や作業コンテキストへの適用は以下の方針に従う。

## 自分たちの文書にも適用する方針

方法論を考える段階から、配布先のプロジェクトに加えて、`dev-artifacts` の文書、この方法論自身の本文、AIが作業を引き継ぐ `tmp/dev-artifacts-context/` も利用場面として考える。実際にこれらへ適用する時期は、方法論の内容がある程度固まった段階とする。

たとえば、自分自身の本文では初見のAIがある規則の適用条件を探せるか、作業コンテキストでは後任のAIが合意済みの判断と未決の問いを見分けられるかを考えられる。適用して乖離が見えたときは、SERAに照らして、文書側の運用と方法論の規則の双方を再検討できる。

## 命名の前提（2026-12-03）

ユーザーは、開発で得た情報の**記録・管理・利用**を方法論の責務に含めたいと述べた。AI向け正本の言語・記述形式・構造は、トークン消費効率とAIが正確に適用できるかを基準に選び、人間の可読性は考慮しない。

## Translation技法

日本語版は対象文書群の `ja/` 以下に、正本と同じ階層・ファイル名で配置する。各階層の `INDEX.md` を含め、各文と例を同じ順序・記法で訳し、正本の変更に対応させる。正本の入口は人間専用の訳文であることを明示し、AIによる開発時の閲覧・検索を禁じる。翻訳作業では正本を根拠に訳文を作成・照合する。[Translation技法](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md)

## 参照する版

Gitの改称マージ `c59e474` の第一親 `9ba7a43`（2026-11-26）で、配布物とそのもとになった方法論の本文を照合した。再構成直前の `8b466a6` でも、配布物と本文の各フォルダは、それぞれ照合した版と同じGitツリーである。9月21日の `396d033` には前身の `artifacts/documentation-strategy/` があり、9月24日にArtifact v2が正式配布物になった。[9月の配布索引](https://github.com/Daiki-Yoshida/dev-artifacts/blob/396d0335e741da20b97e0158105cae00ee5944c7/artifacts/documentation-strategy/INDEX.md)・[改称直前の配布索引](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/INDEX.md)・[当時の方法論の本文](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/knowledge/subjects/documentation/INDEX.md)

## 改称直前に配布していた手順

- **情報と入口。** 正確性・完全性、必要情報への到達、トークン効率の順に優先する。ある関心事の正本を決め、別の文書には理解に必要な説明と参照を置く。利用先プロジェクトの `documents/INDEX.md` は正本の所在と目的を示し、タスクや関心から概要・詳細へ案内する。エージェント用の入口にはプロジェクト固有の制約と索引への参照を、READMEには人間向けの紹介を置く。内側のフォルダはプロジェクトの責務に応じて選ぶ。[原則と索引](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/PRINCIPLES_AND_ROUTING.md)
- **導入と保守。** 新規プロジェクトでは入口と現に必要な知識から始める。既存プロジェクトでは正本・読者別資料・重複・廃止資料を調べ、意味と参照を保ちながら移行する。決定や実装が変わったら担当文書を、所在や範囲が変わったら索引と参照元も更新する。移動・削除では参照元を検索し、Gitに理由を残す。内容編集・追加・構造変更・管理モデル変更で確認範囲を変える。[導入・更新・保守](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/WORKFLOW_AND_MAINTENANCE.md)
- **複数リポジトリと配布物。** プロジェクト全体の案内は管理用リポジトリで持ち、コンポーネント固有の文書は所有元へ案内する。利用先の `documents/artifacts/` は配布元が管理する写しなので、索引からはその入口へ案内し、利用先固有の判断は利用先の文書に書く。[複数リポジトリの責務](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/PRINCIPLES_AND_ROUTING.md#multi-repository-project-routing)・[配布物の更新](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/WORKFLOW_AND_MAINTENANCE.md#managed-artifact-copies)
- **形式と履歴。** 説明・手順にはMarkdown、構造化情報にはYAML等を使い、命名・コミット表記はプロジェクトの規約を優先する。版の履歴はGitが担う。9月版にあった文書ごとの版番号・最終コミットを索引でも管理する規則や、読者別の固定配置は後に履歴へ整理された。[形式とGit](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/FORMAT_AND_GIT.md)・[旧規則の履歴](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/knowledge/subjects/documentation/S006_HISTORY.md)

## Workとの接点と現行案への示唆

旧版では、一件の進行中の変更、Work文書の所有・配置・寿命はWork側にあり、プロジェクトの現行文書の構造・更新は文書管理側が担った。完了時は、将来にも効く確定事項を該当するプロジェクト文書へ反映する。改称直前の版では開発過程を簡潔に記録し、完了時にその記録を `documents/archive/works/` へ移管した。現行のWork方法論では、当該Workの `records/` にAODのRECORDS技法を適用する。終了後に作業文書を削除する場合は、原記録だけをリポジトリ本体の `records/works/<work-type>/<work-name>/` に移管する。この違いは新しい文書管理方法論からWorkを参照する際にも考慮する。[当時のWork文書と記録](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORK_IDENTITY.md#work-documents)・[当時の完了時の処理](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/WORKFLOW_AND_MAINTENANCE.md#work-documents-reconciliation-and-historical-records)

土台となるのは、情報の正確さを保つこと、主題の正本を明確にすること、必要な範囲へ段階的に到達できること、実体と案内を一緒に保守すること。旧版で必須だった索引は利用先プロジェクトの `documents/INDEX.md`。各階層の直下を知識の範囲付きラベルで示す仕様は現行Workで具体化した。一般化する際には、SERAを判断の基盤に、どの文書群にこのプロトコルを適用するかを決める。別途recordsに収録された「文書と記録の方法論」は、その後の草案として照合できる。[後続の草案](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-03-first-reader-review/reviewed-drafts/documentation-records/INDEX.md)
