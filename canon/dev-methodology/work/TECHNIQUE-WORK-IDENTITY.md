# WORK-IDENTITY技法

- updated_at: 2026-12-20-04-06-05

**Workは、主体がある欲求を満たすために引き受けた一連の活動を、開始から終了まで一つの仕事として扱う単位である。**

**Work Identityは、一件のWorkで引き受ける責務の境界を表す名前であり、`<work-type>/<work-name>` の形式で定める。**

SERAの「命名＝契約＝境界」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d1-2`）を仕事に適用する。仕事に名を与えることは、何をどこまで引き受けるかを定めることである。主体がWork Identityとその仕事の達成条件を定めたとき、一件のWorkが成立する。

| 問い | 回答例 |
| --- | --- |
| このWorkのWork Identityは何か | `feature/recommendation` |
| `feature/recommendation` では何をするか | 推薦アルゴリズムを開発する。 |

## Work Identityを定める

誰のどの欲求に応えるのか、どこまでを引き受けるのかを、その時点の主体のコンテキストに照らして確かめる。`<work-type>` に仕事の種類を、`<work-name>` にその種類の中で対象や範囲を識別できる名前を置く。種類と名前を組み合わせることで、仕事を種類ごとに整理でき、命名する際にも一件の境界を確かめやすくなる。種類を表す語はプロジェクトで定める。

誰でも、いつでもWorkを立てられる。共有先での操作は、各主体がプロジェクトから任された範囲で行う。専用Issueの操作を分担する手順はWORK-ISSUE技法（参照：`dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#issueの操作を分担する`）で定める。

AIが新しいWorkを立てる場合は、Work Identityと引き受けた達成条件を依頼者に伝える。

```ara-coordination
L1-Report
AIは自律的に実行し、結果を報告する。
```

ゲームでキャラクターの座標がずれたとする。プレイ中に見つけた現象を直したいなら、たとえば `fix/character-position` と名付け、その場面で座標のずれが解消することを達成条件とする。原因を調べた結果、共通の座標変換処理まで直すことになっても、それが引き受けた修正に必要なら同じWorkで扱える。

一方、主体が「同じ原因で影響を受ける場面を特定し、そこまで直したい」と考えているなら、たとえば `fix/coordinate-transform` と名付け、共通の座標変換処理に起因するずれを全対象で解消するところまで引き受けられる。最初に見つけた場面だけ直った時点で、こちらのWorkには影響範囲の確認が残る。同じ現象からどこまでを引き受けるかには複数の妥当な選択があり、適切な境界は主体の欲求と当時の事情によって決まる。

## 一件のWorkと複数のブランチ

たとえば、`feature/recommendation` で推薦アルゴリズムを開発する。候補の比較から、選んだ方式で計算した結果を利用者の画面で確認できるところまでを一件のWorkとして引き受ける。

| 作業 | リポジトリ | ブランチの例 |
| --- | --- | --- |
| 候補を実験し、結果を比較する | `backend` | `experiment/ranking` |
| 選んだ方式を実装する | `backend` | `feature/ranking-core` |
| 推薦結果をAPIで返す | `backend` | `feature/ranking-api` |
| 推薦結果を画面に表示する | `frontend` | `feature/recommendations` |

各ブランチでは、その段階や対象に関する変更を追う。実験用のブランチで比較を終えても、実装や画面での確認は同じWorkに残る。モノレポでこれらの変更を複数のブランチに分けた場合も、一件として引き受けた範囲は同じである。

一方、`research/recommendation` と名付けて推薦アルゴリズムの候補を調査・実験し、採否を判断できる比較結果を揃えるところまでを引き受けることもできる。このWorkは比較結果を示せば達成でき、実装は別のWorkとして引き受けられる。一件にまとめるかは、SCB哲学 D5.4「各階層自身の責務に立つ分割判断」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d5-4`）に従い、その仕事で引き受ける責務に照らして決める。

## 同じWorkを道具やリポジトリをまたいで識別する

調査や変更に着手するときは、その活動を既に引き受けているWorkがあるかを確かめる。該当するWorkがあれば、そのWork Identityに調査結果や変更、使用する資源を結び付ける。新たに仕事を引き受ける場合は、その責務に応じてWork Identityを定める。

ブランチ名はGVC-NAMING技法（参照：`dev-methodology/git-version-control/TECHNIQUE-GVC-NAMING.md#ブランチに名前を付ける`）に従って定める。参加リポジトリの識別名はプロジェクトの規約に従う。

推薦の例なら、実験と実装で使った各ブランチ、比較結果、検証した版を、共通のWork Identityである `feature/recommendation` から辿れるようにする。「Workを進め、終える」（参照：`dev-methodology/work/LIFECYCLE.md`）

作業中に当初の名と実際に引き受けたい責務との乖離が見えたら、その時点の主体がSERAに照らして対処を選ぶ。Workにおける乖離と再定義の例（参照：`dev-methodology/work/DIVERGENCE.md`）

## 同じWorkを改名する

同じ一件を新しい名前で続けるときは、変更後のWork Identityから、変更前に得た成果や根拠、引き続き使う資源を辿れるようにする。別のWorkに責務を渡す場合は、引受先の契約にその責務が含まれることを確かめる。責務の引継ぎ（参照：`dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える`）

1. **変更前の対応を確かめる。** 変更前の契約をGitで保全し、現在の作業文書、専用Issue、各リポジトリのブランチ・専用worktree、実行資源のうち、このWorkに属するものを特定する。移動先に別のWorkの文書や資源があれば、双方を区別できる名前と配置を確定してから移す。変更前の版の保全（参照：`dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#契約変更前の版を辿れるようにする`）
2. **文書と公布先を更新する。** `records/` を含む作業文書一式と対応する訳文を新しい配置に移し、Workの索引に現在の契約を示す。一覧のラベル、現行文書からの参照、移動した文書内のリンクを合わせて更新する。原記録には当時の表記を保つ。原記録の移管先は、Workを終えるときのWork Identityで決める。専用Issueを使っている場合は、同じIssueの本文に新しい名前と契約、作業文書の入口を反映する。本文の更新（参照：`dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#work-issueの本文を更新する`）
3. **作業先と資源を照合する。** 専用worktreeはプロジェクト所定の操作で新しい配置に移し、移動の前後でGitの登録先、ブランチ、作業中の変更を照合する。旧名で作った資源を引き続き使う場合は、その実際の識別名と用途を作業文書に記し、新しいWork Identityから利用時も撤去時も同じ対象を特定できることを確かめる。移行を保留した対象は現在の場所と残る作業を `STATE.md` に記す。専用worktreeの扱い（参照：`dev-methodology/work/WORKSPACE.md#専用worktreeを扱う場合`）・実行資源の照合（参照：`dev-methodology/work/RESOURCES.md#同じ対象を起動し検証し停止する`）

たとえば、座標ずれの修正範囲を広げ、同じWorkを `fix/character-position` から `fix/coordinate-transform` に改名したとする。旧名で作った検証DBに再現用のデータがあるなら、新しい名前で検証を再開したときにもそのDBを選べるようにし、終了時にはそのDBの引継ぎか撤去を確かめる。
