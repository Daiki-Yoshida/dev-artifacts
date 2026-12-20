# AOD-SITUATION技法

- updated_at: 2026-12-20-12-01-32

**AOD-SITUATION技法は、プロジェクトで認識した状況を一件ずつ文書にし、その存在と現在の状態を、後から関わる主体も把握して判断や活動に利用できるようにする技法である。**

たとえば、セーブ管理の仕様書と実装で保存先が異なることに気づき、その乖離を継続して把握することにした。そこで、保存先の違いを一件のSituationに記し、以後の調査で判明したことを反映する。後で保存処理を変更する主体は、何が食い違い、どこまで確かめられ、何が未決なのかを把握できる。仕様書には現在有効な約束を、原記録には当時の議論や資料を、それぞれの役割に従って保つ。

## SituationとProject Situations

**Situation** は、プロジェクトで主体が認識した状況のうち、その存在や状態を継続的に把握する価値があると判断した一つのまとまりである。プロジェクトに帰属するSituationの集合を **Project Situations** と呼ぶ。

**現行の `situations/` に一件のSituationが存在すること自体が、その状況を現在も管理していることを表す。** たとえば、検証環境でDockerを使えないという制約は、その環境での作業を計画するたびに判断に関わる。環境を変更する予定がなくても、制約が続く間は把握しておく価値がある。

「何が起きているか」「どのような事情が今も判断に関わるか」を起点にする。観測した現象や認識した乖離に加え、マップの自動生成を改善したいという欲求や、将来に向けて検討を保留した論点も扱える。検討を保留した事実を記すことで、後の主体は現行の仕様と今後の検討事項を区別できる。

## プロジェクトの現状を共有する正本

**Project Situationsの正本は、管理ルート構成では管理ルートリポジトリの `main` に、単一リポジトリ構成ではそのリポジトリの `main` に置く。** 開発対象が分岐しても、プロジェクトの現状は同じ場所から把握できる。管理ルート構成の採用条件はPSM-ROOT技法（参照：`dev-methodology/project-structure-management/TECHNIQUE-PSM-ROOT.md`）に従う。

現状を把握するときは、正本を保守するリポジトリで共有されている最新の `main` の `situations/INDEX.md` を参照する。たとえば単一リポジトリで機能開発用のworktreeを使っていても、その作業場所を切り替えずに共有先の `main` を参照できる。特定の開発ブランチだけで起きる現象をプロジェクトとして追う場合は、そのブランチや発生条件を正本の `SITUATION.md` に記す。

Situationの変更は、開発対象の統合を待たずに共有できるよう、プロジェクトの権限と手順に従って `main` に反映する。レビューが必要なら文書の変更だけでPRを作成できる。共有先で反映を確認するまでは、正本の現状と反映待ちの変更を区別する。GVC-PUSH技法（参照：`dev-methodology/git-version-control/TECHNIQUE-GVC-PUSH.md`）

GitHub IssueでSituationを公布するプロジェクトでは、子技法のAOD-ISSUE技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-ISSUE.md`）に従い、正本で管理中の全件を公布する。改名・再分類・統合・分割・管理終了でフォルダが消えるときは、反映前に従来のフォルダを辿れる版を特定しておく。

## 原記録とWorkとの関係

根拠となる対話・資料・検証出力は、プロジェクトやWorkの既存の `records/` で保全し、Situationから該当する記録を参照する。Situationごとの `records/` は設けない。一回のデバッグで二つの不具合が見つかった場合、両方のSituationから同じ検証記録を参照できる。AOD-RECORDS技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md`）

Situationはプロジェクトが把握しておく状況を、Workは主体が引き受けた仕事を表す。対応するWorkがまだない状況も管理できる。一件のSituationに複数のWorkが関わることも、一件のWorkが複数のSituationに関わることもある。たとえば、調査を引き継ぐための作業状況はそのWorkのコンテキストに記す。調査のWorkが原因を特定して終了しても、不具合が続く間は、その事実と判明した原因をSituationに反映する。Work Identity（参照：`dev-methodology/work/TECHNIQUE-WORK-IDENTITY.md`）

## 全件のラベルから参照先を選ぶ

プロジェクトの現状を知りたいときや、次に何に取り組むかを考えるときに、Project Situationsを参照できる。たとえば、セーブ管理の乖離を知ったことが、データ移行への影響を調べるきっかけになる。すでに引き受けている仕事も知りたい場合は、Workの索引と見比べられる。

