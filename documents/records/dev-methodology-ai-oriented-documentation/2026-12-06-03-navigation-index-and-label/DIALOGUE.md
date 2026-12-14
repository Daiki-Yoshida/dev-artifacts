# NAVIGATION技法とLabel技法の関係、階層索引の書式

## 01　AI　2026-12-06 07:42:26 JST

~~~~text
Notation技法の本文・索引・作業コンテキストを先にコミットします。その後、AODの既存スレッドで前回の記録が終わった発言を確認し、今回の依頼までの対話を原文と照合して、別のコミットに保存します。
~~~~

## 02　AI　2026-12-06 07:43:55 JST

~~~~text
`refactor/rebuild-dev-artifacts` に2件コミットしました。

- `b938e8b` — AODのNotation技法の定義・標準書式・具体例を保存し、索引と作業コンテキストを更新しました。[Notation技法の本文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NOTATION.md)
- `d3ddb0b` — AODの既存スレッドに、前回の記録直後から今回の依頼までの全18発言を保存しました。命名、書式の比較調査、標準書式の採用に至る対話を、本文・順序・発言者・時刻まで原本と照合しました。[対話の原文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-06-02-notation-standard/DIALOGUE.md)

前回分と合わせて、未pushのコミットは4件です。
~~~~

## 03　ユーザー　2026-12-06 07:48:13 JST

~~~~text
NAVIGATION.md って何？
~~~~

## 04　AI　2026-12-06 07:48:17 JST

~~~~text
AODの `NAVIGATION.md` 本文と索引を確認し、何を定めている文書なのか、Label技法との関係も含めて説明します。
~~~~

## 05　AI　2026-12-06 07:48:35 JST

~~~~text
`NAVIGATION.md` は、AOD方法論で **「AIが文書群から、自分の問いに必要な本文へどう辿り着くか」** を定めた文書です。もともとWork方法論の `context/` を設計するときに議論した、各階層に `INDEX.md` を置いてラベルで案内する手順を、AODの共通手順としてまとめたものです。[NAVIGATION.md](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NAVIGATION.md)

たとえば今回の「Notationの標準書式を決めた対話」を探す場合、AIは `records/INDEX.md` でAODのスレッドを選び、その索引でNotationの収録回を選び、そこから対話本文を開きます。**各索引が案内するのは直下だけ**なので、最初から全スレッドの発言をコンテキストに取り込まずに済みます。記録を追加した側は、直下の索引を更新し、親に示した範囲も変わった場合に親のラベルを直します。[今回の収録回の索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-06-02-notation-standard/INDEX.md)

**Label技法**が定めるのは、一つの対象に初めて出会う場所で「それが何か」をどう伝えるかです。**`NAVIGATION.md`** は、そのラベルを階層にどう配置し、どう辿り、構成変更時にどう保守するかを定めています。現行のAOD索引での掲載名は「索引とラベルによる文書の読み書き」で、独立した「Navigation技法」という名称は付いていません。[Label技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/LABELS.md)・[AODの索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md)
~~~~

## 06　ユーザー　2026-12-06 07:49:04 JST

~~~~text
NAVIGATION技法に昇華させていきたい。　それに伴って適切に定義や目的を考えていこう。
~~~~

## 07　AI　2026-12-06 07:49:34 JST

~~~~text
AODの **NAVIGATION技法** が引き受けるのは、**文書群を作った時点では予想していなかった問いでも、後から来たAIが、自分の目的に照らして読み先を選び、判断に必要な情報まで辿れるようにすること**だと考えます。

**定義案**

> **AOD方法論のNAVIGATION技法は、文書群の各入口で、そこから辿れる情報の範囲を示し、読み手が自身の問いに応じて次の読み先を選べるようにする技法である。文書を作成・更新する側はこの案内を構成・維持し、読み手は判断に必要な根拠が得られるまで案内を辿る。**

この技法が必要になるのは、**文書を整理する時点と、それを使う時点では、主体が持つコンテキストが違う**からです。たとえば、セーブ互換仕様を書いた時点では、担当者は新機能の実装を考えていたとします。半年後のAIが知りたいのは「移行に失敗したときの正しい動作」かもしれませんし、「なぜその動作を採用したのか」かもしれません。入口で「現行の互換仕様」と「採用に至った議論」のどちらへ辿れるかが分かれば、文書を作った側がその問いを予測していなくても、読み手が自分で選べます。必要な範囲だけをコンテキストに取り込めるのは、その選択ができた結果です。

**Label技法との境界**もここで明確になります。Label技法が成立させるのは、**対象に初めて出会った時点で、それが何か分かること**です。NAVIGATION技法が成立させるのは、**今いる場所から、どの対象を選べば目的の情報へ近づけるか分かること**です。個々のファイルに優れたLabelが付いていても、入口からその候補に出会えなければ、AIは選べません。候補に出会える場所を設け、そこにLabelを提示して次へ辿れるようにするところまでが、NAVIGATIONの責務です。

