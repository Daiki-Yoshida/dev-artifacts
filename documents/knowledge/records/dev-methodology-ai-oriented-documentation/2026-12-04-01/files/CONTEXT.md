# AI指向文書運用方法論の作業コンテキスト

2026-12-03、日本語の正式名を「AI指向文書運用方法論」、英語の正式名を `ai-oriented-documentation` として採用した。開発方法論の下に独立したsubjectを置き、Workの `context/` から索引とラベルの共通手順を参照する。旧 `documents-artifacts` の運用は今後の検討材料である。[方法論の入口](../../../documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md)・[Workでの適用](../../../documents/knowledge/subjects/dev-methodology/work/DOCUMENTS.md#コンテキストを構造化しラベルから読む)

## ラベルの位置づけ

ラベルはAOD方法論の独立した主題である。本文を開く前に対象の範囲を知って選ぶという共通の働きはラベルの文書で定義し、階層索引と records はそれぞれの用途で適用する。records 固有の論点は、thread が追う経過、取り込みで扱った論点、原文を保ったまま該当箇所へ案内する方法である。[ラベル](../../../documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/LABELS.md)

**採用した定義。** ラベルは、参照先から「何について、どんな性質の情報を、どの範囲まで取得できるか」を、開く前に判断できるようにする案内である。ユーザーが重視しているのは、候補の本文を読んで比較する段階でAIのコンテキストが飽和するのを防ぐことである。たとえば同じ「Work Issue」でも、今の手順を知りたいAIと、採用経緯を知りたいAIが、ラベルを見た時点でそれぞれ必要な範囲を選べるようにする。

MCPのResourcesでは、一覧で名前・URI・説明などを提示し、選んだURIで内容を取得する。AODでは、同じ主題で「今どうするか」「なぜそう決めたか」という問いを用意し、ラベルだけから異なる参照先を選べるか、選んだ範囲に判断に必要な情報が実際にあるかを照合する。[MCPのResources仕様](https://modelcontextprotocol.io/specification/2025-11-25/server/resources)・[Workの現行手順](../../../documents/knowledge/subjects/dev-methodology/work/LIFECYCLE.md#仕事の入口を用意する)

## ラベルの標準書式と確認に使った例

Markdownの一覧で使う標準書式を `- [対象名](参照先) — 短い説明` とした。AIがラベルを書き、必要な範囲を読み、案内を確かめて保守する手順をAODの本文にまとめた。具体的な主題の境界と命名は各文書群で判断する。[ラベルの書き方と使い方](../../../documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/LABELS.md)

以下は書式と取得範囲を確かめるための例である。

- [Work Issueの作成](../../../documents/knowledge/subjects/dev-methodology/work/LIFECYCLE.md#仕事の入口を用意する) — 現行の手順。報告Issueを受けてWorkを立てる際の専用Issueの用意と、作業文書への接続。
- [Work Issueの更新](../../../documents/knowledge/subjects/dev-methodology/work/DOCUMENTS.md#work-issueの本文を更新する) — 現行の手順。達成条件が変わったときに書き換える本文と、旧版の保存先。
- [Work Issueの必須化をめぐる草案レビュー](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-03/files/DIALOGUE.md#a1) — 当時のAIの回答。専用Issueの利用例は確認できたが、全Workに必須とするかは未決だった時点の説明。

「既存の報告Issueを使ってよいか」「達成条件を変えたら旧本文はどこに残すか」「草案段階ですでに必須だったか」の三つの問いで読み先を比較できる。節を指すときは、読み手が見出しを見つけ、その節の終わりまでを取得できることを確かめる。Markdownのアンカーは位置を示す。節の前後を含めて全文を読むツールでは、見出しの位置と範囲を指定できる読み方が別途必要になる。

## 階層索引が案内する範囲（採用）

各 `INDEX.md` が列挙するのは直下の文書と子フォルダだけである。子のラベルには配下の知識の範囲を示し、個々の読み先は子の索引に載せる。子に文書を追加したとき、親が示す範囲も変わる場合に親のラベルを更新する。直下自体が混み合えば、SERAに従って主題のまとまりを見直す。[AODの索引の規則](../../../documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NAVIGATION.md)

Workの再開なら入口で `STATE.md` を選べる。一方、「Work Issueを一件必須とした経緯」は草案レビューと後の決定が別々のthreadにある。こうした階層をまたぐ問いには、専用の一覧を一つの文書として案内できる。一覧の各項目から原文へ直接辿れる。recordsで逆引きをどう実装するかは引き続き検討する。

## records について決めたこと

2026-12-03、AOD方法論に、純粋な原記録を保管する場所として records を取り入れた。保存時にはコンテキスト量やトークン効率を理由に収録範囲の内容を削らず、利用時に必要な箇所を選ぶ。AODのラベルを原文の外に置き、threadの追跡対象、一回の取り込みの収録範囲、個別の発言や資料で確認できる論点を案内する。どの場面で何を記録対象にするか、保存単位やファイル形式をどこまで共通化するかは引き続き検討する。[records の保存と逆引き](../../../documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md)

実際の適用例は次のthreadにある。取り込み回の索引で、発言21のAIの提案、発言22のユーザーによる説明、発言24のAIの応答を個別に選べる。

- [開発方法論の共通規則](../../../documents/knowledge/records/dev-methodology-common-rules/INDEX.md) — 方法論ごとの前提と共通の基盤、実践手順の位置づけをめぐる議論の経過。

### 記録を始める判断と取り込み手順

2026-12-04、「主体が後から原文で確かめたい経過や版が生まれたとき」を記録の起点にする考え方は、概要として合意した。記録する意思が生まれた時点、原文を取得する時点、収録する範囲の始点は別々に決められる。

**具体的な運用案。** 「ここまで記録して」と依頼されたら、作業中のAIがその場で元の会話履歴と前回の収録終端を開き、対象となる最初の発言から依頼発言までを取り込む。同じ経過の続きなら既存threadに新しい取り込み回を作る。AI自身が記録したい対象を認識した場合、変更前の資料は上書き前にその版を確保し、後から取得できる対話は議論の区切りで収める。出典と収録範囲を原文の外に記し、元資料との照合とラベルからの到達確認を済ませ、保存先・範囲・取得できなかった箇所を報告する。実例では、前回の直後から保存依頼までの93発言と当時の資料を収めた。[Work方法論の取り込み](../../../documents/knowledge/records/dev-methodology-work/2026-12-02-01/RECORD.md)

## AOD方法論の議論の起点（整理案）

thread に「何の経過を継続して辿るか」という意味を持たせ、Workで検討したラベルを用いて、実際の論点から原記録を逆引きできるようにする方向に合意した。具体案は、thread 全体が追う対象と、一回の取り込みや特定箇所で扱った論点を区別して示すこと。逆引きに使うラベルの配置、保存のきっかけと取り込みの区切りは引き続き検討する。[thread と逆引き](../../../documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md#thread-と論点からの逆引き)

**論点ラベルの横断検索。** 各回の `INDEX.md` に個別の論点ラベルを置く構成を、上記のthreadで試した。各回のラベルを検索する方法と、用途を絞った横断一覧を用意する方法がある。全threadに共通する逆引き専用ファイルの配置は未決である。

既存の原記録で試すと、「Work Issueの必須化」から、専用Issueの要否が未決と述べた[草案レビューの回答](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-03/files/DIALOGUE.md#a1)と、一つのWorkに一つのIssueを対応させる判断を収めた[Work方法論の取り込み](../../../documents/knowledge/records/dev-methodology-work/2026-12-02-01/DIALOGUE.md)を別々に指せる。後から有用な呼び名が分かったら索引のラベルを補い、原文・収録時の説明・当時の採否を保つ。検索結果が空なら、別の表記や原文でも確かめる余地がある。

最初の問いは、**後から来たAIに何を渡せれば、情報を記録し、管理し、利用できたと言えるか**。たとえば「各フォルダに索引を置く」と決めた場面には、当時の発言、現在有効な規則、その規則を見つけるためのラベルがある。これらは同じMarkdownで書けるが、役割も、方針変更時に書き換える箇所も異なる。SERAのRTCが扱う、原本の保持と現在の読者への提示の関係を、この場面で具体化できる。[記録と真実と伝達](../../../documents/knowledge/subjects/dev-philosophy/SERA.md#record)

Workから引き継いだのは、問いが生まれる前に知識の範囲を短いラベルで示すこと、必要な本文や節を選んで読むこと、内容と案内を一緒に保守すること。Workの `context/` では各階層の `INDEX.md` が決定済みである。Work Identity・Issue・進捗の `STATE.md`・Work Recordsの配置はWork側が担う。これらの配置を他の文書群にも採用するかは別の判断である。

議論の順序案は、①記録・現行の説明・案内がそれぞれ引き受ける役割と更新条件、②役割ごとの保存・表現形式（本文のMarkdown、元の形式で保持する資料など）、③索引が必要な文書群と探索できる単位（フォルダ・ファイル・節）、④内容・参照を保守し、初見のAIが判断に利用できるかを確かめる手順。役割は検討の切り口であり、必須のファイル分類ではない。自身の文書や作業コンテキストへの適用は以下の方針に従う。

## 自分たちの文書にも適用する方針

方法論を考える段階から、配布先のプロジェクトに加えて、`dev-artifacts` の文書、この方法論自身の本文、AIが作業を引き継ぐ `tmp/dev-artifacts-context/` も利用場面として考える。実際にこれらへ適用する時期は、方法論の内容がある程度固まった段階とする。

たとえば、自分自身の本文では初見のAIがある規則の適用条件を探せるか、作業コンテキストでは後任のAIが合意済みの判断と未決の問いを見分けられるかを考えられる。適用して乖離が見えたときは、SERAに照らして、文書側の運用と方法論の規則の双方を再検討できる。

## 命名の前提（2026-12-03）

ユーザーは、開発で得た情報の**記録・管理・利用**を方法論の責務に含めたいと述べた。AIを第一の利用者とし、AIが必要な情報を見つけ、必要な範囲を読んで開発上の判断や作業に使えることを優先する。人間も利用者に含める。人間向けの文書を別の場所に用意する案があり、具体的な配置は未決である。

## 参照する版

Gitの改称マージ `c59e474` の第一親 `9ba7a43`（2026-11-26）で、配布物とそのもとになったsubjectを照合した。再構成直前の `8b466a6` でも、`artifacts/documentation/` と `documents/knowledge/subjects/documentation/` はそれぞれ同じGitツリーである。9月21日の `396d033` には前身の `artifacts/documentation-strategy/` があり、9月24日にArtifact v2が正式配布物になった。[9月の配布索引](https://github.com/Daiki-Yoshida/dev-artifacts/blob/396d0335e741da20b97e0158105cae00ee5944c7/artifacts/documentation-strategy/INDEX.md)・[改称直前の配布索引](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/INDEX.md)・[対応するsubject](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/knowledge/subjects/documentation/INDEX.md)

## 改称直前に配布していた手順

- **情報と入口。** 正確性・完全性、必要情報への到達、トークン効率の順に優先する。ある関心事の正本を決め、別の文書には理解に必要な説明と参照を置く。利用先プロジェクトの `documents/INDEX.md` は正本の所在と目的を示し、タスクや関心から概要・詳細へ案内する。エージェント用の入口にはプロジェクト固有の制約と索引への参照を、READMEには人間向けの紹介を置く。内側のフォルダはプロジェクトの責務に応じて選ぶ。[原則と索引](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/PRINCIPLES_AND_ROUTING.md)
- **導入と保守。** 新規プロジェクトでは入口と現に必要な知識から始める。既存プロジェクトでは正本・読者別資料・重複・廃止資料を調べ、意味と参照を保ちながら移行する。決定や実装が変わったら担当文書を、所在や範囲が変わったら索引と参照元も更新する。移動・削除では参照元を検索し、Gitに理由を残す。内容編集・追加・構造変更・管理モデル変更で確認範囲を変える。[導入・更新・保守](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/WORKFLOW_AND_MAINTENANCE.md)
- **複数リポジトリと配布物。** プロジェクト全体の案内は管理用リポジトリで持ち、コンポーネント固有の文書は所有元へ案内する。利用先の `documents/artifacts/` は配布元が管理する写しなので、索引からはその入口へ案内し、利用先固有の判断は利用先の文書に書く。[複数リポジトリの責務](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/PRINCIPLES_AND_ROUTING.md#multi-repository-project-routing)・[配布物の更新](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/WORKFLOW_AND_MAINTENANCE.md#managed-artifact-copies)
- **形式と履歴。** 説明・手順にはMarkdown、構造化情報にはYAML等を使い、命名・コミット表記はプロジェクトの規約を優先する。版の履歴はGitが担う。9月版にあった文書ごとの版番号・最終コミットを索引でも管理する規則や、読者別の固定配置は後に履歴へ整理された。[形式とGit](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/FORMAT_AND_GIT.md)・[旧規則の履歴](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/knowledge/subjects/documentation/S006_HISTORY.md)

## Workとの接点と現行案への示唆

旧版では、一件の進行中の変更、Work文書の所有・配置・寿命はWork側にあり、プロジェクトの現行文書の構造・更新は文書管理側が担った。完了時は、将来にも効く確定事項を該当するプロジェクト文書へ反映する。改称直前のWork Recordsは開発過程の軽量な記録で、完了時に `documents/archive/works/` へ移管した。現行のWork Recordsは会話や資料の原文を当該Workの `records/` に保持する。この違いは新しい文書管理方法論からWorkを参照する際にも考慮する。[当時のWork文書と記録](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORK_IDENTITY.md#work-documents)・[当時の完了時の処理](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/WORKFLOW_AND_MAINTENANCE.md#work-documents-reconciliation-and-historical-records)

土台となるのは、情報の正確さを保つこと、主題の正本を明確にすること、必要な範囲へ段階的に到達できること、実体と案内を一緒に保守すること。旧版で必須だった索引は利用先プロジェクトの `documents/INDEX.md`。各階層の直下を知識の範囲付きラベルで示す仕様は現行Workで具体化した。一般化する際には、SERAを判断の基盤に、どの文書群にこのプロトコルを適用するかを決める。別途recordsに収録された「文書と記録の方法論」は、その後の草案として照合できる。[後続の草案](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-03/reviewed-drafts/documentation-records/INDEX.md)
