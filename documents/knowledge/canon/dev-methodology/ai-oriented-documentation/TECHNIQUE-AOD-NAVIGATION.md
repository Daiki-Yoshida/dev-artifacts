# AOD-NAVIGATION技法

- updated_at: 2026-12-13-23-06-29

**AOD-NAVIGATION技法は、文書群の各階層で入口となる `INDEX.md` の配置・記述・利用方法を定める技法である。** 各入口で、そこから辿れる情報の範囲を示す。読み手は文書群の構造と各部分が扱う情報を把握でき、調査・修正・追記など、そのときの作業に適した参照先や記述先を選べる。

**AOD-LABEL技法はAOD-NAVIGATION技法の子技法である。** 索引に載せる個々の文書や子フォルダについて、読み手が対象の内容を知る前に、その存在と、そこで得られる情報の性質・範囲を伝える。AOD-LABEL技法の書式と記入例（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-LABEL.md#ラベルに書くこと`）

## 索引と本文に書く情報を分ける

`INDEX.md` の役割は、AIが入口でコンテキストを飽和させずに、必要な参照先や記述先を選べるようにすることである。フォルダの主題を説明する独立した本文は任意であり、短い説明で足りる場合は索引に書くだけでよい。

主題の定義や適用条件、手順などを詳しく記述する場合は、その詳細を本文に置き、索引にはそこで得られる情報の性質と範囲をラベルで示す。分け方に迷うときは、その説明が読み先を選ぶ時点で必要かを考える。選んだ後に必要になる詳細を入口に集めるほど、AIはどこへ進む場合にもその分のコンテキストを消費する。

たとえば、後述するセーブ管理の例では、保存と読み込みはこの階層、画面はUIの文書が扱うと伝えれば、フォルダの概要は索引で完結する。AOD方法論では、どの文書・行為に適用するかの判断基準やGit・GitHubへの依存条件を `AOD.md` にまとめている。個々の技法を探すAIは、索引から目的の技法へ直接進める。

## 索引を配置し、直下の対象を案内する

AODの適用対象となる各文書フォルダに `INDEX.md` を置く。たとえば `documents/hoge/fuga/` が文書フォルダで、その下の `files/` が検証用の `test.py` を収める場所なら、索引を置くのは `fuga/` である。検証用の資料を読み手に案内する必要があれば、その索引に `- [検証用スクリプト](files/) — 手順の検証に使う test.py を収録。` と書ける。`files/INDEX.md` を作る必要はない。

各索引は次の順に書く。

1. **見出しにその階層の主題を書く。** 子の索引を直接開いた読み手にも、どの範囲の入口かが伝わる名前を使う。タイトル直後に索引自身の `updated_at` を記す。
2. **境界を判断しにくい場合は、版情報の後に範囲説明を置く。** 見出しとラベルだけで参照先や追記先を選べるなら省略できる。隣接する領域と迷う場合は、それぞれが何を扱うかを短く示す。
3. **直下の対象をラベルで案内する。** 文書にはそのファイルまたは該当する節へのリンクを置く。子の文書フォルダには扱う範囲を示し、その子の `INDEX.md` へリンクする。配下の文書は子の索引に載せる。資料の置き場を案内するときは、そのフォルダ自体へリンクする。各ラベルは、並んだ候補を選び分けられるように書く。AOD-LABEL技法の書式と記入例（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-LABEL.md#ラベルに書くこと`）

複数のフォルダにまたがる情報を別の観点から探す用途には、専用の一覧を置ける。たとえば製品別に管理している仕様を対応ファイル形式から探す一覧なら、形式名から各製品の対応仕様へ案内する。その一覧を置いたフォルダの `INDEX.md` には、「ファイル形式から各製品の対応仕様を探せる」という一覧自体のラベルを載せる。

## 索引を使って参照先や記述先を選ぶ

文書フォルダを開いたら、まずその `INDEX.md` で直下の構成と各項目が扱う範囲を把握する。作業に関係する子索引や本文、資料に進み、複数の範囲にまたがるときはそれぞれを辿る。必要な判断ができたところで読み終える。

### セーブ管理の親索引と子索引の記入例

ゲームの開発文書 `documents/save-system/INDEX.md` では、見出しの「Save system」だけではセーブ画面の仕様も含むか判断しにくい。そこで、保存と読み込みはこの階層、プレイヤーに見える画面はUIの文書が扱うと明記する。

```markdown
# Save system

- updated_at: 2026-12-02-03-50-30

This directory covers save data on disk and how the game loads it.
Player-facing save and load screens are documented under the game UI.

- [Save file format](file-format.md) — On-disk fields, their types, and which fields are required.
- [Load compatibility](compatibility/INDEX.md) — Which save versions the game can load and how older versions are migrated.
- [Write recovery](write-recovery.md) — How the game preserves the last valid save when a write is interrupted.
```

書き込み失敗時のデータ保全を修正するなら `write-recovery.md`、失敗時の画面表示を追記するならUIの文書が対象になる。

子の `documents/save-system/compatibility/INDEX.md` では、見出しと二つのラベルで、対応可否を定める仕様と移行を実行する手順を選び分けられる。

```markdown
# Save load compatibility

- updated_at: 2026-12-02-04-10-00

- [Supported versions](supported-versions.md) — For each save version, whether loading is direct, requires migration, or is unsupported.
- [Migration procedure](migration.md) — The order of migration steps and how a failed step affects loading.
```

あるバージョンを読み込めるか調査するときは `supported-versions.md` を開く。新たにv3への対応を決めたら、直接読み込めるか、移行が必要かを同じ文書に追記する。新しい移行操作が生じた場合は `migration.md` に手順を書く。この追加は既存のラベルが示す範囲に収まるので、親と子の索引はそのまま使える。

## 内容と案内を一緒に更新する

文書を追加・移動・削除・統合したときや、扱う範囲が変わったときは、影響する索引のリンクとラベルを同じ変更で更新する。子の文書フォルダに文書を追加したら、その子の索引に載せる。追加によって親で案内している子の範囲も変わる場合には、親のラベルも更新する。入口から対象を辿れ、案内が現行の内容と合っていることを確かめる。

直下の候補が増えてラベルから選びにくくなったら、読み手が一つの主題として捉えられるまとまりを見直す。具体的な分割・統合、階層の深さ、本文ファイル・フォルダ・ラベルの名前は、その文書群を担う主体がSERA哲学に従って決める。SERAにおけるまとまりと命名（参照：`dev-philosophy/SERA.md#まとまりを定義する基点`）