すでに合意している「各階層に `INDEX.md` を置く」「直下の文書と子フォルダをLabelで案内する」「構成の変更時に案内も更新する」は、この目的を実現する具体的な手順として位置づけられます。今回まず採用を提案したいのは、その上に置く **「将来の読み手に、問いに応じて経路を選べる状態を用意する」** という契約です。
~~~~

## 08　ユーザー　2026-12-06 07:51:15 JST

~~~~text
問　という事象に限定しないほうがいい。　単に、文書群の各入口で、そこからたどれる情報の範囲を示し、　読み手が適切にその構造と情報を把握できるようにする技法。　　なぜ問いとしないかというと、単に調査の時や修正の時や追記の時など様々な参照タイミングでも、適切にナビゲーションできるようにしたいから。
~~~~

## 09　AI　2026-12-06 07:51:29 JST

~~~~text
「問いに答える」ことを定義の中心に置くと、既存文書の修正や、新しい情報の追記先を決める場面が抜け落ちますね。いただいた意図を踏まえて、次の定義を提案します。

> **AOD方法論のNAVIGATION技法は、文書群の各入口で、そこから辿れる情報の範囲を示し、読み手が文書群の構造と各部分が扱う情報を把握できるようにする技法である。**

ここでいう「把握」とは、入口を見た段階で、**この文書群がどう分かれ、どこに何があるか**が分かることです。たとえばセーブ管理の仕様が「保存形式」「読み込み時の互換性」「移行手順」に分かれていれば、初めて来たAIはそこで全体の構成をつかめます。調査の際は参照先を、修正の際は変更が関わる範囲を、追記の際は新しい記述を置く場所を、同じ案内から判断できます。

この定義なら、**Label技法**は一つの対象に出会ったときに「それが何か」を伝え、**NAVIGATION技法**は文書群の入口で「どこに何があり、各部分がどの範囲を扱うか」を伝える、という責務になります。各階層の `INDEX.md` に直下の文書と子フォルダのLabelを置く既存の規則は、その責務を実現する具体的な手順として位置づけられます。
~~~~

## 10　ユーザー　2026-12-06 07:52:42 JST

~~~~text
いや、というよりは　NAVIGATION技法はINDEX.md の配置やその記述方法やINDEX.md 自体の利用方法を制定する技法で、　Label技法はそのNAVIGATION技法の中に存在する子技法適な立ち位置。
~~~~

## 11　AI　2026-12-06 07:53:00 JST

~~~~text
AOD方法論では、**NAVIGATION技法が `INDEX.md` の運用全体を定め、その中で、個々の参照先の示し方をLabel技法が担う**、という親子関係ですね。先ほどは両者を同列に捉えていました。

この位置づけなら、NAVIGATION技法の定義と目的は次のように整理できます。

> **定義案**　AOD方法論のNAVIGATION技法は、文書群の各階層で入口となる `INDEX.md` の配置・記述・利用方法を定める技法である。
>
> **目的案**　`INDEX.md` を通じて、そこから辿れる文書群の構造と、各部分が扱う情報の範囲を把握できるようにする。これにより、調査・修正・追記など、そのときの作業に応じて参照先や記述先を判断できる。

たとえば、あるフォルダに文書を一つ追加したとき、**「そのフォルダの `INDEX.md` に新しい文書を載せる。親の索引では、そのフォルダが担う範囲が変わったときに案内を更新する」**と定めるのがNAVIGATION技法です。その一件を載せるときに、**「本文を知る前に、それが何の文書で、どの範囲を扱うかが伝わるように書く」**と定めるのが、配下のLabel技法です。

この整理なら、RECORDSやWorkドキュメントにも同じ関係を適用できます。各階層の索引にはNAVIGATION技法を使い、そこに載せるthreadや文書の案内には、その子技法であるLabel技法を使います。
~~~~

## 12　ユーザー　2026-12-06 07:53:18 JST

~~~~text
それで一旦整理して、リポジトリも反映してほしい。
~~~~

## 13　AI　2026-12-06 07:53:23 JST

~~~~text
NAVIGATION技法を `INDEX.md` の配置・記述・利用を定める親技法として整理します。Label技法の本文と、RECORDS・Workからの参照も確認し、どの規則を参照すればよいかが一貫するように反映します。
~~~~

## 14　AI　2026-12-06 07:55:27 JST

~~~~text
AOD方法論で、**NAVIGATION技法を各階層の `INDEX.md` の配置・記述・利用方法を定める技法**として定義しました。目的は、読み手が文書群の構造と各部分が扱う範囲を把握し、調査・修正・追記など、そのときの作業に合う参照先や記述先を選べることです。[NAVIGATION技法の本文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NAVIGATION.md)

**Label技法はNAVIGATIONの子技法**とし、索引に載せる一件一件について、対象の内容を知る前に、その存在と扱う情報の範囲を伝える役割を明記しました。AODの索引でも、この親子関係が見える配置にしました。[Label技法の本文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/LABELS.md)・[AODの索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md)

