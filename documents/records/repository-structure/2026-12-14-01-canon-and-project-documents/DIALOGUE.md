# CANONとプロジェクト文書の配置・自己適用規則をめぐる対話

## 01　ユーザー　2026-12-14 17:08:28 JST

~~~~text
一旦上記に対応する前に、このdev-artifacts のリポジトリの構造だけ整理させてほしいんだけど　　まず、documents/ 以下に　直接 situations とか works がある状況を、どうするべきか考えたい。　　今の documents/ は　knowledge/ 以下の、　プロジェクトの開発対象物と、それ以外のこのプロジェクト自体の仕様書や記録物といったものが混在してしまっている状況だ
~~~~

## 02　AI（進捗）　2026-12-14 17:08:34 JST

~~~~text
Situation技法の詰めはいったん保留し、`documents/` の構造に絞ります。各フォルダの責務と、AOD・Work・SIPMが配置をどこまで定めているかを確認して、開発対象とプロジェクト自身の管理をどう分けるか整理します。
~~~~

## 03　AI　2026-12-14 17:09:20 JST

~~~~text
なるほど。現在のdev-artifactsには、**開発対象そのものがドキュメントである**という特殊性がありますね。

この特殊性によって、開発対象を構成する文書と、開発活動を管理する文書が同じ階層に存在しています。

## 1. 現在の構造

```text
dev-artifacts/
├── artifacts/                 # 配布物
├── documents/
│   ├── INDEX.md
│   ├── knowledge/             # 開発対象
│   │   ├── canon/
│   │   └── records/
│   ├── repository/            # プロジェクトの管理
│   │   ├── AOD_APPLICATION.md
│   │   ├── glossary/
│   │   └── ja/
│   ├── situations/            # プロジェクトの状況管理
│   └── works/                 # プロジェクトの仕事管理
├── tests/
├── tmp/
└── install.sh
```

SERA開発哲学における境界という観点から見ると、`knowledge/` とその他のフォルダでは、存在している理由が異なります。

| 対象 | 責務 |
|---|---|
| `knowledge/` | 開発哲学・開発方法論の実体と、その成立に関わる原資料の管理 |
| `artifacts/` | 開発対象から作成した配布物の管理 |
| `repository/` | dev-artifacts自身の仕様・運用規則の管理 |
| `situations/` | dev-artifacts自身の現状管理 |
| `works/` | dev-artifacts自身の開発活動の管理 |

## 2. 一般的なプロジェクトに置き換えて考える

例えばゲーム開発プロジェクトであれば、以下のような構造になるでしょう。

```text
game-project/
├── src/                       # 開発対象
├── assets/                    # 開発対象
├── dist/                      # 配布物
├── documents/                 # プロジェクトの文書
│   ├── specifications/
│   ├── glossary/
│   ├── records/
│   ├── situations/
│   └── works/
└── tests/
```

dev-artifactsにおける `knowledge/` は、この `src/` や `assets/` に相当する存在だと考えられます。

Markdownで記述されているという実装上の性質によって、プロジェクト管理文書と同じ場所に配置する必然性はありません。

## 3. 私の推奨する構造

現時点では、`knowledge/` をプロジェクトルート直下に独立させる案を推奨します。

```text
dev-artifacts/
├── knowledge/
│   ├── INDEX.md
│   ├── canon/
│   │   ├── dev-philosophy/
│   │   └── dev-methodology/
│   └── records/
│
├── artifacts/
│
├── documents/
│   ├── INDEX.md
│   ├── repository/
│   ├── glossary/
│   ├── records/
│   ├── situations/
│   └── works/
│
├── tests/
├── tmp/
└── install.sh
```

この構造なら、以下の三つの境界が明確になります。

- **`knowledge/`** — 開発対象
- **`artifacts/`** — 開発成果の配布物
- **`documents/`** — dev-artifactsというプロジェクト自身を管理する文書群

また、現行のWork方法論が定めている `documents/works/` の配置規則とも整合します。

## 4. ただし、recordsの扱いは検討が必要

ここが今回の構造整理で最も重要な論点になると思います。