- **全体を把握する場合**は、`situations/INDEX.md` でTypeを横断して全件のラベルを読む。名称・重要度・概要から、詳しく知りたい状況を選ぶ。
- **対象が分かっている場合**は、関係するSituationを直接参照できる。たとえば移行手順の検証では、保存先や移行条件に関わる状況を選べる。

詳細が必要な場合は、一件の `INDEX.md` から `SITUATION.md` や補足文書へ進み、判断に必要な範囲で根拠となる原記録を辿る。

## 一件のSituationを定める

発見したことを継続して追う価値があるかを考える。認識した乖離への対処は、主体がSERA開発哲学に照らして決める。たとえば、調査を依頼した主体に乖離の存在と内容を伝えることも対処の一つである。乖離をSituationとして管理する場合は、どの契約と実態がどう食い違っているか、何が未解消か、その根拠を記す。SCB「乖離と再定義」（参照：`dev-philosophy/scb/PHILOSOPHY.md#chapter-6`）

### 制定の契機

AIが調査や議論で見つけた状況を、新たにSituationとして継続管理の対象に加えるときに適用する。

```ara-coordination
L3-Confirm
AIは実行内容と影響を事前に通達し、必要な明示的合意を確認したうえで実行し、結果を報告する。
```

「不具合を調査して」という依頼には、判明したことの報告で応えられる。登録まで進めるには、何を継続して追うかを示して依頼者の合意を得る。「調査後、必要ならSituationにして」と判断まで委ねられていれば、対象と追う理由を伝え、その範囲で再承認を待たずに登録できる。

現在の活動を終えた後も、別の活動や将来の判断のために何を把握しておきたいかを考える。どの時点でどこまでを一件として定めるかは、主体がその時点のコンテキストとSERA開発哲学に照らして決める。SCB「各階層自身の責務に立つ分割判断」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d5-4`）

たとえば、調査や議論が一区切りついたとき、対処を保留したとき、Workの終了時に残る状況を整理するときが制定の契機になる。複数の現象を発見した場合、詳細な調査を経てから一件の境界を定められる。一方、原因が分かる前から現象を追う価値があれば、観測した範囲でSituationを制定できる。

### Situation Identityを定める

**Situation Identityは、何をどこまで一件の状況として継続して把握するか、その境界を表す名前である。`<situation-type>/<situation-name>` の形式で定める。**

SERAの「命名＝契約＝境界」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d1-2`）を、プロジェクトで追う状況に適用する。主体はその時点の認識と、今後の判断のために把握しておきたい範囲に照らして一件を定める。`<situation-type>`（Situation Type）に状況の性質を表す分類を、`<situation-name>` にその種類の中で対象と範囲を識別できる名前を置く。

| 問い | 回答例 |
| --- | --- |
| このSituationのSituation Identityは何か | `divergence/save-system-specification` |
| この一件で何を追っているか | セーブデータの保存先について、仕様と実装がどのように食い違い、どこまで解消したか。 |

たとえば、保存先の違いで旧データの移行にも影響が出たとする。保存先の乖離が及ぶ範囲を把握したい主体は、その影響を同じ一件に記せる。移行時にどのデータが欠落するかを独立して追いたい主体は、`bug/save-migration` を別の一件として定められる。

## 配置と識別

文書の置き場に `situations/INDEX.md` を用意し、親の `INDEX.md` から案内する。Situation Identityをそのまま一件の配置に用い、文書群を `situations/<situation-type>/<situation-name>/` に置く。全件を一つの入口で見比べられるよう、`situations/INDEX.md` にTypeごとの見出しを置き、各Situationの `INDEX.md` を直接案内する。

次は `documents/` を文書の置き場とするゲーム開発の例である。関連する文書と原記録の配置を抜粋した。

```text
documents/
├── INDEX.md
├── save-system/
│   └── specification.md
├── records/
│   └── save-system/
│       └── 2026-12-14-01-save-location/
│           └── INDEX.md
├── works/
└── situations/
    ├── INDEX.md
    ├── divergence/
    │   └── save-system-specification/
    │       ├── INDEX.md
    │       └── SITUATION.md
    └── bug/
        ├── save-migration/
        │   ├── INDEX.md
        │   └── SITUATION.md
        └── character-floating/
            ├── INDEX.md
            ├── SITUATION.md
            └── reproduction.md
```

