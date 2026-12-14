# 開発哲学・開発方法論の実体の定義とCANONの命名についての対話

## 01　ユーザー　2026-12-06 12:00:21 JST

~~~~text
subjects/ の定義と実体が、　SERA哲学に則ると乖離していると思う。　　定義では、　RECORDの原記録から哲学∨方法論に整理するとなっているが、実際はこのチャットの様に、　subjects はRECORDから作られるのではなく、subjectsを直接整備・開発して、RECORDのは別途適切に記録として記録している感じになっている。
~~~~

## 02　AI（進捗）　2026-12-06 12:00:36 JST

~~~~text
SERAの「乖離と再定義」と、`subjects/` の現行の編集規則を読み合わせます。原記録を先に用意することまで定義に含まれているのか、この会話で実際に行っている進め方と照合します。
~~~~

## 03　AI　2026-12-06 12:00:59 JST

~~~~text
はい。DevArtifactsの `subjects/` には、ご指摘の乖離があります。現行の定義は「原記録の知識を主題別の文書に整理する」としており、執筆手順も、既存の記録スレッドを読み合わせて本文を書く流れです。**原記録から整理するという一つの作り方が、`subjects/` 自体の定義になっています。** [現行の定義](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/SUBJECTS.md:5)・[現行の執筆手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/SUBJECT_ORGANIZATION.md:5)

今回のNAVIGATION技法では、既存の本文を読み、対話を通じて「短い説明なら索引で完結してよい」と仕様を詰め、その場で本文を改訂しました。ここで `subjects/` が担ったのは、**方法論そのものを開発し、その時点での内容を表すこと**です。同じ対話を `records/` に収める目的は、後から「どんな問題が見え、なぜその判断に至ったか」を当時の言葉で辿れるようにすることです。

SERAに照らすと、今回は**`subjects/` の定義を改める**のが妥当だと考えます。原記録の収録を先に必須にしても、哲学や方法論の内容がより適切になるわけではありません。定義案は次のとおりです。

> **`subjects/` は、DevArtifactsの開発哲学と開発方法論を策定・改訂し、その内容を主題ごとに独立して理解できる体系として保つ場所である。**

この定義なら、**SERAの草案を原記録から整理して本文を作る進め方**も、**AODのように対話しながら本文を直接育てる進め方**も含められます。原記録をもとに書く場面では、発言の意味・条件・採否を保つという既存の編集規則がそのまま効きます。対話から直接改訂する場面でも、提案と合意済みの内容を区別します。

この案を採用するなら、定義と併せて、`SUBJECT_ORGANIZATION.md` で**原記録の読み合わせと照合を、原記録を根拠に執筆する場面の手順として位置づける**のが自然です。
~~~~

## 04　ユーザー　2026-12-06 12:01:42 JST

~~~~text
適切に乖離に対処しよう。SERA哲学では乖離を見過ごす、無視するのは最大のアンチパターン。　ある程度調査して、もう一度現状を分かりやすく教えて、そのあとにどうするべきかも考えてみて
~~~~

## 05　AI（進捗）　2026-12-06 12:01:46 JST

~~~~text
SERAの乖離に関する本文、`subjects/` の定義と執筆手順、実際にSERAとAODを整備した記録を照合します。どの作業では定義と実態が一致し、どこで食い違うのかを確かめてから、対処案を示します。
~~~~

## 06　AI　2026-12-06 12:02:35 JST

~~~~text
調査すると、**DevArtifactsには、保存済みの原記録から `subjects/` を作る実践と、対話しながら `subjects/` 自体を開発する実践の両方があります。現在の定義と執筆手順が説明できるのは前者だけです。** ここに乖離があります。

### 現状

| 場面 | 実際に行ったこと |
| --- | --- |
| **SERA開発哲学の再構成** | `records/` に保存された四哲学の草案を基盤に `subjects/` を作り直し、他の記録から補足しました。その後、本文を草案と照合し、当時の仮決定がどの範囲に及ぶかも修正しました。これは現行の編集規則が想定する作業です。[再構成時の対話](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-philosophy-sera-subject-rebuild/2026-11-30-01-subjects-from-sera-drafts/DIALOGUE.md:171) |
| **AOD方法論の策定** | NAVIGATION技法では、対話で索引とLabelの責務を決め、その内容を `subjects/` に反映しました。本文のコミット `7e931f0` の後に、その決定に至った対話を `275ffeb` で `records/` に収録しています。Notation技法でも、本文の制定と対話の収録はこの順序でした。[NAVIGATION策定時の対話](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-06-03-navigation-index-and-label/DIALOGUE.md:181)・[Notationの本文と対話を保存した記録](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-06-03-navigation-index-and-label/DIALOGUE.md:12) |