現在の `knowledge/records/` には、開発哲学・開発方法論の草案や議論に加えて、dev-artifacts自身の構造や管理方法に関する議論も収録されています。

例えば、今行っているこの議論です。

これはdev-artifacts自身の構造を決める議論なので、以下に記録する方が自然です。

```text
documents/records/
```

一方、先ほどまで行っていたAOD-SITUATION技法の制定に関する議論は、以下に記録する方が自然です。

```text
knowledge/records/
```

さらに、`canon/` が開発哲学・開発方法論の実体であると定義した現在、そもそも `records/` まで開発対象側に含めるべきかという論点もあります。

---

したがって、まず私は **`knowledge/` を `documents/` から独立させる方向**で考えたいです。

そのうえで、以下の二点を議論するのがよいと思います。

1. 開発対象の境界は `knowledge/` 全体なのか、`canon/` のみなのか。
2. 開発対象に関する原記録と、プロジェクト自身に関する原記録を分離するべきか。

まだリポジトリは変更していません。
~~~~

## 04　ユーザー　2026-12-14 17:11:02 JST

~~~~text
knowledge/ を documents/ から独立させる方向　で行こうか。　開発対象の境界は knowledge だと思ってたけど、確かに canon/ のみにしてもいいかもしれない。　開発対象に関する記録とプロジェクト対象に関する記録の分離は、それはrecords のthreadでやることかもね。
~~~~

## 05　AI　2026-12-14 17:11:36 JST

~~~~text
そうですね。原記録の分離をAOD-RECORDS技法のthreadで実現できるのであれば、開発対象の境界を `canon/` に限定する方が自然かもしれません。

## 1. そもそもknowledge/は必要か

現在の `knowledge/` は、以下の二つを包含しています。

```text
knowledge/
├── canon/
└── records/
```

しかし、既にそれぞれの存在理由は明確に定義されています。

- **CANON** — 開発哲学・開発方法論の実体。
- **RECORDS** — 対話や資料などの原記録を保全する汎用的な仕組み。

特にRECORDSは、AOD方法論の開発技法として独立したことで、dev-artifactsの開発対象に固有の存在ではなくなっています。

この点を踏まえると、`knowledge/` という上位のまとまりを維持する理由は薄くなっています。

## 2. 新しい構成案

私は以下の構造が最も自然だと考えます。

```text
dev-artifacts/
├── canon/
│   ├── INDEX.md
│   ├── CANON.md
│   ├── EDITING.md
│   ├── dev-philosophy/
│   └── dev-methodology/
│
├── artifacts/
│
├── documents/
│   ├── INDEX.md
│   ├── repository/
│   ├── glossary/
│   ├── records/
│   │   ├── dev-philosophy-*/
│   │   ├── dev-methodology-*/
│   │   └── ...
│   ├── situations/
│   └── works/
│
├── tests/
├── tmp/
└── install.sh
```

※ `repository/` と `glossary/` の配置は別途検討する前提です。

| ディレクトリ | 責務 |
|---|---|
| `canon/` | 開発対象の実体 |
| `artifacts/` | 開発対象から生成した配布物 |
| `documents/` | プロジェクト自身の文書管理 |

この構造なら、プロジェクトルートを見ただけでも、それぞれの責務が明確になります。

## 3. records/を統合する利点

例えば、今回のような会話を考えます。

- AOD-SITUATION技法を制定する。
- dev-artifacts自身に適用する。
- 適用した結果、技法に改善点が見つかる。
- AOD-SITUATION技法を改訂する。

このように、開発対象に関する議論とプロジェクト自身に関する議論は、相互に影響し、同一のセッション内にも存在します。

保管場所を物理的に分離すると、どちらに収録するべきかという新たな問題が発生します。

`documents/records/` に集約し、AOD-RECORDS技法に従って「何の経過を継続して辿るか」を基準にthreadを制定すれば、この問題にも自然に対処できます。

## 4. もう一つ検討したい点

この構成にする場合、現在 `canon/` 内に存在する以下の文書の配置も再検討する価値があります。

