# 再構成ブランチの作業コンテキスト

この対話を再開するためのローカル作業メモ。2026-11-29 時点。対象は `Daiki-Yoshida/dev-artifacts` の `refactor/rebuild-dev-artifacts`（確認時点 `3cca971`）。旧構成との比較には、再構成開始直前の `main`（`8b466a6`）を使った。

## dev-artifacts が果たす目的

ユーザーが実現したいのは、他のプロジェクトでも、そこに参加したAIにSERA開発哲学とそれに基づく方法論を渡し、そのAIが実際の開発判断でそれらに従えるようにすること。この対話でAIが草案を読み、SERAを上位に置いて設計の判断を捉え直したことは、利用先で実現したいことの具体例である。

**利用先のAIが dev-artifacts の知識として参照するのは、配布された `artifacts/` だけである。** `records/` の原文に戻り、`subjects/` で体系の意味を照合するのは、dev-artifacts を作成・保守する側の仕事である。利用先での判断に必要な概念、優先順位、条件・例外は、パック内で辿って理解できる形で届ける。再構成案は、この対話や上流の文書を読んでいないAIが、配布物だけからSERAを目の前の選択に適用できるかに照らして考える。[旧仕様の自己完結配布](https://github.com/Daiki-Yoshida/dev-artifacts/blob/8b466a6/documents/knowledge/system/ARTIFACT_MODEL.md#10-self-contained-delivery)・[配布するツリーを指定する実装](../../install.sh)

## このブランチで最上位に置く開発判断基準

2026-11-29 のユーザーの明示指示。**このブランチの仕様検討・設計・実装・レビューでは、SERA開発哲学を最上位の判断基準・価値観とする。** オブジェクト指向やYAGNIを含む既存の開発思想・指針は、SERAに照らして、この主体の目的と引き受けた責務を満たすと説明できる範囲で用いる。判断が衝突した場合はSERAに従う。

### この指示を作業に適用する際の理解

- **問いの立て方。** ユーザーが何を一つの全体として実現したいのかを基点に、SERA自身の定義から考える。哲学に明示されたこと、既存の定義から導けること、ユーザーに属する新しい価値判断、方法論で選べる具体的手段を区別する。[SCB「本体系の前提と読み方」](../../documents/knowledge/subjects/dev-philosophy/scb/READING.md)
- **境界と分割。** 独立した責務に契約と内部自由を与えられること自体に価値がある。その階層の責務について契約による分割をまず検討し、一体で担うならその意味・構造上の理由を示す。クラス、インターフェイス、フォルダは具体的な表現の候補。どれを設けるかは、その境界で何を引き受け、内側の何を自由にできるかから判断する。[SCB「境界面理論」](../../documents/knowledge/subjects/dev-philosophy/scb/BOUNDARIES.md)・[契約と内部自由](../../documents/knowledge/subjects/dev-philosophy/scb/CONTRACTS.md)
- **必要性と先行設計。** AJFのAONは、同じ目的と責務に照らして「必要なものはすべて。必要なものだけ」を求める。高コストな保証も、引き受けた以上は必要性が残る。ある機構を加えるならどの必要を満たすか、外すなら残る保証を何が支えるかを示す。費用・期限そのものを引き受けた場合はそれも条件に含める。将来の要否が未確定な基盤をどこまで先に設計・実装するかは、利用実態や後から変更する負担などに即して方法論で判断する。[AJF「必要と選択」](../../documents/knowledge/subjects/dev-philosophy/ajf/NECESSITY_AND_CHOICE.md)・[AON採用時のユーザー原文](../../documents/knowledge/records/dev-philosophy-aon-principle/2026-11-28-01/files/USER_MESSAGES.md)・[YAGNIについての先行発言](../../documents/knowledge/records/dev-methodology-yagni-and-encapsulation-horizon/2026-11-28-01/DIALOGUE.md)・[先行設計を方法論で検討するとした記録](../../documents/knowledge/records/dev-philosophy-sera-review-and-provisional-adoption/2026-11-28-03/files/RECORD.md)

## ユーザーと確認したこと

今取り組みたいのは、開発哲学・開発方法論を扱うリポジトリの仕様と構成を決めること。どの哲学の章を書くか、どの方法論から執筆するかを選ぶ段階ではない。

| 場所 | 引き継ぐ役割 |
| --- | --- |
| `documents/knowledge/records/` | 取り込み対象の議論や資料を当時の原文のまま残す。誤解や訂正も、そのやり取りの一部として保存する。 |
| `documents/knowledge/subjects/` | 原記録で語られた内容を、意味・適用範囲・主張の強さを保ちながら体系として整理する。重複はまとめられる。反例や留保が結論に効くなら、その関係を残す。 |
| `artifacts/` | subjects をもとに、AI が作業で使う文書を作る。その判断に不要な情報を省き、必要な前提・条件・例外を一緒に読めるよう文脈を組む。 |

開発哲学と開発方法論という軸の導入を受けて、三者の役割を引き継ぎつつ、具体仕様を見直したいというのがユーザーの意図。旧仕様の個々の命名・分割・参照・配布規則を続けるかは、それぞれに判断する。

## 現ブランチで確認した仕様

- **原記録** — 一続きの議論に親フォルダを与え、一回の取り込みを `<thread-name>/YYYY-MM-DD-NN/` に置く。会話では指定された両端の間の全発言を、発言者・順序・本文ごと保存する。追記先は前の議論を引き継ぐかで決める。旧構成では取り込みごとに `YYYY-MM-DD-題名/` を設け、選定した完全な発言群も保存できた。[現行モデル](../../documents/repository/models/RECORD_MODEL.md)・[取り込み手順](../../documents/repository/operations/RECORD_INTAKE.md)
- **体系化した知識** — 上位区分は `dev-philosophy/` と `dev-methodology/`。本文・索引には原記録への参照や引用を置かず、編集・検証時に原記録と照合する。旧構成では subject から根拠の record に戻れる参照を持たせていた。[現行モデル](../../documents/repository/models/SUBJECT_MODEL.md)・[編集と検証の手順](../../documents/repository/operations/SUBJECT_ORGANIZATION.md)
- **AI 向け配布物** — 旧版はパック全体を配り、AI は小さな索引からタスクに必要な文書を選んで読んだ。現ブランチの `artifacts/` は `.gitkeep` のみ。`install.sh` の取得元は公開中の `main`。再構成版の索引、分割単位、言語をどうするかは、この対話では未決。[旧版の配布モデル](https://github.com/Daiki-Yoshida/dev-artifacts/blob/8b466a6/documents/knowledge/system/ARTIFACT_MODEL.md)・[現ブランチの配布処理](../../install.sh)

## 開発哲学の読了範囲と、設計判断で参照する箇所

2026-11-29、[草案スレッドの収録記録](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01/RECORD.md)と、そこに列挙された六資料を全文読了した。原版は `d0ecefb`。方法論を検討する基準として2026-11-26に仮決定された対象は四本文で、同時点の付属資料は[体系名・責務境界・改番の経緯](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01/files/A3_PHILOSOPHY_SYSTEMS.md)と[SCBの用語索引](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01/files/A3_UBIQUITOUS_LANGUAGE.md)。以下は再開時の読書メモ。

- **SCB（主体）** — 主体は、ある関わりで捉え、定義し、判断する立場。同じ個体も異なる主体を担う。主体にとっての情報Pは認識の撮影で成立し、その撮影は不完全でもあり得る。定義・命名・本質・契約・境界は、一つのまとまりを定める営みの側面。契約内容の定義、具体的な合意による成立、実態による履行は別々に問う。構造は基点主体が求める全体から考え、枝ごとの委譲先までの幅と、その内側の分割粒度を区別する。独立した責務と内部自由が成立するか、一体で担う積極的理由があるかで区切る。変更の際はどの契約に乖離があるか、下位の変更で上位の契約を保てるかを見る。[草案第0〜6章](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01/files/A3_PHILOSOPHY_DRAFT.md)
- **EIC（環境）** — 活動の基盤として捉える存在・状態・関係と、その主体が管理を引き受けた範囲を区別する。清潔さは内部自由を保ち、境界外へ現れるべきでない状態や作用を出さず、残さないこと。提供を引き受けた操作は、その入口・条件・作用範囲を示し、環境の構造で履行する。再開時には今も使える状態を確かめ、失われた条件を再形成する。再現する活動にも、それを支える環境が要る。[草案第1〜5節](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01/files/A3_STATE_CONTROL_DRAFT.md)
- **RTC（記録）** — 当時の表現、発言者の意図、対象の実態、現在の採否は、それぞれ違う照合先を持つ。後続発言も、当時の意図の補足・誤認の訂正・現在の要求変更のどれに当たるかを内容で読む。誤った案もその評価と経緯ごと保存する意味がある。伝達では受け手が今必要とする意味を直接示し、誤解を解くために効く反例や条件を残す。提示時の省略を原本や体系化した意味の削除へ逆適用しない。再開用の説明は当時の判断へ戻る手掛かりを持つ。[草案第1〜6節](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01/files/A3_TRUTH_SOURCE_DRAFT.md)
- **AJF（実現）** — 何を実現したいかが判断の範囲を定める。AON（All and Only Necessary）は同じ目的・責務に照らして「必要なものはすべて、必要なものだけ」を求める。ある手段の要否を保留しても、引き受けた保証は続く。部分がそれぞれ履行されても、全体には部分同士の接続が必要な場合がある。結果は誰のどの必要をいつ満たしたか、当時の選択がそこへどう寄与したかに照らして扱う。[草案第1〜3節](../../documents/knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01/files/A3_PURPOSE_NECESSITY_DRAFT.md)

このブランチでの適用例として、同じやり取りを `records/` に保存し、`subjects/` で説明し、`artifacts/` でAIへ渡す場合を考えられる。原文の往復を保てたか、訂正によって結論が変わる条件を説明できたか、利用側がその条件のもとで判断できたかは、別々に確かめる。哲学が示す関係と、それを満たすために今回提案する具体仕様を区別する。

## 再開地点

ユーザーは、三者の役割と、利用先のAIが参照するのは `artifacts/` だけであるという理解について「想定とほとんど相違がない」と述べた。続いて、ユーザーは以下の存在理由についても「その通り」と確認した。

**確認した存在理由。** 原記録を読む順番は議論が進んだ順番であり、ある主題を理解するのに適した順番とは限らない。複数の場に分かれた定義・反論・訂正・採否を原文に照らして組み立て、哲学・方法論そのものを、特定の配布用途から独立して読める本文として持つのが `subjects/` の役割。同じ条件を変えたらなぜ答えが変わるかまで、その本文から説明できることが目安になる。ここがあれば、配布時には「どの意味が成り立つか」をその都度解釈し直さず、「このAIの作業にはそのうち何が必要か」を選べる。配布文で失われた条件と、subject作成時の解釈の誤りも別々に検証できる。[設置時のユーザー原文](../../documents/knowledge/records/legacy-format/2026-09-21-records-subjects-model/RECORD.md)・[現行の定義](../../documents/repository/models/SUBJECT_MODEL.md)・[検証手順](../../documents/repository/operations/SUBJECT_ORGANIZATION.md)

**2026-11-29 採用（records → subjects）。** ユーザーが議論上の規則案を了承し、ブランチの[定義と構成](../../documents/repository/models/SUBJECT_MODEL.md)・[執筆と検証の手順](../../documents/repository/operations/SUBJECT_ORGANIZATION.md)に反映した。今後この作業を再開するときは、この二文書を使う。

上位は開発哲学と開発方法論に分け、哲学はSERA四体系、方法論は個々の方法論を樹立した時点で名前と配置を定める。各体系の内部では、主題と問いを基点に独立して読める本文を執筆する。全文を書き起こせる一方、意味の省略は重複と主題からの完全な逸脱に限る。採否・理由・条件・例外・主張の強さを保ち、参照や引用で説明を代用しない。完成時は本文単独での理解と、編集者による原記録との照合の両側から確かめる。

**ユーザーが示した方針（subjects → artifacts）。** ここでは利用先のAIへの伝達を目的とした取捨選択と変形が主になる。AIが一つの作業で読み込むコンテキストを絞り、可読性とトークン消費を考慮して言語・表現・構造・ファイル分割や読み順を選ぶ。NALへの対処として、現在使う判断を直接示し、不要な不採用案を否定のために持ち込まない。判断を変える前提・条件・例外や、具体的な誤解を解くために必要な対比は、配布パック内で理解できる形で残す。具体的にどの言語やファイル配置を採るかは今後の設計事項。
