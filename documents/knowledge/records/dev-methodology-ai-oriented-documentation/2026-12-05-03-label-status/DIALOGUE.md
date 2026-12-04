# 定義を見直す直前のLabelの現状確認

## 01　ユーザー　2026-12-05 04:34:25 JST

~~~~text
Ｌａｂｅｌってどうなっている？
~~~~

## 02　ユーザー　2026-12-05 04:34:55 JST

~~~~text
Labelって今どうなっている？
~~~~

## 03　AI　2026-12-05 04:34:58 JST

~~~~text
AOD方法論のLabelの定義と、移行後のdev-artifactsの原記録で実際にどう使われているかを確認します。
~~~~

## 04　AI　2026-12-05 04:35:23 JST

~~~~text
**Labelは、AOD方法論の共通の仕組みとして定義済みです。** 役割は、参照先を開く前に「何について、どんな性質の情報を、どの範囲まで取得できるか」を判断できるようにすることです。AIは今の問いとLabelを照らし合わせ、必要な本文や節だけを読みます。[Labelの定義と使い方](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/LABELS.md)

**書き方**は `- [対象名](参照先) — 短い説明` が標準です。対象名には探したい主題を、説明には隣の候補と選び分けるための情報を書きます。たとえば「RECORDSでLabelを使う範囲」という実際のLabelには、**「AOD共通のLabelをthreadとその配下のフォルダにどう用いるかを再確認した対話。ユーザーによる適用範囲の訂正を含む」**とあります。これを見れば、現行の書式を知りたいときは定義本文を、適用範囲を決めた経緯を知りたいときはこの対話を選べます。[実際のLabel](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-ai-oriented-documentation/INDEX.md:6)

**dev-artifacts自身のRECORDSでは、先ほどの移行で現役の32スレッド・69回分に適用しました。** 各 `INDEX.md` が案内するのは直下だけで、階層ごとに選ぶ対象が変わります。[原記録の入口](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/INDEX.md)

| Labelを置く場所 | 開く前に判断できること |
|---|---|
| `records/INDEX.md` | どのthreadで、自分が知りたい経過を辿れるか |
| 各threadの `INDEX.md` | どの取り込み回に、探している議論や当時の版の資料があるか |
| 各取り込み回の `INDEX.md` | 対話の原文、出典と収録範囲、保存資料のどれを開けばよいか |

RECORDSでは、Labelは原文の外に置きます。どの議論を収めたかは取り込み回のLabelで示すので、会話を取り込むたびに個々の発言へLabelを付ける作業は不要です。Work方法論でも、この同じAODの仕組みを `context/` に適用し、AIがそのWork固有の知識を選んで読めるようにしています。[RECORDSでの適用規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md:23)・[Workでの適用規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/work/DOCUMENTS.md:36)
~~~~