### Situation Typeの基本分類

Situation Typeは、次の七種類を基本分類とする。一件のSituationで何を継続して把握したいかに照らして、該当するTypeを選ぶ。**七種類のいずれにも当てはまらない場合に限り、プロジェクト独自のTypeを追加できる。**

| Situation Type | 表す状況 | 例 |
| --- | --- | --- |
| `divergence` | 契約や記述と実態の乖離 | 仕様書と実装でセーブ先が異なる |
| `bug` | 期待した動作を満たさない不具合 | 段差でキャラクターが浮く |
| `request` | 追加や改善を望む機能・性質 | 自動生成する村の外観に変化を持たせたい |
| `discussion` | 未決の論点や保留した議論 | 複数端末での同期方式の検討を保留している |
| `constraint` | 開発・運用上の制約 | 検証先でDockerを利用できない |
| `debt` | 改善の余地がある技術的負債 | 座標変換が複数箇所に重複し、修正のたびに個別対応を要する |
| `observation` | 原因や問題の有無が未確定の観測事象 | 長時間のプレイでメモリ使用量が増えている |

複数のTypeに当てはまる場合は、その一件で主に追う状況に合わせて選ぶ。たとえばセーブ先の違いについて、仕様と実装の食い違いを追うなら `divergence`、保存したデータを読み込めない不具合を追うなら `bug` とする。

## 状況を記述し、索引から辿れるようにする

Situationとして管理するときは、`situations/INDEX.md` でTypeを横断してラベルを見比べ、すでに同じ状況を扱っているか確かめる。該当する一件があればその文書を更新し、新たな一件として扱う場合はフォルダと索引、本文を用意する。

一件のラベルは、ほかのTypeの項目と並べても、**何について、どのような状況を追っているか**が分かるように書く。たとえば「セーブ管理の仕様は共有ファイルを定めているが、実装はキャラクターごとに保存する」と書けば、データ移行を扱う主体も自分の作業との関係に気づける。ラベルの書式はAOD-LABEL技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-LABEL.md#ラベルに書くこと`）に従う。

### SITUATION.mdに書くこと

本文の冒頭で、何が起きていて、どこに関係し、今どうなっているかを伝える。続けて、判明事項と未確定事項を区別し、該当する根拠やWorkを辿れるようにする。次の表は記述する内容を示す。短い文で複数の項目を伝えられる場合は、まとめて書ける。

| 項目 | 記述する内容 |
| --- | --- |
| 状況 | 継続して把握する現象、欲求、制約、論点など、一件の主題。 |
| 対象範囲 | 関係する機能・仕様・環境や、現象が起きる条件。 |
| 重要度 | その状況がプロジェクトに与える影響の大きさを `importance` に記す。 |
| 現状 | 状況に即した言葉で現在の状態を書く。たとえば、検証中なら何を確認しているか、判断を保留しているなら何が未決かを示す。 |
| 判明事項 | 観測や検証で確認した事実、または主体が決定した内容。決定は誰が何を決めたかを示す。 |
| 未確定事項 | 未確認の範囲や仮説があれば、どこまでが推測かを明示する。 |
| 根拠 | 判断や確認に使った仕様書・原記録・検証結果などがあれば、該当箇所への参照。 |
| 関連するSituation | 別の一件との関係が現状の理解や判断に関わる場合、そのSituation Identityへのリンクと、どの点でどう関わるか。 |
| 関連するWork | 関係する仕事があれば、そのWork Identityと、当該の状況との関係。 |

ソースコードの該当箇所や再現手順など、詳細を独立して参照する価値があれば補足文書に分ける。分割・命名・階層は主体がSERAに従って定める。

### 関連するSituationを本文から辿れるようにする

関係を知る必要がある側の `SITUATION.md` に、相手のSituation Identityをリンク名として、その一件の `INDEX.md` への参照を置く。相手の文書を開く前に、何が影響を受け、どこまで確認できているかが分かるように書く。双方の理解に必要な関係は、それぞれの本文から辿れるようにする。

たとえば、移行時の欠落が保存先の違いに起因すると疑っている段階なら、`bug/save-migration/SITUATION.md` に次のように書ける。

