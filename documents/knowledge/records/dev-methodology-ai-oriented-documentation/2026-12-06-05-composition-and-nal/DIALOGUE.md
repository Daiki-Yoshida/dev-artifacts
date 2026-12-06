# AOD方法論のComposition技法の命名とNALの適用範囲についての対話

## 01　ユーザー　2026-12-06 12:47:42 JST

~~~~text
そしたら、　AOD方法論で、　NALや不要な情報を避けるように記述しよう。　みたいな技法か、記述ルールか　みたいなモノを定義したいんだけど、　もうどこかで定義されてたりする？
~~~~

## 02　AI（進捗）　2026-12-06 12:47:45 JST

~~~~text
AOD方法論の各技法と、SERA開発哲学でNALを定義している本文を確認します。いまの文書が、どの場面で何を省くよう定めているかを照合します。
~~~~

## 03　AI　2026-12-06 12:48:30 JST

~~~~text
**NALの定義はSERA開発哲学にあり、AOD方法論ではHistory技法がすでに一部を具体化しています。** 一方、仕様書や手順書を新しく書くときにも使える「その文書に何を書き、何を省くか」という共通の記述ルールは、現行のAODには見当たりません。[AODの技法一覧](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/INDEX.md)

| 体系・適用場面 | すでに定めていること |
|---|---|
| **RTC哲学**で、受け手に説明するとき | 採用した考え方・手順を直接示します。不採用案を主に否定するためだけに持ち込むことがNALです。比較・移行・安全のために必要な対比や禁止は残します。具体的な説明の組み立ては方法論が担う、とも明記しています。[NALの定義](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-philosophy/rtc/NAL.md:5)・[方法論との分担](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-philosophy/rtc/PHILOSOPHY.md:243) |
| **AJF哲学**で、目的に照らして必要性を判断するとき | AONの「必要なものはすべて。必要なものだけ。」が基準です。文書に当てはめると、無関係な補足を省くことと、判断に必要な条件や例外を書き漏らさないことの両方に関わります。[AONの原則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-philosophy/ajf/PHILOSOPHY.md:33) |
| **AODのHistory技法**で、現行文書を改訂するとき | 現在有効な責務・条件・手順を直接書き、役割を終えた旧文を取り除きます。過去の事実が現在の判断に影響するときは、必要な範囲を残します。今回の意図に最も近い既存規則です。[History技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-HISTORY.md:7) |

たとえば、新しい仕様書に、**一度も候補に上がっていない方式を執筆者が思いつき、その方式を使わない理由まで書く**場合があります。これは初稿でも起こるNALです。また、採用した方式について正しい背景説明を書いても、その節を読むAIの判断に何も寄与しなければ、NALとは別の理由で不要になり得ます。この二つを扱うのが、今回AODに加える余地だと思います。

**私の提案は、まずAODの本文を作成・改訂するときの共通記述ルールとして定めることです。** Notation技法は言語・形式・記法を選ぶ責務を持ちます。内容の選び方を独立させれば、Notationを適用しないDevArtifactsの日本語のCANONにも使えます。RECORDSに収録する原文・原資料には、引き続き当時の表現をそのまま保つ規則が適用されます。[Notation技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-NOTATION.md:5)・[DevArtifactsの適用方針](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/AOD_APPLICATION.md:10)・[RECORDSの原記録保全](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md:9)
~~~~

## 04　ユーザー　2026-12-06 12:51:18 JST

~~~~text
NOTASIONは　記述形式や記述技法や圧縮等などの、中身に左右されない技法で　新しい別の技法は、　何を記述するかやどういう考えで記述するかなどのどういう中身になるかの技法。　それで命名から考えてみて。　NALとかその他SERA哲学から導き出される考えとか記述になるから。
~~~~

## 05　AI　2026-12-06 12:52:00 JST

~~~~text
私の第一案は **AOD方法論のComposition技法**（`TECHNIQUE-COMPOSITION.md`）です。日本語では「伝える内容を組み立てる技法」という意味で使います。