```text
canon/
├── CANON.md
└── EDITING.md
```

これらはCANONそのものの定義や編集規則です。

開発哲学・開発方法論の実体を `canon/` の境界とするなら、CANONをどのように管理するかという規則は、`documents/` 側の責務とも考えられます。

一方で、その対象自身に管理規則を内包させるという従来の設計にも合理性があります。

---

現時点での私の推奨は、**`knowledge/` を廃止し、`canon/` をプロジェクトルートに独立、`records/` を `documents/` に集約する構成**です。

SERAの命名＝契約＝境界という考えにも、SIPMにおける開発対象とプロジェクト自身の管理という考えにも整合すると思います。

まだファイルの移動は行っていません。
~~~~

## 06　ユーザー　2026-12-14 17:14:42 JST

~~~~text
よさそう！これで行こうか
~~~~

## 07　AI（進捗）　2026-12-14 17:14:46 JST

~~~~text
`canon/` をリポジトリ直下へ、`records/` を `documents/` 直下へ移す構成で進めます。既存の参照と、原記録・レガシー領域を保護する規則を確認してから、移動とリンク修正を行います。
~~~~

## 08　AI（質問）　2026-12-14 17:14:55 JST

~~~~text
現行の `records/INDEX.md` は、明示指示がない限り `legacy-format/` の一括操作も禁止しています。`knowledge/` 廃止に伴い、レガシー領域はどう扱いますか？
- 親の records/ と一緒に移動する（中身の閲覧・編集なし）
- 旧位置に残し、新しい索引から保護規則付きで案内する
~~~~

## 09　ユーザー　2026-12-14 17:15:26 JST

~~~~text
親の records/ と一緒に移動する（中身の閲覧・編集なし）
~~~~

## 10　AI（進捗）　2026-12-14 17:16:00 JST

~~~~text
`legacy-format/` はご指定どおり、親の `records/` と一緒に移動します。原記録や過去の版を指す出典は当時の表記を保ち、現在の配置を案内するリンクだけを更新します。`CANON.md` と `EDITING.md` は `canon/` 内に残し、用語集の配置も今回は維持します。
~~~~

## 11　AI（進捗）　2026-12-14 17:17:56 JST

~~~~text
移動後のリンクと見出しを確認し、現行32スレッドの551ファイルは移動前と同じ内容だと確認できました。過去の判断時点を示す版情報は維持し、Situationの正本と日本語版から同じ資料に辿れることも確認しました。
~~~~

## 12　AI　2026-12-14 17:18:13 JST

~~~~text
リポジトリの構造を再編しました。`knowledge/` は廃止しています。

```text
dev-artifacts/
├── canon/                 # 開発対象の実体
│   ├── dev-philosophy/
│   ├── dev-methodology/
│   ├── CANON.md
│   └── EDITING.md
├── artifacts/             # AI向け配布物
├── documents/             # プロジェクト自身の管理
│   ├── records/
│   ├── repository/
│   ├── situations/
│   └── works/
├── tests/
├── tmp/
└── install.sh
```

- [CANON](canon/INDEX.md)をプロジェクトルートに独立
- [RECORDS](documents/records/INDEX.md)を集約し、threadによる分類を明文化
- 関連する規則・索引・Workコンテキスト・日本語訳を更新
- 現行32スレッド、551ファイルの原記録の同一性を確認
- 1,193件のローカル参照を検証

レガシー領域は中身を閲覧・編集せずに移動しました。

`repository/` とその配下の `glossary/` は、今後の配置検討のため現状維持しています。

変更はステージ済みで、コミット・pushはまだ行っていません。
~~~~

## 13　ユーザー　2026-12-14 17:46:08 JST

~~~~text
次に、 ./documents/repository/ がいらないかどうかについて議論していこうか
~~~~

## 14　AI（進捗）　2026-12-14 17:46:14 JST

~~~~text
`documents/repository/` が今どんな責務を担っているか、配下の文書と参照元を確認します。フォルダを残す理由と、中の文書をどこで管理するのが自然かを分けて考えます。
~~~~

