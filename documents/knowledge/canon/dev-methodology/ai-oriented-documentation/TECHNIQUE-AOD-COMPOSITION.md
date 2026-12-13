# AOD-COMPOSITION技法

- updated_at: 2026-12-13-20-21-02

**AOD-COMPOSITION技法は、開発文書を作成・改訂するとき、読み手と文書の目的に照らして、何を伝え、その理解・判断・実行を支えるためにどの根拠・条件・例を本文に含めるかを決める技法である。** 選んだ内容を表す言語や記法は、AOD-NOTATION技法で扱う。AOD-NOTATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md`）

## NALを避けるために対比の目的を確かめる

読み手が必要とする判断材料・手順と、その適用条件を直接示す（RTC哲学のPositive-first）。旧案や別の解釈に言及するときは、その対比によって読み手が何を判断できるかを確かめる。対比を外しても必要な判断材料・正確さ・安全性・検証可能性を保てて、主な目的がその案を否定することだけなら、その言及を省く。これにより、読み手の目的を超えて代替案を持ち込むNAL（Negative Alternative Leakage）を避ける。比較に必要な候補、移行元を識別する条件、安全上の禁止、既知の誤解を解く反例は、それぞれが判断に必要な範囲で明示する。RTCにおけるNALの適用範囲（参照：`dev-philosophy/rtc/NAL.md`）

たとえば、ゲームの新規セーブを実装するAIには「新規セーブはv2形式で書き込む」と示す。旧形式からの移行を実装するAIには「v1のセーブを読み込んだらv2に変換する。変換に失敗したら読み込みを中止する」と示す。後者では、旧形式と失敗時の動作を省くと実装が変わる。

### 否定・不採用・撤回を本文に残す場合

ユーザーが否定や撤回の記述を明示的に求めたときは、指定された内容を本文に残す。また、その判断自体が文書の扱う経緯を理解するうえで重要なら、書き手の判断で残せる。どちらの場合も、何が当時の判断で、現在は何が有効かを読み分けられるように書く。AOD-HISTORY技法で過去に触れる条件（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-HISTORY.md#現行文書で過去に触れる条件`）

たとえば、ゲームの互換性方針が決まった経緯を伝える文書なら、「v2への移行時にセーブを初期化する案は、プレイ履歴の引き継ぎを利用者に約束していたため却下した」と記せる。ここで読み手に伝えたいのは、どの約束が採否を決めたかである。

この判断は、読み手に向けて説明を書く場面に適用する。AOD-RECORDS技法で収録する原文は当時の表現を保ち、翻訳では正本にある内容と条件を訳文に引き継ぐ。AOD-RECORDS技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#原記録を保つ`）・AOD-TRANSLATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md`）
