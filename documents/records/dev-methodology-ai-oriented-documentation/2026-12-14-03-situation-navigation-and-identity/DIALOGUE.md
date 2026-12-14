# AOD-SITUATIONの案内・認識・保守とSituation Identityをめぐる対話

## 01　ユーザー　2026-12-14 18:09:54 JST

~~~~text
SITUATIONの議論に戻れそう？
~~~~

## 02　AI（進捗）　2026-12-14 18:09:57 JST

~~~~text
AOD-SITUATIONの現行本文と、このリポジトリでの運用状況を照らし合わせて、前回の合意と議論の再開地点を確認します。
~~~~

## 03　AI　2026-12-14 18:10:11 JST

~~~~text
はい。AOD-SITUATION技法の議論に戻れます。

## 現在の決定事項

[TECHNIQUE-AOD-SITUATION.md](canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md) に以下が反映されています。

| 項目 | 決定内容 |
|---|---|
| 存在理由 | プロジェクトで継続して把握する価値のある状況を管理する |
| 識別 | `<situation-type>/<situation-name>` |
| 分類 | 基本7分類。該当しない場合のみ独自追加 |
| 重要度 | 5段階＋`unknown`。Labelと本文の両方に記載 |
| 優先度 | 各主体が判断する |
| 状態管理 | 存在していること自体が管理中を表す |
| 再構成 | 改名・再分類・統合・分割が可能 |
| 終了 | 必要な情報を引き継ぎ、削除。履歴はGitで管理 |
| 発見・参照 | 初回のプロジェクト把握時や次の活動が不明な場合に全件のLabelを確認 |
| 制定権限 | 将来のAIの思考に関する方法論で扱う |

DevArtifacts自身にも適用済みで、現在は[7件のSituation](documents/situations/INDEX.md)を管理しています。

## 議論の再開地点

前回は④の**Situationの発見・参照方法**まで合意・反映し、さらなる精査に入るところでリポジトリ構造の整理に移りました。

ここからは、実際にDevArtifactsで運用した結果も踏まえて、AOD-SITUATION技法に残る不足・矛盾・改善点を改めて調査するところから再開するのがよいと思います。
~~~~

## 04　ユーザー　2026-12-14 18:22:37 JST

~~~~text
一旦recordsさっきの./documents/ の整理のところの records の記録とpush をしてからSITUATIONの議論にもどろうか
~~~~

## 05　AI（進捗）　2026-12-14 18:22:40 JST

~~~~text
`documents/` の再編をどのスレッドに収録するか確認し、会話の原文と変更内容を辿れる形で記録します。コミットとpushを確認してから、AOD-SITUATIONの議論に戻ります。
~~~~

## 06　AI（進捗）　2026-12-14 18:24:00 JST

~~~~text
今回の議論は、CANONの置き場所とプロジェクト文書全体の構成にまたがるので、`repository-structure` というスレッドを新設します。最初の問題提起からpush完了報告までの29発言を、言い直しや移動範囲の確認も含めて収録します。
~~~~

## 07　AI（進捗）　2026-12-14 18:24:45 JST

~~~~text
29発言を会話履歴と照合し、欠落や置換がないことを確認しました。再編前に挙がっていたSITUATIONの論点も確認できました。push後は、最初の論点だった「開発によって既存のSituationに影響が出たことに、どう気づくか」に戻ります。
~~~~

## 08　AI　2026-12-14 18:25:01 JST

~~~~text
`documents/` の再編に関する記録とpushが完了しました。