## 15　AI　2026-12-14 17:46:51 JST

~~~~text
現状を確認しました。私は、**今回の構造変更によって `documents/repository/` の存在理由はかなり薄くなった**と考えています。

## 1. 現在の構造と責務

```text
documents/
├── INDEX.md
├── records/
├── repository/
│   ├── INDEX.md
│   ├── AOD_APPLICATION.md
│   ├── glossary/
│   │   ├── INDEX.md
│   │   ├── development-guidance.md
│   │   └── knowledge-maintenance.md
│   └── ja/
├── situations/
└── works/
```

現在、`repository/` が実質的に管理しているものは二つです。

- **[AOD_APPLICATION.md](documents/repository/AOD_APPLICATION.md)** — dev-artifacts固有のAOD適用規則
- **[glossary/](documents/repository/glossary/INDEX.md)** — dev-artifactsにおけるユビキタス言語

## 2. repository/の存在理由の変化

以前の構造では、以下の責務の分離がありました。

```text
documents/
├── knowledge/      # 開発対象
└── repository/     # プロジェクト自身の管理
```

このときは、`repository/` という境界を設けることに意味がありました。

しかし、今回の再構成によって、

```text
dev-artifacts/
├── canon/          # 開発対象
├── artifacts/      # 配布物
└── documents/      # プロジェクト自身の管理
```

となりました。

つまり、**従来 `repository/` が引き受けていた上位の責務を、現在は `documents/` 自体が引き受けています。**

SERA哲学の命名＝契約＝境界に照らしても、現在の `documents/` と `repository/` の責務の違いを明確に説明することが難しくなっています。

## 3. glossary/について

これは比較的明確です。

[AOD-GLOSSARY技法](canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-GLOSSARY.md)では、既に以下のように定義されています。

> 推奨配置は `documents/glossary/` とする。

現在の用語集には、CANON、Artifact、開発哲学、開発方法論、開発技法など、プロジェクト全体に関係する用語が収録されています。

したがって、`documents/glossary/` への移動が自然です。

## 4. AOD_APPLICATION.mdについて

こちらは少し議論の余地があります。

現在、以下の内容を管理しています。

- dev-artifactsではAOD方法論を原則として踏襲する。
- 原記録を `documents/records/` に配置する。
- `canon/` にはAOD-NOTATIONを適用しない。
- `artifacts/` の生成時にAOD-NOTATIONを適用する。
- AOD-TRANSLATIONの適用範囲。

この文書は、dev-artifacts自身の文書管理に関する規則なので、`documents/` 直下に配置しても問題ないと考えます。

## 5. 推奨構成案

```text
dev-artifacts/
├── canon/
├── artifacts/
├── documents/
│   ├── INDEX.md
│   ├── AOD_APPLICATION.md
│   ├── glossary/
│   ├── records/
│   ├── situations/
│   ├── works/
│   └── ja/
├── tests/
├── tmp/
└── install.sh
```

ただし、この構成にする場合、AOD-TRANSLATION技法における日本語版の管理単位も整理する必要があります。

---

## 6. さらに考えたいこと

今回の問題を考えていて、もう一つ気になった点があります。

**そもそも `AOD_APPLICATION.md` という文書自体をどのように扱うべきか**です。

今後、dev-artifacts自身に適用する方法論が増えれば、以下のようになる可能性があります。

```text
documents/
├── AOD_APPLICATION.md
├── WORK_APPLICATION.md
├── SIPM_APPLICATION.md
└── ...
```

各方法論のプロジェクト固有の適用条件や例外、運用上の取り決めを、どこで管理するかという問題です。

これはdev-artifacts固有の問題を超えて、開発方法論全般の適用方法にも関係してきます。

したがって、現時点では **`repository/` の廃止と `glossary/` の移動には賛成**ですが、`AOD_APPLICATION.md` の扱いについては一度考えてから配置を決定したいです。
~~~~

## 16　ユーザー　2026-12-14 17:48:06 JST

~~~~text
AOD_APPLICATION.md　と　AOD限定にするのではなくて、　ウロボロス的に自分自身に適用するかといったものにして目止めようか
~~~~