> **Composition技法は、開発文書を作成・改訂するとき、読み手と文書の目的に照らして、何を伝え、何を根拠・条件・例として添え、どこまでを本文に含めるかを決める技法である。**

`Composition` を推す理由は、**書く前から材料が揃っているとは限らない**からです。仕様に足りない条件があれば書き起こす。判断に根拠が要るなら理由を添える。かえって誤解を生む比較しかないなら、採用した内容を直接説明する。既存の文章を取捨選択することも、その場で説明を組み立てることも、この名前なら扱えます。

Notationとの境界は、同じセーブ仕様を書く場面で見ると明確です。

| 技法 | その技法で決めること |
|---|---|
| **Composition** | 旧セーブの移行手順なら、旧形式の識別条件と引き継ぐデータを書く。新規セーブの作成手順なら、新規作成に必要な条件を書く。同じ旧形式の情報でも、文書の目的によって必要性が変わる。 |
| **Notation** | 伝えると決めた識別条件を、英文・対応表・疑似コードのどの形式で表すかを決める。条件の意味と優先順位を保ちながら、AIが正確に扱える表現に圧縮する。 |

他の一語なら **Content** も有力です。`Content` と `Notation` は「内容」と「表記」の対として一目で伝わります。ただ、今回名前を与えたいのは、文書の中身そのものに加えて、**主体がどう考えてその中身を作るかという実践**です。そこまで名前に託すなら `Composition` が合うと思います。

この位置づけなら、**NALはCompositionが扱う判断の一つ**になります。RTCのPositive-firstは「必要な内容をどう直接伝えるか」に、AJFのAONは「目的に必要な条件をすべて含め、どこで説明を終えるか」に効きます。今後ほかのSERAの原則から記述上の判断が導かれても、同じ責務の中で育てられます。
~~~~

## 06　ユーザー　2026-12-06 12:53:35 JST

~~~~text
Composition　技法にする。　そして、適切にNALを含めて一旦整えてみて
~~~~

## 07　AI（進捗）　2026-12-06 12:53:39 JST

~~~~text
AOD方法論にComposition技法を追加します。SERAのNAL・Positive-first・AONを文書の作成と改訂にどう使うかを、NotationやHistoryとの責務の違いが分かる具体例とともに整理します。
~~~~

## 08　AI　2026-12-06 12:55:31 JST

~~~~text
AOD方法論に **Composition技法** を追加しました。開発文書を作成・改訂するとき、**読み手が何を理解・判断・実行するための文書か**を基準に、本文に含める内容を決める技法です。[Composition技法の本文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-COMPOSITION.md)

RTCの**Positive-firstとNAL**に基づき、採用した内容と適用条件を直接書きます。不採用案を否定するためだけの説明は省き、比較・移行・安全のために必要な対比は残します。AJFの**AON**は逆方向にも使います。ある条件や例外を省くと読み手の判断が変わるなら、その説明は本文に必要です。

具体例にはセーブ仕様を使いました。新規保存の手順では「v2形式で書き込む」で足りますが、移行手順では「v1をどう扱い、変換に失敗したらどうするか」まで必要です。ここで**何を伝えるか**を決めるのがComposition、その意味を保って**どの言語・記法で簡潔に表すか**を決めるのがNotationです。[Notation技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-NOTATION.md)

AODの索引から両技法を選べることを確認し、`bf5777a` としてローカルコミットしました。
~~~~

## 09　ユーザー　2026-12-06 13:12:01 JST

~~~~text
NALに関してだけど、　ユーザーからの明示的な指示があったり、あと履歴的にその否定の情報が凄い重要な場合は残していい感じにしたいね。
~~~~

## 10　AI（進捗）　2026-12-06 13:12:21 JST

~~~~text
AODのComposition技法で、ユーザーが明示した場合と、否定・撤回の事実が重要な経緯を伝える場合を、それぞれ独立した掲載理由として明文化します。History技法にある既存の規則とも照合します。
~~~~