- [repository-structure スレッド](documents/records/repository-structure/INDEX.md) を新設
- [対話原文](documents/records/repository-structure/2026-12-14-01-canon-and-project-documents/DIALOGUE.md) 29発言を収録・照合済み
- コミット [349766a](https://github.com/Daiki-Yoshida/dev-artifacts/commit/349766a4c859c4f72b5ab89960c2d4dc385c204e)
- リモートへの反映確認済み

---

## AOD-SITUATION技法の議論に戻りましょう

リポジトリ再編前に挙がっていた未検討の論点は、以下の3点です。

1. **既存Situationの更新の必要性をどう認識するか**
2. Situation同士の関係をどう管理するか
3. SituationのLabelにどこまで情報を含めるか

まず①から進めたいと思います。

例えば、現在ある `discussion/sipm-adoption` は、SIPMの採用条件が未決であることを管理しています。

今後、SIPMの採用条件を決定してCANONを更新した際、このSituationの存在を忘れていれば、CANONでは決定済み、Situationでは未決という乖離が発生します。

現行のAOD-SITUATION技法では、状況が変化した際の更新方法は定義されています。

一方で、**開発によって既存Situationに影響が生じたことを、主体が認識するための仕組み**には改善の余地があります。

ここを議論していきたいです。
~~~~

## 09　ユーザー　2026-12-14 18:27:13 JST

~~~~text
これ、1~3って別々の議論にみえて　その実各SITUATIONを　低認識コストでどのように把握するかという事に集約しそうな気がする。　1は結局各既存SITUATIONを把握しないとダメだし、　それぞれの関係管理はその各SITUATIONの管理と整理で対応したいし、　Labelにどこまで情報を含めるかという事も各SITUATIONの整理につながる。
~~~~

## 10　AI　2026-12-14 18:27:32 JST

~~~~text
私も、その捉え方が適切だと思います。むしろ、①〜③は共通の欲求から派生している問題として扱った方がよさそうです。

## AOD-SITUATION技法における根本的な欲求

**プロジェクトに存在する各Situationを、主体が低い認識コストで把握し、現在の活動との関係を認識できるようにしたい。**

この欲求から考え直すと、先ほどの3点は次のように整理できます。

| 論点 | 根底にある問題 |
|---|---|
| ① 更新の必要性の認識 | 現在の活動に関係するSituationの存在を把握できていない |
| ② Situation同士の関係 | 複数のSituationに共通する対象や関連性を把握しづらい |
| ③ Labelの情報量 | Situationの内容や関係性を把握するための認識コストが高い |

そして、これはSERA哲学における主体の認識とコンテキストの問題でもあると思います。

## 現状の構造が抱える問題

現在はSituation Typeによって分類しています。

```text
situations/
├── discussion/
│   ├── sipm-adoption/
│   ├── sipm-execution-environment/
│   └── sipm-project-commands/
├── bug/
├── divergence/
├── constraint/
└── request/
```

この構造は、**状況の性質**による整理には適しています。

しかし、例えばSIPM方法論について議論する主体が把握したいのは、SIPMに関係するSituationの集合です。

SIPMに関するSituationが `discussion/`、`divergence/`、`request/` に分散していた場合、現状では各Typeの索引を横断して確認する必要があります。

つまり、現状はSituationを分類・保管する構造はありますが、**主体が持っているコンテキストから、関連するSituationを効率よく把握する仕組み**には改善の余地があります。

## ここから検討したいこと

私は、次の三つの認識コストを考慮したいです。

- **存在の認識コスト** — どのようなSituationが存在するか。
- **関連性の認識コスト** — 現在の活動や他のSituationと、どのように関係するか。
- **内容の認識コスト** — そのSituationで何が起きていて、現在どうなっているか。

さらに、これらの認識コストを下げるために、文書の更新・管理コストが過度に増大することも避けたいです。

タグ、逆引き索引、階層構造、Labelの拡張などは、その欲求を実現するための具体的な手段として検討できます。

まずは①〜③を統合して、**「Situationの整理と低認識コストでの把握をどのように実現するか」**という一つの論点として議論するのがよいと思います。
~~~~

## 11　ユーザー　2026-12-14 18:30:04 JST

~~~~text
現在、 ./situations/INDEX.md は各typeごとの説明列挙になっていて、　各typeごとのフォルダ/INDEX.md に実際のSITUATIONの説明が記述されていると思うけど、これをやめるべきかも。　　./situations/INDEX.md に直接各SITUATIONの説明を記述するべきではないだろうか
~~~~

## 12　AI（進捗）　2026-12-14 18:30:08 JST

~~~~text
現行の `documents/situations/` とAODの索引規則を照らし合わせて、全件のLabelを入口に集める場合に、何が読みやすくなり、どの規則に影響するかを確認します。
~~~~

## 13　AI　2026-12-14 18:30:28 JST

~~~~text
私も、**`situations/INDEX.md` に全SituationのLabelを直接記述する方が、AOD-SITUATION技法の存在理由に適している**と考えます。

## 現状の構造の問題

現在の構造は、AOD-NAVIGATION技法の「各索引は直下の対象を案内する」という規則に従っています。

しかし、Situationの場合、主体は自分の活動に関係するSituationがどのTypeに属しているかを、事前に把握できるとは限りません。

例えば、SIPM方法論を整備するとき、関係するSituationが `discussion`、`request`、`constraint` のどこに存在するかは分かりません。

結局、全Typeの索引を確認する必要が生じます。

## 提案する構造

フォルダによるType分類は維持し、Labelの管理場所を集約します。

```text
documents/situations/
├── INDEX.md
├── discussion/
│   ├── sipm-adoption/
│   │   ├── INDEX.md
│   │   └── SITUATION.md
│   └── sipm-project-commands/
│       ├── INDEX.md
│       └── SITUATION.md
└── request/
    └── ai-reasoning-methodology/
        ├── INDEX.md
        └── SITUATION.md
```

### situations/INDEX.md の記述例

```markdown
# Project Situations

- updated_at: 2026-12-14-18-30-00

## Discussion

- [SIPM adoption scope](discussion/sipm-adoption/INDEX.md) — [4] Which projects must adopt SIPM remains undecided.
- [SIPM project commands](discussion/sipm-project-commands/INDEX.md) — [4] The responsibilities of Make, scripts and CI remain undecided.

## Request

- [AI reasoning methodology](request/ai-reasoning-methodology/INDEX.md) — [3] The author wants to define when AI may establish Situations independently.
```

これによって、主体は一つのファイルを取得するだけで、現在管理されている全Situationの存在・重要度・概要を把握できます。

## AOD-NAVIGATION技法との整合性

ここは検討が必要です。

現行のAOD-NAVIGATION技法では、Typeフォルダにも `INDEX.md` を配置することになります。

今回の案を採用するなら、私は **Situation Typeのフォルダを分類のための階層として扱い、`situations/INDEX.md` が一件ごとの案内を担う**ようにしたいです。

Typeごとの索引にも同じLabelを記述すると、二重管理が発生するため廃止します。

## 残る懸念

当然、Situationが100件、500件と増えた場合には、`situations/INDEX.md` 自体の肥大化が懸念されます。

ただし、もともと全SituationのLabelを把握するという目的がある以上、Typeごとにファイルを分割しても、全件把握時のコンテキスト消費量はほとんど改善されません。

むしろ、ここから考えるべきなのは、**一件のSituationをどれだけ少ない情報量で、かつ適切に認識できるようにするか**だと思います。

これは先ほどの①〜③を統合した議論にも直結します。
~~~~

## 14　ユーザー　2026-12-14 18:32:14 JST

~~~~text
まず、　AOD-NAVIGATION技法との整合性　なんだけど、　思ったけどこれって ./works/ にも適用した方がいいよな。　今は無条件に階層に必ず一つINDEX.md みたいにしているけど　ここから見直すべきかもしれない。　　　次に、situation が増えたときの対処なんだけど、　そもそも100、500と問題を放置するなって話ではある。　定期的に精査して纏められそうなものはまとめたり片付けたりするべきだろうしね。
~~~~

## 15　AI（進捗）　2026-12-14 18:32:18 JST

~~~~text
`documents/works/` の実際の索引と、WORK方法論が各階層に求めている役割を確認します。Situationと共通化できる部分と、件数が増えたときにそれぞれで考える部分を分けて整理します。
~~~~

## 16　AI　2026-12-14 18:32:43 JST

~~~~text
これはAOD-SITUATION技法に限定せず、**AOD-NAVIGATION技法そのものの規則を見直すべき議論**だと思います。

現状の `documents/works/` を確認しましたが、まさに同じ問題があります。

## 1. AOD-NAVIGATION技法の見直し

現状は以下の構造です。

```text
works/
├── INDEX.md
└── refactor/
    ├── INDEX.md
    └── rebuild-dev-artifacts/
        ├── INDEX.md
        ├── STATE.md
        ├── context/
        └── records/
```

ここで、`refactor/INDEX.md` が担っている責務は、配下のWorkの列挙だけです。

一方、`rebuild-dev-artifacts/INDEX.md` はWork Identityや目的、達成条件などを提示するという独自の責務を持っています。

この違いが重要だと思います。

### AOD-NAVIGATIONの規則案

> 文書群において、情報のまとまりへの入口を担うフォルダに `INDEX.md` を配置する。
>
> 分類・整理のために設けられた中間階層については、その階層に独立した入口を設ける必要がなければ、上位の索引から配下の対象を直接案内する。

この規則であれば、以下のように構成できます。

```text
documents/
├── works/
│   ├── INDEX.md
│   ├── feature/
│   │   ├── recommendation/
│   │   │   └── INDEX.md
│   │   └── save-system/
│   │       └── INDEX.md
│   └── refactor/
│       └── rebuild-dev-artifacts/
│           └── INDEX.md
│
└── situations/
    ├── INDEX.md
    ├── discussion/
    │   └── sipm-adoption/
    │       └── INDEX.md
    └── request/
        └── ai-reasoning-methodology/
            └── INDEX.md
```

`works/INDEX.md` と `situations/INDEX.md` は、それぞれ管理している各対象のLabelを直接保持します。

これならAOD-NAVIGATIONの共通規則として成立し、個別技法ごとに例外を設ける必要もありません。

SERA哲学に照らしても、物理的なフォルダ階層と、主体が情報を認識するための階層は、それぞれの責務に応じて設計できるはずです。

## 2. Situationが増加した場合の対処

こちらも重要な指摘だと思います。

Situationは、その存在自体が現在も管理対象であることを表しています。

したがって、Situationが大量に蓄積された場合には、その管理対象自体の妥当性を再確認する必要があります。

### AOD-SITUATION技法への追加規則案

**Situationを定期的に精査・整理する。**

- 現在も継続して把握する価値があるか。
- 既に解消され、管理を終了できるものがないか。
- 認識の深化によって統合できるSituationがないか。
- 現在の実体や契約と記述が乖離していないか。
- 重要度や分類、Situation Identityが現在も適切か。

もちろん、100件のSituationが実際に管理する価値を持つプロジェクトもあり得るため、件数による上限は設けなくてよいと思います。

また、精査の頻度についても、現段階では一律に定める必要性を感じません。

---

## 今回の議論で見えてきた二つの責務

| 技法 | 担う責務 |
|---|---|
| AOD-NAVIGATION | 情報の構造と、主体が情報を把握するための入口を適切に整備する |
| AOD-SITUATION | 現在管理する価値のある状況の集合を、継続的に適切な状態に保つ |

特に後者は、先ほどの「既存Situationの更新をどう認識するか」という問題への対処にもなります。

まずは上位の共通規則である **AOD-NAVIGATION技法の `INDEX.md` の配置条件と案内範囲**から詰めるのがよいと思います。
~~~~

## 17　ユーザー　2026-12-14 18:34:55 JST

~~~~text
AOD-NAVIGATION技法の INDEX.md の配置条件と案内範囲から詰めようか。　　要はこれってナビゲーションなんだよね。　今の works/ とか situations/ とかは中間のtype分類フォルダ階層のところはナビゲーションを飛ばしても問題ないことは結構分かりやすいと思っている。　INDEX.md で適切に記述方法を定義してやって、　これ以下がfeaature/、これ以下がrefactor/ みたいな感じの見出しとか構造記述することもできるしね
~~~~

## 18　AI　2026-12-14 18:35:20 JST

~~~~text
そうですね。AOD-NAVIGATION技法の存在理由に立ち返ると、**`INDEX.md` はファイルシステムの構造を再現するためのものではなく、主体が適切に情報を認識し、辿るためのもの**です。

そのため、物理的なフォルダ階層とナビゲーション上の階層が一致する必要はありません。

## 1. INDEX.md の配置条件

以下のような規則を提案します。

- 文書群の入口には `INDEX.md` を配置する。
- 配下に独立した情報のまとまりが存在し、そのまとまりへの案内が必要な場合は、そこに `INDEX.md` を配置する。
- 分類や整理を目的とした中間階層は、上位の `INDEX.md` で適切に案内できる場合、配置を省略できる。
- 具体的な配置の判断はSERA開発哲学に従う。

## 2. INDEX.md の案内範囲

ここは比較的明確に規則化できそうです。

**各INDEX.mdは、自身の配下から、次のINDEX.mdが存在する階層までを案内範囲とする。**

例えば、以下の構造を考えます。

```text
works/
├── INDEX.md
├── feature/
│   ├── recommendation/
│   │   ├── INDEX.md
│   │   ├── STATE.md
│   │   └── context/
│   │       └── INDEX.md
│   └── save-system/
│       └── INDEX.md
└── refactor/
    └── authentication/
        └── INDEX.md
```

`works/INDEX.md` の案内範囲は以下になります。

```text
works/
├── INDEX.md                     ← 自身
├── feature/
│   ├── recommendation/
│   │   └── INDEX.md             ← 案内対象
│   └── save-system/
│       └── INDEX.md             ← 案内対象
└── refactor/
    └── authentication/
        └── INDEX.md             ← 案内対象
```

`recommendation/` 内部の `STATE.md` や `context/` の案内は、`recommendation/INDEX.md` が引き受けます。

これによって、案内範囲の重複や欠落も防ぎやすくなります。

## 3. INDEX.md の記述方法

中間階層を省略する場合は、その分類や構造をMarkdownの見出しで表現します。

### works/INDEX.md の例

```markdown
# Project Works

- updated_at: 2026-12-14-18-30-00

## feature/

- [Recommendation](feature/recommendation/INDEX.md) — Development of the recommendation algorithm.
- [Save system](feature/save-system/INDEX.md) — Implementation of the save data management system.

## refactor/

- [Authentication](refactor/authentication/INDEX.md) — Restructuring the authentication system.
```

### situations/INDEX.md の例

```markdown
# Project Situations

- updated_at: 2026-12-14-18-30-00

## discussion/

- [SIPM adoption](discussion/sipm-adoption/INDEX.md) — [4] SIPM adoption conditions remain undecided.
- [SIPM project commands](discussion/sipm-project-commands/INDEX.md) — [4] Responsibilities of Make, scripts and CI remain undecided.

## request/

- [AI reasoning methodology](request/ai-reasoning-methodology/INDEX.md) — [3] A methodology for delegated AI decisions is requested.
```

複数の中間階層を省略する場合も、見出しの深さによって階層構造を表現できます。

## 4. INDEX.md 自体が肥大化した場合

ナビゲーションとしての責務を十分に果たせなくなった場合、そこで改めて `INDEX.md` の配置と案内範囲を再構成します。

例えば、当初は `works/INDEX.md` に集約していたものを、必要に応じて `works/feature/INDEX.md` として独立させることもできます。

独立させた場合、上位の索引は新しい索引へのLabelのみを保持し、配下の案内を委譲します。

---

今回の設計で特に重要だと思うのは、以下の二点です。

- **フォルダ構造は、情報をどのように分類・管理するかを表す。**
- **ナビゲーション構造は、主体にどの単位で情報を提示し、認識させるかを表す。**

この二つを独立して設計できるようにすることが、今回のAOD-NAVIGATION技法の改善の本質だと思います。
~~~~

## 19　ユーザー　2026-12-14 18:35:50 JST

~~~~text
いいと思う。　追記するとしたら、　feature/ とかは相対パスで　./feature/ の方がいいかな？　どうだろうか
~~~~

## 20　AI　2026-12-14 18:36:01 JST

~~~~text
私は **`./feature/` の方が良い**と思います。

AOD-NAVIGATION技法における `INDEX.md` の見出しとして使う場合、以下の違いがあります。

| 表記 | 読み手に伝わる情報 |
|---|---|
| `Feature` | 意味上の分類 |
| `feature/` | フォルダによる分類 |
| `./feature/` | 当該INDEX.mdの配置場所を基準としたフォルダによる分類 |

特に今回のように物理的な階層とナビゲーションの階層を分離する場合、物理的な位置関係を明示する価値があります。

## 記述規則案

物理的なフォルダ階層を見出しで表現する場合、`INDEX.md` の配置ディレクトリを基準とした `./` 始まりの相対パスを使用する。

```markdown
# Project Works

- updated_at: 2026-12-14-18-30-00

## ./feature/

- [Recommendation](./feature/recommendation/INDEX.md) — Development of the recommendation algorithm.

## ./refactor/

- [Authentication](./refactor/authentication/INDEX.md) — Restructuring the authentication system.
```

複数階層の場合も、基準点を統一します。

```markdown
## ./feature/

### ./feature/backend/

### ./feature/frontend/
```

また、これを採用するなら、**AOD-LABEL技法におけるリンク先の相対パス表記も `./` 始まりに統一する**ことを検討してよいと思います。

見出しとリンク先で同じ表記体系を使用できるため、AIにとっても構造を認識しやすくなります。
~~~~

## 21　ユーザー　2026-12-14 18:36:27 JST

~~~~text
ナビゲーションだしそうしようか。この検討は採用する
~~~~

## 22　AI（進捗）　2026-12-14 18:36:31 JST

~~~~text
採用内容をAOD-NAVIGATIONとAOD-LABELの本文に反映します。`works/` と `situations/` ではType別の案内を入口に集約し、リンクと日本語版も合わせて確認します。
~~~~

## 23　AI（進捗）　2026-12-14 18:37:19 JST

~~~~text
`works/refactor/INDEX.md` とSituationのType別索引は、配下の項目を列挙する役割だけでした。一件ごとの索引は残します。`./` は索引と同じ場所・配下へのLabelに使い、日本語版から原記録へ戻る `../` や、CANON本文の参照形式は維持します。
~~~~

## 24　AI（進捗）　2026-12-14 18:38:47 JST

~~~~text
AODの共通規則には、各索引が枝ごとに次の `INDEX.md` までを案内することと、見出しが深くなってもパスの起点を変えないことを入れました。現行の索引にも `./` を反映し、`records/` では記録者が作成した案内と収録時の原資料を区別して確認します。
~~~~

## 25　AI　2026-12-14 18:39:41 JST

~~~~text
正式採用し、リポジトリにも反映しました。

### AODの規則変更

- [AOD-NAVIGATION](canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md) — 中間階層の索引を省略可能にし、次の索引までを案内範囲とする。
- [AOD-LABEL](canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-LABEL.md) — 同一階層・配下への相対リンクを `./` 始まりに統一する。
- フォルダを表す見出しは `## ./feature/` の形式に統一する。

### DevArtifacts自身への適用

- [works/INDEX.md](documents/works/INDEX.md) に各WorkのLabelを集約。
- [situations/INDEX.md](documents/situations/INDEX.md) に全7件のSituationのLabelを集約。
- Type別の中間索引を廃止。
- CANON・プロジェクト文書・日本語版・原記録の管理用索引にも新しい表記規則を適用。

原記録そのものとレガシー領域は変更していません。

全408文書、1,380件の内部参照を検証し、問題ありませんでした。

未コミットです。次はAOD-SITUATION技法における定期的な精査・整理について議論できます。
~~~~

## 26　ユーザー　2026-12-14 19:02:33 JST

~~~~text
開発の大体の流れを想定したいんだけど　まずノーコンテキストの場合、　./works/ は現在何をやっているかを表す場所。 ./situations/ は現在何を認識しているかを表せる場所になりそうだと思わない？　　./works/ は現在進行形で取り掛かっているもの。　./situations/ は未来で取り掛かるべきもの
~~~~

## 27　AI　2026-12-14 19:02:56 JST

~~~~text
はい。これはかなり重要な整理だと思います。

開発主体がノーコンテキストでプロジェクトに参加した場合、まず把握したいのは**プロジェクトの現在地**です。

その現在地を、WorkとSituationという二つの異なる側面から把握できるようになります。

| | Work | Situation |
|---|---|---|
| 表すもの | 現在、何に取り組んでいるか | 現在、何を認識しているか |
| 管理対象 | 引き受けた仕事 | 継続して把握する価値のある状況 |
| 時間的な性質 | 現在進行中の活動 | 今後の活動や判断に関わる事情 |
| 入口 | `./documents/works/INDEX.md` | `./documents/situations/INDEX.md` |

## ノーコンテキストからの開発の流れ

例えば、あるプロジェクトに新しくAIが参加したとします。

```text
プロジェクトの把握
│
├── works/INDEX.md
│   └── 現在、何に取り組んでいるか
│
├── situations/INDEX.md
│   └── 現在、何を認識しているか
│
└── 主体による判断
    ├── 既存Workを再開する
    ├── Situationを踏まえて新しいWorkを制定する
    ├── 新たな欲求からWorkを制定する
    └── 状況の調査・整理を行う
```

この二つの索引を把握するだけで、プロジェクトの活動状況と、今後の活動を考えるための情報をかなり取得できます。

今回、両方の索引を一元化したことにも、ここで大きな意味が生まれます。

## 一点だけ、Situationの定義について

「未来で取り掛かるべきもの」という捉え方は、実際の利用場面として非常に分かりやすいです。ただし、Situationの契約としては、もう少し広く維持したいです。

例えば、

- 現在のWorkで既に対処している不具合
- 今後改善したい機能
- 将来的に議論したい論点
- Dockerが利用できないという恒常的な環境制約
- 問題かどうか判明していない観測事象

これらもSituationです。

Situationが存在していても、未来に必ずWorkを制定する必要があるとは限りません。また、Workを制定した後もSituationを維持する価値があります。

## この整理から見えてくること

私は、以下の対比が最も本質を表していると感じます。

**Workは、プロジェクトにおける活動の現在を管理する。**

**Situationは、プロジェクトにおける認識の現在を管理する。**

そして主体は、現在の活動と現在の認識を踏まえて、次の活動を決定する。

この構造を採用するのであれば、AOD-SITUATION技法だけでなく、WORK方法論においても、`works/INDEX.md` が現在の活動を適切に表せる仕様になっているか再検討する必要がありそうです。

特に、現行のWORK方法論では**終了したWorkのドキュメントも必要に応じて残せる**ため、その扱いについては議論する価値があります。
~~~~

## 28　ユーザー　2026-12-14 19:07:09 JST

~~~~text
WORK方法論の終了したWORKの取り扱いについての検討をSITUATIONにしておいて、　　SITUATIONの認識とかについての議論を先に解決しよう
~~~~

## 29　AI（進捗）　2026-12-14 19:07:15 JST

~~~~text
終了したWorkの扱いは、`works/INDEX.md` で進行中の仕事をどう見分けるかという未決の論点としてSituationに記録します。現行の終了規則は維持し、その後はSituationでいう「認識」の議論に戻ります。
~~~~

## 30　AI　2026-12-14 19:07:56 JST

~~~~text
[終了したWorkの取り扱い](documents/ja/situations/discussion/completed-works/SITUATION.md)をSituationに登録しました。

- **Situation Identity** `discussion/completed-works`
- **重要度** 3（Medium）と暫定評価
- **検討事項** 終了したWorkの文書を保持しながら、進行中のWorkを適切に把握できる仕組み

日本語版も整備済みです。WORK方法論の現行規則は変更していません。

---

## AOD-SITUATION技法の議論に戻りましょう

先ほどの議論から、Situationの存在理由を改めて整理すると、以下のように表現できると思います。

**Situationは、プロジェクトにおいて現在認識されている状況のうち、継続して把握する価値のあるものを管理する。**

そして、Project Situationsには二つの重要な役割があります。

- **現在の認識の共有** — プロジェクトが現在どのような事情を抱えているかを、異なる主体が把握できる。
- **未来の活動への接続** — 主体が次に何を行うか判断するための材料を提供する。

まさに今回登録した `discussion/completed-works` も、この両方を満たしています。

ここで改めて考えたいのは、**主体がいつ、どのようにProject Situationsを認識し、その認識を維持するべきか**です。

ノーコンテキストからの初回把握に加えて、開発を継続する中での認識の更新や、Situation自体の定期的な精査・整理まで含めて考えたいです。
~~~~

## 31　ユーザー　2026-12-14 19:09:31 JST

~~~~text
その主体が開発する上で、出発点として　SITUATION/WORK　があるかも。　　つまり、　開発するにあたっていつどのように認識するか？　という問いはそもそも少し違って、　　SITUATION/WORK　を認識したから、開発を開始する　という逆の向きの可能性があると思う。
~~~~

## 32　AI　2026-12-14 19:09:48 JST

~~~~text
なるほど。これはかなり本質的な指摘だと思います。

私はこれまで、主体が開発を行うことを前提として、その活動の中でSituationやWorkをいつ参照するかを考えていました。

しかし、逆の方向もありますね。

## 開発という活動の出発点

例えば、主体があるゲームプロジェクトの開発を再開するとします。

```text
プロジェクトの認識
    │
    ├── Project Situations
    │   └── 現在、何を認識しているか
    │
    └── Works
        └── 現在、何に取り組んでいるか
            │
            ▼
    主体による認識・欲求・判断
            │
            ▼
        開発活動の開始
```

Situationを認識することで、新たな欲求が生じることがあります。

Workを認識することで、既に成立している契約を把握し、その履行を再開することがあります。

この場合、SituationとWorkは**開発活動そのものを生じさせる契機**になっています。

## SERA開発哲学との関係

SERA哲学に照らしても、主体が何を認識しているかは、その主体が何を求め、どのような契約を定めるかに影響します。

例えば、セーブ管理システムの乖離を認識していない主体には、その乖離を解消したいという欲求すら生じない可能性があります。

Situationを適切に管理し、主体がそれを認識できるようにすることは、将来の欲求や判断、契約の成立にも影響するわけです。

## ここから導き出される位置づけ

| 対象 | プロジェクトにおける役割 |
|---|---|
| プロジェクトの仕様書・設計書 | 何が定義されているか |
| Project Situations | 何が認識されているか |
| Works | 何を引き受けているか |
| Records | これまで何が語られ、何が起きたか |

この中でも、SituationとWorkは特に**プロジェクトの開発活動への入口**という共通の性質を持っています。

もちろん、主体が外部から新しい欲求を持ち込んで開発を開始することもあります。その場合も、既存のSituationとWorkの認識が、新たな活動の境界を定める材料になります。

ここまで考えると、AOD-SITUATION技法とWORK方法論をそれぞれ独立して整備することに加えて、**開発活動の入口として両者をどのように位置づけ、連携させるか**を議論する価値がありそうです。
~~~~

## 33　ユーザー　2026-12-14 20:41:41 JST

~~~~text
絶対の入り口ではないけどね。　ただし、要は SITUATION/WORKって　結局開始時に把握すれば後は別にいつどのタイミングで認識するかは定義しなくてもいいんじゃないかってこと。
~~~~

## 34　AI　2026-12-14 20:41:52 JST

~~~~text
そうですね。私もその方が自然だと思います。

開発活動の開始時に、主体がSituationとWorkを適切に認識していれば、それらは既に主体のコンテキストに含まれています。

その後、いつ再確認するかは、主体が自身のコンテキストとSERA開発哲学に基づいて判断すればよいでしょう。

## 規則として制定する範囲の案

- プロジェクトの現状を把握する際には、SituationとWorkの全件のLabelを確認する。
- 必要に応じて個々の本文を参照する。
- 以降の再確認の必要性とタイミングは主体が判断する。

これで十分だと思います。

以前議論していた「既存Situationの更新の必要性をどう認識するか」という問題についても、開始時に適切に認識していることを前提にすれば、個別の確認タイミングをマニュアル化する必要性は薄くなります。

ただし、以下の二つは区別しておきたいです。

- **Situationの認識・参照** — 主体が必要に応じて行う。
- **Situationの保守・管理** — 認識した変化の反映や、定期的な精査・統合・整理を行う。

前者の実行タイミングには主体の自由を残し、後者についてはAOD-SITUATION技法として適切に制定する。

この切り分けがよいと思います。
~~~~

## 35　ユーザー　2026-12-14 20:51:56 JST

~~~~text
タイミング自体は　作業のコンテキストとか、フローによる市、　そこらへんは　AIの思考に関する方法論の責務かもしれない。　定めるのではなく、　どんな作業を行うか？という開始時に参照するかも？程度でいいかもね
~~~~

## 36　AI　2026-12-14 20:52:07 JST

~~~~text
そうですね。ここは開発方法論の責務の境界を意識した方がよいと思います。

AOD-SITUATION技法が担うのは、**主体がプロジェクトの現状を認識したいときに、適切に認識できる状態を整備・維持すること**です。

主体がどのタイミングで何を認識するべきかは、開発フローや主体のコンテキストにも依存します。

## AOD-SITUATION技法での記述案

> プロジェクトの現状を把握するときや、次にどのような開発活動を行うか検討するときなどに、Project Situationsを参照できる。
>
> 全体を把握する場合は、`situations/INDEX.md` に記載された全件のLabelを確認し、必要に応じて個々のSituationの本文を参照する。

この程度の記述で十分だと思います。

## 方法論間の責務の整理

| 方法論 | 責務 |
|---|---|
| AOD方法論 | Situationを適切に管理し、必要な情報を取得できるようにする |
| WORK方法論 | Workを適切に管理し、引き受けている仕事を把握できるようにする |
| 将来のAIの思考に関する方法論 | AIがどのような場面で、どの情報を取得し、認識・判断するかを規定する可能性がある |

AODとWORKでは、参照する場面を利用例として提示するにとどめる。

この方が、それぞれの方法論の独立性も保てますし、将来的に異なる開発フローを採用する際にも柔軟に対応できます。
~~~~

## 37　ユーザー　2026-12-14 20:52:19 JST

~~~~text
そしたらある程度SITUATION技法を整理してみて
~~~~

## 38　AI（進捗）　2026-12-14 20:52:24 JST

~~~~text
AOD-SITUATIONの本文を、参照する場面は利用例として示し、状況の変化を反映する方法と定期的な精査は保守の手順として示す形に整理します。関連するWork文書にも、参照時期を固定する記述が残っていないか確認します。
~~~~

## 39　AI（進捗）　2026-12-14 20:53:32 JST

~~~~text
利用場面の例と、一覧を保守する手順を分けました。検証で「制定の契機」への参照が英語版・日本語版で各1件切れていたため、既存の見出しを残して参照先を復元します。
~~~~

## 40　AI　2026-12-14 20:53:57 JST

~~~~text
[AOD-SITUATION技法](canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)を整理しました。

### 今回の主な変更

- **存在理由の明確化**  
  プロジェクトで継続して把握する価値のある状況を管理する。将来の作業を伴わない制約なども対象とする。

- **参照方法の整理**  
  プロジェクトの把握時や次の活動を検討するときは利用例として提示。参照タイミングや開発フローは規定しない。

- **Labelの記述方法の改善**  
  Typeを横断して見比べても、何について、どのような状況を管理しているか認識できるようにする。

- **保守・管理の明文化**  
  判明した変化を反映し、定期的に以下を精査する。
  - 現状と一致しているか。
  - 一件の境界が適切か。
  - 継続して把握する価値があるか。

精査の具体的な頻度や件数の上限は設けていません。

関連するWorkコンテキストと日本語版も更新し、内部参照・翻訳の整合性を確認しました。

未コミットです。
~~~~

## 41　ユーザー　2026-12-14 20:56:06 JST

~~~~text
コミットとpush をした後に、他に詰める場所が無いか調べてみて
~~~~

## 42　AI（進捗）　2026-12-14 20:56:12 JST

~~~~text
前回までのAOD・Workの変更と、新規Situationの英語版・日本語版を確認してコミットし、pushします。その後、AOD-SITUATIONの本文と実際の8件を照合し、まだ決める必要がある点を調べます。
~~~~

## 43　AI（進捗）　2026-12-14 20:57:02 JST

~~~~text
`a65a2d1` をpushし、リモートの先端と一致することを確認しました。8件を照合すると、全件が同じWorkを参照し、4件はそのWorkのコンテキストを根拠にも使っています。Work終了時の既存規則でどこまで保全できるかと、Situationの再分類・統合で判断が分かれそうな箇所を確認しています。
~~~~

## 44　AI　2026-12-14 20:57:30 JST

~~~~text
コミット・pushが完了しました。

- コミット [a65a2d1](https://github.com/Daiki-Yoshida/dev-artifacts/commit/a65a2d1a4de470b2ba9fefdabc7f424d3d9ff9c6)
- 内部参照1,393件、翻訳41組の整合性を確認済み
- リモートへの反映確認済み

---

## AOD-SITUATION技法の再調査結果

SERA開発哲学、既存のAOD・WORK各技法、実際に登録した8件のSituationを照合しました。

**現状、根本的な設計上の問題は見つかりませんでした。** ただし、以下の3点には検討の余地があります。

### ① Situationの同一性と境界の変化

現行の技法では、改名・再分類・統合・分割を定義しています。

しかし、以下のような場合については、まだ少し曖昧です。

例えば、

```text
discussion/save-system
セーブ管理システムの設計方針が未決
```

その後、設計方針が決定されたものの、旧セーブデータとの互換性について新しい問題が発覚した場合。

- 既存Situationの内容を更新する
- 既存SituationのIdentityを変更する
- 既存Situationを終了し、新しいSituationを制定する

という選択肢があります。

この判断自体はSERA哲学に委ねてよいと思います。ただし、**Situation Identityが何の同一性を表しているのか**は、もう少し明確にしてもよいかもしれません。

### ② Situation同士の関連性

現在、DevArtifactsには以下の4件があります。

```text
discussion/
├── sipm-adoption/
├── sipm-execution-environment/
├── sipm-project-commands/
└── sipm-project-instructions/
```

これらは独立したSituationですが、相互に影響し得ます。

今回のNAVIGATION改善によって、一覧から関連性を認識するコストはかなり下がりました。

そのため、独自のタグ管理や依存関係管理の仕組みまでは必要ないと考えています。

ただし、**他のSituationとの関係が現在の状況を理解するために重要な場合は、その関係と参照先を本文に記述する**という程度の規則はあってもよいでしょう。

### ③ Situationが依存する情報の保全

実際にDevArtifactsのSituationを調査した結果です。

| 調査項目 | 件数 |
|---|---:|
| 登録済みSituation | 8件 |
| 現在のWorkを参照しているもの | 8件 |
| Workコンテキストを根拠として参照しているもの | 4件 |

現在のWorkが終了し、Workドキュメントが削除された場合、Situationの根拠が失われる可能性があります。

ただし、これは既存のWORK方法論の終了手順で、必要な情報の引き継ぎと参照先の更新が既に規定されています。

したがって、AOD-SITUATION側での二重定義は不要だと判断しています。先ほど登録した終了済みWorkの取り扱いを議論する際に、併せて確認すれば十分でしょう。

---

## 私の評価

| 論点 | 推奨する対応 |
|---|---|
| Situationの同一性と境界 | 定義を再検討する |
| Situation同士の関連性 | 必要に応じた相互参照を明文化する |
| 根拠の保全 | 既存のWORK方法論に委ねる |
| 認識・参照タイミング | 現状維持 |
| 定期的な精査・整理 | 現状維持 |
| 重要度・分類・終了処理 | 現状維持 |

特に①は、SERA哲学における**命名＝契約＝境界**に直接関係する論点です。

ここをもう一度検討すれば、AOD-SITUATION技法は一旦完成としてよい水準に達すると思います。
~~~~

## 45　ユーザー　2026-12-14 21:20:58 JST

~~~~text
1に関してはSERA哲学に委ねる形で、Identityに関してはその実WorkIdentityと同じような立ち位置なので参考にして整備して。　2 に関しては確かに本文に記載する感じで規則としても整備しよう。　3に関しては、Workのときにやる
~~~~

## 46　AI（進捗）　2026-12-14 21:21:04 JST

~~~~text
WORK-IDENTITYとSERAの本文を確認し、Situation Identityが何の境界を表すかを明文化します。関連するSituationの記載方法も本文に加え、Work終了時の根拠の保全は今回の変更から外します。
~~~~

## 47　AI（進捗）　2026-12-14 21:21:22 JST

~~~~text
WORK-IDENTITYでは、名前を定めることが「何をどこまで引き受けるか」を定めることになっています。Situationでは「何をどこまで一件として追うか」に置き換えます。関連の記述は、別のSituationが判断にどう影響するかを本文で説明し、必要な方向にだけリンクを置く形にします。
~~~~

## 48　AI　2026-12-14 21:22:28 JST

~~~~text
[AOD-SITUATION技法](canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)に反映しました。

### ① Situation Identity

WORK-IDENTITY技法を参考に、以下のように定義しました。

> Situation Identityは、何をどこまで一件の状況として継続して把握するか、その境界を表す名前である。

命名・境界の決定・同一性の判断・再定義はSERA開発哲学に委ねます。

### ② Situation同士の関連性

他のSituationとの関係が理解や判断に影響する場合、`SITUATION.md` に以下を記述します。

- 関連先のSituation Identityとリンク
- 具体的にどのような関係があるか

実際にSIPMの実行環境と公開コマンドに関するSituationにも相互参照を追加しました。

### ③ 根拠の保全

WORK方法論の議論時に扱うため、今回は変更していません。

内部参照1,398件と日本語版41組の整合性を確認済みです。未コミットです。
~~~~

## 49　ユーザー　2026-12-14 21:26:43 JST

~~~~text
これでSITUATION技法はある程度完成した？
~~~~

## 50　AI　2026-12-14 21:26:55 JST

~~~~text
はい。**AOD-SITUATION技法は、一旦完成としてよい水準に達している**と考えます。

## 現在の完成度

| 項目 | 状態 |
|---|---|
| 存在理由・責務・境界 | 確立済み |
| Situation IdentityとSERA哲学との関係 | 確立済み |
| 制定の契機 | 確立済み |
| 基本7分類と独自分類の追加条件 | 確立済み |
| フォルダ構成・ファイル配置 | 確立済み |
| SITUATION.mdの記述仕様 | 確立済み |
| 重要度と優先度の区別 | 確立済み |
| Labelによる低認識コストでの一覧把握 | 確立済み |
| Situation同士の関連性 | 整備済み |
| Work・原記録との責務の区別 | 確立済み |
| 定期的な精査・整理 | 整備済み |
| 改名・再分類・統合・分割・再定義 | 整備済み |
| 管理終了・削除 | 確立済み |
| DevArtifacts自身への適用 | 8件で運用中 |

## 別途検討する事項

以下は、それぞれの方法論の議論に委ねています。

- **WORK方法論** — 終了したWorkの扱いと、Situationが参照する根拠の保全。
- **将来のAIの思考に関する方法論** — Situationの制定権限や、AIが情報を認識するタイミング。

現時点で、SITUATION技法自身に追加すべき明確な規則は見当たりません。

今後は実践を通じて契約と実体の乖離を検出し、必要に応じて再定義していく段階に移ってよいと思います。
~~~~

## 51　ユーザー　2026-12-14 21:27:22 JST

~~~~text
そしたらコミットした後records の記録も最後にして、push したらWORKの方で議論しよう
~~~~