## 17　ユーザー　2026-12-14 17:48:13 JST

~~~~text
AOD_APPLICATION.md　と　AOD限定にするのではなくて、　ウロボロス的に自分自身に適用するかといったものにしてまとめようか
~~~~

## 18　AI　2026-12-14 17:48:39 JST

~~~~text
いいと思います。むしろ、dev-artifactsというプロジェクトの特殊性を考えると、その責務を独立して定義することには十分な価値があります。

dev-artifactsは、自身が開発している開発哲学・開発方法論を、自身の開発にも適用するという再帰的な関係を持っています。

## 1. この文書の存在理由

開発方法論の一般的な規則は `canon/` に存在します。

しかし、それを開発しているdev-artifacts自身には、固有の事情があります。

例えば、

- AOD-NOTATION技法を制定しているが、CANONの本文は創案者の日本語による理解を優先する。
- AOD-RECORDS技法を制定し、その技法を用いて制定議論そのものを記録する。
- Work方法論を制定し、その方法論を用いてWork方法論自身の開発を管理する。
- SIPM方法論を制定し、その方法論を用いてdev-artifacts自身の構造を整備する。

こうした**自己適用に関する取り決めを一元管理する文書**として定義するのが自然だと思います。

## 2. 命名案

| ファイル名 | 意味 | 評価 |
|---|---|---|
| `SELF-APPLICATION.md` | 自己適用 | ◎ |
| `SELF-ADOPTION.md` | 自己採用 | ○ |
| `DOGFOODING.md` | 自社製品の自己利用 | △ |
| `OUROBOROS.md` | 自己循環の比喩 | △ |

私は **`SELF-APPLICATION.md`** を推奨します。

既に開発方法論全般で「採用」と「適用」を区別して定義しているため、その語彙とも整合させられます。

日本語名称は「自己適用規則」がよいでしょう。

## 3. 定義案

> DevArtifactsにおける自己適用とは、自身が開発する開発哲学・開発方法論・開発技法を、自身の開発および管理に適用することである。
>
> 本文書は、その自己適用におけるDevArtifacts固有の取り決め、適用範囲および例外を定める。

また、現在のAOD_APPLICATION.mdで採用している方針を引き継ぎます。

- 原則としてCANONに定められた規則を踏襲する。
- dev-artifacts固有の取り決めや例外がある場合に記述する。
- 例外を設ける場合は、その範囲と理由を明示する。
- CANONに存在する一般規則の二重定義を避ける。

## 4. 文書構成案

```markdown
# Self-Application

## 自己適用の原則

## AOD方法論
### CANONの記述言語と記法
### 原記録の保管場所
### 配布物の生成

## Work方法論
（固有の取り決めがある場合）

## SIPM方法論
（固有の取り決めがある場合）
```

固有の取り決めが存在しない方法論については、章自体を設ける必要もないでしょう。

## 5. フォルダ構成案

```text
dev-artifacts/
├── canon/
├── artifacts/
├── documents/
│   ├── INDEX.md
│   ├── SELF-APPLICATION.md
│   ├── glossary/
│   ├── records/
│   ├── situations/
│   ├── works/
│   └── ja/
├── tests/
├── tmp/
└── install.sh
```

この形なら `repository/` を廃止することにも無理がありません。

さらに、この自己適用規則はdev-artifacts固有の文書として `documents/` に存在するため、他のプロジェクトに配布する開発方法論の一般性も維持できます。
~~~~

## 19　ユーザー　2026-12-14 17:49:49 JST

~~~~text
これでOK。整えてほしい
~~~~

## 20　AI（進捗）　2026-12-14 17:49:53 JST

~~~~text
`documents/repository/` を廃止し、自己適用規則と用語集を `documents/` 直下に移します。日本語版も `documents/ja/` に揃え、先ほど移動したCANONや原記録からの参照を含めて確認します。
~~~~

## 21　AI（進捗）　2026-12-14 17:50:28 JST

