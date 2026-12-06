# DevArtifactsへのAOD適用と技法の規則の明文化

## 01　AI　2026-12-06 08:00:01 JST

~~~~text
NAVIGATION技法とLabel技法の関係、`INDEX.md` の書き方と記入例をまとめてコミットします。その後、AODの既存スレッドで前回の収録末尾を確認し、今回の依頼までの対話を原文と照合して別のコミットに保存します。
~~~~

## 02　AI　2026-12-06 08:01:27 JST

~~~~text
`refactor/rebuild-dev-artifacts` に2件コミットしました。

- `7e931f0` — NAVIGATION技法を `INDEX.md` の運用を定める親技法、Label技法を個々の参照先の案内を担う子技法として明記し、親索引と子索引の記入例を保存しました。[NAVIGATION技法の本文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NAVIGATION.md)
- `275ffeb` — AODの既存スレッドに、前回の記録直後から今回の依頼までの全20発言を保存しました。本文・発言者・順序・時刻をセッション原本と照合しました。[対話の原文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-06-03-navigation-index-and-label/DIALOGUE.md)

以前の分を含め、未pushのコミットは6件です。
~~~~

## 03　ユーザー　2026-12-06 08:01:57 JST

~~~~text
push
~~~~

## 04　AI　2026-12-06 08:02:04 JST

~~~~text
現在のブランチと追跡先を確認してから、未pushのコミットを送信し、リモートの先端がローカルと一致することを確認します。
~~~~

## 05　AI　2026-12-06 08:02:18 JST

