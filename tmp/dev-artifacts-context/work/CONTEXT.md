# Work方法論の作業コンテキスト

再構成Workでこの方法論の検討を再開するときは[Work側の判断と読み先](../../../documents/works/refactor/rebuild-dev-artifacts/context/self-application/WORK.md)を使う。以下はWork制定前からの検討メモ。

[dev-artifacts 全般の作業コンテキスト](../CONTEXT.md)に、この方法論にも適用するSERA開発哲学と、方法論に共通する執筆方針がある。

## 当時の再開地点

Work固有の用語は、その対象を扱う開発技法の本文で定義する。一件の責務の命名はWORK-IDENTITY、専用Issueの作成・更新・CloseはWORK-ISSUE、作業文書の配置と運用はWORK-DOCUMENTSが担う。その子技法WORK-CONTEXTは、一件のWorkに固有の知識を整理し、参照・更新するために使う。原記録の保存にはAOD方法論のRECORDS技法を使う。乖離への判断後の手順は仮決定、専用worktreeの配置と実行資源の帰属は暫定の標準である。[Work方法論の入口](../../../documents/knowledge/canon/dev-methodology/work/INDEX.md)

2026-12-03、Workの `context/` が使う索引とラベルの手順を、独立したAI指向文書運用方法論（`ai-oriented-documentation`）に整理した。Work側は索引の配置先と、達成条件・進捗・原記録の置き場所を定める。[共通手順](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md)・[Workでの適用](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md)

2026-12-02時点で、Workドキュメントの主な読み手をAIとし、人間への説明は求められたときにAIがまとめる方針を確認した。AIはWork直下の `INDEX.md` から、作業の再開なら `STATE.md`、知識の探索なら `context/INDEX.md` を開く。各階層の `INDEX.md` には直下の子の名前・知識の範囲・参照先を示す。未知の問いでも、必要な子索引と本文を選び、複数の領域にまたがる場合は両方を辿れる。情報の所在や範囲を変えた際は、対応する索引も更新する。[確定した共通仕様](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md)

索引の配置・名称と読み書きの手順は共通規則である。各WorkがSERAに従って決めるのは、具体的な情報の分割・統合、階層の深さ、フォルダ・本文ファイル・ラベルの命名である。設計案に登場するセーブ機能のフォルダ構成は、この区別を説明する一例である。[具体的な構成例](WORK-DOCUMENTS-DRAFT.md)

Work方法論の議論は、論点が変わっても同じ[記録スレッド](../../../documents/knowledge/records/dev-methodology-work/)に追記する。[初回](../../../documents/knowledge/records/dev-methodology-work/2026-11-30-01-identity-and-divergence/RECORD.md)は初稿の再構成と乖離への対処を、[今回の取り込み](../../../documents/knowledge/records/dev-methodology-work/2026-12-02-01-issue-and-work-documents/RECORD.md)はその直後からWork Issue・原記録の置き場所・AI向け索引の議論を経て12月2日の保存依頼までを扱う。

2026-11-30、旧配布版の運用を現行のWork初稿に移植した。ユーザーはこれを土台に仕様を改善したいと述べた。

[Work方法論の索引](../../../documents/knowledge/canon/dev-methodology/work/INDEX.md)から、[Work Identityの制定](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-IDENTITY.md)、[開始から実行・終了まで](../../../documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md)、[作業場所とリポジトリ](../../../documents/knowledge/canon/dev-methodology/work/WORKSPACE.md)、[実行資源の帰属と寿命](../../../documents/knowledge/canon/dev-methodology/work/RESOURCES.md)、[乖離が見えたときの判断](../../../documents/knowledge/canon/dev-methodology/work/DIVERGENCE.md)を読める。引継ぎは担当交代時に、乖離への対処はその兆しが見えた時点で扱う。再チェックの時期を決めるのは主体である。

乖離にどう対処するかは、Work Identityの初回制定と同じく、その時点の主体がSERAに基づいて判断する。この判断方針は決定済み。対処を選んだ後に何を行うかを示す三つのプロトコルは仮決定で、以下は現時点の案である。実体修正では現契約に照らした検証後に残件を更新する。契約修正では変更前の履行状況を保存し、変更の成立時に達成条件を更新してから再開する。脱皮では新しいWork Identityを定め、新旧の責務と仕掛かりの行き先を記し、再開できることを確かめて元のWorkの継続・終了を反映する。[判断後のプロトコル](../../../documents/knowledge/canon/dev-methodology/work/DIVERGENCE.md)

## ユーザーと確認した方針

