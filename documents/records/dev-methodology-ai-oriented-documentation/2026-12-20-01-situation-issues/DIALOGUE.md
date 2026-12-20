# Situationの正本とGitHub Issueによる公布・DevArtifactsへの導入

## 01　ユーザー　2026-12-20 09:50:06 JST

~~~~text
そしたら次にgithub を整理したい。　origin/main ではなく、　ブランチやIssueなどを
~~~~

## 02　AI（進捗）　2026-12-20 09:50:09 JST

~~~~text
`origin/main` は変更せず、GitHub上のブランチ・Issue・PRの現状を調べます。統合済みのものと、まだ変更や判断が残っているものを分けて整理します。
~~~~

## 03　AI（進捗）　2026-12-20 09:51:59 JST

~~~~text
`main` 以外のブランチは2本、OpenのIssueは7件、OpenのPRは0件です。旧再編ブランチには `main` にない231コミットがあり、過去のIssueからも参照されています。削除時の影響と、各Issueの完了状況を確認しています。
~~~~

## 04　ユーザー　2026-12-20 09:53:12 JST

~~~~text
旧restructureをarchive/branches/タグで保全して両ブランチを削除し、 #219・#221・#222・#223を旧作業として閉じ、未解決3件を残す
~~~~

## 05　AI（進捗）　2026-12-20 09:53:18 JST

~~~~text
旧 `restructure` の先端を `archive/branches/` タグで保全し、GitHub上で同じコミットを指すことを確認してから、指定の2ブランチを削除します。Issueは指定の4件だけを「今後実施しない」として閉じます。GitHub連携にはタグ作成とブランチ削除の機能がないため、この2操作にはGitを使います。
~~~~

## 06　AI　2026-12-20 09:54:20 JST

~~~~text
GitHubの整理が完了しました。

### ブランチ

| ブランチ | 処理 |
|---|---|
| `main` | 変更なし |
| `refactor/rebuild-dev-artifacts` | 削除済み |
| `refactor/dev-artifacts-restructure` | タグ保全後に削除済み |