## 11　AI　2026-12-06 13:13:03 JST

~~~~text
AODのComposition技法に、**否定・不採用・撤回を本文に残す条件**を明記しました。[Composition技法の該当箇所](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-COMPOSITION.md:19)

- **ユーザーが明示的に求めた場合**は、指定された内容を残します。
- **その判断自体が重要な経緯である場合**は、ユーザーの個別指示がなくても、書き手の判断で残せます。

どちらの場合も、当時の判断と現在有効な方針を読み分けられるように書きます。たとえば「セーブ初期化案を却下したのは、プレイ履歴の引き継ぎを利用者に約束していたため」と残すことで、後から方針を見直す人にも、何がその判断を決めたかが伝わります。

`c650041` としてローカルコミットしました。
~~~~

## 12　ユーザー　2026-12-06 13:15:16 JST

~~~~text
そしたら、NAL以外に　COMPOSITION　に取り入れるものがSERA哲学から導き出されたり、旧documents-artifacts に存在していないか調査してみて
~~~~

## 13　AI（進捗）　2026-12-06 13:15:20 JST

~~~~text
SERAの四哲学から本文の書き方に結びつく判断を拾い、旧 `documents-artifacts` の配布物で実際に使われていた規則や例と照合します。現行のCompositionにあるもの、追加候補になるもの、ほかのAOD技法が担っているものを区別して整理します。
~~~~

## 14　AI　2026-12-06 13:17:18 JST

~~~~text
SERAの四哲学と、旧 `documents-artifacts` の配布文書・配布物の作成規則を照合しました。**Compositionへの追加候補として、優先したいものは3件、特定の場面で有用なものが1件あります。** いずれも、書き手が「この本文で何を伝えるか」を決めるためのものです。今回は調査結果として提示します。

### 1. 根拠が支える範囲で言い切る