```markdown
The migration tool reads only the shared file. The per-character files
described in [divergence/save-system-specification](../../divergence/save-system-specification/INDEX.md)
may explain the missing characters. We have yet to verify where those
characters were saved.
```

### 重要度を記録する

**重要度（Importance）は、その状況がプロジェクトの目的の達成、契約の履行、実体の成立・維持・発展にどれほど影響するかを表す。** 主体はSERA開発哲学に従い、プロジェクトの目的とその時点で把握している事情に照らして判断する。

**一件の重要度は、次の2か所に同じ値を記す。**

- `situations/INDEX.md` の該当するTypeの見出しの下では、一件のフォルダを案内するラベルの説明を `[4]` や `[unknown]` のように角括弧で囲った値から始め、その後に状況の概要を書く。
- 一件の `SITUATION.md` では、`updated_at` に続くYAMLブロックに `importance` を記す。

影響の大きさを次の5段階で表す。

| 値 | 名称 | プロジェクトへの影響 |
| --- | --- | --- |
| 5 | Critical | プロジェクトの成立や根幹を左右する。 |
| 4 | High | 主要な目的や機能に大きく影響する。 |
| 3 | Medium | プロジェクトに一定の影響を与える。 |
| 2 | Low | 影響が限定的である。 |
| 1 | Minimal | 影響がごく小さい。 |

影響の大きさをまだ判断できない場合は、5段階の評価を保留し、`unknown` と記す。たとえば、長時間のプレイでメモリ使用量が増え、ゲームの継続にどの程度影響するか分からない場合は、`situations/INDEX.md` の `./observation/` に置くラベルと `observation/memory-growth/SITUATION.md` の重要度を次のように書く。

```markdown
## ./observation/

- [Memory growth](./observation/memory-growth/INDEX.md) — [unknown] Memory use increases during long play sessions.
```

```yaml
importance: unknown
```

新たな調査結果やプロジェクトの前提の変化を受けて重要度を見直したら、ラベルと本文を同じ変更で更新する。たとえば、メモリ不足で毎回ゲームの進行が止まり、ゲームの成立を左右すると判断したら、原因の特定を待たずにラベルを `[5]`、本文を `importance: 5` にできる。制定・変更時には、各ラベルのリンク先から対応する本文を辿り、両方の値が一致することを確かめる。

**対応の優先度は、各主体が重要度や作業の依存関係、現在の状況に照らして判断する。** たとえば、セーブデータの消失を追う際に、再現に必要なテスト環境の不具合を先に直すことがある。この順序で進めても、データ消失の重要度は変わらない。

### 索引と本文の例

セーブ管理の例では、`situations/INDEX.md` に次の見出しとラベルを置く。

```markdown
## ./divergence/

- [Save location](./divergence/save-system-specification/INDEX.md) — [4] The game writes per-character files while the specification calls for one shared file.
```

一件の入口 `divergence/save-system-specification/INDEX.md` で本文を案内する。

```markdown
- [Save location](./SITUATION.md) — Observed behavior, the documented rule and the pending decision on which to change.
```

`divergence/save-system-specification/SITUATION.md` には、たとえば次のように書ける。

````markdown
# Save location

- updated_at: 2026-12-14-01-20-00

```yaml
importance: 4
```

In build 42, saving two characters created one file per character.
The save specification requires a shared file. The migration tool relies
on that file to transfer every character to a new device. The team has
yet to decide whether to change the implementation or revise the specification.

The file naming code may explain the difference. This is a hypothesis.
Work `investigation/save-location` is checking how the game selects the file.

- [Save specification](../../../save-system/specification.md) (`2026-12-02-03-50-30`, "Save location")
- [Build 42 test output](../../../records/save-system/2026-12-14-01-save-location/INDEX.md)
````

## Project Situationsを維持する

### 判明した変化を反映する