~~~~text
`documents/ja/` を共通の日本語版の入口にすると、Situationの訳文もそこへ移り、これまで訳文がなかったWork文書20件も対象になります。AOD-TRANSLATIONの規則に沿って対応する日本語版を作り、各階層の `records/` は原記録への参照を保ちます。
~~~~

## 22　AI（進捗）　2026-12-14 17:52:57 JST

~~~~text
自己適用規則には、CANONを基準にしてDevArtifacts固有の規則と例外だけを記す方針を入れました。現在の固有規則はAODの節にまとめ、WorkやSIPMの空の章は設けていません。日本語版では、関連するWorkやSituationのリンクも訳文へ辿れるようにしています。
~~~~

## 23　AI（進捗）　2026-12-14 17:54:49 JST

~~~~text
旧 `AOD_APPLICATION.md` と `documents/repository/` を指していた現行文書の参照を更新しました。日本語版の移動で、同じリンクでもWork文書は訳文へ、原記録は元の保管場所へ向ける必要があるため、参照先を一件ずつ照合できるようにしています。
~~~~

## 24　AI（進捗）　2026-12-14 17:57:21 JST

~~~~text
日本語版42件が揃いました。リンク検証で、自己適用規則の日本語版から原記録へ向かう相対パスに誤りが2件見つかり、修正しました。再検証では、現行文書の1,335件のローカル参照がすべて解決できています。
~~~~

## 25　AI　2026-12-14 17:59:12 JST

~~~~text
整備しました。`documents/repository/` を廃止し、以下の構成に統一しました。

```text
documents/
├── INDEX.md
├── SELF-APPLICATION.md
├── glossary/
├── records/
├── situations/
├── works/
└── ja/
```

**[SELF-APPLICATION.md](documents/ja/SELF-APPLICATION.md)** では、DevArtifacts自身に開発哲学・開発方法論・開発技法を適用する規則を定義しています。

- 原則としてCANONの規定に従う。
- DevArtifacts固有の規則や例外は、対象範囲と理由を明記する。
- 現時点ではAODに関する固有規則のみを記載する。

日本語版も `documents/ja/` に集約し、Work文書20件を含む全42件を整備しました。

**検証結果**
- ローカル参照1,335件にリンク切れなし
- 英語版と日本語版の構造・参照先の不一致なし
- 原記録551ファイルの内容変更なし

変更はステージング済みです。コミット・pushはまだ行っていません。
~~~~

## 26　ユーザー　2026-12-14 18:07:06 JST

~~~~text
コミットした後、問題が無いか ./documents/ 側だけ調査(records/ 以下のレガシーは見なくていい)　して、問題なければpush
~~~~

## 27　AI（進捗）　2026-12-14 18:07:10 JST

~~~~text
まずステージ済みの変更をコミットします。その後、`documents/` に範囲を絞り、`records/legacy-format/` を除いて配置・参照・日本語版の対応を確認します。問題がなければ、そのままpushします。
~~~~

## 28　AI（進捗）　2026-12-14 18:08:08 JST

~~~~text
`ca31504` にコミットしました。`documents/` 内の参照840件と日本語版42件の対応に問題はありません。旧パスの表記が15文書に見つかったので、当時の配置を示す記録か、現在の案内に残った修正漏れかを確認しています。
~~~~

## 29　AI　2026-12-14 18:08:35 JST

~~~~text
コミット・調査・pushが完了しました。

**調査結果 — `documents/` 全体（レガシー除外）**

| 確認項目 | 結果 |
|---|---|
| 管理文書366件の版表示 | 問題なし |
| 内部参照840件 | リンク切れなし |
| 英語版・日本語版42組 | 構造・参照先の不一致なし |
| 原記録32スレッド・551ファイル | 内容変更なし |
| 旧パスの残存 | 過去の資料・出典として適切 |

修正が必要な問題は見つかりませんでした。

- ブランチ `refactor/rebuild-dev-artifacts`
- コミット [ca31504](https://github.com/Daiki-Yoshida/dev-artifacts/commit/ca315048a4e161a00eb0bfba03400a896c2fed69)
- リモートへの反映確認済みです。
~~~~
