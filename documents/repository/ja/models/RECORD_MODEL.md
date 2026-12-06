# DevArtifactsにおける原記録

- updated_at: 2026-12-06-10-41-56

スレッドと範囲の選択、原資料の収録と照合、取り込み結果の報告にはAODを使う。新しい取り込み回を作るときは、原記録の索引を開き、以下のリポジトリ固有の取り決めを使う。[AODの取り込み手順](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#記録を始めて取り込む)・[DevArtifactsの原記録の索引](../../../knowledge/records/INDEX.md)

## スレッドと取り込み回

依頼者がスレッドを指定したときは、そのスレッドを使う。哲学と方法論のスレッドには、スレッド全体の主題に応じて英語名の先頭に `dev-philosophy-` または `dev-methodology-` を付ける。たとえば、`dev-philosophy-environment-and-independence` で方法論の例を挙げた場合、その例も同じ哲学スレッドに収める。

取り込み回は `documents/knowledge/records/<thread-name>/YYYY-MM-DD-NN-<short-name>/` に作る。取り込み日と、収めた内容を表すハイフン区切りの短い英語名を使う。連番はスレッドごと・取り込み日ごとに `01` から始め、既存の最大連番の次を使う。過去のパスが連番で終わっていれば、同じスレッドでその接頭部分を持つ取り込み回を指す。旧形式の記録は原記録のルート直下の `legacy-format/` にある。

## 収録したフォルダと編集者による注記

収録する各フォルダは、元の構成・索引・リンクごと保存する。編集者によるリンクや新しい目録は収録した原資料の外に置き、取り込み回の索引から目録へ案内する。記録者が作成する索引・目録・出典注記にはAODのNotation技法を適用する。照合に使う引用文や識別子は原表記を保つ。[Notation技法](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-NOTATION.md)

記録を案内する索引・目録・出典注記を作成または編集したときは、そのファイルの最終編集時刻をタイトル直後の `updated_at` に記す。取り込み日と原資料の日時は、それぞれの出来事の時点を示す。 [Versioning技法](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-VERSIONING.md)

出典の注記では、原資料の日時と取り込み日を区別し、転記に伴う書式の変更があれば明記する。取り込み後に誤りが見つかった場合は、[AODのRECORDS技法の訂正規則](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#取り込み後に誤りが見つかったとき)に従う。