確認結果や判断が変わったら、関係するSituationの本文と補足文書に反映する。他のSituationへの影響が判明したり、想定した因果関係が変わったりした場合は、その関係を記した箇所も更新する。ラベルが示す状況や重要度、参照先が変わる場合は、同じ変更で索引も更新する。AOD-NAVIGATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md`）

たとえば、セーブデータの同期方式が決まったら、決定内容を仕様書に反映する。競合時の扱いがまだ決まっておらず、同じ一件で追い続けると判断した場合は、何が決まり何が残ったかを本文とラベルに示す。

### 管理している状況を定期的に精査する

Project Situationsの保守では、定期的にラベルを見比べ、必要に応じて本文を現行の仕様や実態、判断の根拠と照合する。

- **現状と一致しているか。** 解消した点と今も残る事情を区別し、状況の説明、重要度、根拠への参照を見直す。
- **一件の境界が適切か。** 同じ事情を別々に追っている場合や、一件に独立した論点が含まれる場合は、統合・分割や再分類を検討する。
- **継続して把握する価値があるか。** 今後も判断に関わる事情を残し、役割を終えた一件は[一件の管理を終える](#一件の管理を終える)手順に従って整理する。

## 認識の変化に応じて再構成する

認識が深まったときは、Situation Identityが表す境界と、いま継続して把握したい範囲を照らし合わせる。同じ一件として追うか、境界を定め直すか、管理を終えて別の一件を立てるかは、主体がその時点のコンテキストとSERA開発哲学に照らして判断する。SCB「欲求への立ち返りと定義の脱皮」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d6-4`）

統合・分割・再定義を行う場合は、新しいまとまりごとにSituation Identityを定め、引き続き必要な情報と根拠を引き継ぐ。索引や他のSituationの本文など、影響する参照元のリンクと説明を同じ変更で更新する。

### 同じ状況を改名・再分類する

継続して把握する状況が同じで、新たな認識に合わせて分類や名前を見直す場合は、同じ一件のSituation Identityを変更する。新しいTypeと名前に合わせて一件のフォルダを移動・改名し、本文に判明事項を反映する。`situations/INDEX.md` で該当するTypeの見出しの下にラベルを移し、リンク先と説明を合わせる。現行文書からの参照と移動した文書内のリンクも同じ変更で更新し、根拠まで辿れることを確かめる。

たとえば、段差でキャラクターが浮く現象を `observation/character-floating` として追っていた。接地仕様と照合して不具合だと確認できたら、`bug/character-floating` に移し、これまでの観測結果を引き継ぐ。

### 複数の現象をまとめる

たとえば、段差でキャラクターが浮く現象と、攻撃が当たらない現象を、当初は `bug/character-floating` と `bug/attack-hit-detection` の二件で管理していたとする。両方の原因が同じ座標変換処理だと判明し、一緒に扱うことが適切なら、次のようにまとめられる。

```text
situations/bug/coordinate-transformation/
├── INDEX.md
├── SITUATION.md
├── character-floating.md
└── attack-hit-detection.md
```

`SITUATION.md` で共通の原因と両方への影響を示し、補足文書にはそれぞれの再現条件と検証記録への参照を残す。二つの現象を別々に追う価値があれば、独立したSituationとして維持できる。

## 一件の管理を終える

継続して把握する価値がある間は、その一件を維持し、状況の変化を `SITUATION.md` に反映する。たとえば、段差でキャラクターが浮く不具合を修正した後も、ほかの地形で再発する可能性を追っている間は、修正を確認した範囲と検証が残る地形を記す。

その状況を一件として追い続ける必要がなくなったら、次の手順で管理を終える。

1. **今後も使う情報を引き継ぐ。** 確定した仕様や判断、今後も必要な検証手順などを、それぞれの内容を管理する文書に反映する。すでに反映されていれば内容を確認する。
2. **根拠を辿れることを確かめる。** 削除前の一件をGitの履歴から開けるようにする。参照していた原記録はプロジェクトやWorkの `records/` で引き続き保全する。AOD-HISTORY技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-HISTORY.md`）・AOD-RECORDS技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md`）
3. **一件のフォルダを削除する。** 本文と補足文書を含めて削除し、その一件を案内していた索引と現行文書の参照を同じ変更で更新する。翻訳対象の文書は対応する訳文にも変更を反映する。AOD-NAVIGATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md#内容と案内を一緒に更新する`）・AOD-TRANSLATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md`）

たとえば、各地形での検証を終え、今後の回帰テストに必要な条件をテスト手順書に反映したら、継続して追う事情が残っているかを確かめる。もう追う必要がなければ `situations/bug/character-floating/` を削除する。一つのTypeに属する最後の一件を削除したら、索引からその見出しも外す。全体で最後の一件を削除した後も、Project Situationsの入口である `situations/INDEX.md` は維持する。
