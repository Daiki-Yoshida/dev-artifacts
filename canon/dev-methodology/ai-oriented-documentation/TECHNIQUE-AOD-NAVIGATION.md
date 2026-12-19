# AOD-NAVIGATION技法

- updated_at: 2026-12-20-03-22-08

**AOD-NAVIGATION技法は、文書群の入口となる `INDEX.md` の配置・記述・利用方法を定める技法である。** 各入口で、そこから辿れる情報の範囲を示す。読み手は文書群の構造と各部分が扱う情報を把握でき、調査・修正・追記など、そのときの作業に適した参照先や記述先を選べる。

**AOD-LABEL技法はAOD-NAVIGATION技法の子技法である。** 索引に載せる個々の文書や子フォルダについて、読み手が対象の内容を知る前に、その存在と、そこで得られる情報の性質・範囲を伝える。AOD-LABEL技法の書式と記入例（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-LABEL.md#ラベルに書くこと`）

## 索引と本文に書く情報を分ける

`INDEX.md` の役割は、AIが入口でコンテキストを飽和させずに、必要な参照先や記述先を選べるようにすることである。フォルダの主題を説明する独立した本文は任意であり、短い説明で足りる場合は索引に書くだけでよい。

主題の定義や適用条件、手順などを詳しく記述する場合は、その詳細を本文に置き、索引にはそこで得られる情報の性質と範囲をラベルで示す。分け方に迷うときは、その説明が読み先を選ぶ時点で必要かを考える。選んだ後に必要になる詳細を入口に集めるほど、AIはどこへ進む場合にもその分のコンテキストを消費する。

たとえば、後述するセーブ管理の例では、保存と読み込みはこの階層、画面はUIの文書が扱うと伝えれば、フォルダの概要は索引で完結する。AOD方法論では、どの文書・行為に適用するかの判断基準やGit・GitHubへの依存条件を `AOD.md` にまとめている。個々の技法を探すAIは、索引から目的の技法へ直接進める。

## 索引の配置と案内範囲

**文書群の入口に `INDEX.md` を置く。配下のまとまりに独立した入口が必要なときは、そこにも索引を置く。** 読み手がどの候補を一緒に見比べ、どこから先を選んで読むかを、SERA開発哲学に従って考える。分類のための中間フォルダは、上位の索引で分類と個々の対象を案内できる場合、そのフォルダの索引を省略できる。

**各索引は、自身を起点に、枝ごとに次の索引までを案内する。** 途中の文書はそのファイルや節へ、次の入口はその `INDEX.md` へリンクする。その入口の内側は、そこに置いた索引が案内する。たとえば、Workを選ぶときは複数の種類の仕事を見比べたい。選んだ仕事の達成条件や作業文書は、その一件の入口で確認できる。

資料の置き場を案内するときは、フォルダ自体にリンクする。たとえば検証用の `test.py` を収めた `files/` は、`- [検証用スクリプト](./files/) — 手順の検証に使う test.py を収録。` と案内できる。資料の中に元からある索引は資料の一部として扱う。

### 索引の書き方

1. **見出しに入口の主題を書く。** 索引を直接開いた読み手にも、どの範囲の入口かが伝わる名前を使う。タイトル直後に索引自身の `updated_at` を記す。
2. **境界を判断しにくい場合は、版情報の後に範囲説明を置く。** 見出しとラベルだけで参照先や追記先を選べるなら省略できる。
3. **中間の分類を見出しで示す。** フォルダを表す見出しには、この `INDEX.md` の配置場所を起点とする `./` 始まり、`/` 終わりの相対パスを書く。複数階層をまとめる場合は、たとえば `## ./feature/` の下に `### ./feature/backend/` を置く。見出しが深くなってもパスの起点は同じである。
4. **案内対象をラベルで示す。** 並んだ候補を選び分けられる説明と、索引から対象へ直接辿れるリンクを書く。AOD-LABEL技法の書式と記入例（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-LABEL.md#ラベルに書くこと`）

たとえば `works/INDEX.md` で種類ごとにWorkを案内する場合は次のように書く。