旧再編の231コミットは[アーカイブタグ](https://github.com/Daiki-Yoshida/dev-artifacts/tree/archive/branches/refactor/dev-artifacts-restructure)から参照できます。

### Issue

旧作業の #219・#221・#222・#223 を `Not planned` でCloseしました。

**未解決の3件はOpenを維持しています。**

- [#202](https://github.com/Daiki-Yoshida/dev-artifacts/issues/202) — 既存recordsの保存品質監査
- [#216](https://github.com/Daiki-Yoshida/dev-artifacts/issues/216) — Work運用の錯綜に関するインシデント
- [#218](https://github.com/Daiki-Yoshida/dev-artifacts/issues/218) — AI協調に関するインシデント

GitHub上でブランチ1本、Open Issue 3件、Open PR 0件を確認しました。

なお、ローカルの開発ブランチとステージ済みの変更は維持しています。リモートの追跡先は削除済みです。
~~~~

## 07　ユーザー　2026-12-20 09:56:41 JST

~~~~text
残っている各Issueはどうするべき？
~~~~

## 08　AI（進捗）　2026-12-20 09:56:46 JST

~~~~text
残った3件について、Issueで何を解決しようとしていたかと、現行の方法論やSituationでどこまで扱えているかを照合します。今回は整理方針の提案までに留めます。
~~~~

## 09　AI　2026-12-20 09:57:21 JST

~~~~text
私の提案は、**3件とも最終的にはCloseし、現在も検討価値のある内容だけをAOD-SITUATION技法に基づいて管理する**ことです。

再構成によって、プロジェクトの現状や未解決事項を管理する場所が `documents/situations/` に整備されたためです。

| Issue | 推奨する対応 | 重要度案 |
|---|---|---|
| [#202](https://github.com/Daiki-Yoshida/dev-artifacts/issues/202) 旧recordsの品質監査 | そのままClose | — |
| [#216](https://github.com/Daiki-Yoshida/dev-artifacts/issues/216) Workの管理対象・権限の混同 | 既存Situationに統合後Close | 3 |
| [#218](https://github.com/Daiki-Yoshida/dev-artifacts/issues/218) 複数AIの協調におけるインシデント | 新規Situationを作成後Close | 3 |

## ① #202 — 旧recordsの品質監査

旧管理体系で保存された原記録について、出典や保存範囲、原文の欠落などを調査する計画です。

現状では、

- 旧管理体系の記録は `legacy-format/` として隔離されている
- 具体的な欠落が発覚しているわけではない
- 現行のAOD-RECORDS技法が制定されている

という状況です。

将来的に旧記録を利用する必要が生じた際に、その対象について精査すれば十分だと考えます。

**Situationへの移管も不要でしょう。**

## ② #216 — Workの管理対象・権限の混同

複数リポジトリにまたがる開発で、AIが以下を混同した事例です。

- Workドキュメントの管理元
- 実際に変更するリポジトリ
- ブランチとチェックアウトの状態
- commit・push・mergeの権限

旧版では対策が実装されましたが、独立したAIによる行動評価が未実施のため、意図的にOpenが維持されています。

これは現在のSituationである [Work targets and authority](documents/situations/discussion/work-targets-and-authority/SITUATION.md) とかなり重なります。

**既存Situationに具体的なインシデント事例と未検証事項を追加する**のが適切です。

## ③ #218 — 複数AIの協調におけるインシデント

これは比較的重要だと考えています。

実際に発生した問題は以下です。

- 実行中のAIに停止指示が届かなかった
- 事前に明示された再試行禁止条件に違反した
- GitHubへの新規コメント投稿時に既存コメントを上書きした
- 技術的なテスト成功と運用上の契約履行を区別する必要が生じた

現行のARA-AUTONOMYやARA-COORDINATIONで一部は対処できますが、**委任したAIの実行中に、その行動をどのように制御するか**という問題が残っています。

これは独立したSituationとして管理する価値があります。

仮に以下の命名を提案します。

```text
documents/situations/discussion/
└── delegated-ai-execution-control/
    ├── INDEX.md
    └── SITUATION.md
```

ARA方法論への追加技法が必要か、既存技法の改善で十分かは、後の議論で判断できます。

---

いずれも旧Issueの本文やコメントは原資料として維持し、Close理由は `Not planned` とするのが適切だと思います。

これでGitHub上のOpen Issueは0件になり、継続して管理するべき課題はリポジトリ側のSituationに集約できます。
~~~~

## 10　ユーザー　2026-12-20 09:57:56 JST

~~~~text
対応を行って
~~~~

## 11　AI（進捗）　2026-12-20 09:57:59 JST

~~~~text
#216 は既存のSituationに統合し、#218 は重要度3の新規Situationにします。記録と参照先を確認してから、#202 を含む3件を「今後実施しない」として閉じます。前回の `./tmp/` 整理でステージ済みの変更は分けて扱います。
~~~~

## 12　AI（進捗）　2026-12-20 09:58:45 JST

~~~~text
#216 には、Gitで状態を再現できたことと、独立したAIによる行動評価が未実施であることを分けて記録しました。#218 では、開始前に受け取っていた再試行禁止への違反と、実行中の停止指示が届かなかった問題を区別しています。日本語版にも反映し、索引から両方の本文を辿れるか確認します。
~~~~

## 13　AI　2026-12-20 09:59:57 JST

~~~~text
対応しました。GitHub上の**Open Issueは0件**になりました。

| Issue | 対応 |
|---|---|
| #202 | Close。旧recordsの監査は見送り |
| #216 | [作業対象の管理責務と操作権限](documents/ja/situations/discussion/work-targets-and-authority/SITUATION.md)に統合後、Close |
| #218 | [AIに委任した実行の制御](documents/ja/situations/discussion/delegated-ai-execution-control/SITUATION.md)を重要度3で新設後、Close |

3件とも `Not planned` で閉じ、原文とコメントは維持しています。

Situationは合計7件になりました。英語正本・日本語訳・索引の整合性も確認済みです。

`origin/main` は変更していません。今回の文書変更はローカルにあり、未コミットです。
~~~~

## 14　ユーザー　2026-12-20 10:02:25 JST

~~~~text
SITUATIONに関して、GitHubと連携させる子技法か、もしくはSITUATIONの技法を改善んしたいと思っている。どう思う？
~~~~

## 15　AI　2026-12-20 10:02:52 JST

~~~~text
かなり有用だと思います。今回のGitHub整理でも、AOD-SITUATION技法とGitHub Issueの関係が未定義であることが表面化しました。

ただし、まずは両者の存在理由から考えたいです。

## 1. SituationとGitHub Issueの関係

現在の定義に従えば、以下のように整理できます。

| | Situation | GitHub Issue |
|---|---|---|
| 主な責務 | プロジェクトが認識している状況の管理 | 状況の公布・共有・議論 |
| 管理場所 | Gitリポジトリ内 | GitHub上 |
| 情報構造 | AODに基づく構造化文書 | 本文・コメント・ラベル |
| 主な利点 | コンテキストの保全と再利用 | 発見性・通知・他の主体との連携 |

これは既存のWork方法論における、**Work DocumentsとWork Issueの関係にかなり近い**と考えています。

## 2. GitHubとの連携によって実現したいこと

連携には少なくとも三つの方向性が考えられます。

### A. Situationの公布

リポジトリ内で管理しているSituationをGitHub Issueとして公布する。

- GitHub上からも現在の課題を把握できる
- 他の開発者と議論できる
- GitHubの通知やラベルを利用できる

### B. GitHub IssueからSituationへの取り込み

今回実際に行った操作です。

- 外部から報告された不具合
- ユーザーからの開発要望
- GitHub上で発生した議論
- インシデントの報告

これらを必要に応じてSituationとして管理対象に加えます。

### C. SituationとGitHub Issueの継続的な連携

- Situationの変更に伴うIssue本文の更新
- Issue上の議論によって判明した情報のSituationへの反映
- Situationの管理終了に伴うIssueのClose
- Situationの統合・分割に伴うIssueの整理

ここまで行うのであれば、情報の二重管理や乖離への対処も必要になります。

## 3. 技法としてどこに配置するか

現時点では、**AOD-SITUATIONの子技法として独立させる**案を推奨します。

```text
AOD方法論
└── AOD-SITUATION技法
    └── AOD-ISSUE技法（仮称）
        └── 採用依存：GitHub
```

理由は、Situationの存在と管理はGitHubから独立して成立しており、GitHubを用いた公布や連携には固有の実行手順・依存・操作権限が発生するためです。

これはSERA哲学における分離圧としても十分な理由になり得ます。

## 4. 最初に議論したいこと

ただ、私としては先に一つ、根本的な欲求を確認したいです。

**GitHub上でも、現在存在するSituationを一覧できる状態にしたいのでしょうか。**

例えば、現在のdev-artifactsには7件のSituationがあります。

これらをすべてGitHub Issueとしても存在させ、GitHubを開くだけでプロジェクトの現状を把握できるようにしたいのか。

あるいは、Work Issueと同様に、外部への公布・通達が必要なSituationだけGitHub Issueとして存在させたいのか。

この違いによって、採用条件だけでなく、技法そのものの命名・契約・境界も変わってくると考えています。
~~~~

## 16　ユーザー　2026-12-20 11:04:49 JST

~~~~text
そこを悩んでいる。GitHubIssueに記述するのもいいけど、適切な管理からは外れる。SITUATIONにしたいけど、ブランチでずれそう。　なにがいいとおもう？
~~~~

## 17　AI　2026-12-20 11:05:22 JST

~~~~text
今回の問題は、**Situationがプロジェクト全体に帰属する情報である一方、Gitで管理するとブランチごとに異なる状態を持ってしまうこと**にあると思います。

これはSERA哲学に照らしても、管理したいまとまりと、実際の管理構造との間に乖離があるといえます。

例えば、以下の状況です。

```text
main
└── situations/
    ├── A
    └── B

feature/map-generation
└── situations/
    ├── A
    ├── B
    └── C  ← 新たに発見

feature/save-system
└── situations/
    ├── A
    └── B
```

Cがプロジェクト全体に影響する重大な問題だったとしても、別ブランチで開発している主体は認識できません。逆に、mainで解消されたAを、別ブランチでは未解決として認識し続ける可能性もあります。

## 考えられる管理方式

| 方式 | 構造化 | ブランチ間の共有 | 履歴保全 | 管理負荷 |
|---|---|---|---|---|
| 現行のSituation | ◎ | △ | ◎ | 低 |
| GitHub Issueに集約 | △ | ◎ | △ | 低 |
| SituationとIssueの同期 | ◎ | ◎ | ◎ | 高 |
| 特定ブランチにSituationを集約 | ◎ | ◎ | ◎ | 中 |
| 専用管理リポジトリに集約 | ◎ | ◎ | ◎ | 中〜高 |

この中で、私は **特定ブランチにSituationを集約する方式** に可能性を感じています。

## 提案：Situationの管理先を固定する

例えば、プロジェクトの基準ブランチを `main` とします。

```text
origin/main
└── documents/
    └── situations/       ← プロジェクト全体の現状

feature/map-generation
└── documents/
    └── works/
        └── feature/map-generation/

feature/save-system
└── documents/
    └── works/
        └── feature/save-system/
```

各ブランチで開発している主体は、プロジェクトの現状を把握するときに、基準ブランチのSituationを参照します。

Situationの作成・更新・削除についても、開発対象の変更とは独立して基準ブランチに反映します。

これは、以前のWork Documentsの管理先に関する議論とも共通しています。

ただし、チーム開発などでmainへの直接変更が許されない場合や、Situationの更新だけでPRを作成する煩雑さは残ります。専用の管理ブランチを設ける方法も考えられます。

## もう一つ考えたいこと

そもそも今回の問題は、**SITUATION固有の問題ではない可能性があります。**

- Work Documentsはどのブランチで管理するのか。
- Situationはどのブランチで管理するのか。
- プロジェクト全体の運用規則はどのブランチで管理するのか。
- 開発対象の仕様書は実装と同じブランチで管理するべきか。
- recordsはどこに集約するのか。

これらは、文書が何に帰属し、どの範囲の主体が同じ状態を共有するべきかという問題です。

| 文書の性質 | 管理先の候補 |
|---|---|
| 開発対象の特定の版に対応する仕様書 | 実装と同じブランチ |
| プロジェクト全体の現状 | 共通の管理先 |
| 特定のWorkに帰属するコンテキスト | Workの管理先 |
| プロジェクト共通の運用規則 | 共通の管理先 |

この観点から見ると、AOD方法論自体に、**文書の帰属と、管理先・参照先を定める技法**が必要なのかもしれません。

---

現時点で私が推奨するのは、以下の方向性です。

1. Situationは引き続きGit管理し、AODによる構造化と履歴保全を維持する。
2. プロジェクト全体で共有するSituationの管理先を一意に定める。
3. GitHub Issueは公布・通達・外部からの受付という責務で利用する。
4. 文書の管理先に関する問題を、AOD全体の問題として一度検討する。

特に4は先に議論する価値があると思います。

GitHub IssueとSituationを連携させたいという今回の欲求の根底には、**開発作業がブランチによって分離されていても、プロジェクト全体で共有するべき情報の管理は統一したい**という欲求があるのではないでしょうか。
~~~~

## 18　ユーザー　2026-12-20 11:09:32 JST

~~~~text
管理ルートリポジトリが採用されていればかなり解決できるんだけど
~~~~

## 19　AI（進捗）　2026-12-20 11:09:36 JST

~~~~text
管理ルートを採用した場合に何が解決し、どこにブランチ間のずれが残るか、PSMとWorkの現行規則に照らして確認します。
~~~~

## 20　AI　2026-12-20 11:10:03 JST

~~~~text
そうですね。しかも、現行の **PSM-ROOT技法とWork方法論の組み合わせで、既にかなり解決できる構造になっています。**

例えば、以下の構成です。

```text
game-project/                  # 管理ルートリポジトリ
├── documents/
│   ├── situations/
│   ├── works/
│   └── records/
├── backend/                   # コンポーネントリポジトリ
├── frontend/                  # コンポーネントリポジトリ
└── .worktrees/
    ├── feature/map-generation/
    │   ├── backend/
    │   └── frontend/
    └── feature/save-system/
        └── backend/
```

この構造なら、各コンポーネントがどのブランチで開発していようと、同じ管理ルートのSituationを参照・更新できます。

管理ルート自体の変更で専用worktreeを使用する場合も、プロジェクト共通のSituationは基準作業ツリーから管理できます。

## では、単一リポジトリの場合はどうするか

ここが重要だと思います。

実は、管理ルートとコンポーネントを分離していなくても、同様の構造を実現できます。

```text
game-project/                  # 基準作業ツリー（main）
├── documents/
│   ├── situations/
│   ├── works/
│   └── records/
├── src/
└── .worktrees/
    ├── feature/map-generation/
    │   └── implementation/
    └── feature/save-system/
        └── implementation/
```

各worktreeにも `documents/situations/` は存在しますが、プロジェクトの現状を把握・更新するときには、Project Root側を使用するという規則を設けられます。

実際、現行の[Work方法論の作業場所とリポジトリ](canon/dev-methodology/work/WORKSPACE.md)にも、単一リポジトリが管理用の役割を担えることは既に記載されています。

## ただし、これでも残る問題

- 複数の開発者がそれぞれ異なるマシンで開発している場合
- 管理ルート自体をブランチで並行開発している場合
- 基準ブランチへの変更権限が制限されている場合
- Situationの更新だけでcommit・push・PRが必要になる場合

GitHub Issueには、これらの問題を自然に解消できる利便性があります。

---

## 私が現時点で考えていること

少し方向性を変えて、**Situationの管理とGitHub Issueの利用を二つの独立した欲求として考えたい**です。

- Situationによって、プロジェクトの現状を構造化し、Git管理下で保全したい。
- GitHub Issueによって、ブランチや開発環境を横断して、現在の状況を容易に共有・認識したい。

この二つはどちらも正当な欲求です。

そしてSERA哲学に則れば、一つの実体が複数の責務から異なるまとまりとして認識されることも自然です。

そう考えると、**Situationを正本とし、GitHub Issueをその公布された実体として扱う**という構造は、やはり検討する価値が高いと思います。

ただ、二重管理による乖離をどう扱うか。その管理コストに見合う価値があるか。ここが次の重要な論点になりそうです。
~~~~

## 21　ユーザー　2026-12-20 11:10:51 JST

~~~~text
Situationを正本とし、GitHub Issueをその公布された実体として扱う。　そして管理ルートの構造はより積極的に採用して、管理ルートのmainを正本にする。　この流れで検討してみて
~~~~

## 22　AI（進捗）　2026-12-20 11:10:56 JST

~~~~text
管理ルートの `main` を正本にしたとき、Situationの更新からGitHub Issueでの公布までどう運用できるか、現行のPSM・Work・GVCの規則と照らして検討します。今回は提案までに留めます。
~~~~

## 23　AI　2026-12-20 11:11:51 JST

~~~~text
この方向性はかなり良いと思います。特に、管理ルートリポジトリを積極的に採用することで、Situation以外の管理上の問題も同時に改善できる可能性があります。

SERA哲学に則って、まず責務と境界を整理してみます。

# 1. 管理ルートリポジトリの位置づけ

現行のPSM-ROOT技法では、管理ルートリポジトリの主な採用理由は以下の二つです。

- プロジェクト共通の環境・契約を、製品の実装やリリースと独立して管理する。
- 人間やAIが一つの入口からプロジェクト全体を把握できるようにする。

ここにもう一つ、重要な採用理由があると考えます。

**開発対象の変更や分岐から独立して、プロジェクト自身の現状を一貫して管理したい。**

これはPSM方法論が掲げている自己包含という性質とも整合します。

```text
game-project/                       # Management Root Repository
├── documents/
│   ├── situations/                 # 現在認識している状況
│   ├── works/                      # 現在引き受けている仕事
│   ├── records/                    # プロジェクトの原記録
│   ├── glossary/
│   └── specifications/
├── scripts/
├── tests/
├── Makefile
├── compose.yaml
├── backend/                        # Component Repository
├── frontend/                       # Component Repository
└── .worktrees/
    ├── feature/map-generation/
    │   ├── backend/
    │   └── frontend/
    └── feature/save-system/
        └── backend/
```

この構造では、開発対象が複数のブランチに分岐していても、プロジェクト全体の現状は共通の管理ルートで維持できます。

# 2. Situationの正本を管理ルートのmainにする

ここで重要なのは、**Situationが何に帰属するか**です。

例えば、`feature/map-generation` ブランチで開発中に、既存のセーブ管理システムの不具合を発見したとします。

発見した場所はマップ生成の開発ブランチですが、その不具合はゲームプロジェクト全体が認識すべき状況です。

したがって、以下のように管理するのが自然です。

```text
Management Root Repository
└── main
    └── documents/situations/
        └── bug/save-data-corruption/
            ├── INDEX.md
            └── SITUATION.md

Backend Repository
├── main
├── feature/map-generation
└── feature/save-system
```

一方、特定の開発ブランチでしか発生していない問題もSituationになり得ます。その場合は、対象ブランチや発生条件をSituation本文に記述すればよいでしょう。

**状況が発生している範囲と、その状況を管理する場所は独立して定められます。**

### 採用したい規則案

- プロジェクト全体のSituationは、管理ルートリポジトリの `main` を正本とする。
- Situationの作成・変更・削除は、開発対象の変更と独立して正本に反映できるようにする。
- 各開発主体は、プロジェクトの現状を把握する際に正本の最新の共有状態を参照する。
- 管理ルート自身の開発ブランチに存在するSituationも、そのブランチ固有の文書変更として扱い、プロジェクトの現状を判断する際には正本を参照する。
- `main` への反映方法と権限は、プロジェクトの運用規則およびGVC方法論に従う。

管理ルートの `main` を正本にすることと、直接pushを許可することは別の契約として扱います。

# 3. GitHub IssueをSituationの公布された実体にする

ここはWork方法論と非常に美しく対応させられると思います。

| 責務 | Situation | Work |
|---|---|---|
| 何を表すか | 認識している状況 | 引き受けている仕事 |
| 識別 | Situation Identity | Work Identity |
| 記録・保全 | Situation Documents | Work Documents |
| 公布・通達 | Situation Issue | Work Issue |
| 管理終了 | Situationの撤去 | Workの終了 |
| 公布終了 | IssueのClose | IssueのClose |

名称は仮に **Situation Issue** とします。

GitHub上では以下のようになります。

```text
[SituationIssue] セーブデータが特定条件で破損する
[SituationIssue] マップ生成アルゴリズムの改善を検討する
[SituationIssue] Windows環境でのビルドが不安定

[WorkIssue] セーブデータの破損を修正する
[WorkIssue] マップ生成アルゴリズムを再設計する
```

GitHub Issueの一覧を見るだけで、プロジェクトが認識している状況と、実際に取り掛かっている仕事を区別できます。

## Situation Issueの本文案

```markdown
# セーブデータが特定条件で破損する

- Situation Identity: bug/save-data-corruption
- Importance: 4

## 概要

オートセーブ中にゲームを終了すると、
次回起動時にセーブデータを読み込めない場合がある。

## Situation

[Situation Documents](...)
```

詳細な発生条件、調査結果、根拠資料、関連するSituationなどは正本に集約します。

GitHub Issueには、公布するために必要な情報だけを記載します。

# 4. 正本と公布された実体の乖離

ここはSERA哲学の観点からも重要な部分です。

SituationとSituation Issueという二つの実体を設ける以上、乖離は発生し得ます。

そこで、情報の反映方向を明確にします。

```text
外部からの報告・議論・新しい発見
                │
                ▼
          主体による判断
                │
                ▼
     Situation Documents（正本）
                │
                │ 公布・更新
                ▼
          Situation Issue
```

GitHub Issueのコメントで新しい事実が判明した場合も、主体がその内容を判断してSituationに反映し、必要に応じて公布内容を更新します。

### 操作の対応関係

| Situationの操作 | Situation Issueの操作 |
|---|---|
| 新規制定 | 新規作成 |
| 公布内容の変更 | 本文更新 |
| 重要度変更 | 重要度更新 |
| Identity変更 | 対応するIssueの更新 |
| 統合・分割 | 対応関係の再整理 |
| 管理終了 | Close |

これなら正本を一意に保ちながら、GitHubの検索性・通知・一覧性を享受できます。

将来的にはDIM-PROCEDURE技法などと組み合わせて、公布や乖離の検出を自動化する余地もあります。

# 5. 管理ルートをどこまで積極的に採用するか

今回の議論を踏まえると、PSM-ROOT技法の採用条件を見直す価値があります。

現在は、管理ルートを設けたいという二つの欲求がともに存在する場合に採用する仕様案です。

これをもう少し積極的にしたいです。

例えば、以下のいずれかを求める場合です。

- 開発対象と開発基盤の独立した管理
- 複数の開発対象を包含する共通の入口
- 開発対象のブランチに依存しないプロジェクトの現状管理

特に三つ目が加わると、単一のゲームや単一のアプリケーションを開発する場合でも、管理ルートを採用する理由が強くなります。

一方、DevArtifacts自身のように、開発対象とプロジェクト管理文書を一つのリポジトリに収めたい場合もあります。その場合は、単一リポジトリの `main` が管理ルートの役割を兼ねる構成も成立します。

# 6. 方法論・技法への反映案

現時点では、以下の責務分担を推奨します。

```text
PSM方法論
└── PSM-ROOT技法
    └── 管理ルートの採用条件・構造・保守元

AOD方法論
└── AOD-SITUATION技法
    ├── Situationの正本・管理・参照
    └── AOD-ISSUE技法（仮）
        └── GitHub Issueへの公布・更新・終了

Work方法論
├── WORK-DOCUMENTS技法
│   └── 管理ルートとの関係を再確認
└── WORK-ISSUE技法
    └── Workの公布・通達

GVC方法論
└── 正本への変更反映・操作権限
```

ただし、AODは現在、全技法を無条件採用する方法論です。GitHubへの公布については、Work方法論と同様に、技法の採用と実際に公布する条件を整理する必要があります。

---

## 私が次に議論したい点

今回の方向性を踏まえると、次の二つが重要になります。

1. **PSM-ROOT技法を原則採用に近づけるか。**
2. **Situation Issueを、GitHubが利用可能かつ公布が許可されている場合に全件作成するか。**

個人的には、今回の欲求からすると、2は全件作成する方向にも十分な合理性があると感じています。

Work Issueは、個人的なWorkを外部に公布したくない場合があります。一方、Situation Issueには、プロジェクトが現在認識している状況を一覧できるという価値があります。公布する対象を個別に選別すると、その一覧性が損なわれます。

この性質の違いは、Work IssueとSituation Issueの採用条件に違いを設ける根拠になり得ると思います。
~~~~

## 24　ユーザー　2026-12-20 11:56:04 JST

~~~~text
2は全件作成で、ROOT技法の採用は、原則じゃなくていい。　このdev-artifacts とかは管理ルートいらないし。
~~~~

## 25　AI　2026-12-20 11:56:25 JST

~~~~text
承知しました。以下の方針で整理します。

## 1. PSM-ROOT技法の採用

管理ルートリポジトリを設けるかは、引き続きプロジェクトの欲求と責務の境界に基づいて判断します。

ただし、PSM-ROOT技法の採用理由に「開発対象の分岐から独立したプロジェクトの現状管理」を加える価値はあると思います。

## 2. Situationの正本

| プロジェクト構成 | Situationの正本 |
|---|---|
| 管理ルート構成 | 管理ルートリポジトリの `main` |
| 単一リポジトリ構成 | 当該リポジトリの `main` |

これにより、DevArtifacts自身にも管理ルートリポジトリを新設せずに適用できます。

## 3. Situation Issueの全件公布

GitHub Issueによる公布を採用しているプロジェクトでは、**すべてのSituationに対して、一件ずつSituation Issueを作成する**こととします。

```text
documents/situations/                 GitHub Issues
├── discussion/
│   ├── continuous-integration/    ←→ [SituationIssue] #230
│   └── pdi-design-for-change/    ←→ [SituationIssue] #231
└── bug/
    └── save-data-corruption/     ←→ [SituationIssue] #232
```

一件ごとに公布の要否を判断する必要はありません。GitHub Issueを利用できない場合や、プロジェクトとして公布が認められていない場合もSituation自体は維持します。

## 4. Work Issueとの違い

| | Situation Issue | Work Issue |
|---|---|---|
| 公布対象 | 認識している状況 | 引き受けた仕事 |
| 公布の要否 | プロジェクト単位で決定 | Work単位で決定 |
| 採用後の作成範囲 | 全件必須 | 公布が必要なWork |
| 対応関係 | 一対一 | 一対一 |

---

ここまで整理すると、次に決めるべきなのは、**SituationとSituation Issueの対応関係をどのように管理し、乖離に対処するか**だと思います。

特に、Issue番号を `SITUATION.md` に記載するか、GitHub側のSituation Identityだけで対応付けるかは検討したいです。

前者は双方向に辿れる利便性がありますが、Situation制定後にIssueを作成し、その番号をSituationに書き戻す二段階の更新が発生します。これは以前、AOD-VERSIONING技法でコミットハッシュの記載を検討した際にも直面した問題です。
~~~~

## 26　ユーザー　2026-12-20 11:57:15 JST

~~~~text
GithubIssueには内容を記録せず、SITUATIONのフォルダリンクだけにするのは？
~~~~

## 27　AI　2026-12-20 11:57:38 JST

~~~~text
かなり良いと思います。むしろ、その方が責務の境界が明確になります。

Situation Issueの存在理由を、**Situationの存在を公布し、その正本への到達手段を提供すること**と定義できます。

## 具体的な記述例

### GitHub Issueのタイトル

```text
[SituationIssue] セーブデータが特定条件で破損する
```

### GitHub Issueの本文

```markdown
[bug/save-data-corruption](https://github.com/example/game/tree/main/documents/situations/bug/save-data-corruption/)
```

これだけです。

タイトルがAOD-LABEL技法に近い役割を果たし、本文が正本への導線になります。

## この構造の利点

- Situationの内容を二重管理せずに済む。
- 詳細や重要度の変更に伴うIssueの更新が不要になる。
- GitHub上でSituationの存在を一覧・検索できる。
- AIはIssueのタイトルから必要なSituationを選択できる。
- GitHubのコメントや通知機能を利用できる。
- Situation側にIssue番号を記録する必要性も低くなる。

特に、**公布する情報量を最小限にすることで、乖離が発生し得る範囲そのものを狭められる**点が優秀です。SERA哲学とも整合します。

## 管理上必要な操作

| Situationの操作 | Situation Issueの操作 |
|---|---|
| 新規制定 | 新規作成 |
| 本文の更新 | 原則不要 |
| 重要度の変更 | 不要 |
| 公布名称の変更 | タイトル更新 |
| Identityの変更 | リンク更新 |
| 統合・分割 | 対応関係の再整理 |
| 管理終了 | Close |

一点だけ考慮したいのは、Situationの管理終了時です。

現行のAOD-SITUATION技法では、管理を終了したSituationのフォルダを削除します。そのため、`main` へのリンクが切れます。

これについては、**Close時に限って、削除直前のコミットを指定した固定リンクへ差し替える**と、過去のIssueからも当時のSituationを辿れます。

---

この構造なら、GitHub IssueとSituationの同期という複雑な仕組みもほとんど必要ありません。

- **Situation** — 状況の記録・管理・保全
- **Situation Issue** — 状況の存在の公布・案内・通達

この責務分担を採用したいです。
~~~~

## 28　ユーザー　2026-12-20 11:59:37 JST

~~~~text
これで整理して
~~~~

## 29　AI（進捗）　2026-12-20 11:59:43 JST

~~~~text
合意した内容を、AOD-SITUATION本体とGitHubへの公布を扱う子技法に分けて整えます。PSM-ROOTの採用条件は維持し、単一リポジトリでも正本を特定できる形にします。配布物の更新規則も確認します。
~~~~

## 30　AI（進捗）　2026-12-20 12:00:29 JST

~~~~text
正本の所在をAOD-SITUATIONに明記しました。AODの全技法を採用する原則は維持し、GitHub Issueで公布するかはプロジェクト単位で決め、使う場合は全件を対象にします。続いて、改名や管理終了でリンクが切れないよう、子技法に手順をまとめます。
~~~~

## 31　AI　2026-12-20 12:02:21 JST

~~~~text
リポジトリを整理しました。`canon/` と配布用の `artifacts/` の両方に反映しています。

## 変更した技法

- [AOD-SITUATION技法](canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md) — 管理ルート構成・単一リポジトリ構成ともに、正本を管理するリポジトリの `main` を参照する規則を追加。
- [AOD-ISSUE技法](canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-ISSUE.md) — AOD-SITUATIONの子技法として新設。
- [PSM-ROOT技法](canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-ROOT.md) — Situationを独立して管理する構成例を追加。採用条件は維持。

## AOD-ISSUE技法の仕様

| 項目 | 規則 |
|---|---|
| 公布の採否 | プロジェクト単位 |
| 公布対象 | 採用時は全件必須 |
| 対応関係 | 一件のSituationに一つのIssue |
| タイトル | `[SituationIssue]` 接頭辞と名称 |
| 本文 | Situationのフォルダリンクのみ |
| 詳細・重要度の更新 | 正本のみ更新 |
| 管理終了 | 最終版への固定リンクに変更してClose |
| AIによるIssue操作 | WORK-ISSUEに合わせてL3 |

配布テストと文書間の参照確認は通過しています。

現時点では未コミットです。DevArtifacts自身へのSituation Issueの導入・作成もまだ行っていません。
~~~~

## 32　ユーザー　2026-12-20 12:28:18 JST

~~~~text
DevArtifacts自身へのSituation Issueの導入を行って
~~~~

## 33　AI（進捗）　2026-12-20 12:28:25 JST

~~~~text
DevArtifactsの自己適用規則にSituation Issueの運用を追加します。まず共有先の `main` とローカルのSituationを照合し、GitHub上で正本を開けるものから、重複を避けて公布します。
~~~~

## 34　AI（進捗）　2026-12-20 12:29:19 JST

~~~~text
`main` にある6件は、すべてGitHub上でフォルダ内の `INDEX.md` と `SITUATION.md` を確認できました。既存のOpen Issueは0件です。この6件を日本語のタイトルと正本へのリンク1本で公布します。
~~~~

## 35　AI（進捗）　2026-12-20 12:30:09 JST

~~~~text
[GitHubの #230〜#235](https://github.com/Daiki-Yoshida/dev-artifacts/issues) を作成し、6件すべてのタイトルとリンクが正本に一対一で対応することを確認しました。自己適用規則の日本語版と英語版、配布テストも確認済みです。7件目は `main` にフォルダがないため、リンク切れを避けて保留しています。
~~~~

## 36　AI　2026-12-20 12:30:35 JST

~~~~text
DevArtifactsにSituation Issueを導入しました。

[自己適用規則](documents/ja/SELF-APPLICATION.md)にも、全件公布と日本語タイトルの採用を明記しました。

### 作成済みのSituation Issue

| Issue | 内容 |
|---|---|
| [#230](https://github.com/Daiki-Yoshida/dev-artifacts/issues/230) | Workの作業対象と操作権限 |
| [#231](https://github.com/Daiki-Yoshida/dev-artifacts/issues/231) | PDIの拡張性・変更容易性・保守性 |
| [#232](https://github.com/Daiki-Yoshida/dev-artifacts/issues/232) | DIMの継続的インテグレーション |
| [#233](https://github.com/Daiki-Yoshida/dev-artifacts/issues/233) | GitHub Issueを使えない場合のWorkの公布 |
| [#234](https://github.com/Daiki-Yoshida/dev-artifacts/issues/234) | 各方法論固有の変更・移行手順 |
| [#235](https://github.com/Daiki-Yoshida/dev-artifacts/issues/235) | 問題発生時の診断・復旧 |

全件、本文は正本へのフォルダリンク一つだけです。

**残り1件**の「AIに委任した実行の制御」は、まだローカルにしか存在しないため、`main` への反映後に公布します。

今回の文書変更は未コミットで、既存のステージ済み変更も維持しています。
~~~~

## 37　ユーザー　2026-12-20 12:45:01 JST

~~~~text
コミット・push する。records に記録もして
~~~~