RECORDS、Workの `context/`、作業コンテキストにも同じ関係を反映し、更新したリンクの参照先を確認しました。変更は未コミットです。
~~~~

## 15　ユーザー　2026-12-06 07:56:00 JST

~~~~text
実際にINDEX.md をどのように記述するか、具体例と共に考えていこう。
~~~~

## 16　AI　2026-12-06 07:56:40 JST

~~~~text
AODのNAVIGATION技法では、`INDEX.md` を開いた時点で、読み手が **「今いる場所は文書群のどの部分か」「直下の各項目は何を引き受けているか」** を把握できる書き方がよいと思います。これが分かれば、初めて構成を見るときにも、既存仕様を修正するときにも、新しい記述の置き場所を選ぶときにも使えます。

すでに決めているのは、**各階層の `INDEX.md` は直下の文書と子フォルダを案内し、個々の案内にはLabel技法を使う**ことです。今回の提案は、索引の本文を **「見出し」「必要に応じた範囲説明」「直下の項目のラベル」** で構成することです。

### 具体例：セーブ管理の索引

ゲームの開発文書に `documents/save-system/INDEX.md` があるとします。以下は、Notation技法に合わせて英語で書いた正本の例です。

```markdown
# Save system

This directory covers save data on disk and how the game loads it.
Player-facing save and load screens are documented under the game UI.

- [Save file format](file-format.md) — On-disk fields, their types, and which fields are required.
- [Load compatibility](compatibility/INDEX.md) — Which save versions the game can load and when migration is required.
- [Write recovery](write-recovery.md) — How the game preserves the last valid save when a write is interrupted.
```

この例で冒頭の説明を置いた理由は、**「セーブ管理」という名前だけでは、セーブ画面の仕様まで含むか判断しにくい**からです。ここで境界を示しておけば、「保存に失敗したとき既存データをどう守るか」を修正する人は `Write recovery` を選べますし、「失敗時に画面に出すメッセージ」を追記する人はUI側を選べます。

### 一段下の索引は、そこで初めて必要になる違いを示す

先ほどの `compatibility/INDEX.md` は、たとえば次の内容です。

```markdown
# Save load compatibility

- [Supported versions](supported-versions.md) — For each save version, whether loading is direct, requires migration, or is unsupported.
- [Migration procedure](migration.md) — The order of migration steps and how a failed step affects loading.
```

ここではタイトルと二つのラベルだけで範囲が伝わるので、冒頭の説明を置いていません。親の索引では「互換性を扱う場所がある」ことが分かり、子の索引に入ると「対応可否を決める仕様」と「移行を実行する手順」の違いが分かります。

たとえば新たに `v3` 対応を決めた場合、**対応可否の追記先**は `supported-versions.md` です。新しい移行操作も必要なら、**手順の追記先**は `migration.md` です。`v3` の追加が既にラベルで示した範囲に収まるなら、索引の記述はそのまま使えます。

この例から、**今回の仕様案**としては次の三点を採用したいです。

1. **見出しには、その階層が扱う主題を書く。** 読み手が子の索引を直接開いても、どこにいるか分かる名前にします。
2. **範囲説明は、見出しとラベルだけでは境界を判断しにくいときに置く。** 特に、隣り合う領域のどちらへ参照・追記するかが変わる場合に意味があります。
3. **各ラベルには、隣の候補と選び分けられる違いを書く。** NAVIGATION技法が「この索引でどの項目を案内するか」を定め、Label技法が「その一件をどう表すか」を定めます。
~~~~

## 17　ユーザー　2026-12-06 07:58:30 JST

~~~~text
これで行こうか。リポジトリにも反映
~~~~

## 18　AI　2026-12-06 07:58:35 JST

~~~~text
合意した `INDEX.md` の書き方をNAVIGATION技法の本文に反映します。親子二つの索引例を並べ、範囲説明を置く条件と、仕様を追記しても索引の更新が要らない場合を示します。
~~~~

## 19　AI　2026-12-06 07:59:42 JST

~~~~text
AODのNAVIGATION技法に、`INDEX.md` を **「その階層の主題を示す見出し → 必要に応じた範囲説明 → 直下の項目を選び分けられるラベル」** の順に書く規則を反映しました。[NAVIGATION技法の本文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NAVIGATION.md)

セーブ管理の親索引では、保存仕様と画面仕様の境界を説明しています。互換性を扱う子索引では、見出しとラベルだけで「対応バージョンの仕様」と「移行手順」を選び分けられる例を載せました。新たにv3対応を追記しても、各文書が扱う範囲が同じなら索引はそのまま使えます。

AODの索引と作業コンテキストも更新し、記入例へのリンクを確認しました。変更は未コミットです。
~~~~

## 20　ユーザー　2026-12-06 07:59:56 JST

~~~~text
コミットと、records記録を行って
~~~~
