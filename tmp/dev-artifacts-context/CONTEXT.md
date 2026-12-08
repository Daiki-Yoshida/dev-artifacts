# dev-artifacts 全般の作業コンテキスト

現在の再開地点は[再構成Workの状態](../../documents/works/refactor/rebuild-dev-artifacts/STATE.md)、設計判断の前提は[Workコンテキストの索引](../../documents/works/refactor/rebuild-dev-artifacts/context/INDEX.md)に記す。

## Work制定前のメモ

当時のローカル作業メモ。2026-11-30 時点。対象は `Daiki-Yoshida/dev-artifacts` の `refactor/rebuild-dev-artifacts`（push済みの先頭 `5ded7a6`）。旧構成との比較には、再構成開始直前の `main`（`8b466a6`）を使った。

当時のWork方法論の検討は[作業メモ](work/CONTEXT.md)にある。

ユーザーへの説明では、仕組みが属する方法論、対象、適用する場面を示す。たとえば「AOD共通のLabelの書式」と「AODのRECORDSで会話を取り込むときにLabelを置く階層」は、話題を移す際にどちらの話かを明示する。

AI指向文書運用方法論（`ai-oriented-documentation`）は、内容がある程度固まった段階で、このリポジトリ自身の文書とAIの作業コンテキストにも適用する。制定時からこれらの利用場面を考慮する。[専用コンテキストの自己適用方針](ai-oriented-documentation/CONTEXT.md#自分たちの文書にも適用する方針)

## dev-artifacts が果たす目的

ユーザーが実現したいのは、他のプロジェクトでも、そこに参加したAIにSERA開発哲学とそれに基づく方法論を渡し、そのAIが実際の開発判断でそれらに従えるようにすること。この対話でAIが草案を読み、SERAを上位に置いて設計の判断を捉え直したことは、利用先で実現したいことの具体例である。

**利用先のAIが dev-artifacts の知識として参照するのは、配布された `artifacts/` だけである。** `records/` の原文に戻り、`canon/` で体系の意味を照合するのは、dev-artifacts を作成・保守する側の仕事である。利用先での判断に必要な概念、優先順位、条件・例外は、パック内で辿って理解できる形で届ける。再構成案は、この対話や上流の文書を読んでいないAIが、配布物だけからSERAを目の前の選択に適用できるかに照らして考える。[旧仕様の自己完結配布](https://github.com/Daiki-Yoshida/dev-artifacts/blob/8b466a6/documents/knowledge/system/ARTIFACT_MODEL.md#10-self-contained-delivery)・[配布するツリーを指定する実装](../../install.sh)

## このブランチで最上位に置く開発判断基準

2026-11-29 のユーザーの明示指示。**dev-artifacts 自体の開発にもSERA開発哲学を適用し、仕様検討・設計・実装・レビューの最上位の判断基準とする。** 今議論している開発方法論の共通規則も、その適用対象である。規則を設ける理由は、このリポジトリで誰のどの欲求を満たし、何を引き受けたかに照らして説明する。オブジェクト指向やYAGNIを含む既存の開発思想・指針は、SERAに照らして、この主体の目的と引き受けた責務を満たすと説明できる範囲で用いる。判断が衝突した場合はSERAに従う。

### この指示を作業に適用する際の理解

- **問いの立て方。** ユーザーが何を一つの全体として実現したいのかを基点に、SERA自身の定義から考える。哲学に明示されたこと、既存の定義から導けること、ユーザーに属する新しい価値判断、方法論で選べる具体的手段を区別する。[SCB「本体系の前提と読み方」](../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#chapter-0)
- **境界と分割。** 独立した責務に契約と内部自由を与えられること自体に価値がある。その階層の責務について契約による分割をまず検討し、一体で担うならその意味・構造上の理由を示す。クラス、インターフェイス、フォルダは具体的な表現の候補。どれを設けるかは、その境界で何を引き受け、内側の何を自由にできるかから判断する。[SCB「境界面理論」](../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#chapter-5)・[契約と内部自由](../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#chapter-3)
- **必要性と先行設計。** AJFのAONは、同じ目的と責務に照らして「必要なものはすべて。必要なものだけ」を求める。高コストな保証も、引き受けた以上は必要性が残る。ある機構を加えるならどの必要を満たすか、外すなら残る保証を何が支えるかを示す。費用・期限そのものを引き受けた場合はそれも条件に含める。将来の要否が未確定な基盤をどこまで先に設計・実装するかは、利用実態や後から変更する負担などに即して方法論で判断する。[AJF「必要と選択」](../../documents/knowledge/canon/dev-philosophy/ajf/PHILOSOPHY.md#purpose-and-responsibility)・[AON採用時のユーザー原文](../../documents/knowledge/records/dev-philosophy-aon-principle/2026-11-28-01-aon-adoption/files/USER_MESSAGES.md)・[YAGNIについての先行発言](../../documents/knowledge/records/dev-methodology-yagni-and-encapsulation-horizon/2026-11-28-01-guideline-scope/DIALOGUE.md)・[先行設計を方法論で検討するとした記録](../../documents/knowledge/records/dev-philosophy-sera-review-and-provisional-adoption/2026-11-28-03-provisional-adoption/files/RECORD.md)

## ユーザーと確認したこと

再構成の仕様を決める段階では、開発哲学・開発方法論の本文に先立って、リポジトリの各層が何を担うかを整理した。

| 場所 | 引き継ぐ役割 |
| --- | --- |
| `documents/knowledge/records/` | 取り込み対象の議論や資料を当時の原文のまま残す。誤解や訂正も、そのやり取りの一部として保存する。 |
| `documents/knowledge/canon/` | 開発哲学・開発方法論の実体となる日本語の本文群（CANON）。提案・仮決定・採用は、各本文で区別する。議論して定めた内容を直接反映し、原記録を材料にする場合は原文の意味・条件・採否を保つ。 |
| `artifacts/` | CANONの本文をもとに、AI が作業で使う文書を作る。その判断に不要な情報を省き、必要な前提・条件・例外を一緒に読めるよう文脈を組む。 |

開発哲学と開発方法論という軸の導入を受けて、三者の役割を引き継ぎつつ、具体仕様を見直したいというのがユーザーの意図。旧仕様の個々の命名・分割・参照・配布規則を続けるかは、それぞれに判断する。

## 現ブランチで確認した仕様

- **原記録** — 原記録を取り込む場面では、[AODのRECORDS技法の手順](../../documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#記録を始めて取り込む)を使う。DevArtifactsが採用した配置・接頭辞・採番と旧パスの読み方は[リポジトリ固有の記録規則](../../documents/knowledge/records/RECORDS.md)にある。旧構成では取り込みごとに `YYYY-MM-DD-題名/` を設け、選定した完全な発言群も保存できた。
- **CANON** — 上位区分は `dev-philosophy/` と `dev-methodology/`。創案者は日本語の本文を直接読み、配布先の都合から独立して意味を検討・改訂する。原記録から取り入れた箇所は編集時に原文と照合し、本文・索引には原記録への参照や引用を置かない。旧構成では、各主題の本文から根拠となる原記録を参照できた。[主題別本文の編集規則](../../documents/knowledge/canon/CANON.md)・[編集と検証の手順](../../documents/knowledge/canon/EDITING.md)
- **AI 向け配布物** — 旧版はパック全体を配り、AI は小さな索引からタスクに必要な文書を選んで読んだ。現ブランチの `artifacts/` は `.gitkeep` のみ。`install.sh` の取得元は公開中の `main`。再構成版の索引、分割単位、言語をどうするかは、この対話では未決。[旧版の配布モデル](https://github.com/Daiki-Yoshida/dev-artifacts/blob/8b466a6/documents/knowledge/system/ARTIFACT_MODEL.md)・[現ブランチの配布処理](../../install.sh)

## 開発哲学の読了範囲と、設計判断で参照する箇所

2026-11-29、[草案スレッドの収録記録](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/RECORD.md)と、そこに列挙された六資料を全文読了した。原版は `d0ecefb`。方法論を検討する基準として2026-11-26に仮決定された対象は四本文で、同時点の付属資料は[体系名・責務境界・改番の経緯](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/files/A3_PHILOSOPHY_SYSTEMS.md)と[SCBの用語索引](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/files/A3_UBIQUITOUS_LANGUAGE.md)。以下は再開時の読書メモ。

- **SCB（主体）** — 主体は、ある関わりで捉え、定義し、判断する立場。同じ個体も異なる主体を担う。主体にとっての情報Pは認識の撮影で成立し、その撮影は不完全でもあり得る。定義・命名・本質・契約・境界は、一つのまとまりを定める営みの側面。契約内容の定義、具体的な合意による成立、実態による履行は別々に問う。構造は基点主体が求める全体から考え、枝ごとの委譲先までの幅と、その内側の分割粒度を区別する。独立した責務と内部自由が成立するか、一体で担う積極的理由があるかで区切る。変更の際はどの契約に乖離があるか、下位の変更で上位の契約を保てるかを見る。[草案第0〜6章](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/files/A3_PHILOSOPHY_DRAFT.md)
- **EIC（環境）** — 活動の基盤として捉える存在・状態・関係と、その主体が管理を引き受けた範囲を区別する。清潔さは内部自由を保ち、境界外へ現れるべきでない状態や作用を出さず、残さないこと。提供を引き受けた操作は、その入口・条件・作用範囲を示し、環境の構造で履行する。再開時には今も使える状態を確かめ、失われた条件を再形成する。再現する活動にも、それを支える環境が要る。[草案第1〜5節](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/files/A3_STATE_CONTROL_DRAFT.md)
- **RTC（記録）** — 当時の表現、発言者の意図、対象の実態、現在の採否は、それぞれ違う照合先を持つ。後続発言も、当時の意図の補足・誤認の訂正・現在の要求変更のどれに当たるかを内容で読む。誤った案もその評価と経緯ごと保存する意味がある。伝達では受け手が今必要とする意味を直接示し、誤解を解くために効く反例や条件を残す。提示時の省略を原本や体系化した意味の削除へ逆適用しない。再開用の説明は当時の判断へ戻る手掛かりを持つ。[草案第1〜6節](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/files/A3_TRUTH_SOURCE_DRAFT.md)
- **AJF（実現）** — 何を実現したいかが判断の範囲を定める。AON（All and Only Necessary）は同じ目的・責務に照らして「必要なものはすべて、必要なものだけ」を求める。ある手段の要否を保留しても、引き受けた保証は続く。部分がそれぞれ履行されても、全体には部分同士の接続が必要な場合がある。結果は誰のどの必要をいつ満たしたか、当時の選択がそこへどう寄与したかに照らして扱う。[草案第1〜3節](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/files/A3_PURPOSE_NECESSITY_DRAFT.md)

このブランチでの適用例として、同じやり取りを `records/` に保存し、`canon/` で説明し、`artifacts/` でAIへ渡す場合を考えられる。原文の往復を保てたか、訂正によって結論が変わる条件を説明できたか、利用側がその条件のもとで判断できたかは、別々に確かめる。哲学が示す関係と、それを満たすために今回提案する具体仕様を区別する。

## 三層の役割と開発哲学の整備経過

ユーザーは、三者の役割と、利用先のAIが参照するのは `artifacts/` だけであるという理解について「想定とほとんど相違がない」と述べた。続いて、ユーザーは以下の存在理由についても「その通り」と確認した。

**確認した存在理由。** 原記録を読む順番は議論が進んだ順番であり、ある主題を理解するのに適した順番とは限らない。複数の場に分かれた定義・反論・訂正・採否を原文に照らして組み立て、哲学・方法論そのものを、特定の配布用途から独立して読める本文として持つのが `canon/` の役割。同じ条件を変えたらなぜ答えが変わるかまで、その本文から説明できることが目安になる。ここがあれば、配布時には「どの意味が成り立つか」をその都度解釈し直さず、「このAIの作業にはそのうち何が必要か」を選べる。配布文で失われた条件と、本文作成時の解釈の誤りも別々に検証できる。[設置時のユーザー原文](../../documents/knowledge/records/legacy-format/2026-09-21-records-subjects-model/RECORD.md)・[現行の定義](../../documents/knowledge/canon/CANON.md)・[検証手順](../../documents/knowledge/canon/EDITING.md)

**2026-11-29、原記録から本文を整理する規則を採用。** ユーザーが議論上の規則案を了承し、ブランチの[定義と構成](../../documents/knowledge/canon/CANON.md)・[執筆と検証の手順](../../documents/knowledge/canon/EDITING.md)に反映した。今後この作業を再開するときは、この二文書を使う。

この規則を定めた対話と採用時の文書は `1b09ed1` で保存した。[対話の収録範囲と採用版](../../documents/knowledge/records/subject-model-redesign/2026-11-29-01-subject-organization-rules/RECORD.md)

上位は開発哲学と開発方法論に分け、哲学はSERA四体系、方法論は個々の方法論を樹立した時点で名前と配置を定める。各体系の内部では、主題と問いを基点に独立して読める本文を執筆する。全文を書き起こせる一方、意味の省略は重複と主題からの完全な逸脱に限る。採否・理由・条件・例外・主張の強さを保ち、参照や引用で説明を代用しない。完成時は本文単独での理解と、編集者による原記録との照合の両側から確かめる。

**ユーザーが示した方針（canon → artifacts）。** ここでは利用先のAIへの伝達を目的とした取捨選択と変形が主になる。AIが一つの作業で読み込むコンテキストを絞り、可読性とトークン消費を考慮して言語・表現・構造・ファイル分割や読み順を選ぶ。NALへの対処として、現在使う判断を直接示し、不要な不採用案を否定のために持ち込まない。判断を変える前提・条件・例外や、具体的な誤解を解くために必要な対比は、配布パック内で理解できる形で残す。具体的にどの言語やファイル配置を採るかは今後の設計事項。

**開発哲学の本文に着手。** 四哲学が共有する基礎から読むため、初回はSERAの入口とSCB第0・1章を対象にした。入口では既存の指針をどの基準で採るか、第0章では外部理論との語義の比較と体系内部の矛盾の検討、第1章ではAとその外側を区別することと境界の成立を扱った。照合には[SCB草案の第0・1章](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/files/A3_PHILOSOPHY_DRAFT.md)、[匿名レビューへの応答](../../documents/knowledge/records/dev-philosophy-anonymous-contract-review/2026-11-28-01-anonymous-review-reassessment/files/USER_MESSAGES.md)、[命名と境界に関する発言](../../documents/knowledge/records/dev-philosophy-naming-contract-boundary-equivalence/2026-11-28-01-naming-contract-equivalence/files/USER_MESSAGES.md)、[AONの採用](../../documents/knowledge/records/dev-philosophy-aon-principle/2026-11-28-01-aon-adoption/files/USER_MESSAGES.md)を用いた。

### 当初の進め方と改稿の経過

既存の哲学本文を生かし、[11月26日の四草案](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/RECORD.md)の各章が答える問いを基準にする進め方で合意した。SCB第0〜6章、EIC第1〜5章、RTC第1〜6章、AJF第1〜3章の照合を踏まえ、今回は次の箇所を改稿した。

- SCB第2・4章では、歯車を自作する場合と市販品を使う場合で、製造の担い手と時計設計者に残る判断を確かめた。日時計と目印の例では、個人の定義との乖離、各当事者間で成立した二つの契約の履行、両用途を守るための共通契約を区別した。元の対話には個別の二契約が成立しているという前提も、欲求自体のフラクタル性への言及もある。[歯車の製造](../../documents/knowledge/records/dev-philosophy-contract-boundary-foundations/2026-11-28-01-subject-and-responsibility/files/USER_MESSAGES.md)・[棒の共用と欲求](../../documents/knowledge/records/dev-philosophy-contract-boundary-foundations/2026-11-28-02-desire-and-contract-renewal/files/USER_MESSAGES.md)
- EIC第3章では、保存領域を共有して干渉が起きる場合に、各環境の責務から分離を検討し、共用が必要な状態とその条件を定める過程を補った。RTC第5章では、誤りという評価と、案の内容が受け手の内で情報Pとして成立することを区別した。AJF第2章ではAONが扱う追加の容易さに、費用と手間の両方を含めた。[EICの清潔さと内部自由](../../documents/knowledge/records/dev-philosophy-environment-and-independence/2026-11-28-03-environment-and-reproducibility/files/USER_MESSAGES.md)・[誤情報の重さと鍵](../../documents/knowledge/records/dev-philosophy-truth-source-and-interpretation/2026-11-28-01-original-truth-and-nal/files/USER_MESSAGES.md)・[AONの採用](../../documents/knowledge/records/dev-philosophy-aon-principle/2026-11-28-01-aon-adoption/files/USER_MESSAGES.md)
- SERA全体では、11月20日に「信頼と検証」の責務を四体系の内側で扱うと決めたことと、11月26日に投票の例でその区別を試したことを、時系列に沿って書き分けた。[構成判断](../../documents/knowledge/records/dev-philosophy-system-naming/2026-11-28-02-three-term-names/files/RECORD.md)・[投票例を含む草案の検討](../../documents/knowledge/records/dev-philosophy-sera-review-and-provisional-adoption/2026-11-28-02-draft-applicability-review/files/sera-philosophy-draft-audit-2026-11-26.md)


### 現在の方針と開発哲学の基盤

ユーザーは、既存の章別本文に修正を重ねる方針を改め、四哲学を草案から作り直すことを選んだ。基準は[草案スレッドの四本文と付属二資料](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/RECORD.md)。補足は現在管理しているスレッドから取り、レガシー管理の記録は照合対象から外す。各体系の本文では、草案の語彙、記述の強さ、条件・反例・順序を維持する。編集経緯や出典管理は本文から除き、採否の違いは保つ。

[哲学の入口](../../documents/knowledge/canon/dev-philosophy/INDEX.md)から四つの本文に進める。各体系に一つの本文と章索引があり、SCBのD番号と用語参照表を維持した。[四本文の仮決定](../../documents/knowledge/records/dev-philosophy-sera-review-and-provisional-adoption/2026-11-28-03-provisional-adoption/files/RECORD.md)の対象は当時の本文である。補足した例や他の思想との比較を一括で正式採用した意味にはしない。

再構成は `934114e`、草案との再照合後の補足は `5ded7a6`。後者では、仮決定の対象時点を索引に明示し、SCBの語義と適用条件は本文で定めることを用語索引に記した。D1.1では「認識の撮影では、実体を完全に表現することはできず、捉え方を誤ることもある」という草案の主張の強さを本文に反映した。[SCB用語索引](../../documents/knowledge/canon/dev-philosophy/scb/GLOSSARY.md)・[SCB D1.1](../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#d1-1)

| 補足の照合先 | 哲学本文での扱い |
| --- | --- |
| [歯車の製造と材質の選定](../../documents/knowledge/records/dev-philosophy-contract-boundary-foundations/2026-11-28-01-subject-and-responsibility/files/USER_MESSAGES.md)、[日時計と目印の当事者間の契約](../../documents/knowledge/records/dev-philosophy-contract-boundary-foundations/2026-11-28-02-desire-and-contract-renewal/files/USER_MESSAGES.md) | SCBのD2.3・D4.3に、具体例の当事者と引き受けた範囲を補足。 |
| [本質・仮想的存在に関する対話](../../documents/knowledge/records/dev-philosophy-essence-and-virtual-entities/2026-11-28-01-external-dialogue-source/files/SOURCE.md) | マグカップと植木鉢の例、意味・機能・本質をめぐる他の思想との接点をSCBの比較文書に整理。 |
| [四哲学の草案を具体例で吟味した記録](../../documents/knowledge/records/dev-philosophy-sera-review-and-provisional-adoption/2026-11-28-02-draft-applicability-review/files/sera-philosophy-draft-audit-2026-11-26.md) | SERAに陶工と無記名投票、EICに境界外に残した物と届けなかった物、AJFに期限までに原本を閲覧できない場合を補足。 |
| [NALの当初の定義](../../documents/knowledge/records/dev-philosophy-nal-definition/2026-11-28-01-initial-nal-definition/files/ISSUE_190_BODY.md)、[一般化した提案と採用範囲](../../documents/knowledge/records/dev-philosophy-nal-generalization/2026-11-28-01-nal-generalization-adoption/RECORD.md) | RTC第6節につながる文書に、配布物から目的別の伝達への一般化、Positive-first、禁止・対比を残す条件を整理。 |
| [AONの命名・定義](../../documents/knowledge/records/dev-philosophy-aon-principle/2026-11-28-01-aon-adoption/files/USER_MESSAGES.md)、[AONの位置づけの訂正](../../documents/knowledge/records/dev-philosophy-realization-and-judgment/2026-11-28-01-aon-position-correction/files/USER_MESSAGES.md) | AJF第2節でNiNからAONを選んだ理由と、AONを実現の哲学に含めた判断の範囲を説明。先行設計の留保は四本文の仮決定時の判断に従う。 |

## 開発方法論の共通規則についての議論

**開発方法論の責務と適用（2026-12-04）。** 各方法論が規定するのは、対象となる行為のうち、その方法論が引き受けた責務の範囲である。規定のない判断はAIがSERAとプロジェクトの目的・契約に照らして行う。方法論の入口に共通原則を置き、各ラベルで対象行為と規定内容を示す。利用先のAIにも、入口とラベルで適用を判断し、該当する本文だけを開ける形で渡す。たとえば旧セーブの互換性を決めるのはプロジェクトの判断、その結果をWorkの達成条件に反映するのはWork、当時の資料を保全するのはAODに属する。[開発方法論の入口](../../documents/knowledge/canon/dev-methodology/INDEX.md)・[位置づけを示した対話](../../documents/knowledge/records/dev-methodology-common-rules/2026-12-04-01-methodology-scope/INDEX.md)

ユーザーは、個別の方法論を具体化する前に、dev-artifactsで「開発方法論」という存在をどう扱うかを決めたい。すべての方法論の基盤はSERA開発哲学である。各方法論には固有の特色・前提・依存先があり得る。その特色を保ちながら、何を共通化する意味があるかをSERAの本文から考える。WorkとLinux開発の例は、この抽象化が適切かを試すために挙がった。

**方法論の主目的（2026-11-30のユーザーの補足）。** 開発哲学は上位の指向・価値観・判断基準を担う。開発方法論はSERAを基盤に、対象の領域で何をどう実行するかを、読者がそのまま実践に移せる手順やプロトコルとして示す文書である。定義・目的・背景と、それを実現する戦略・戦術を説明し、具体的な実行方法を本文の中心に置く。指定する対象や細かさは各方法論が引き受ける責務に応じて選ぶ。読者に前提としてよい体系固有の知識は開発哲学まで。[哲学と方法論が規定する範囲](../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#d0-5)・[読者と実践書についてのユーザー発言](../../documents/knowledge/records/dev-methodology-work-draft/2026-11-28-03-first-reader-review/files/DIALOGUE.md#u2)

**SERAから考えた三つの論点。** 次の議論で吟味するための案として、ユーザーの了解を得てこのメモに残す。

1. **一つの方法論を立てる単位。** 基点は、その主体が何を一つの全体として実現したいか。実践で続けて行うことだけでは一体にする理由として足りない。固有の責務を引き受け、その内側で実現手段を選べるなら、契約による分割をまず検討する。一体で担う場合には、分けると誰が何を引き受けられなくなるかを考える。RTCが記録と伝達を一体で扱うのは、当時の表現を後の主体が理解し利用できるところまでを引き受けるためである。[全体からの境界探索](../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#d5-1)・[分割と統合の判断](../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4)・[四哲学の責務と関係](../../documents/knowledge/canon/dev-philosophy/SERA.md)
2. **判断の所在。** SERAは必要性や責務を考える基盤となる。個別の方法論を定める主体は適用条件や優先方針を選び、現場の実践者にはその条件のもとでなお選べることと判断の基準を伝える。ユーザーがWorkで前提にしたいGit・GitHubは、実践する環境の条件に当たる。Linux開発でのDockerファーストは手段を選ぶ際の優先方針であり、Dockerを使えない現場まで適用範囲に含めるかは別途決める問い。両者を「前提」とだけ書くと、読者は適用できるかと、適用時に何を選ぶべきかを取り違え得る。[契約に相対する内部自由](../../documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#d3-4)・[必要と選択](../../documents/knowledge/canon/dev-philosophy/ajf/PHILOSOPHY.md#purpose-and-responsibility)
3. **方法論どうしの関係。** 他の方法論に委ねる責務と、返された結果を受けて全体を引き受けた主体に残る判断を捉える。たとえば引継ぎでは、記録から後任が判断の意味と根拠を辿れるか（RTC）、その版と必要な環境を今も使えるか（EIC）、それらが結びついて実際に続きを担えるか（AJF）は別々に確かめられる。全体に必要な接続も、責務の分担に含める。[記録が担う引継ぎ](../../documents/knowledge/canon/dev-philosophy/rtc/PHILOSOPHY.md#keeping-and-handing-on)・[環境の独立と依存](../../documents/knowledge/canon/dev-philosophy/eic/PHILOSOPHY.md#environment-independence)・[部分の履行と全体の充足](../../documents/knowledge/canon/dev-philosophy/ajf/PHILOSOPHY.md#parts-and-whole)

2026-12-05、各方法論がその責務の範囲で定めるひとまとまりの実践方法を「開発技法」と呼ぶことを採用した。ユーザーが示した用例は「AOD方法論のRECORDS技法」。技法は他の技法を利用できる。[共通定義](../../documents/knowledge/canon/dev-methodology/METHODOLOGY.md#開発技法)・[命名の対話](../../documents/knowledge/records/dev-methodology-common-rules/2026-12-05-01-development-technique-naming/INDEX.md)

**再開時の問い。** 共通規則案では、方法論の責務と他との接続、適用条件と依存先、実践者に委ねる判断、戦略と実行手順、目的を果たしたかの確認を取り上げた。共通の適用原則は方法論の入口に置いた。各方法論については、その責務に照らしてどの手順や依存先を定めるかを詰める。

## 開発方法論に移るための事前調査（2026-11-29）

開発哲学の補足を含む `5ded7a6` を対象ブランチにpushした時点で、[開発方法論の本文群](../../documents/knowledge/canon/dev-methodology/INDEX.md)にあるのは索引のみ。現行の方法論名を冠するrecordsは5スレッド・8件の取り込みで、うち4件がWorkの草案化と読後の指摘に当たる。

**個別方法論の検討材料。** 方法論名を冠する残りの記録には、[契約適合と利用者の成果を検証する判断](../../documents/knowledge/records/dev-methodology-contract-and-outcome-verification/2026-11-28-01-contract-and-outcome-checks/files/RECORD.md)、[プロジェクト所有の書き込み先に関する提案](../../documents/knowledge/records/dev-methodology-project-root-write-boundary/2026-11-28-01-root-write-proposal/files/ISSUE_199_BODY.md)、[YAGNIとカプセル化に関する発言](../../documents/knowledge/records/dev-methodology-yagni-and-encapsulation-horizon/2026-11-28-01-guideline-scope/DIALOGUE.md)がある。とくに、要否が未確定な将来のためにどこまで先行設計・実装するかは、[四哲学を仮決定した際に方法論へ委ねた問い](../../documents/knowledge/records/dev-philosophy-sera-review-and-provisional-adoption/2026-11-28-03-provisional-adoption/files/RECORD.md)である。