現行規則に「先に `records/` に収録せよ」という明文はありません。ただ、`SUBJECTS.md` は主題別本文を「原記録の知識を……整理する」ものと定義し、`SUBJECT_ORGANIZATION.md` は既存スレッドの読み合わせと原文照合を一律の手順にしています。これを読んだAIには、**いまの対話で新しい方法論を考え、既存の本文を改訂する場面で、何を根拠にどう書けばよいか**が伝わりません。[主題別本文の定義](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/SUBJECTS.md:5)・[現行の執筆手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/SUBJECT_ORGANIZATION.md:5)

### どう対処するか

私は、**`subjects/` の契約を、その成立経路ではなく、そこで何を育て、何を読めるようにするかで定め直す**のが妥当だと考えます。SERAのSCB哲学は、乖離した契約を特定し、主体がその存在に求めるものに照らして対処するよう求めています。今回、原記録の先行収録を一律に義務づけても、AODの仕様は正確になりません。むしろ、すでに機能している共同での策定に、記録の順序という別の条件を加えることになります。[SCB哲学「乖離と再定義」](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-philosophy/scb/PHILOSOPHY.md:423)

**定義案**

> `subjects/` は、DevArtifactsの開発哲学と開発方法論を策定・改訂し、その内容を、元の議論を知らない主体にも主題ごとに理解できる体系として維持する場所である。

この定義であれば、執筆時に何を確かめるかも明確になります。

- **過去に何を定めたかを本文にする場面**では、原記録に照らして、当時の意味・条件・採否を保ちます。SERAの草案再構成で使った編集基準は、ここで引き続き必要です。
- **いま内容を策定・改訂する場面**では、現在の本文と今回の議論を照らし合わせ、提案・仮決定・採用のどこまで進んだかを正しく反映します。一つの改訂に過去の決定と今回の新しい判断が含まれるなら、それぞれの根拠を区別します。
- **その経過を後から辿れるようにする場面**では、AODのRECORDS技法に従い、対話や当時の資料を `records/` に収録します。変更前の草案そのものを残したい場合は編集前に確保し、後から取得できる対話は議論の区切りで収められます。[RECORDS技法の取り込み条件](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md:23)

採用する場合の改訂範囲は、`SUBJECTS.md` の定義、`SUBJECT_ORGANIZATION.md` の執筆・検証手順、そして同じ定義を伝える索引と用語集です。`records/` は当時の原文・原資料を保ち、`artifacts/` は `subjects/` から利用先AIに渡す実体を作る、という両端の責務は、この再定義とも整合します。
~~~~

## 07　ユーザー　2026-12-06 12:07:47 JST

~~~~text
いや、少し変更したい。　subjects/ の定義は開発哲学や開発方法論の　"実体"　としたい。　どういうことかというと、この dev-artifacts の目的は、そもそもAIに対して配布するartifacts文書の整備と用意である。　ただし、artifacts文書はAODのNOTATION技法により、非人間の可読性や対AI向けに整備されたり、またコンテキストも取捨選択や圧縮されることが考えられる。　　そのため、 artifacts は　開発哲学や開発方法論の　実体　ではなく、　その実体から生成された別の存在という扱いになる。　しかし、そのままでは　開発哲学や開発方法論の　実体　に対して議論したり整備することが難しい。　そこで、subjects が存在する。　subjects は　創案主体である私のネイティブ理解が可能な(コンテキスト齟齬が一番懸念されない)日本語で記述された、開発哲学や開発方法論の　実体　として配置する。
~~~~

## 08　AI（進捗）　2026-12-06 12:07:57 JST

~~~~text
`subjects/` の定義を、創案者であるご本人が日本語で直接読み、議論し、改訂する「開発哲学・開発方法論の実体」として反映します。`records/` は当時の表現と経過を保つ場所、`artifacts/` はその実体から利用先AI向けに作る配布物として、編集規則・執筆手順・用語集の記述を揃えます。
~~~~

## 09　AI　2026-12-06 12:09:50 JST

~~~~text
**`subjects/` に置く日本語の主題別本文が、DevArtifactsにおける開発哲学・開発方法論の実体である**と定義しました。創案者であるご本人が、母語の日本語で「この表現は意図した意味と範囲を表しているか」を直接確かめ、その本文を対象に議論・改訂できます。[主題別本文の定義](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/SUBJECTS.md:5)