**契約の旧版と達成条件の食い違い。** Git管理下のWorkドキュメントの旧本文は共有済みのGit履歴を使い、原資料として当時の形を確かめる必要があるものをRECORDSで保全する。Work IssueとWork直下の索引で達成条件が異なるときは原記録や変更履歴を含む根拠から現在の合意を判断する。判定できない場合は相違と根拠を示してユーザーの判断を求める。[旧版の扱い](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#契約変更前の版を辿れるようにする)・[達成条件の照合](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#達成条件の食い違いを解決する)

**複数のAIによる共有と再開。** 同じWorkの担当者は、Gitで共有した版の主題別本文を参照・更新する。再開時は `STATE.md` から作業地点を、`context/` から必要な判断の前提を確かめる。当時の合意や検証条件が必要なら、Workドキュメントの `records/` にAODのRECORDS技法で収録した該当箇所を照合する。後の判断に効く知識を得た主体が、適用範囲と出典を同じ主題に返す。[WORK-CONTEXTの再開手順](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md#共有された版から作業を再開する)

**終了時のプロジェクト文書。** 既存のAOD文書が何を管理しているかを確かめ、今回のWorkで記述済みの仕様・判断が変わった箇所を更新する。未記載の事項はSERA哲学とAODに基づいて記載の要否を判断する。必要なら適切な文書へ反映し、今回の達成確認にだけ使う情報はWorkに残す。[Workの終了手順](../../../documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える)

**コンテキストの構造と運用。** 各WorkはSERA哲学に従って、`context/` 内の情報をどう分割・統合するか、フォルダ・本文ファイル・ラベルをどう名付けるかを決める。方法論で共有するのは、知識をフォルダで構造化し、フォルダと文書のラベルを本文より先に提示し、AIが必要な範囲だけ取得できるようにする運用である。知識の範囲や所在を変えたら案内も更新する。`context/` 自体とその配下の各フォルダに `INDEX.md` を置くことは共通規則である。AIがフォルダを探索するときはこの索引を先に読み、直下のラベルから次の参照先を選ぶ。[コンテキストの共通仕様](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md)

**WorkとIssueの対応。** 一つのWorkに一つのGitHub Issueを対応させる。依頼者と担当者が目的と進捗を一か所で追え、情報の錯綜を減らせることが理由である。Workを立てるときは専用のWork Issueを新設する。報告Issueは報告と記録の役割を終えたら閉じ、そこから生まれたWorkは新しいIssueで扱う。軽微な件は通常のIssueでコメント・改善・クローズまで完結できる。Work Issueのタイトル接頭辞は `[WorkIssue]` に決定した。Workの終了手順は三段階である。まず達成範囲と引継ぎを `STATE.md` に反映し、共有先でその根拠を確かめる。次にプロジェクト文書と成果を照合し、必要な内容を反映する。最後に専用資源と作業文書を整理し、Issueの入口から終了時の成果を辿れることを確かめて、その専用Issueを閉じる。[Workの終了手順](../../../documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える)

**Workドキュメントの配置。** 管理用リポジトリの `documents/works/<work-type>/<work-name>/` を使い、原記録はその直下の `records/` に置く。終了後もWorkドキュメントが必要ならそのまま残す。不要なら、手順2で必要な資料を反映したうえで、原記録だけをリポジトリ本体の `records/works/<work-type>/<work-name>/` に移管し、残りの作業文書は削除する。[終了後の移管・削除](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#終了後に作業文書を削除する)保存と参照には[AOD方法論のRECORDS技法](../../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md)を使う。現在の判断と経緯の説明は作業文書に置く。新機能の開発や文書編集もWorkに含まれるため、調査・検証を前提とする `investigation/`・`verification/` を共通構成に置く案はユーザーが退けた。Work Issueが指す `INDEX.md`、再開地点を示す `STATE.md`、用件に応じて読む `context/`、原記録の `records/` を基礎として採用した。

**Work Issue本文の合意事項。** 必須項目はWork Identityと目的、達成条件、Workドキュメントの入口リンク一つ。報告Issueを起点とした場合はその参照を添え、範囲や制約は契約の意味に関わる場合に示す。引き受けた内容や参照先が変わったら本文を書き換える。日々の進捗や更新履歴はWorkドキュメントに残す。

**Work Issueの本文・コメントと作業文書。** ユーザーによれば、旧運用では一件のIssueに約2,000件のコメントが集まり、AIが読み込むたびにコンテキストが破綻していた。Workの情報は用件に応じて選んで読める文書に整理し、コメントは進行状況の報告や例外的な連絡に用いる。修正や追記はIssue本文に反映し、NALを踏まえて古い文言は現行本文から除く。GitHubのIssue本文自体を後で原文として照合する場合は、書き換え前の本文をWorkの `records/` に収録する。確認待ちは `STATE.md` に置く。主題ごとのコンテキストのファイル名は各Workで決める。[WORK-ISSUE開発技法](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md)・[WORK-DOCUMENTS開発技法](../../../documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md)

ユーザーがWorkで想定しているのは、Git・GitHubを使い、IssueとWorkドキュメントで作業単位を管理する方法である。Issueを立てる手順、接頭辞の決め方、コメントの運用仕様、Workドキュメントのフォルダ構成とパスを、担当者が同じ取り決めで運用できるところまで定めたいという意向。Issueコメントの書式は今後具体化する。

2026-11-30、ユーザーはWork方法論の制定に着手した。誰でも、いつでもWorkを立てられる。方法論で定める対象は、主体がある欲求に応じてWorkをどう捉え、どう使うかである。バグを発見した時点でWorkを立ててもよい。

**ユーザーが示した制定の基盤。** Work Identityを定めることに、SERAの「命名＝契約＝境界」がそのまま働く。何を実現したいか、そのためにこの一件でどこまでを引き受けるかを、仕事の名として表す。同じキャラクターの座標ずれからでも、遭遇した不具合を直すWorkや、原因と影響範囲を調べて根本に対処するWorkを定義し得る。適切な境界は一意に決まらず、主体の欲求とその時点の事情に応じて選ぶ。[SCB「定義の一体性」](../../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#d1-2)・[欲求と責務](../../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#d2-2)

**初回制定の原則。** Work Identityは、SERA哲学に則り、主体が制定時のコンテキストに照らして適切に定める。当初の認識は不完全でも、その時点で何を求め、何をこの一件で引き受けるかは吟味する。その境界を選ぶ判断は主体に委ねる。「今回の座標ずれが直っても、別の場面に同じ原因によるずれが残ったら目的を果たしたと言えるか」は、事例の中で判断の仕方を伝える問いとして扱う。[SCB「主体の欲求と現在の定義に立って捉え直す」](../../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#d0-4)・[分割・統合の判断](../../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4)

**見直しと乖離への対処。** いつ見直すかも、乖離を認めてどう対処するかも、その時点の主体がSERAに照らして判断する。既存の契約を保って実体を直すこと、境界を捉え直すこと、異なる欲求を別のWorkで引き受けることは、コンテキストに応じた選択の例である。[SCB「乖離と再定義」](../../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#chapter-6)・[AJF「当時の判断と、その後に分かったこと」](../../../documents/knowledge/canon/dev-philosophy/ajf/PHILOSOPHY.md#change-and-continuity)

**議論の経緯。** 以前は、実態を照合し、変更の範囲を判断し、結果を共有する流れをAIが手順案として提示した。座標ずれの例を通じて、対象リポジトリが増えることと、引き受ける成果が変わることの違いを検討した。その後、何を選ぶかは主体に委ね、選択後の作業を方法論で具体化する方針が定まった。仮決定の手順では、旧契約の到達点を示す原記録をそのWorkの `records/` に残し、改名時には旧名から現在の文書を辿れるようにしている。旧名で作成した実行環境の扱い、Work Issueのコメント書式は引き続き検討する。

## 旧 documents-artifacts の配布物と移植範囲

旧名の[README](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/README.md)が残る改称直前の `9ba7a43` で、[配布パックの索引](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/INDEX.md)からWork・環境・統合・文書の本文を照合した。この `artifacts/` は再構成直前の `8b466a6` と同一のGitツリー。さらに9月の[開発環境戦略の配布版](https://github.com/Daiki-Yoshida/dev-artifacts/blob/396d0335e741da20b97e0158105cae00ee5944c7/artifacts/development-environment-strategy/DEVELOPMENT_ENVIRONMENT_PHILOSOPHY.md#work-identity)でも、Work Identityが目的、資源の帰属、ライフサイクルを結ぶ意味を確認した。当時はGitを使わない場合にもこの概念を適用できるとしている。

- **何を同じ仕事として追うか。** Work Identityは一つの開発目的を表す。その目的に属する変更、可変状態、ログ、成果、判断記録を、道具やリポジトリを越えて同じ仕事に結び、開始から終了まで扱う。新しいチャットやテスト実行でも同じWorkを継続できる。改称直前の版では、具体的な実装に入る前に既定のWorkを再利用するか、新規Identityについてユーザーの明示確認または既存の明示的委譲を要した。現在の方法論ではユーザーが「誰でも、いつでも立てられる」と定めている。旧配布物にIssueは相談・根拠への参照として現れるが、Work専用Issueの全件作成、接頭辞、コメント仕様を要求する記述は見当たらない。[旧配布版のWork Identity](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORK_IDENTITY.md)
- **どこで作業し、何を所有するか。** AIはProject Rootでプロジェクトの規則と参加リポジトリを解決する。Work Rootの旧標準は `.worktrees/<work-type>/<work-name>/`。その `documents/` は管理用リポジトリの追跡対象で、日常の作業調整は同リポジトリの基準ブランチに反映する。隣の `<repository-selector>/` は必要なときだけ作る、そのリポジトリ自身のworktreeである。Work Identityと安定したリポジトリ識別子から対象を一貫して選べればよく、参加する全リポジトリに専用ブランチやworktreeを作る必要はない。[プロジェクトとリポジトリの所有](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORKSPACE.md)・[worktreeの適用条件](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORKTREES.md)
- **実行環境でも帰属を保つ。** プロジェクト共有のキャッシュ・イメージ、Work専用の可変DB・ポート・ログ、一回の実行だけの出力では、帰属と寿命が異なる。並行・分離の必要に応じて専用資源を作り、作成・起動、状態確認・検証、停止、片付けの全操作で同じ資源を選ぶ。専用設定が停止時に抜けると、検証した環境が残り、別の環境に作用し得る。一つのworktreeを外しても、兄弟リポジトリやWorkの文書はそれぞれの寿命に従う。[実行時の資源の識別](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/HOST_AND_CONTAINER.md#resource-identity-and-reuse)
- **何をもって終了するか。** 各リポジトリで変更を統合し、統合後の版で必要な検証を行い、Work全体で求めた結果を確認する。現行仕様に残る判断はその正本へ、経過を記した原記録は管理用リポジトリの `documents/archive/works/<work-type>/<work-name>/records/` へ移す。移管先の衝突や公開失敗なら元を保持して終了を保留する。実際に作ったWork専用資源は撤去するか、用途・理由を明らかにして保持する。9月の版は終了後の作業文書をGit履歴から辿る運用で、Records専用の移管は10月に配布仕様へ加わった。[統合後の検証](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/safety/INTEGRATION_AND_CONFIRMATION.md#integration)・[終了と移管](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORK_LIFECYCLE.md)・[10月の配布仕様変更](https://github.com/Daiki-Yoshida/dev-artifacts/commit/f01c463)

初稿の調査で不足していた、複数リポジトリでの帰属、Project／Work／Runの寿命、統合後の検証、記録移管・資源整理を、ユーザーの依頼で改称直前の配布版からWork本文に移植した。移植時点では、Work RootとRecordsの保存・移管先を暫定の標準としていた。旧版の実装前のOwner確認は、今回の「誰でも、いつでも立てられる」という判断に従った。移植時点ではIssueの新設条件、タイトルの接頭辞とコメント規則を未決としていた。

## 旧配布版を使ったプロジェクトでの運用（2026-12-02 調査）

改称直前の配布版と、改称以前に管理用リポジトリが追跡していたWork文書をローカルのGitオブジェクトで照合した。旧版はWork固有の設計・仮説・判断を保管する責務を定め、ファイル名を各Workに委ねていた。旧Recordsは軽量なジャーナルで、現行の原記録とは保存対象が異なる。[旧配布仕様](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORK_IDENTITY.md#work-documents)・[旧版の設計原本](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/knowledge/subjects/work-identity/S003_WORK_DOCUMENTS.md)

- **dunlythの移動・視界リファクタ。** 同じ版のINDEXにはACTIVE、README冒頭には完了・Issueクローズと記載された。READMEは過去の段階の状態も含めて474行。ここからの改善案は、現時点の結果をSTATEだけで更新し、終了時にも入口と同じ版から確認すること。[INDEX](https://github.com/Daiki-Yoshida/dunlyth/blob/93b0b7170ec7b8214b69ffa038e4afbd3d194c94/.worktrees/refactor/traversal-sight-spatialread/documents/INDEX.md)・[README](https://github.com/Daiki-Yoshida/dunlyth/blob/93b0b7170ec7b8214b69ffa038e4afbd3d194c94/.worktrees/refactor/traversal-sight-spatialread/documents/README.md)
- **dunlythのインベントリ設計。** 合意済み・未決を同じ主題の中で区別し、別Workとの接点に「床に置かれたアイテム」と「宝箱」を具体的に挙げていた。全体の設計案にはレビュー待ちとの表示があった。改善候補は、担当者の判断が変わる箇所に限り、採否・依存する決定・隣接する責務をcontext本文に添えること。[設計の議論](https://github.com/Daiki-Yoshida/dunlyth/blob/93b0b7170ec7b8214b69ffa038e4afbd3d194c94/.worktrees/design/spatial-inventory/documents/design-discussion.md)・[レビュー待ちの設計](https://github.com/Daiki-Yoshida/dunlyth/blob/93b0b7170ec7b8214b69ffa038e4afbd3d194c94/.worktrees/design/spatial-inventory/documents/container-contract.md)
- **kotoba-rogueの新機能試作。** 実行担当への引継ぎには対象のコンポーネントとブランチ、既に実装した範囲、未実行の試験、次の操作があった。同日の後続記録は検証対象の版、技術検証の通過、画面の視認性と対話操作が未確認であることを記した。改善候補は、STATEの到達点に「どの対象・版で、何を確かめ、何が残るか」を示すこと。[読取入口](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/1b65e1b9cd58b53f4e1e36dff7a95809a3d5eae9/.worktrees/feat/mock-v2-floor-slice/documents/INDEX.md)・[実装担当への引継ぎ](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/1b65e1b9cd58b53f4e1e36dff7a95809a3d5eae9/.worktrees/feat/mock-v2-floor-slice/documents/EXECUTOR-HANDOFF.md)・[後続の検証記録](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/1b65e1b9cd58b53f4e1e36dff7a95809a3d5eae9/.worktrees/feat/mock-v2-floor-slice/documents/records/2026-10-24-final-verify.md)

## Work草案の事前調査（2026-11-29）

調査時にはWorkを最初の候補に挙げた。その具体化に進む時には、担当・手段が変わっても同じ目的が続く例と、新しい成果を別に引き受ける例を使って、一件の範囲、引継ぎ、達成と終了の条件を検討できる。

**読者と具体性。** 読者に前提としてよいプロジェクト固有の知識は開発哲学だけ。方法論は戦略と戦術を含む実践書で、本文を読んだ人が最初の一件を自力で進められる具体性を求める。WorkではGit・GitHubとフォルダを使えるプロジェクトを想定し、ソフトウェア以外にも適用する。コミットやPRの一般的な解説は省ける。Work Identity、Work Issue、Workドキュメントは、何のためにあり、いつ誰が何を読む・更新するのかから説明する。[適用範囲の指摘](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-02-draft-scope-review/files/RECORD.md)・[実践書の要件](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-03-first-reader-review/files/DIALOGUE.md#u2)・[一般知識の扱い](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-04-reader-prerequisites/files/RECORD.md)

**二つの草案の接点。** Workでは一つの目的について引き受けた成果・判断・資源を、担当者や道具が変わっても開始から終了まで追う。会場案内を直す例なら、Webと配布PDFの両方で来場者が正しい入口を確認できて初めて目的を達成する。草案では、その後に履歴を引き渡し、専用資源の扱いを確かめてWorkを閉じる。「文書と記録の方法論」（仮称）は、当時の判断・観察とその根拠を保存し、今の読者が使う文書を更新する方法を扱う。記録の保存・参照を確かめた結果をWorkに返す。こちらは施設の開館時間を案内するような、Workを設けない場面にも適用できる。[草案化の依頼](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-01-work-draft-request/files/DIALOGUE.md#u2)・[読了時のWork本文](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-04-reader-prerequisites/reviewed-drafts/work/INDEX.md)・[文書と記録の草案](../../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-03-first-reader-review/reviewed-drafts/documentation-records/INDEX.md)

**比較に使う版。** Workスレッドには指摘対象となった `c613901`、`09a1c2f`、`d9a20b5` の草案がある。別の編集ブランチでは、その後の `441643c` で一般的なGit操作の解説を省き、`7390f8d` で共有時期の判断を具体化した。GitHubを共有の正本とし、手元で書く時期と他者が読める場所に反映する時期を選ぶ方針はユーザー自身の発言にある。別環境の担当に途中案を渡す例、保管先のパス、専用Issueの運用は、採否と適用条件を個々に照合する。ユーザーが草案を読んだことは手順全体の採用を意味しない。[文脈共有についての発言](../../../documents/knowledge/records/dev-methodology-work-context-sharing/2026-11-28-01-context-sharing-timing/files/RECORD.md#u2)・[後続のWork草案](https://github.com/Daiki-Yoshida/dev-artifacts/blob/7390f8d25b2d3d9ba52ea12796ef7cdbcc748a0d/documents/knowledge/subjects/dev-methodology/work/INDEX.md)
