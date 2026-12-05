# 旧版の文書管理手順とAODのGit依存

## 01　ユーザー　2026-12-05 19:21:13 JST

~~~~text
まった、次の論点ではなく、旧documents-artifacts 時代の文書から、適切に AOD　にするべき技法を抽出していきたい。　把握できる？
~~~~

## 02　AI　2026-12-05 19:21:24 JST

~~~~text
はい。私が先に次の論点を決めてしまいました。旧 `documents-artifacts` の文書に戻り、当時どんな欲求に対して、どういう文書運用をしていたかを確認します。そのうえで、現行AODの技法と照らし合わせ、引き継ぐ候補を元の文書とともに示します。
~~~~

## 03　AI　2026-12-05 19:21:57 JST

~~~~text
はい。**旧 `documents-artifacts` で実際に使っていた文書運用を読み、そこから現行のAOD方法論に引き継ぐ価値のある開発技法を抽出したい**、という理解です。先ほどは私が「現在有効な知識を伝える文書」を次の論点に選んでしまいました。まず旧版で何が実践されていたかを確かめてから、その位置づけを一緒に判断するのが今回の進め方です。

改称直前の配布文書を読むと、たとえば次のような実践があります。以下は**抽出候補**で、技法名や採用は未決です。

| 旧版で実際に行っていたこと | AODの観点から読み取れる価値 |
|---|---|
| 同じ仕様に複数の文書が触れるとき、その仕様の変更をどの文書で引き受けるかを定める。人間向けの説明やAIの入口からも、必要に応じてそこへ辿れるようにする。 | 読者ごとに説明を用意しながら、仕様が変わったときの更新先を明確にできる。[旧版の文書の役割と参照関係](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/PRINCIPLES_AND_ROUTING.md) |
| 既存プロジェクトの文書を再編するとき、現行の文書、読者別の資料、重複、廃止済みの内容を調べ、意味と参照関係を保ちながら段階的に移す。 | 文書の置き場所を変えたために、必要な条件が失われたり、以前の入口から辿れなくなったりするのを防げる。[旧版の既存文書への導入手順](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/WORKFLOW_AND_MAINTENANCE.md#brownfield-adoption) |
| 指示・説明・引き継ぎを書くとき、読み手が行う判断に照らして、提示する条件、例外、根拠、過去の案を選ぶ。 | Label技法が「対象の内容を知る前」を扱うのに対し、こちらには「選んだ文書の本文で、何をどう伝えるか」という実践がある。SERAで定めたNALの考え方を、文書の執筆にどう適用していたかも確認できる。[旧版のContext Shaping](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/operation/CONTEXT_SHAPING.md) |

この抽出では、**旧版の章名やフォルダ名だけで、現行の技法の境界を決めない**ことが大切だと捉えています。文書運用の実践は旧 `documentation/` の外にもあり、逆にその中には、現在のLabel技法や階層索引で既に引き受けている働きもあります。各候補について「誰が、どんな場面で、何を実現するために行っていたか」を旧文書に即して示せば、独立した開発技法にするか、既存技法の一部として引き継ぐかを判断できます。
~~~~

## 04　ユーザー　2026-12-05 19:23:13 JST

~~~~text
上記などではなく、例えばコミットのhashを記録していた覚えがある。　抽出するべきなのは、指向や考え方ではなくて、実際に何をやっていたかという具体的なものにして
~~~~

## 05　AI　2026-12-05 19:23:16 JST

~~~~text
旧版の本文と当時のファイルを照合し、コミットハッシュを「どこに、何の値として、いつ書いたか」を調べます。他の例も、具体的な操作と保存先を示せるものに絞ります。
~~~~

## 06　AI　2026-12-05 19:24:13 JST

~~~~text
覚えておられた**「文書にコミットハッシュを記録する」手順は、旧 `documentation-strategy` にありました。** 前の回答では「何のための運用か」まで抽象化して、実際に何を書き、何を実行していたかが抜けていました。

### 旧版が定めていた、コミットハッシュの記録と使い方

| 場面 | 具体的な操作 |
|---|---|
| 文書を更新する | プロジェクトが管理する文書の先頭のYAMLブロックで、`document_version` と `last_updated_date` を更新する。対応するコミットがまだ確定していればいない場合、`last_updated_commit` を空欄または `pending` にして、まず本文をコミットする。[旧版の文書ヘッダーと更新手順](https://github.com/Daiki-Yoshida/dev-artifacts/blob/396d0335e741da20b97e0158105cae00ee5944c7/artifacts/documentation-strategy/FILE_AND_STRUCTURE.md#commit-hash-two-phase-workflow) |
| ハッシュを記入する | `git rev-parse --short <対象コミット>` で短縮ハッシュを取得し、**文書自身のヘッダーと `documents/INDEX.md` の該当項目の両方**に書いて、別のコミットにする。記録する値は、文書が反映・確認したコードや本文の状態を指す。ハッシュを書き込んだ後続コミットを指すように値を更新する必要はない。[旧版の二段階コミット手順](https://github.com/Daiki-Yoshida/dev-artifacts/blob/396d0335e741da20b97e0158105cae00ee5944c7/artifacts/documentation-strategy/FILE_AND_STRUCTURE.md#commit-hash-two-phase-workflow) |
| 後で文書を使う | `git log --oneline <last_updated_commit>..HEAD -- <関連コードのパス>` を実行する。該当コミットがあれば差分を読み、文書の説明に影響するかを確かめる。本文が依然正しい場合も、確認した `HEAD` と日付を文書・索引に記録し、版をpatch更新する。[旧版の再確認・更新手順](https://github.com/Daiki-Yoshida/dev-artifacts/blob/396d0335e741da20b97e0158105cae00ee5944c7/artifacts/documentation-strategy/DOCUMENT_WORKFLOW.md#staleness-update-flow) |

つまり抽出したい具体物は、**「文書がどのコード状態まで確認済みかをハッシュで残し、次回はその地点から関連パスの変更を調べる」という一連の手順**です。旧リポジトリでは、ハッシュの自己参照を避けるよう配布手順を修正したコミットも確認できました。一方、配布文書に載る `abc1234` は記入例です。確認できたのは当時の配布仕様とその修正履歴までで、利用先で実値を記入した事例までは確認できていません。後の配布版では、この索引台帳は必須から外れています。[手順を修正したコミット](https://github.com/Daiki-Yoshida/dev-artifacts/commit/644ae83261858695d56a2eaae56d6d3ec5707a02)・[後の配布版](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/FORMAT_AND_GIT.md#git-is-the-history-mechanism)

同じ粒度で見ると、旧版には次の操作もあります。

- **索引の版を付ける。** `documents/INDEX.md` の先頭に `index_version` を置き、文書の追加・削除や案内先の変更ではminor、項目の誤記やメタデータの訂正ではpatchを上げる。索引自身は台帳の項目に含めない。[旧版の索引の版管理](https://github.com/Daiki-Yoshida/dev-artifacts/blob/396d0335e741da20b97e0158105cae00ee5944c7/artifacts/documentation-strategy/FILE_AND_STRUCTURE.md#indexmd-version-bumping)
- **索引の並行編集を統合する。** 台帳の項目をパス順に並べ、各作業者は担当文書の項目を更新する。別々の文書を追加して索引が競合したら、両方の項目を残してパス順に並べ直す。[旧版の索引競合の処理](https://github.com/Daiki-Yoshida/dev-artifacts/blob/396d0335e741da20b97e0158105cae00ee5944c7/artifacts/documentation-strategy/FILE_AND_STRUCTURE.md#10-multi-developer-indexmd-conflict-mitigation)

いずれも**旧版から抽出した手順で、現行AODへの採用は未決**です。
~~~~

## 07　ユーザー　2026-12-05 19:30:36 JST

~~~~text
AODはgit/githubに依存しているとしていいだろう。　gitは確定依存。 githubは場合によって　という扱い。　　そして適切にこのhash 管理や版管理や、索引管理等をまとめた　開発技法　を制定していきたい
~~~~
