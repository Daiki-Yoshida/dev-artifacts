# 知識の保守に関する用語

- updated_at: 2026-12-06-12-09-00

## 原記録

AODのRECORDS技法で保全した原文・原資料。日本語表記は「原記録」。[取り込み元](#取り込み元)・[原記録の保全](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#原記録を保つ)・[DevArtifacts固有の記録規則](../../../knowledge/records/RECORDS.md)

## 取り込み元

ある取り込み回で収録の対象にした会話履歴や、その時点の資料の版。転記の正確さを確かめるときは、原記録を取り込み元と照合する。元のチャットに "30秒"、転記した対話に "3秒" とあれば、転記した箇所を訂正する。[原記録](#原記録)・[RECORDS技法の訂正規則](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#取り込み後に誤りが見つかったとき)

- `intake source` / `取り込み元`

## 記録スレッド

AODのRECORDS技法で、一続きの経過を辿る単位。日本語表記は「記録スレッド」。[スレッドの範囲](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#threadと配下のフォルダを選ぶ)・[このリポジトリのスレッド接頭辞](../../../knowledge/records/RECORDS.md#threads-and-intakes)

## 取り込み回

AODの記録スレッドに一度に収めた記録。日本語表記は「取り込み回」。[一回に収める範囲](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#記録を始めて取り込む)・[このリポジトリの取り込み回の命名](../../../knowledge/records/RECORDS.md#threads-and-intakes)

## 主題別本文

開発哲学・開発方法論の一つの主題を記した日本語本文。これらの本文が開発哲学・開発方法論の実体を構成する。創案者が現時点の内容を議論し改訂する対象であり、AI向け配布物の作成元となる。日本語では「`subjects/` の主題別本文」と呼ぶ。[主題別本文の編集規則](../../../knowledge/subjects/SUBJECTS.md)

SCB哲学の名称（Subject / Contract / Boundary）における “subject” は、対象を捉え、定義し、判断する立場である「主体」を指す。[SCBにおける主体](../../../knowledge/subjects/dev-philosophy/scb/PHILOSOPHY.md#d2-1)

## 配布物

利用先プロジェクトのAI向けに、主題別本文から作成し、配布する文書。適用に必要な文脈と依存先は配布パック内で得られる。日本語表記は「配布物」。[利用先プロジェクト](#利用先プロジェクト)・[配布の範囲](../AOD_APPLICATION.md#知識と配布)

## 利用先プロジェクト

DevArtifactsの配布物を受け取って使うプロジェクト。そのAIが受け取るのは配布パックだけなので、AIが必要とする文脈・定義・依存先・条件・例外・手順はパック内に収める。[配布物](#配布物)・[配布の範囲](../AOD_APPLICATION.md#知識と配布)

- `consuming project` / `利用先プロジェクト`

## 正本

現行の指針を確認・改訂するときに基準とする文書。`documents/repository/` の保守文書では英語の文書が正本で、`ja/` 内の対応するファイルがその日本語訳である。ある時点で何が表現されたかを確かめるとき、RTC哲学では当時の表現である「原本」に立ち返る。[AODのTranslation技法](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-TRANSLATION.md)・[RTCにおける原本と解釈](../../../knowledge/subjects/dev-philosophy/rtc/PHILOSOPHY.md#original-and-meaning)

- `canonical document` / `正本`

## 文書フォルダ

開発文書を主題ごとに整理するフォルダ。AODでは、その直下にある対象を案内する `INDEX.md` を置く。子フォルダはそれぞれの用途で扱いを決める。たとえば、取り込み回の索引は記録者が保守し、収録した草案に元から含まれていた索引はその草案の一部として保全する。[AODにおける索引の配置](../../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-NAVIGATION.md#索引を配置し直下の対象を案内する)・[収録したフォルダの扱い](../../../knowledge/records/RECORDS.md#captured-folders-and-editorial-notes)

- `document folder` / `文書フォルダ`
