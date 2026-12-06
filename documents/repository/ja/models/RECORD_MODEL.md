# DevArtifactsにおける原記録

- updated_at: 2026-12-06-11-42-28

DevArtifactsで原記録を取り込むときは、AODのRECORDS技法と、このリポジトリの取り決めを使う。[取り込み手順](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#記録を始めて取り込む)・[記録スレッドの索引](../../../knowledge/records/INDEX.md)

## スレッドと取り込み回

依頼者がスレッドを指定したときは、そのスレッドを使う。哲学と方法論のスレッドには、スレッド全体の主題に応じて英語名の先頭に `dev-philosophy-` または `dev-methodology-` を付ける。たとえば、`dev-philosophy-environment-and-independence` で方法論の例を挙げた場合、その例も同じ哲学スレッドに収める。

取り込み回は `documents/knowledge/records/<thread-name>/YYYY-MM-DD-NN-<short-name>/` に作る。取り込み日と、収めた内容を表すハイフン区切りの短い英語名を使う。連番はスレッドごと・取り込み日ごとに `01` から始め、既存の最大連番の次を使う。過去のパスが連番で終わっていれば、同じスレッドでその接頭部分を持つ取り込み回を指す。旧形式の記録は原記録のルート直下の `legacy-format/` にある。

## 収録したフォルダと編集者による注記

収録したフォルダを案内する目録を追加したら、取り込み回の索引からその目録へリンクする。収録したフォルダと編集者が加える情報の扱いは、RECORDS技法に従う。[原記録の保存](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#原記録を保つ)

記録者が作成する索引・目録・出典注記にNotation技法とVersioning技法を適用する。[Notation技法](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-NOTATION.md)・[Versioning技法](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-VERSIONING.md)

出典の注記では、原資料の日時と取り込み日を区別し、転記に伴う書式の変更があれば明記する。取り込み後に誤りが見つかった場合は、[AODのRECORDS技法の訂正規則](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#取り込み後に誤りが見つかったとき)に従う。