`artifacts/` は、その実体から**利用先のAIのために作る別の文書**です。主題別本文から必要な文脈を選び、必要に応じて圧縮し、AODのNotation技法で表現します。配布先によって説明を省いても、その理由や条件は `subjects/` で引き続き検討できます。[配布時のAOD適用方針](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/ja/AOD_APPLICATION.md:9)

執筆手順もこの定義に合わせました。今回のように対話で定めた内容は `subjects/` に直接反映し、過去の草案や判断を取り入れるときは該当する原文と照合します。`records/` は、当時の発言や資料、その決定に至った経過に立ち返るための場所です。[主題別本文の執筆・改訂手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/SUBJECT_ORGANIZATION.md)

索引・用語集・作業コンテキストにも反映し、ローカルコミット `2a903ac` に保存しました。
~~~~

## 10　ユーザー　2026-12-06 12:10:31 JST

~~~~text
subjects という名称は変更するべきだろうか？
~~~~

## 11　AI　2026-12-06 12:11:16 JST

~~~~text
私は、**`subjects/` は改名する方がよい**と考えます。「主題ごとに整理する」という説明は今も正しいのですが、それは本文の整理方法です。今回定めたこの場所の責務は、**創案者が日本語で直接読み、議論し、改訂する、開発哲学・開発方法論の実体を置くこと**です。`subjects/` という名前からは、この違いを読み取りにくいです。[現行の定義](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/SUBJECTS.md:5)

候補としては、**`canonical-texts/`（正本となる本文）**を推します。名前を選ぶ基準は、「AODの定義を変えたいとき、どこを直せば哲学・方法論そのものを変えたことになるか」が伝わるかどうかです。

| 知りたいこと・したいこと | 場所 |
| --- | --- |
| AODを制定したとき、何が語られ、何に合意したかを確かめる | `knowledge/records/` |
| AODの現在の定義を読み、創案者と議論して、その定義自体を改訂する | `knowledge/canonical-texts/` |
| 利用先のAIに、そのプロジェクトで使う形のAODを渡す | `artifacts/` |

対案は `development-guidance/` です。こちらは「何について書いてあるか」がよく伝わりますが、AIに配る `artifacts/` にも同じ開発指針が書かれます。今回の命名で明確にしたいのは、**どの本文を改訂することが、その思想や方法論の改訂になるのか**です。その点で `canonical-texts/` の方が意図に合います。

ここでいう「正本」は、現時点の内容を確かめ、改訂する対象という意味です。草案・仮決定・採用は、引き続き個々の内容の状態として区別できます。**定義にはご指定の「実体」を残し、フォルダ名には `canonical-texts/` を使う**のが私の提案です。
~~~~

## 12　ユーザー　2026-12-06 12:12:54 JST

~~~~text
records/ とか artifacts/ の様に一単語が望ましいな。揃えてある方が分かりやすい。　originals/ とか？　少し抽象的すぎるかも。　canonicals/ って文法的にあってる？
~~~~

## 13　AI（進捗）　2026-12-06 12:12:59 JST

~~~~text
`canonicals` と `originals` の英語としての用法を辞書で確認し、`records/`、`artifacts/` と並べたときに各フォルダの役割が伝わるかを考えます。
~~~~

## 14　AI　2026-12-06 12:13:31 JST