```markdown
# Project Works

- updated_at: 2026-12-14-18-30-00

## ./feature/

- [Recommendation](./feature/recommendation/INDEX.md) — Development of the recommendation algorithm.

## ./refactor/

- [Authentication](./refactor/authentication/INDEX.md) — Restructuring the authentication system.
```

複数のフォルダにまたがる情報を別の観点から探す用途には、専用の一覧を置ける。たとえば製品別に管理している仕様を対応ファイル形式から探す一覧なら、形式名から各製品の対応仕様へ案内する。その一覧を置いたフォルダの `INDEX.md` には、「ファイル形式から各製品の対応仕様を探せる」という一覧自体のラベルを載せる。

## 索引を使って参照先や記述先を選ぶ

文書群の入口で `INDEX.md` を読み、分類と各項目が扱う範囲を把握する。中間フォルダから読み始めて索引が見当たらないときは、そのフォルダを案内する最も近い上位の索引を開く。作業に関係する子索引や本文、資料に進み、複数の範囲にまたがるときはそれぞれを辿る。必要な判断ができたところで読み終える。

### セーブ管理の親索引と子索引の記入例

ゲームの開発文書 `documents/save-system/INDEX.md` では、見出しの「Save system」だけではセーブ画面の仕様も含むか判断しにくい。そこで、保存と読み込みはこの階層、プレイヤーに見える画面はUIの文書が扱うと明記する。

```markdown
# Save system

- updated_at: 2026-12-02-03-50-30

This directory covers save data on disk and how the game loads it.
Player-facing save and load screens are documented under the game UI.

- [Save file format](./file-format.md) — On-disk fields, their types, and which fields are required.
- [Load compatibility](./compatibility/INDEX.md) — Which save versions the game can load and how older versions are migrated.
- [Write recovery](./write-recovery.md) — How the game preserves the last valid save when a write is interrupted.
```

書き込み失敗時のデータ保全を修正するなら `write-recovery.md`、失敗時の画面表示を追記するならUIの文書が対象になる。

子の `documents/save-system/compatibility/INDEX.md` では、見出しと二つのラベルで、対応可否を定める仕様と移行を実行する手順を選び分けられる。

```markdown
# Save load compatibility

- updated_at: 2026-12-02-04-10-00

- [Supported versions](./supported-versions.md) — For each save version, whether loading is direct, requires migration, or is unsupported.
- [Migration procedure](./migration.md) — The order of migration steps and how a failed step affects loading.
```

あるバージョンを読み込めるか調査するときは `supported-versions.md` を開く。新たにv3への対応を決めたら、直接読み込めるか、移行が必要かを同じ文書に追記する。新しい移行操作が生じた場合は `migration.md` に手順を書く。この追加は既存のラベルが示す範囲に収まるので、親と子の索引はそのまま使える。

## 内容と案内を一緒に更新する

文書を追加・移動・削除・統合したときや、扱う範囲が変わったときは、影響する索引のリンクとラベルを同じ変更で更新する。文書を追加したら、最も近い上位の索引にそのラベルを載せる。上位のラベルが示す範囲も変わる場合はそちらも更新する。入口から対象を辿れ、案内が現行の内容と合っていることを確かめる。

文書や節の移動・改名・統合・削除では、旧パスや旧見出しを手掛かりに、自分たちが保守する現行の本文からも参照元を探す。移動した文書内の相対リンクも確かめる。参照の目的に合う移動先や引継ぎ先へ同じ変更で案内を直し、役割を終えた案内は取り除く。各参照元から辿って、意図した情報が今も得られることを確かめる。

たとえばセーブ仕様書から移行手順を独立させた場合、テスト手順書から旧節へのリンクを新しい手順へ向ける。過去の判断で参照した版を示す記述は当時の版を指すまま保ち、原記録に収めた参照も原文のまま保全する。

候補が増えて選びにくくなったら、案内範囲を見直す。たとえば `feature/` に独立した入口を設けるときは、その分類のラベル群を `feature/INDEX.md` に移し、新しい起点からリンクを書き直す。上位の索引ではその見出しとラベル群を、新しい入口へのラベル一つに置き換える。索引を統合するときは、上位の索引に分類の見出しと各対象へのラベルを戻し、参照元も更新する。SERAにおけるまとまりと命名（参照：`dev-philosophy/SERA.md#まとまりを定義する基点`）