RTC哲学では、「ある発言があった」「その発言をこう解釈した」「実際にそう動いた」は、それぞれ確かめる対象が異なります。旧版のWorkの報告規則でも、**自分で確認した結果、人から受けた報告、残る不確実性**を書き分けていました。現行Compositionには「確定と未決を区別する」とありますが、確定した事実でも、そこから言える範囲には差があります。[RTC「何についての正しさを問うか」](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-philosophy/rtc/PHILOSOPHY.md:91)・[旧版の報告規則](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/operation/VERSION_CONTROL_AND_REPORTING.md#lightweight-work-records-during-extended-work)

たとえば、旧セーブ1件を読み込めた検証結果なら、「v1のサンプル1件で読み込みを確認した」と書けます。「v1の全セーブに対応する」は仕様上の保証であり、その一件からは導けません。**仕様・観測・解釈のどれを読んでいるかで判断が変わる箇所では、その違いが伝わるように書く**、という規則にできます。

### 2. 誰のどの契約かを示し、規則の強さを保つ

SCB哲学では、ある主体に委ねた選択が、別の主体には守るべき契約になることがあります。旧版の配布物はこれを具体的に扱っていました。たとえば開発環境では「リポジトリで管理する実行環境を推奨する」と「具体的な技術はプロジェクトが選ぶ」を一文ずつ書き分けています。[SCB「内部自由の契約相対性」](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md:273)・[旧版の実行環境の記述例](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/EXECUTION_MODEL.md#control-plane-vs-execution-plane)

DevArtifacts自身にも例があります。AOD一般の「正本は英語が既定」と、DevArtifactsがCANONについて定めた「創案者が直接検討する日本語本文として書く」は、**対象と決定主体**を添えれば両立します。Compositionに取り入れたいのは、**必須・推奨・既定・例・委ねた選択を、書き直す過程で別の強さに変えないこと**です。旧版の `RC1`〜`RC3` はその実現方法の一例です。[旧版のRuleClass](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/INDEX.md#ruleclass-rc)・[DevArtifactsのAOD適用方針](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/AOD_APPLICATION.md:10)

### 3. 読み手が実際に使える文脈だけで、その判断が成り立つように書く

旧版には「利用先には上流の知識文書がないため、不可欠な規則を上流への参照だけで済ませない」という明文がありました。また、一方だけ読むと誤用する情報は、一つの判断に必要なまとまりとして扱っていました。これは現行Compositionの「読み手を定める」を、執筆後に確かめる具体的な方法になります。[旧版の自己完結性の規則](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/knowledge/system/ARTIFACT_MODEL.md#10-self-contained-delivery)・[旧版で同じ判断に必要な情報をまとめた基準](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/knowledge/system/ARTIFACT_MODEL.md#L221-L243)

たとえば、別プロジェクトのAIが読むWorkの配布文書に「乖離への対処は先ほどの三案から選ぶ」と書いても、そのAIは会話を受け取っていません。三案が何を指すかを本文に含めるか、配布パック内で特定できるようにする必要があります。**「この読み手に渡るものだけで、条件を見分けて次の判断ができるか」**がCompositionの確認事項です。索引の配置やリンクの書式は、既存のNAVIGATION・Labelが担えます。

### 4. 操作を説明するときは、利用者が頼れる結果と作用範囲を書く

これは主に仕様書・運用手順書に適用する候補です。EIC哲学では、行為を提供する側は「何ができ、どこまで作用し、どの条件で利用できるか」を利用主体に示します。旧版の契約文書も、呼び出し側に意味のある副作用・失敗時の挙動・永続データの保証を明記していました。[EIC「行為のまとまりと契約の公布」](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-philosophy/eic/PHILOSOPHY.md:139)・[旧版の契約記述](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/design/CONTRACTS.md#a-contract-is-more-than-a-signature)

たとえばセーブ移行手順に「失敗したら中止する」とあっても、元データが保持されるかによって、利用者が安心して再試行できるかは変わります。その保証があるなら書き、未確認ならその状態を示す。ここでCompositionが決めるのは、**利用者の次の判断を左右する作用を説明に含めること**です。どんな保証を製品に持たせるかは、製品側で決めます。

なお、旧版が優先していた「情報の正確さ・完全性を、トークン節約より優先する」は、現行CompositionのAONと、Notationの「意味を保って表現する」で既に大筋を扱えています。今回いちばん補う価値があるのは、**必要な情報を選んだ後、その情報をどこまで強く言えるか、読み手がどこまでそれに依拠できるかを確かめること**だと考えます。[旧版の優先順位](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/documentation/PRINCIPLES_AND_ROUTING.md#priority)・[現行のComposition技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-COMPOSITION.md:7)
~~~~

## 15　ユーザー　2026-12-06 13:24:21 JST

~~~~text
どれもNALと比べると弱いというか、別に明示しなくても守れる形かもしれないな。　一旦はCompositionはNAL程度にしておいて、これは後から実践で増えるかもしれない感じにするか。　実践で増えるかもしれないというのは記述しなくていいので。
~~~~

## 16　AI（進捗）　2026-12-06 13:24:28 JST

~~~~text
Compositionは「本文に何を書くかを決める技法」という定義を保ち、具体的な記述規則をNALに絞ります。本文・索引・作業コンテキストを照合し、否定や撤回を残す条件も引き継ぎます。
~~~~

## 17　AI　2026-12-06 13:25:15 JST

~~~~text
Compositionは「読み手と文書の目的に照らして、本文に何を書くかを決める技法」とし、**具体的な記述規則はNALに絞りました**。ユーザーが明示的に求めた場合と、否定・撤回自体が重要な経緯である場合は、その内容を本文に残せます。[Composition技法の本文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-COMPOSITION.md)

AODの索引と作業コンテキストも揃え、`50d7ae1` としてローカルコミットしました。
~~~~

## 18　ユーザー　2026-12-06 14:21:22 JST

~~~~text
そしたら一旦records 記録とpushして
~~~~