~~~~text
**`canonicals/` は英語として実在しますが、「正本を集めた場所」という意味には不自然です。** `canonical texts` の `canonical` は形容詞で、複数形になるのは `texts` の方です。`canonicals` という複数名詞には「聖職者が礼拝で着る正式な衣服」という別の意味があります。[Cambridge の canonical](https://dictionary.cambridge.org/us/dictionary/english/canonical)・[Collins の canonicals](https://www.collinsdictionary.com/dictionary/english/canonicals)

**`originals/` は自然な英語です。** 気になるのは抽象度より、`records/` との境界です。SERAなら、当時の草案も「原本」ですし、そこから改訂を重ねた現在の日本語本文も、配布物から見れば「原本」です。`originals/` という名前だけでは、どちらが入るかを選びにくいです。[Cambridge の original](https://dictionary.cambridge.org/us/dictionary/english/original)

一語で揃えるなら、私は **`texts/`** を第一候補にします。`records/`・`texts/`・`artifacts/` は、いずれも中に置くものを表す複数名詞です。**当時どう議論したかは `records/`、哲学や方法論の本文を読み、改訂するなら `texts/`、利用先のAIに渡すものは `artifacts/`** と区別できます。草案から採用後まで、どの段階でも「本文」という名前が合います。

`texts/` 単体では「正本」まで言い切れません。そこは入口のラベルに **「創案者が日本語で直接読み、議論し、改訂する開発哲学・開発方法論の本文」** と書くのが、ここで決めてきたNAVIGATION・Label技法にも合っています。
~~~~

## 15　ユーザー　2026-12-06 12:14:22 JST

~~~~text
substance　とか　reality は？　s付けるけど。
~~~~

## 16　AI（進捗）　2026-12-06 12:14:30 JST

~~~~text
`substances` と `realities` が英語の複数形として何を数えるのかを確認し、DevArtifactsでいう「実体」と照らし合わせます。
~~~~

## 17　AI　2026-12-06 12:14:58 JST

~~~~text
複数形は **`substances/`** と **`realities/`** です。どちらも文法的に正しく、二つのうち、今回おっしゃっている「実体」に近いのは **`substance`** です。ただし、複数形にすると読み取られやすい意味が変わります。

- **`substances/`** — `the substance of a philosophy` なら「その哲学の実質・中身」を表せます。この意味では通常は不可算です。複数形の `substances` は、一般には「複数の物質」、哲学の専門用語としては「個々の実体」と読めます。したがって、SERAの用語として意図的に採用する余地はありますが、初見のAIが名前だけから「創案者が直接改訂する本文」を読み取るのは難しいと思います。[Cambridge Dictionary](https://dictionary.cambridge.org/dictionary/english/substance)・[Stanford Encyclopedia of Philosophy](https://plato.stanford.edu/entries/substance/)
- **`realities/`** — 「実際に存在する状況・諸事情」という読みが自然です。たとえば `the realities of development` は「開発の現実・実情」を指します。開発哲学や方法論を制定する本文に付けると、実践の中で観察した事実を集める場所に見えます。[Cambridge Dictionary](https://dictionary.cambridge.org/dictionary/english/reality)

DevArtifactsでの判断基準は、**「AODの定義を変えたいとき、どれを編集すれば、その方法論自体を変えたことになるか」**だと思います。その答えは「創案者が日本語で書き、改訂する本文」です。私は、この役割を初見でも選び取りやすい **`texts/`** を引き続き推します。`substances/` を選ぶ理由があるとすれば、分かりやすさよりも、**哲学・方法論の実体を置くというSERA上の位置づけを名前に刻むこと**を優先したい場合です。
~~~~

## 18　ユーザー　2026-12-06 12:16:29 JST

~~~~text
texts は弱いんだよね。　命名＝契約　なので、　単純な文書置き場にしかなれない。　 canonical-texts/ にするとCANONICAL-TEXTS.md みたいになるんだよね。　これが少し懸念。　何かいい案ないかな
~~~~

## 19　AI（進捗）　2026-12-06 12:16:55 JST

~~~~text
フォルダ名が示す「哲学・方法論そのものを改訂する場所」という責務と、中に置く編集規則のファイル名を、それぞれの役割から考えます。
~~~~

## 20　AI　2026-12-06 12:17:19 JST

~~~~text
私なら **`canon/`** を推します。`canon` は、ある分野で正統なものとして認められた著作群を、一つのまとまりとして指せる名詞です。DevArtifactsでは、**「開発哲学・開発方法論の内容を確かめ、改訂するときに立ち返る日本語の本文群」**という契約を持たせられます。`canon/` は一語で、規則文書も今の命名に揃えるなら `CANON.md` で済みます。[Collins の canon](https://www.collinsdictionary.com/dictionary/english/canon)

この名前で注意したいのは、**「ここにある記述はすべて採用済み」とも読めること**です。そこで、`canon/` が示すのは「どの本文が哲学・方法論の実体か」までとし、個々の提案・仮決定・採用は本文で示すのがよいと思います。たとえば、Work方法論の正本が `canon/` にあり、その中の乖離対応手順は仮決定、という状態をそのまま表せます。

**複数形まで `records/`・`artifacts/` と揃えるなら、対案は `masters/`（原版）です。** `master` には「そこから複製を作る原版」という意味があります。配布物の生成元であることは伝わりますが、DevArtifactsで最も大事にしたい「創案者が哲学・方法論そのものを議論し、改訂する対象」という意味には、`canon/` の方が近いと考えます。[Cambridge の master](https://dictionary.cambridge.org/dictionary/english/master)

また、`canonical-texts/` の**意味自体は気に入っていて、懸念が `CANONICAL-TEXTS.md` の長さにある**なら、フォルダとファイルは別々に命名できます。今の `SUBJECTS.md` が担うのは、その領域の定義・配置・編集規則なので、**`canonical-texts/CONVENTIONS.md`** でも契約は明確です。

私の第一案は **`canon/CANON.md`** です。三者を「当時の発言を確かめる `records/`、思想そのものを改訂する `canon/`、利用先のAIに渡す `artifacts/`」と呼び分けられます。
~~~~

## 21　ユーザー　2026-12-06 12:17:53 JST

~~~~text
CANON　はかなりいいね。 record、canon,
~~~~

## 22　ユーザー　2026-12-06 12:18:31 JST

~~~~text
CANON　はかなりいいね。 records, canon, artifacts といい感じに伝わる。　これで採用する。
~~~~

## 23　AI（進捗）　2026-12-06 12:18:40 JST

~~~~text
`records/`・`canon/`・`artifacts/` を正式名称として反映します。本文群を `documents/knowledge/canon/` へ移し、定義を `CANON.md` に置きます。現行の索引・用語集・保守文書からの参照を更新し、過去の記録に含まれる当時のパスは保存します。
~~~~

## 24　AI（進捗）　2026-12-06 12:20:45 JST

~~~~text
改称する本文群は36ファイルです。`CANON.md` には本文群全体の役割を置き、個々の提案が採用済みかどうかは、引き続き各本文で示します。SERAの `Subject` は「主体」を指す哲学用語なので、その語義も用語集で維持します。
~~~~

## 25　AI　2026-12-06 12:22:19 JST

~~~~text
**CANON** を正式名称として採用し、`documents/knowledge/subjects/` の36文書を `documents/knowledge/canon/` に移しました。DevArtifactsでの三者の役割は次のとおりです。

| 場所 | 役割 |
|---|---|
| `records/` | 対話や当時の資料を原文で保存します。 |
| `canon/` | 開発哲学・開発方法論の実体となる日本語の本文群です。創案者がここで内容を議論し、改訂します。 |
| `artifacts/` | CANONから利用先に必要な文脈を選び、他のプロジェクトのAIに渡す配布物を置きます。 |

CANONには策定中の内容も含まれます。何が提案・仮決定・採用の段階にあるかは、個々の本文で示します。この定義を [CANON.md](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/CANON.md) に置き、執筆・改訂の手順は [EDITING.md](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/EDITING.md) にまとめました。

索引・用語集・作業コンテキストを更新し、ローカルリンク362件とCANON内の全9索引を確認しました。`refactor/rebuild-dev-artifacts` に `72a41b9` としてローカルコミット済みです。
~~~~

## 26　ユーザー　2026-12-06 12:23:24 JST

~~~~text
records の各原記録以外で、　他に subjects という表記が残っていないか調査して修正したい
~~~~

## 27　AI（進捗）　2026-12-06 12:23:29 JST

~~~~text
現行文書、作業コンテキスト、RECORDSの索引・管理文書を調べます。`subjects` が旧ディレクトリを指す箇所と、SERA哲学の「主体」を指す箇所を文脈で判別します。原記録と `legacy-format/` は調査対象から外します。
~~~~

## 28　AI（進捗）　2026-12-06 12:24:49 JST

~~~~text
旧称が本文群の名前として残っていたのは、作業コンテキストと、SERA本文の再構成・編集規則の制定を案内するRECORDSの索引や目録でした。当時の議論には「哲学本文」などの説明を使い、保存した版を特定するパスやリンクは当時の綴りを保ちます。
~~~~

## 29　AI　2026-12-06 12:25:52 JST

~~~~text
現行の本文群を `subjects` と呼んでいた箇所を修正しました。対象はRECORDSの索引・目録・出典注記12件と、作業コンテキスト2件です。本文群全体を指す箇所は `CANON` に、当時の作業を説明する箇所は「SERAの哲学本文」などに改めました。[RECORDSの索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/INDEX.md)・[作業コンテキスト](/home/fuyur/projects/personal/docs/dev-artifacts/tmp/dev-artifacts-context/CONTEXT.md)

原記録と `legacy-format/` を除いて再検索した結果、`subjects` が残るのは、**当時の取り込み先・保存資料・Gitの版を特定するパス**と、**SERA哲学で「主体」を表す英語**です。修正した14文書のリンク先はすべて変更前と一致しています。

`a2c5ab6` としてローカルコミットしました。
~~~~

## 30　ユーザー　2026-12-06 12:33:05 JST

~~~~text
主体の英語と被ってたし、canon にしてよかった。　records の記録もしたらpushしておいて
~~~~