~~~~text
`refactor/rebuild-dev-artifacts` に6件のコミットをpushしました。GitHubとローカルの先端が `275ffeb` で一致することを確認しました。[GitHubのブランチ](https://github.com/Daiki-Yoshida/dev-artifacts/tree/refactor/rebuild-dev-artifacts)
~~~~

## 06　ユーザー　2026-12-06 08:05:06 JST

~~~~text
そしたら、このdev-artifacts 自体をAOD方法論に則ったものにしていきたい。　ただし幾つか注意点がある。　 records/やsubjects/に関しては　TRANSLATION　技法を使わずに日本語のままにしたい。　なぜなら、 artifacts/ に昇華させる際に TRANSLATIONを適用するので、 subjects/ 等では私の思想をそのまま適用できること優先で日本語のmdにする。　　他にもそのまま適用できないことがあるかもしれないので、一旦調査して
~~~~

## 07　AI　2026-12-06 08:05:11 JST

~~~~text
AODの各技法を、dev-artifactsの `records/`・`subjects/`・`artifacts/` とリポジトリ運用文書に照らして調査します。日本語で思想を整理する工程と、利用先のAIに渡す配布物を作る工程の違いを踏まえ、適用済みの規則、調整が必要な点、まだ決める必要がある点を具体例とともに整理します。今回は調査に留めます。
~~~~

## 08　AI　2026-12-06 08:06:03 JST

~~~~text
現役の `records/` では、32スレッド・79回の取り込みすべてに親索引から辿れました。一方、保存した資料フォルダは当時の構成ごと保つ規則があり、内部に `INDEX.md` を足さず、外側の目録で案内する実例も確認できました。配布工程については、`subjects/` からの編集と、AODで定義したTranslationの向きを照合しています。
~~~~

## 09　AI　2026-12-06 08:06:59 JST

~~~~text
`refactor/rebuild-dev-artifacts` の `275ffeb` を調査しました。**`records/` と `subjects/` を日本語のまま維持し、AI向けの表現への最適化を `artifacts/` で行う方針は、現在のリポジトリの役割分担に合っています。** AODを自己適用するうえで重要なのは、同じMarkdownファイルでも、原記録・思想を整理する本文・配布物・作業手順では、適用すべき技法が異なることです。今回の調査でファイルは変更していません。

### 三つの領域での適用

| 領域 | 調査結果と適用方針 |
|---|---|
| `documents/knowledge/records/` | **RECORDSはすでに適用済み**です。`legacy-format/` を除く32スレッド・79回の取り込みすべてに、親の索引から辿れました。索引や出典説明は日本語Markdownで書き、会話・添付資料は当時の言語と形式で保存するのが現行規則です。英語の発言、誤字、撤回済みの案もそのまま残します。[原記録の管理規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/RECORD_MODEL.md:18) |
| `documents/knowledge/subjects/` | **思想を制定・整理する本文は日本語Markdownのまま**とし、TranslationとNotationの英語既定を適用対象から外すのが妥当です。現行モデルも、主張の理由・条件・例外・採否を保持し、トークン量に応じた圧縮は配布物を作る段階で行うと定めています。一方、NAVIGATIONとLabelは日本語のまま使えます。全9フォルダに `INDEX.md` があり、直下の対象へのリンクも確認できました。[subjectsの管理規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/SUBJECT_MODEL.md:3) |
| `artifacts/` | **利用先のAIが実際に受け取る文書**です。このブランチには現在 `.gitkeep` だけがあり、`install.sh` は `main` の `artifacts/` だけを利用先に配置します。したがって、哲学・方法論の適用に必要な定義、前提、例外、索引は、配布物の中で辿れる必要があります。`subjects/` にしかない説明を前提にすると、利用先のAIは判断できません。[subjectsの配布方針](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/SUBJECT_MODEL.md:5)・[配布処理](/home/fuyur/projects/personal/docs/dev-artifacts/install.sh:57) |

### 配布工程で一つ、明文化したい区別があります

現行AODで **Translationの向きは「AI向けの開発文書 → 人間向けの訳文」** です。一方、`subjects/` から `artifacts/` を作るときは、日本語で整理した思想から、利用先のAIに渡す範囲を選び、必要な文脈を組み直します。ここには言語の変換に加え、**何を配布物に含めるかという編集判断**があります。[Translation技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TRANSLATION.md:3)・[Notation技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NOTATION.md:3)

そのため、ご指定の「`artifacts/` に昇華させる際にTranslationを適用する」は、**配布工程で、日本語の `subjects/` からAI向け配布本文を編集し、その記述にNotationを使い、人間が配布内容を確認するための訳文にTranslationを使う**、と定めるのが現行仕様と整合します。この区別には実益があります。`subjects/` は配布時に省いた理由や議論も保持しますが、人間向けの訳文は「AIに実際に何を渡したか」を確認するための文書になります。訳文を配布パックに同梱するか、リポジトリ内で別に管理するかは未決です。

### ほかに一律適用すると問題になる点

1. **保存資料には、後から索引や版情報を書き込めません。** たとえば過去のWork文書をフォルダごと収録した回では、原資料の構成を保存し、外側に目録を設けています。NAVIGATION・Labelを適用するのは記録を管理する側の索引です。原資料中の古い `INDEX.md` やリンクも当時の記録として保ちます。`legacy-format/` も今回の対象外です。[保存資料の実例](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-work/2026-12-02-01-issue-and-work-documents/files/INDEX.md)
2. **Versioningは、現行の仕様や手順を判断に使う文書に適用できます。** 現在、`documents/repository/` の管理規則・運用手順4文書には、タイトル直後の `updated_at` がありません。これらは明確な適用候補です。一方、原記録の発言時刻・取り込み日と、ファイルの最終編集時刻は別の事実です。哲学本文に付ける場合も、`updated_at` が示すのは本文の編集時刻であり、思想の採用日や仮決定日は本文に残す必要があります。[Versioning技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/VERSIONING.md:3)・[仮決定の時点を記したSERAの入口](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-philosophy/INDEX.md:3)
3. **Glossaryには、用語の意味をどこで定めるかという境界があります。** 既存のSCBの `GLOSSARY.md` は、定義を担う哲学本文の各節へ案内する参照表です。共通用語集へ機械的に定義を複製すると、改訂時に二つの説明が食い違い得ます。SCBの語は哲学本文で定め、リポジトリ運営の語や方法論間で共有する語は、その意味を定める範囲に用語集を置く方が、現在のGlossary技法にも合います。[SCBの用語参照表](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-philosophy/scb/GLOSSARY.md:3)・[Glossaryの配置規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/GLOSSARY.md:9)
4. **NAVIGATIONを最初に適用する効果が大きいのは、内部文書の入口です。** `records/` と `subjects/` の内側には索引がありますが、その上の `documents/` と `documents/knowledge/`、管理規則を置く `documents/repository/`、AIの引継ぎ先 `tmp/dev-artifacts-context/` には `INDEX.md` がありません。また、一般の作業コンテキストの冒頭は11月30日時点のブランチ先端を示しています。内部のAIが「原記録を追加する」「思想を改訂する」「作業を再開する」の各場面で、現在の入口を選べるようにする余地があります。[作業コンテキストの現状](/home/fuyur/projects/personal/docs/dev-artifacts/tmp/dev-artifacts-context/CONTEXT.md:3)・[AODの自己適用方針](/home/fuyur/projects/personal/docs/dev-artifacts/tmp/dev-artifacts-context/ai-oriented-documentation/CONTEXT.md)

最初にリポジトリ側で定めるなら、**`documents/repository/` に「dev-artifactsでAODをどこにどう適用するか」を置く**のがよいと思います。日本語で思想を保持することや、取り込み資料を原形で保存することは、このリポジトリの責務から生じる適用条件です。ここに方針を置けば、利用先プロジェクトへ配布するAOD一般の規則と混同せずに運用できます。
~~~~

## 10　ユーザー　2026-12-06 08:08:49 JST

~~~~text
すまない、　TRANSLATION　じゃなくてNOTATION技法だった。
~~~~

## 11　AI　2026-12-06 08:09:05 JST

~~~~text
承知しました。今回のご指定は、**`records/` と `subjects/` にはNotation技法を適用せず、`subjects/` から `artifacts/` を作る段階でNotation技法を適用する**、ということですね。先ほどの調査結果をその前提で訂正します。

| 領域 | dev-artifactsでの扱い |
|---|---|
| `records/` | 対話や資料を当時の言語・形式で保存します。出典や索引は日本語Markdownで記述し、原文には手を加えません。 |
| `subjects/` | 思想を制定・整理する場として、日本語Markdownで記述します。理由・前提・例外・未決事項を保持することを優先し、AI向けに表現を最適化するのは配布工程に委ねます。 |
| `artifacts/` | `subjects/` から利用先のAIに渡す内容と文脈を決め、**その内容をどう記述するかにNotation技法を適用します。** 英語・Markdownを既定とし、各節の目的に応じて英文、番号付きリスト、YAML、CSV、疑似コードを選びます。 |

これで、先ほど挙げた「Translationの向きをどう扱うか」という論点は解消します。人間向けの訳文を作るか、その訳文をどこに置くかは、今回のご指定には含まれません。

また、**`subjects/` を日本語で書くことと、そこにNAVIGATION・Labelを適用することは両立します。** 今回の境界は、思想をどの段階でAI向けの表現に整えるかです。索引の整備、保存資料の原形維持、VersioningやGlossaryの適用範囲については、先ほどの調査結果がそのまま当てはまります。
~~~~

## 12　ユーザー　2026-12-06 08:09:16 JST

~~~~text
もう一度整理しなおして私に提示して
~~~~

## 13　AI　2026-12-06 08:09:55 JST

~~~~text
dev-artifactsでは、**`records/` で当時の表現を保存し、`subjects/` であなたの思想を日本語のまま体系化し、`artifacts/` を作る段階でNotation技法を適用する**、という方針です。AODの各技法は、それぞれの領域が担う役割に応じて適用します。

## 今回決まった適用範囲

| 領域 | 何を優先するか | AODの適用 |
|---|---|---|
| `documents/knowledge/records/` | 実際に何が語られ、どんな資料が使われたかを、当時の形で辿れること | RECORDSで原文・原資料を保全し、管理側の索引にはNAVIGATION・Labelを使います。索引や出典説明は日本語Markdownで書き、英語の発言や添付資料は元の言語・形式で保存します。 |
| `documents/knowledge/subjects/` | あなたの思想を、その理由・前提・例外・未決事項も含めて日本語で体系化すること | 本文は日本語Markdownで記述します。索引にはNAVIGATION・Labelを使えます。AIに渡す文脈の絞り込みや、トークン効率を目的とする表現の変換は配布工程で行います。 |
| `artifacts/` | 利用先プロジェクトのAIが、配布物だけで開発哲学と方法論を理解し、実際の判断に使えること | `subjects/` から渡す内容と文脈を決め、**その内容の記述にNotation技法を適用します。** 英語・Markdownを既定とし、各節で必要な判断に応じて英文・リスト・YAML・CSV・疑似コードを選びます。必要な定義や例外も配布物内で辿れるようにします。 |

つまり、**「何を利用先に渡すか」は `subjects/ → artifacts/` の編集判断で、「それをAI向けにどう書くか」がNotationの責務**です。Translationは、AI向けの文書から人間向けの訳文を作る場合の技法で、今回の適用判断とは別です。[subjectsの管理規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/SUBJECT_MODEL.md:3)・[Notation技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NOTATION.md:3)

## 調査で見つかった、自己適用時の注意点

1. **NAVIGATION・Labelは、記録を管理する側と、保存された原資料とで扱いが変わります。** 現役の `records/` は32スレッド・79回の取り込みすべてに親索引から辿れました。過去の文書フォルダを丸ごと保存した場合は、内部の `INDEX.md` も当時の資料です。新しい案内は原資料の外に置く、という規則と実例がすでにあります。旧形式の `legacy-format/` も現役の索引整備とは分けて扱えます。[原資料の保存規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/RECORD_MODEL.md:22)・[外側に置いた目録の実例](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-work/2026-12-02-01-issue-and-work-documents/files/INDEX.md)

2. **索引整備の効果が大きいのは、`records/`・`subjects/` に入る手前です。** `subjects/` 内は全9フォルダに `INDEX.md` があり、直下の対象へのリンクもあります。一方、`documents/`、`documents/knowledge/`、`documents/repository/`、AIの作業コンテキスト `tmp/dev-artifacts-context/` には入口の `INDEX.md` がありません。「対話を記録する」「思想を改訂する」「このリポジトリでの作業を再開する」ときに、それぞれの入口を選べるようにするのが具体的な改善点です。[subjectsの入口](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/INDEX.md)・[現在の作業コンテキスト](/home/fuyur/projects/personal/docs/dev-artifacts/tmp/dev-artifacts-context/CONTEXT.md)

3. **Versioningは、最終編集時刻を知ることが判断に役立つ文書に適用します。** たとえば `documents/repository/` の管理規則・運用手順4文書には、現在 `updated_at` がなく、適用候補です。一方、原記録の発言時刻・取り込み日や、哲学の採用日・仮決定日は、それぞれ固有の意味を持ちます。`updated_at` を導入しても、これらの日付は独立して保持します。[Versioning技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/VERSIONING.md:3)・[仮決定の時点を示す哲学の入口](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-philosophy/INDEX.md:3)

4. **Glossaryは、用語の意味を定めている場所を尊重して適用します。** たとえばSCBでは哲学本文が「主体」「契約」などを定義し、既存の `GLOSSARY.md` は定義箇所を引く参照表です。この関係を保てば、同じ定義を複数箇所で保守せずに済みます。リポジトリ運営の語や方法論間で共有する語は、それぞれの文脈に用語集を置けます。[SCBの用語参照表](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-philosophy/scb/GLOSSARY.md:3)・[Glossary技法の配置規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/GLOSSARY.md:9)

**次に進めるなら、`documents/repository/` に「dev-artifacts自身へのAODの適用方針」を記述する**のがよいと考えます。そこに今回決まった三領域の扱いを置き、内部の運用文書とAIの作業コンテキストについては、誰が何に使うかに応じてNotation・Versioningの適用範囲を決められます。現ブランチの `artifacts/` は `.gitkeep` のみなので、配布物への適用はこれからです。今回の整理によるファイル変更はありません。
~~~~

## 14　ユーザー　2026-12-06 08:10:46 JST

~~~~text
documents/repository/　を最初に一気にAOD遵守にしてほしい。
~~~~

## 15　AI　2026-12-06 08:10:54 JST

~~~~text
`documents/repository/` の管理規則と運用手順を対象にします。まず既存の日本語文書と参照元を確認し、AI向け正本の書式、索引、版表示、人間向け訳文を整えます。`records/` と `subjects/` に関する今回の適用方針も、リポジトリ固有の規則として明記します。
~~~~

## 16　AI　2026-12-06 08:11:33 JST

~~~~text
既存の4文書には、原資料の保全や、提案と採用を区別するための具体的な規則があります。これらを保ったまま、既存パスを英語のAI向け正本にし、日本語版は `documents/repository/ja/` にまとめます。用語集は、記録スレッドや取り込み回など、このリポジトリの運用に固有の語を対象にします。
~~~~

## 17　AI　2026-12-06 08:14:41 JST

~~~~text
英語の正本と日本語訳を配置しました。これから、入口の `INDEX.md` から全管理文書へ辿れること、訳文から対応する正本に戻れること、元の4文書にあった条件や具体例が両方の言語で保たれていることを確認します。
~~~~

## 18　AI　2026-12-06 08:15:18 JST

~~~~text
`documents/repository/` にAOD方法論を適用しました。AI向けの入口と、人間が内容を確認するための日本語の入口を用意しました。[AI向け索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/INDEX.md)・[日本語版の索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/ja/INDEX.md)

- **適用方針**を明文化しました。`records/` は原文・原資料を保全し、`subjects/` は思想を日本語Markdownで体系化し、`artifacts/` の配布本文を作る段階でNotationを適用します。[適用方針の日本語訳](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/ja/AOD_APPLICATION.md)
- **既存の管理規則・運用手順4件**は、従来のパスを英語のAI向け正本とし、日本語版を `ja/` に配置しました。原文の保存範囲、転記を訂正できる条件、提案と採用の区別などを保持しています。
- **索引・版管理・用語集**を整備しました。各フォルダの `INDEX.md` は直下の対象をラベルで案内し、各文書のタイトル直後にJSTの `updated_at` を記載しています。運用固有の用語は `documents/repository/glossary/` にまとめました。[用語集](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/glossary/INDEX.md)

入口から全18文書に辿れること、65件のリンク先と該当見出し、日本語訳6件から対応する正本への参照を確認しました。変更範囲は `documents/repository/` 内で、未コミットです。
~~~~

## 19　ユーザー　2026-12-06 08:18:52 JST

~~~~text
実践をしてみて問題も見えてきた。　TRANSLATION に関してなんだけど、これはsubjects の方で修正してrepository でその修正をもとに更新してほしいんだけど。　　ja/ のなかは、適切にそのドキュメントフォルダと同じフォルダ階層とファイル名にしてほしいし、内容はそっくりそのままそのドキュメントの各文章を日本語にしたものにしてほしい。(INDEX.md等も全部含む。)　そして、適切にそのとINDEIX.mdとかでは ja はAIは読まなくていい、というより読むな。　と記述するようにしろ。　という事にしたい
~~~~

## 20　AI　2026-12-06 08:18:57 JST

~~~~text
まずAODのTranslation技法の本文に、正本と同じ階層・ファイル名で索引を含む全文を訳す規則と、AIが通常の参照で `ja/` を開かない規則を反映します。その規則を `documents/repository/` に適用し、正本と訳文の対応、本文の抜け、リンク先を確認します。
~~~~

## 21　AI　2026-12-06 08:23:00 JST

~~~~text
`ja/models/INDEX.md` や `ja/glossary/knowledge-maintenance.md` など、正本と同じパスに訳文を揃えました。以前の平坦な一覧と訳文だけの前置きは取り除き、英語の各段落に対応する日本語を置いています。これから、全ファイルの対応、見出し・リスト・例の順序、翻訳した見出しへのリンクを検証します。
~~~~

## 22　AI　2026-12-06 08:24:59 JST

~~~~text
`subjects/` のAOD方法論でTranslation技法を改訂し、その規則を `documents/repository/` に適用しました。

- **翻訳の仕様**　正本の相対パスが `P` なら、日本語訳は `ja/P` に置きます。各階層の `INDEX.md` も含め、ディレクトリ名・ファイル名・見出しや段落の順序を保ち、条件・例外・具体例まで一文ずつ全文を訳す規則にしました。[Translation技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TRANSLATION.md)
- **AIの参照範囲**　正本の入口に「`ja/` は人間専用であり、AIはプロジェクト作業で読んだり検索したりしてはならない」と明記しました。AIが訳文を扱うのは、翻訳自体を作成・更新・照合するときです。[正本のINDEX.md](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/INDEX.md)
- **リポジトリへの適用**　`documents/repository/` の正本11文書すべてに、同じ相対パスで日本語訳を配置しました。5つの `INDEX.md` を含む全11組で文書構造が対応し、リンク31箇所が対応する文書・節を指すことを確認しました。[日本語版のINDEX.md](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/ja/INDEX.md)
~~~~

## 23　ユーザー　2026-12-06 08:39:59 JST

~~~~text
dev-artifacts 自体が　AODに従っているのだから、　repository/models/ などのRECORD_MODEL　などは二重定義になるかもしれない。　他にも似たような箇所が無いか調べて
~~~~

## 24　AI　2026-12-06 08:40:04 JST

~~~~text
AOD方法論の各技法と、`documents/repository/` を中心にDevArtifactsの運用文書を照合します。同じ規則を二か所で定義している箇所と、DevArtifacts固有の判断を加えている箇所を、本文の根拠とともに整理します。
~~~~

## 25　AI　2026-12-06 08:41:17 JST

~~~~text
はい。現在の作業ツリーでは、**AODのRECORDS技法を改訂したとき、`repository/models/RECORD_MODEL.md` と `repository/operations/RECORD_INTAKE.md` も個別に直さないと、同じ記録作業について異なる指示が残り得ます。** 同じ問題は、AODの適用方針とWork方法論にもあります。

ただし、`RECORD_MODEL.md` を丸ごと削除するとDevArtifacts固有の取り決めまで失われます。特に重要なのが取り込みフォルダ名です。AODが共通に定めるのは「取り込み日と、その回に収めた内容を表す短い名前を入れる」ことです。`YYYY-MM-DD-NN-<短い英語名>` はAOD本文では**例**ですが、DevArtifactsでは**採用した書式**です。この差は残す必要があります。[AODの命名規則と例](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md:25)・[DevArtifactsの採用書式](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/RECORD_MODEL.md:11)

| 箇所 | 重なっている内容 | その場所に残す価値がある内容 |
|---|---|---|
| `repository/models/RECORD_MODEL.md` | threadの意味、議論を継続する条件、発言者・順序・全文の保存、出典を原文の外に置く規則をAODでも定義しています。 | 実際の保存先、`dev-philosophy-`・`dev-methodology-` の接頭辞、採用した書式、旧パスの解決方法、`legacy-format/` の扱いです。[Record model](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/RECORD_MODEL.md:19) |
| `repository/operations/RECORD_INTAKE.md` | 範囲を定め、原文を収め、照合し、索引を更新して依頼者に返す流れが、AODの取り込み手順と重なります。 | 実際の記録索引への入口と、同じthread・同じ日の最大連番の次を使う取り決めです。固有部分を一か所に集めれば、独立した取り込み手順書を維持する必要性は低いです。[リポジトリの取り込み手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/operations/RECORD_INTAKE.md:5)・[AODの取り込み手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md:13) |
| `repository/AOD_APPLICATION.md` | `updated_at` の位置・書式・誤字修正時の更新、索引の書き方、`ja/` の全文翻訳と同期手順まで再掲しています。 | **DevArtifactsのどこに各技法を適用するか**です。原記録は原語、`subjects/` は日本語Markdown、配布する `artifacts/` にNotationを適用し、`repository/` では英語の正本と日本語訳を持つ、という選択はここに必要です。[AOD適用方針](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/AOD_APPLICATION.md:7) |
| Work方法論の `DOCUMENTS.md` | Work Recordsの節で、全発言の保存、資料の版、出典、後日の訂正を再び規定しています。対照的に、同じ文書の `context/` 節は、索引の運用をAODのNAVIGATIONに委ねています。 | Workごとの保存先、終了後も移管しないこと、変更前のWork Issue本文をいつ保存するかはWorkの仕様です。Work Recordsにも `context/` 節と同じ責務の分け方を使えます。[Workの索引と原記録](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/work/DOCUMENTS.md:36) |

この曖昧さは、すでにAIの引継ぎにも現れています。Workのコンテキストには、連番入り書式を「AODの命名規則に合わせて」と記載しています。別のAIがここから読むと、DevArtifactsとWorkで採用した書式を、AODを使う全プロジェクトの必須条件と受け取れます。[Workのコンテキスト](/home/fuyur/projects/personal/docs/dev-artifacts/tmp/dev-artifacts-context/work/CONTEXT.md:27)

一方、**`SUBJECT_MODEL.md` は残す理由が明確です。** 原記録から主題別本文を組み立てるとき、何を省けるか、反例・留保・採否をどう保つか、原記録への参照を編集時だけに使うかは、DevArtifacts自身が決める仕様です。`SUBJECT_ORGANIZATION.md` とは一部重なるので、前者が編集の基準を持ち、後者がその基準を使って執筆・検証する順序を示す形に整理できます。[Subject model](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/SUBJECT_MODEL.md:19)・[執筆・検証手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/operations/SUBJECT_ORGANIZATION.md:5)

用語集と索引も役割を区別できます。用語集の `Record`・`Record thread`・`Intake` は英日両方の語から引ける価値がありますが、現在のリンク先はローカルのモデル・手順です。共通の意味はAODの該当節へ、ローカルの運用はDevArtifactsの適用先へ案内する方が明確です。一方、`repository/INDEX.md` の「AIは `ja/` を読んではならない」というラベルは、その場で読み先を選ばせるためにTranslation技法が要求する表示なので、入口に必要です。[リポジトリ用語集](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/glossary/knowledge-maintenance.md:5)・[索引での表示規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TRANSLATION.md:13)

**整理案としては、まず `RECORD_MODEL.md` と `RECORD_INTAKE.md` に散らばったDevArtifacts固有の取り決めを一か所に集め、共通の定義と取り込み手順はAODの該当節を直接参照する形がよいと考えます。** そのうえで `AOD_APPLICATION.md` を適用範囲の入口に絞ると、AODの技法が変わったときに、DevArtifacts側で見直すべき固有の判断も明確になります。今回は調査のみ行いました。
~~~~

## 26　ユーザー　2026-12-06 08:41:35 JST

~~~~text
行って。
~~~~

## 27　AI　2026-12-06 08:41:41 JST

~~~~text
DevArtifacts固有の記録規則を一か所にまとめ、取り込みの共通手順はAODのRECORDS技法を直接参照する形にします。前回確認したWork方法論・用語集・コンテキストの参照先も揃え、変更した `repository/` の正本と日本語訳を照合します。
~~~~

## 28　AI　2026-12-06 08:44:33 JST

~~~~text
原記録の共通手順をAODへの参照に置き換え、DevArtifactsが採用した接頭辞・採番・旧パスの読み方は `RECORD_MODEL.md` に集約しました。Work側でも、連番入りの書式を採用したのはWork方法論だと明記しました。現在、取り込み手順へ索引から辿れることと、日本語訳・引継ぎメモのリンク先を確認しています。
~~~~

## 29　AI　2026-12-06 08:45:26 JST

~~~~text
原記録を取り込む共通手順を、AOD方法論のRECORDS技法に一本化しました。`repository/operations/RECORD_INTAKE.md` とその日本語訳を削除し、リポジトリの適用方針からAODの手順へ直接辿れるようにしました。[AODの取り込み手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md:13)・[DevArtifactsのAOD適用方針](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/AOD_APPLICATION.md)

- **DevArtifactsの原記録**では、保存先、スレッドの接頭辞、同日の採番、旧パスの読み方、収録したフォルダと注記の扱いを `RECORD_MODEL.md` に集約しました。[DevArtifacts固有の記録規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/RECORD_MODEL.md)
- **Work方法論**では、原記録の保存と照合をAODに委ねました。連番入りのフォルダ名はWork方法論が採用した書式だと明記し、Work終了後も同じ場所に保管する規則を残しました。[Work Recordsの仕様](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/work/DOCUMENTS.md:40)
- **主題別本文の編集**では、情報の統合・省略や意味の保持を判断する基準は `SUBJECT_MODEL.md` に置き、執筆手順から該当節を参照する形にしました。用語集とAIの引継ぎメモの参照先も更新しました。[主題別本文の編集基準](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/SUBJECT_MODEL.md:19)・[執筆・検証手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/operations/SUBJECT_ORGANIZATION.md)

`documents/repository/` の正本と日本語訳の全10組で、階層・ファイル名・文書構造とリンク35箇所の対応を確認しました。変更は未コミットです。
~~~~

## 30　ユーザー　2026-12-06 08:53:30 JST

~~~~text
archive ってなんだっけ。これGit管理ならいらないよな
~~~~

## 31　AI　2026-12-06 08:53:33 JST

~~~~text
`documents/repository/archive/` の中身と、現行の保守手順からの参照を確認します。過去版をGitで辿れば足りる用途なら、ディレクトリと索引の案内を整理します。
~~~~

## 32　AI　2026-12-06 08:54:00 JST

~~~~text
はい。`documents/repository/archive/` は旧構成の文書を退避していた場所です。再構成後は空のディレクトリとその索引だけが残っていました。保守文書の過去版はGit履歴から辿れるので、今回の用途では不要です。

正本側と日本語訳側の `archive/` を削除し、両方の索引から案内を外しました。残る9組の文書が対応し、入口のリンクがすべて有効であることを確認しました。[リポジトリの索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/INDEX.md)
~~~~

## 33　ユーザー　2026-12-06 08:54:53 JST

~~~~text
コミット/push しておいて
~~~~

## 34　AI　2026-12-06 08:54:57 JST

~~~~text
ブランチと差分を確認し、今回までのAOD文書・日本語訳・引継ぎメモの変更をコミットします。その後、同じブランチにpushし、リモートのコミットまで確認します。
~~~~

## 35　AI　2026-12-06 08:55:23 JST

~~~~text
AODの適用、原記録の取り込み手順の一本化、空の `archive/` の削除をコミットし、`refactor/rebuild-dev-artifacts` にpushしました。ローカルとGitHubのブランチ先端が一致していることを確認しました。[コミット 738b8fa](https://github.com/Daiki-Yoshida/dev-artifacts/commit/738b8fab194be7d967c212ede064df43e7289a6d)
~~~~

## 36　ユーザー　2026-12-06 09:00:18 JST

~~~~text
AODに新しい技法を付けたいな。　Gitに依存していることと、記録管理や履歴管理はgitを使うので、アーカイブフォルダやバックアップフォルダは作らないこと、Gitで管理していること＋NAL違反のため、ドキュメントには旧文章を残したり、否定の為や取りやめになった歴史を示すために旧文章を挿入しないこと(とても重要で明示的に歴史を出すべき点や、ユーザーからの明示的な指示を除く)を技法として提示したい。
~~~~

## 37　AI　2026-12-06 09:00:23 JST

~~~~text
AODのRECORDS・Versioningと、SERAのNALがそれぞれ何を扱っているかを確認します。そのうえで、Gitに履歴を委ねる場面、現行文書から旧記述を取り除く場面、履歴を明示する例外を、一つの技法案としてまとめます。
~~~~

## 38　AI　2026-12-06 09:01:38 JST

~~~~text
AOD方法論に **History技法（仮称）** の初稿を追加しました。文書を改訂するとき、**過去の文面はGitで辿れるようにし、現行本文には読み手がいま判断・実行するための内容を示す**技法です。[History技法の初稿](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/HISTORY.md)

- **旧版の保管**にはGit履歴を使います。文書の旧版を保管するための `archive/` や `backup/` は作りません。残したい文面が未コミットなら、上書き・削除する前にコミットします。
- **現行本文の改訂**では、該当箇所を現在有効な記述に書き換えます。旧案を否定するため、あるいは取りやめた経緯を示すためだけに旧文を残したり挿入したりすることは、NALを招くため禁止としました。
- **履歴を本文に示す例外**は、その文書の目的上、明示すべき重要な事実がある場合と、ユーザーが明示を指示した場合です。たとえばセーブデータの移行手順では、旧保存先を知らなければ移行対象を特定できるようにならないため、旧保存先を明記します。

この編集規則が及ぶのは現行の説明文です。**RECORDSに収めた対話の旧案・撤回・反論は、当時の原文として保全します。** AODの索引にも初稿として掲載しました。変更は未コミットです。[AODの技法一覧](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md)
~~~~

## 39　ユーザー　2026-12-06 09:03:47 JST

~~~~text
OK。そしたら repository/AOD_APPICATION.md を書き換えていきたい。　ここでは個別に採用する内容をホワイトリスト的に記述しているけど、　逆にして、　基本的にAODは踏襲する。　ただし、～はこうして採用しないorこの形で対応する　みたいにしたい
~~~~

## 40　AI　2026-12-06 09:03:51 JST

~~~~text
`AOD_APPLICATION.md` を、AOD全体を既定で適用し、DevArtifacts固有の例外と適用の仕方だけを示す構成に書き換えます。正本と日本語訳を揃え、これまでの取り決めが抜けていないか確認します。
~~~~

## 41　AI　2026-12-06 09:05:16 JST

~~~~text
`AOD_APPLICATION.md` を、**DevArtifactsではAODに従うことを既定とし、固有の取り決めは明記した対象と場面にだけ適用する**方針に書き換えました。今後追加・改訂される技法も、作業がその適用範囲に入れば、この文書への追記を待たずに適用します。[AOD適用方針](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/AOD_APPLICATION.md)

たとえば `records/` では原資料の言語・形式を保ち、編集者が加える索引や出典注記は日本語Markdownで書きます。`subjects/` の本文・索引も日本語Markdownとし、`subjects/` から `artifacts/` を作る段階でNotationを適用します。

日本語訳と日英の索引ラベルも更新し、リンク先を確認しました。変更は未コミットです。[日本語版の適用方針](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/ja/AOD_APPLICATION.md)
~~~~

## 42　ユーザー　2026-12-06 09:07:25 JST

~~~~text
AOD自体でも、RECORDSに関してはその記録はNOTATIONを適用しないと記述してしまおうか。　そしたらわざわざ　repository/AOD_APPLICATION.md の方でdev-artifacts 固有で原子量のままとか日本語のままとか書かなくていいかも。　配置場所だけ提示する形になると思う
~~~~

## 43　AI　2026-12-06 09:07:29 JST

~~~~text
AODのRECORDS技法で、収録する原文・原資料がNotationの対象外であることを明記します。原記録と編集者が新たに書く索引・出典注記の境界を確認し、`AOD_APPLICATION.md` の記録に関する説明を実際の配置先に絞ります。
~~~~

## 44　AI　2026-12-06 09:08:47 JST

~~~~text
AODのRECORDS技法に、**収録する原文・原資料にはNotationを適用しない**と明記しました。日本語の対話は日本語のまま、JSONの添付資料はその時点のJSONのまま収めます。この規則はAODを使うすべてのプロジェクトに適用されます。[RECORDS技法「原記録を保つ」](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md:7)

DevArtifactsの `AOD_APPLICATION.md` では、原記録の項目を**配置先 `documents/knowledge/records/` への案内だけ**にしました。編集者が新たに書く索引・出典注記を日本語Markdownにする既存の取り決めは、リポジトリ固有の記録規則に移しました。[AOD適用方針](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/AOD_APPLICATION.md:9)・[DevArtifacts固有の記録規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/RECORD_MODEL.md:13)

日本語訳も同期し、リンク先を確認しました。変更は未コミットです。
~~~~

## 45　ユーザー　2026-12-06 09:10:21 JST

~~~~text
AOD_APPLICATION.md で、subjects/ のランには明示的に　NOTATIONを適用しないと記載したほうがいい。
~~~~

## 46　AI　2026-12-06 09:10:27 JST

~~~~text
`AOD_APPLICATION.md` の `subjects/` 欄に、主題別本文とその索引にはNotation技法を適用しないことを明記します。英語の正本と日本語訳を同じ範囲で更新します。
~~~~

## 47　AI　2026-12-06 09:10:43 JST

~~~~text
`AOD_APPLICATION.md` の `subjects/` 欄に、**「主題別本文とその索引にはNotation技法を適用しない」**と明記しました。どちらも日本語Markdownで書き、`artifacts/` の配布パックを作る段階でNotationを適用します。[英語の正本](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/AOD_APPLICATION.md:10)・[日本語訳](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/ja/AOD_APPLICATION.md:10)
~~~~

## 48　ユーザー　2026-12-06 09:11:57 JST

~~~~text
今 AODの　INDEIX.md を見ているんだけど、　　Glossary技法（初稿）　等と記述されているが、この初稿表記は何？
~~~~

## 49　AI　2026-12-06 09:12:02 JST

~~~~text
AODの索引でどの技法に「初稿」が付いているかと、その表記を入れた経緯を確認します。特に、適用の可否を示す正式な区分なのかを調べます。
~~~~

## 50　AI　2026-12-06 09:12:18 JST

~~~~text
AODの索引にある「初稿」は、**技法の本文を最初にまとめたとき、私が付けた編集上の注記**です。Glossaryでは実際に「初稿を追加しました」と記録していて、その後、用語集の配置規則を改訂しても索引に表記が残りました。Historyにも同じ意味で付けました。[Glossary制定時の対話](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-06-01-versioning-glossary-translation/DIALOGUE.md:776)

AODには「初稿なら適用を保留する」という取り決めはありません。適用は、その技法が定める範囲に今の作業が入るかで判断します。[DevArtifactsのAOD適用方針](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/AOD_APPLICATION.md:5)

索引を読むAIには「初稿」が採否を示すようにも読めます。私の考えでは、索引には `Glossary技法`、`History技法` と記し、実際に未決の事項がある場合だけ、本文の該当箇所で何が未決かを示すのが適切です。
~~~~

## 51　ユーザー　2026-12-06 09:12:59 JST

~~~~text
そうだね。ここに初稿とかは不要。　というか適切にLabel技法で定義されていないのかな
~~~~

## 52　AI　2026-12-06 09:13:08 JST

~~~~text
Label技法の本文を読み、索引に載せる情報と、採否や未決事項を示す条件がどこまで定義されているか確認します。その基準に沿って、AODの技法名に残っている「初稿」を整理します。
~~~~

## 53　AI　2026-12-06 09:13:45 JST

~~~~text
Label技法にはすでに「対象名には読み手が探す主題を使い、説明には取得できる情報の性質と範囲を書く」とあります。今回曖昧だったのは、**執筆段階をいつラベルに載せるか**です。

そこで、**執筆段階や採否は、読み先の選択や内容の適用に関わるときだけ示す**と明記しました。たとえば復旧条件だけが検討中なら、文書全体に「初稿」と付けず、説明に「復旧条件は検討中」と書きます。[Label技法](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/LABELS.md:14>)

AODの索引では `Glossary技法` と `History技法` から「初稿」を外し、それぞれの本文の見出しと一致することを確認しました。[AODの索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md)
~~~~

## 54　ユーザー　2026-12-06 09:15:49 JST

~~~~text
待った。　そもそも名称というか最初の頭にそれを記述するのは違うのでは。　適切に — の後の説明文に記述するべきだ。　今のLabel技法ではどのように記載するように定義されている？　適切に定義されていれば、最初の頭の[]の中には何を記述するのか、そのあとの()には何を記述するのか、　など適切に決めていて弄れないはずだ。　それにもかかわらずあなたが弄ったという事は、定義できていないのでは
~~~~

## 55　AI　2026-12-06 09:15:54 JST

~~~~text
Label技法の現行本文と記入例を照合し、`[]`、`()`、`—` の各欄について、すでに決まっていることと書き手の判断に残されていることを確認します。欄の使い分けが曖昧な箇所は、技法の本文で明確にします。
~~~~

## 56　AI　2026-12-06 09:17:24 JST

~~~~text
はい。**以前のLabel技法には `- [対象名](参照先) — 短い説明` という書式はありましたが、各欄に何だけを書けるかの定義が不十分でした。** 前回の追記でも、執筆段階を「いつ示すか」は定めましたが、「示すなら `—` の後だけに書く」とは明記していませんでした。私が `[Glossary技法（初稿）]` と書いたのは、編集上の注記を対象名に混ぜた誤りです。

今回、AODのLabel技法で各欄の役割を明文化しました。[Label技法の書式](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/LABELS.md:11)

| 欄 | 書く内容 |
|---|---|
| `[対象名]` | **何を指すか。** 定められた名称がある対象にはその名称を使います。節や資料の一部を指す場合は、その主題を記します。 |
| `(参照先)` | **どこから取得するか。** リンク先だけを書きます。リポジトリ内なら相対パス、特定の節ならアンカー付きのパス、子フォルダならその `INDEX.md` です。 |
| `— 短い説明` | **何を、どの範囲まで得られるか。** 採否・未決事項・適用条件が読み手の選択や判断に関わる場合は、何が該当するかをこの欄だけに書きます。 |

実際に、開発方法論の索引に残っていた `[Work方法論（初稿）]` も `[Work方法論]` に直し、`—` の後に「乖離への対処を選んだ後の手順は仮決定」と記しました。これなら、技法や方法論の名前を変えずに、どの手順が未確定かを伝えられます。[開発方法論の索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/INDEX.md:17)
~~~~

## 57　ユーザー　2026-12-06 09:18:00 JST

~~~~text
一旦他のAODの技法もみてみて、適切に定義できてなさそうな箇所が無いか知りたい。
~~~~

## 58　AI　2026-12-06 09:18:05 JST

~~~~text
Label以外のAOD各技法を読み、何のための技法か、いつ何に適用するか、書き手が決めてよい部分と守るべき規則を本文から区別できるか確認します。特に、二人の読み手が同じ場面で違う判断をし得る箇所を、具体例とともに報告します。
~~~~

## 59　AI　2026-12-06 09:19:42 JST

~~~~text
Labelを除くAODの7技法を、現在のブランチの本文で確認しました。**最も先に詰めたいのは、NAVIGATIONとRECORDSが同じフォルダに関わるとき、どこまでをAODが編集してよいか**です。個々の技法の目的は明確ですが、組み合わせると判断が分かれる箇所があります。

### 優先して詰めたい3点

| 技法と場面 | 現在の定義で判断が分かれる点 | 明文化するなら |
|---|---|---|
| **NAVIGATION × RECORDS** — フォルダを原資料として丸ごと収録する | NAVIGATIONは「配下の各フォルダに `INDEX.md` を置く」、RECORDSは「原資料の構造を保ち、記録者の索引は原文の外で管理する」と定めています。たとえば、索引のない設計資料を `files/` 以下に収めたとき、一般規則だけでは、どの階層で索引作成を止めるかが読み取りにくいです。 | **索引を整備するのは記録者が管理する階層まで。収録したフォルダは一つの原資料として扱い、その外から案内する。** DevArtifacts固有の規則には、すでにこの運用があります。AOD共通の境界にするのが自然です。[NAVIGATION](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NAVIGATION.md:9>)・[RECORDS](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md:9>)・[現在のリポジトリ運用](</home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/RECORD_MODEL.md:13>) |
| **Translation × Notation** — 文中に実物と照合する文字列がある | Notationは画面表示や制定した用語の原表記を保つと明記しています。Translationは「各文を訳す」「コード内の識別子・パス・機械が使う値を保つ」としています。では正本に「画面に `Save failed` と表示される」と書かれていたら、日本語訳でも画面表示をそのままにするのか。コード外の引用文字列には規則が届いていません。 | **説明文は訳し、実物を識別・照合するために引用した文字列は、本文中でも原表記を保つ。** Labelで各欄の責務を定めた話に最も近い箇所です。[Notationの原表記規則](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NOTATION.md:9>)・[Translationの全文翻訳規則](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TRANSLATION.md:19>) |
| **RECORDS** — 保存後に誤りを発見する | 翌日に発言者が判断を撤回した場合、新しい記録に収めることは明確です。一方、記録者が元の発言を一行転記し損ねていた場合、既存の記録を直せる条件はAOD本文に明記されていません。ここを曖昧にすると、原文への忠実さを守るための訂正と、当時の発言の書き換えを区別できません。 | **元資料との不一致を確認できた転記誤りは訂正する。発言者が当時そう述べたことは保全し、後日の訂正は新しい記録に収める。** これも現在はリポジトリ側のほうが明確です。[AODの原記録の扱い](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md:11>)・[DevArtifactsの訂正条件](</home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/RECORD_MODEL.md:15>) |

### そのほかに見えた点

- **Versioning × NAVIGATION**では、両方が「タイトル直後」を使います。Versioningは `updated_at`、NAVIGATIONは必要な場合の範囲説明です。実際のリポジトリ索引は「タイトル → `updated_at` → 範囲説明 → ラベル」で読めます。この順序を両技法の併用例として示せば解決します。`updated_at` 自体の意味・時刻・更新条件はすでに明確です。[Versioning](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/VERSIONING.md:7>)・[NAVIGATION](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NAVIGATION.md:12>)・[実際の索引](</home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/INDEX.md:1>)
- **Notation**では、英語とMarkdownは「既定」と明記されていますが、「階層ならYAML、同じ列が続く一覧ならCSV」という表が、必須の対応か、選ぶ際の標準かは同じ明確さで書かれていません。制定時の対話ではYAMLを「選べる記法の一つ」としています。形式を切り替える数値基準を増やすより、**表の規則の強さ**を一文で示すのが適切です。[Notationの選択表](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NOTATION.md:15>)・[制定時の対話](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-ai-oriented-documentation/2026-12-06-02-notation-standard/DIALOGUE.md:170>)
- **Glossary**は、今回のLabelと同じ観点では、すでにかなり明確です。ファイルタイトルは文脈、`##` は正式な用語、その直後は定義、別名・略称は定義の下、と書き分けています。**History**も、Gitで辿る改訂履歴、RECORDSで保全する当時の原資料、現行本文で過去に触れる条件を区別できています。この二つには、今回の確認で同程度の定義不足は見当たりませんでした。[Glossaryの項目書式](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/GLOSSARY.md:34>)・[Historyの適用条件](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/HISTORY.md:11>)

今回は調査のみです。上の明文化案は、現在の仕様と区別した提案です。
~~~~

## 60　ユーザー　2026-12-06 09:22:52 JST

~~~~text
NAVIGATION × RECORDS　に関しては、　そもそも　NAVIGATION、というよりもこのAODが適用される範囲は　ドキュメント　であることが大前提だ。　つまり、　hoge/documents/ 以下全てに自動適用ではない。　documents/ や docs/ などのフォルダの下の、　md等が大量に配置されるドキュメントフォルダに適用するべき方法論であることに中止されたい。　そしてそれは、その下の階層に自動適用されない。　 documents/hoge/fuga/.../files/test.py   等の場合は、その files/ は files/の親の階層が持つINDEX.md でLabel提示されるかもしれないが、files/ 以下にはINDEX.md を置く必要はない。　なぜなら、files/ はドキュメントフォルダではないからだ。
~~~~

## 61　AI　2026-12-06 09:22:56 JST

~~~~text
AODの適用境界を方法論の入口に明記し、NAVIGATIONとRECORDSの規則・記入例を揃えます。文書フォルダの索引が `files/` を案内することと、`files/` 自体を索引の管理対象にすることを区別します。
~~~~

## 62　AI　2026-12-06 09:24:51 JST

~~~~text
前回はこの問題をRECORDSとの境界に絞って捉えていました。今回、AOD方法論の入口に、**適用対象は開発文書と、それをまとめて管理する文書フォルダであり、各フォルダの用途で判断する**と明記しました。`documents/` や `docs/` の下にあることだけで、配下すべてにAODが適用されることはありません。[AOD方法論の適用範囲](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md:5)

たとえば `documents/hoge/fuga/files/test.py` では、`fuga/` が文書フォルダなら `fuga/INDEX.md` を置きます。`files/` が検証用コードの置き場なら、必要に応じて親の索引から `[検証用スクリプト](files/)` と案内できます。**`files/INDEX.md` は不要です。** この違いをNAVIGATIONの配置規則とLabelの参照先欄に反映しました。[NAVIGATIONの配置例](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/NAVIGATION.md:9)・[Labelの参照先欄](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/LABELS.md:16)

RECORDSの具体例も、取り込み回の `INDEX.md` から添付資料の `files/` を直接案内する形に揃えました。ツリーとリンク例の対応を確認済みです。[RECORDSの具体例](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md:29)
~~~~

## 63　ユーザー　2026-12-06 09:27:13 JST

~~~~text
技法って英単語一つにできる？　そしたら、今あるAODのファイルは　NOTATION.md とかだけど、これを　技法-NOTATION.md みたいにしたい。　なぜなら、IDNEX.md みたいな別の文書と混同するかもしれないから。HISTORY.md とか初見だと技法なのかAODの歴史が書かれているのか分からない。
~~~~

## 64　AI　2026-12-06 09:27:23 JST

~~~~text
「技法」には、すでに「開発技法」の英語名 `development-technique` で使っている **technique** が合います。AODの技法本文を `TECHNIQUE-NOTATION.md` のように揃え、`INDEX.md` を含む現行文書からの参照を更新します。過去の会話や資料に記録された当時のファイル名は、そのまま保全します。
~~~~

## 65　AI　2026-12-06 09:28:44 JST

~~~~text
「技法」の英語表記を **`technique`** とし、AODの技法本文8件を **`TECHNIQUE-<技法名>.md`** に統一しました。`TECHNIQUE-HISTORY.md` なら、ファイル名だけでHistory技法の本文だと分かります。Label技法も名称に合わせて `TECHNIQUE-LABEL.md` としました。[AODの索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md)

今後の技法にも使えるよう、命名規則を明記しました。索引・技法本文・日本語訳・引継ぎメモを含む55件の参照が、改名後のファイルと該当節に届くことを確認しました。変更は未コミットです。[ファイルの命名規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/ja/models/SUBJECT_MODEL.md:17)
~~~~

## 66　ユーザー　2026-12-06 09:33:48 JST

~~~~text
そしたら、 適切に subjects/ の管理についての規則などを記述する場所を定義したい。　　そこでは、上記の様に　技法のmdには接頭辞でTECHNIQUE- をつけるとか、 そういったことを記述定義したいんだけど何処が良いだろうか
~~~~

## 67　AI　2026-12-06 09:33:56 JST

~~~~text
既存の `SUBJECT_MODEL.md` と主題別本文の編集手順を見比べて、`TECHNIQUE-` のような配置・命名規則をどこに置けば、書き手が迷わず参照できるか考えます。
~~~~

## 68　AI　2026-12-06 09:34:14 JST

~~~~text
**`documents/repository/models/SUBJECT_MODEL.md` の `Structure` 節を、DevArtifactsの `subjects/` における配置・命名規則の正本にする**のがよいと思います。すでにこの節には、哲学と方法論のフォルダ構成、個別方法論のフォルダ名、AODの `TECHNIQUE-<NAME>.md` 規則がまとまっています。主題別本文を新設するときの編集手順も、最初のステップでここを参照しています。[現在の構成規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/SUBJECT_MODEL.md:9)・[執筆手順からの参照](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/operations/SUBJECT_ORGANIZATION.md:5)

`TECHNIQUE-HISTORY.md` を例にすると、**History技法の本文**は、その技法を使うAIに「文書の改訂履歴をどう扱うか」を伝えます。一方、**技法の本文に `TECHNIQUE-` を付ける規則**は、DevArtifactsを編集するAIに「このリポジトリで技法のファイルをどう名付けるか」を伝えます。この読み手と目的の違いが、後者を `documents/repository/` に置く理由です。

いま改善したいのは**見つけやすさ**です。`models/INDEX.md` の現行ラベルは、主題の整理や意味の保持を案内していますが、ファイル名を決めたいAIには、ここに命名規則があると伝わりません。[現在のラベル](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/INDEX.md:6)

私の提案は、節名を **`Structure and naming`（配置と命名）** にし、索引のラベルにも **「`subjects/` のフォルダ構成、文書種別ごとのファイル名、主題別本文の編集基準」** と明記することです。規則には対象範囲も書きます。現時点で `TECHNIQUE-` を採用した範囲は **AODの技法本文**です。将来、全方法論の技法本文に広げると決めた場合も、その一か所で適用範囲を更新できます。
~~~~

## 69　ユーザー　2026-12-06 09:36:19 JST

~~~~text
行って
~~~~

## 70　AI　2026-12-06 09:36:25 JST

~~~~text
`SUBJECT_MODEL.md` に `subjects/` の配置・命名規則の正本であることを明記し、索引のラベルと執筆手順からその節へ辿れるようにします。`TECHNIQUE-` の適用範囲は、現在採用しているAODの技法本文として記載します。
~~~~

## 71　AI　2026-12-06 09:37:08 JST

~~~~text
`documents/repository/models/SUBJECT_MODEL.md` の **「配置と命名」節**を、`subjects/` のフォルダ構成と文書の命名規則の正本にしました。規則を追加・変更するときは、対象となる主題と文書種別をここに明記します。現在の `TECHNIQUE-<NAME>.md` 規則は、AODの技法本文に適用します。[英語の正本](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/SUBJECT_MODEL.md:9)・[日本語訳](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/ja/models/SUBJECT_MODEL.md:9)

索引のラベルに「文書種別ごとのファイル名」を明示し、執筆手順の最初のステップから該当節へ直接リンクしました。日英両方で参照先を確認済みです。変更は未コミットです。
~~~~

## 72　ユーザー　2026-12-06 09:42:52 JST

~~~~text
コミットして。
~~~~

## 73　AI　2026-12-06 09:42:56 JST

~~~~text
前回のコミット以降に進めたAOD技法と `subjects/` の管理規則を対象に、差分を確認してコミットします。関係のない未追跡ファイルは対象外にします。
~~~~

## 74　AI　2026-12-06 09:43:12 JST

~~~~text
`refactor/rebuild-dev-artifacts` に `b4dda74` をコミットしました。AODの適用範囲、History技法、`subjects/` の配置・命名規則を含みます。現在、ローカルがリモートより1コミット先で、未pushです。
~~~~

## 75　ユーザー　2026-12-06 09:46:32 JST

~~~~text
Translation × Notation — 文中に実物と照合する文字列がある　について覚えている？
~~~~

## 76　AI　2026-12-06 09:46:43 JST

~~~~text
はい。AODのTranslation技法で、**日本語に訳す説明文と、実物を照合するために原表記を保つ文字列をどう区別するか**という論点です。

たとえば英語の仕様書に ``The screen displays `Save failed`.`` とあり、実際の画面にも `Save failed` と表示される場合、日本語訳は **「画面に `Save failed` と表示される。」** です。説明は日本語に訳し、読者が画面で探す文字列はそのまま残します。

現状、Notation技法は画面表示・制定用語・API識別子などの原表記を保つと明記しています。Translation技法もコードや構造化ブロック内の識別子・パス・機械が使う値については保存を定めていますが、**通常の文章中でも、実物との照合に使う表記は保持する**という共通の判断基準はまだ明文化していません。前回はそこまでを改善案として提示しました。[Notation技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-NOTATION.md:9)・[Translation技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-TRANSLATION.md:19)
~~~~

## 77　ユーザー　2026-12-06 09:47:37 JST

~~~~text
これを明文化して置こう。　外部表記は適切に "" などで囲って明示的に分かるようにしたらいい
~~~~

## 78　AI　2026-12-06 09:47:40 JST

~~~~text
Notationでは正本を書くとき、Translationでは日本語に訳すときの規則として、実物と照合する文字列の示し方を明記します。画面表示を引用符で囲み、その周りの説明を訳す例を使います。
~~~~

## 79　AI　2026-12-06 09:48:31 JST

~~~~text
AODのNotation技法とTranslation技法に、**実物と照合する文字列は、その範囲を明示し、翻訳時も原表記を保つ**と明記しました。

- **正本を書くとき**は、画面表示やエラーメッセージを `"…"` などで囲みます。API識別子やパスにはインラインコードも使えます。[Notation技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-NOTATION.md:13)
- **翻訳するとき**は、通常の文章中でも、大文字・小文字、空白、記号を含めて外部表記を保ち、周囲の説明を訳します。たとえば `The screen displays "Save failed".` は `画面に "Save failed" と表示される。` となります。[Translation技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-TRANSLATION.md:23)

索引のラベルも更新しました。変更は未コミットです。
~~~~

## 80　ユーザー　2026-12-06 09:49:19 JST

~~~~text
RECORDS — 保存後に誤りを発見する　は？
~~~~

## 81　AI　2026-12-06 09:49:29 JST

~~~~text
AODのRECORDS技法とDevArtifacts固有の記録規則を確認し、保存後に見つけた誤りについて、すでに決まっている扱いと明文化が残っている点を整理します。
~~~~

## 82　AI　2026-12-06 09:49:44 JST

~~~~text
AODのRECORDS技法では、**当時の発言をそのまま保ち、後日の撤回や訂正は新しい記録に収める**ことは定義済みです。一方、**保存した本文そのものを後から直してよい条件**は、現在はDevArtifacts固有の規則にだけ明記されています。[RECORDS技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md:11)・[DevArtifactsの訂正规則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/repository/models/RECORD_MODEL.md:15)

AOD共通の規則にするなら、判断基準は **「保存した内容が、取り込み対象だった時点の原資料と一致しているか」** です。

| 保存後に分かったこと | 扱い |
|---|---|
| 原文は「30秒」だが、転記した記録には「3秒」とある | 元資料と照合し、その取り込み回の本文を「30秒」に直す。 |
| 原文も記録も「3秒」で、後日、発言者が「正しくは30秒」と訂正した | 当時の「3秒」は保全し、後日の訂正を同じthreadの新しい取り込み回に収める。 |
| 「3秒」は誤記に見えるが、元資料を確認できない | 保存本文を維持する。疑義を残す必要があれば、何を確認できていないかを原文の外に注記する。 |

この区別は、どのプロジェクトでも原記録の忠実さを左右します。**訂正の条件はAODのRECORDS技法に置き、DevArtifacts側はそれを参照する**のが適切だと考えます。
~~~~

## 83　ユーザー　2026-12-06 09:51:19 JST

~~~~text
> 保存した本文
が指す本文とは何のこと？ records の原記録？
~~~~

## 84　AI　2026-12-06 09:51:26 JST

~~~~text
はい。ここで「保存した本文」と言ったのは、**RECORDSで取り込み、`records/` に保存した原記録の本文**です。先ほどの「3秒」の例なら、取り込み元は元のチャット履歴で、訂正の対象はその発言を転記した `DIALOGUE.md` の該当箇所です。

元のチャットに「30秒」とあれば、転記した「3秒」を直します。元のチャットにも「3秒」とあれば、その発言は当時のまま保全し、後日の訂正を新しい取り込み回に記録します。

規則に書くなら、**「取り込み元と照合して転記誤りを確認できた場合は、`records/` に収録した該当箇所を訂正する」**と明示するのが正確です。
~~~~

## 85　ユーザー　2026-12-06 09:52:08 JST

~~~~text
それで明示しようか
~~~~

## 86　AI　2026-12-06 09:52:12 JST

~~~~text
AODのRECORDS技法に、取り込み元と照合して訂正できるのは `records/` に転記した該当箇所だと明記します。発言者による後日の訂正との違いを例で示し、DevArtifacts固有の規則からは共通の手順を参照する形にします。
~~~~

## 87　AI　2026-12-06 09:53:57 JST

~~~~text
AODのRECORDS技法に、**取り込み元と照合して転記誤りを確認できた場合は、`records/` に収録した該当箇所を訂正する**と明記しました。[RECORDS技法「取り込み後に誤りが見つかったとき」](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md:15)

- **転記を誤った場合**は、元の会話が「30秒」で `DIALOGUE.md` が「3秒」なら、その取り込み回の `DIALOGUE.md` を「30秒」に直します。
- **発言者が後日訂正した場合**は、当時の発言「3秒」を保ち、後日の「正しくは30秒」という発言を同じthreadの新しい取り込み回に収めます。
- **取り込み元と照合できない場合**は、収録した原文を保ち、必要に応じて照合できなかった箇所と理由を原文の外に注記します。

DevArtifacts固有の記録規則も、英語版・日本語版ともにこの共通規則を参照する形に更新し、リンク先を確認しました。
~~~~

## 88　ユーザー　2026-12-06 09:54:38 JST

~~~~text
コミットpushしておいて
~~~~

## 89　AI　2026-12-06 09:54:41 JST

~~~~text
変更差分と未送信のコミットを確認してから、対象のブランチにコミットしてpushします。
~~~~

## 90　AI　2026-12-06 09:55:07 JST

~~~~text
AODのNotation・Translation技法で外部表記を保持する規則と、RECORDS技法で転記誤りを訂正する条件をコミットしました。[181bbec](https://github.com/Daiki-Yoshida/dev-artifacts/commit/181bbec0b789428c0ae68fcbed4f3ac53fbd5671)

先に作成していたコミットを含む2件を `refactor/rebuild-dev-artifacts` にpushし、ローカルとリモートの先端が一致したことを確認しました。
~~~~

## 91　ユーザー　2026-12-06 09:59:05 JST

~~~~text
records にも記録しておいて
~~~~
