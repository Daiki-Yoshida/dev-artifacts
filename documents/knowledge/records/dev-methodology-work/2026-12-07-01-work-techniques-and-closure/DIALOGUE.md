# Work方法論の開発技法と終了手順をめぐる対話

## 01　ユーザー　2026-12-06 14:26:06 JST

~~~~text
そしたらAODは一旦これで良いので、Work方法論に移行。　　話を振り返ると、最初はWork方法論について話してて途中まで色々してたけど、途中でAODを適切に制定しきってからの方が良いことに気づいてAODを制定していた。　だからWork方法論に戻ってきた感じだね。　Work方法論は全部AOD制定前の記述なので、適切にAOD化するところかラ始めようか。　とはいってもある程度は出来てそうだけど
~~~~

## 02　AI（進捗）　2026-12-06 14:26:12 JST

~~~~text
Work方法論の本文と、AODを切り出す前に決めていたWork固有の仕様を照合します。AODに委ねられる記述を整理し、Workを使うAIが、どの場面でどの文書や技法を使うか辿れるようにします。
~~~~

## 03　AI（進捗）　2026-12-06 14:27:01 JST

~~~~text
Workの7文書にはすでに版表示があり、`context/` の索引とWork RecordsもAODを参照していました。主な差分は、Work直下の索引に残す情報、Gitで辿る改訂履歴と保存すべき原文の区別、Work固有の用語の参照先です。乖離への対応手順などの仮決定は、その状態を保って整えます。
~~~~

## 04　AI　2026-12-06 14:30:20 JST

~~~~text
Work方法論にAODを適用しました。見立てのとおり、`context/` の索引・ラベルとWork Recordsの保存手順はすでにAODを参照していました。今回は、**Work固有の取り決めを使う場面と、文書の扱いをAODに委ねる場面**を明確にしました。[Work方法論の入口](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/INDEX.md)

- **作業を再開するとき**は、Work IssueからそのWorkの `INDEX.md` を開き、現在地なら `STATE.md`、判断の背景なら `context/`、当時の発言や検証出力なら `records/` を選べます。利用先のAIが実際に読む英語の索引例も載せました。[Workドキュメントの構成と記入例](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/DOCUMENTS.md:19)
- **契約や達成条件を改訂するとき**は、作業文書の旧版をGitの履歴で辿ります。GitHub上のIssue本文そのものを後から照合したい場合は、書き換える前にWork Recordsへ収録します。[Work Issue本文の更新](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/DOCUMENTS.md#work-issueの本文を更新する)
- **Work固有の語を確認するとき**のために、Work、Work Identity、Work Issue、Workドキュメント、Work Recordsの5語を、具体的な手順へ戻れる用語集にまとめました。[Work方法論の用語集](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/glossary/work-management.md)

DevArtifactsのCANON本文は日本語で整備しました。乖離への対処を選んだ後の3手順は引き続き仮決定です。Work配下の全9文書とリンク42件を確認し、`1c9b148` としてローカルコミットしました。
~~~~

## 05　ユーザー　2026-12-06 14:36:32 JST

~~~~text
glossary は廃止していく。　適切に、　WORK-IDENTITY開発技法　や WORK-ISSUE開発技法　等を建てるべきだからだ。
~~~~

## 06　AI（進捗）　2026-12-06 14:36:42 JST

~~~~text
Workの用語集を廃止し、定義と実践手順を、それぞれを担う開発技法の本文にまとめます。まずWork Identity・Work Issue・Workドキュメントの記述と参照元を確認し、同じ規則が複数の文書に残らないように整理します。
~~~~

## 07　AI（進捗）　2026-12-06 14:39:20 JST

~~~~text
Work Issueの新設・本文更新・コメントの扱いを、WORK-ISSUE開発技法にまとめました。用語集にあった各語の定義が移行できているか、またWork方法論の索引から各技法に直接辿れるかを確認します。
~~~~

## 08　AI　2026-12-06 14:40:27 JST

~~~~text
Work方法論の `work/glossary/` を廃止し、用語の定義と、その用語を使って何をするかを、同じ開発技法の本文にまとめました。

| 開発技法 | 定めた範囲 |
|---|---|
| [WORK-IDENTITY](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-IDENTITY.md) | Workを立てるとき、何を引き受け、何をもって達成とするかをSERAに照らして名に表す。担当者やリポジトリが替わっても、その名で同じ仕事を辿れるようにする。 |
| [WORK-ISSUE](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md) | 一件のWorkに一つの `[WorkIssue]` を新設する。本文には現在の契約と作業文書への入口を置き、コメントは進行報告や例外的な連絡に使う。 |
| [WORK-DOCUMENTS](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md) | 一件のWorkの現在地・固有の知識・原記録をどこに置き、どう引き継ぐかを定める。Work Recordsは、この技法の中でAODのRECORDS技法を適用する対象として位置づけた。 |

三つ目は、Work Issueから辿る**作業文書の管理**が独立した責務を持つため設けました。[Work方法論の索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/INDEX.md)から各技法を直接選べるようにし、Work文書全8件のローカルリンク43件を確認しました。

ローカルコミットは `a58eb65` です。ブランチは `origin` より2コミット先です。
~~~~

## 09　ユーザー　2026-12-06 14:45:16 JST

~~~~text
WORK-DOCUMENTS に記載されている Work-Records は、その名称を廃止。　普通にAODのRECORD技法をWORKドキュメント内でも使用するという事にする。　寄って、別途二重定義は不要。
~~~~

## 10　AI（進捗）　2026-12-06 14:45:20 JST

~~~~text
WORK-DOCUMENTSの本文と参照元を確認し、「Work Records」という固有名と定義を外します。Work方法論には、WorkドキュメントのどこでAODのRECORDS技法を使うかを記します。
~~~~

## 11　AI　2026-12-06 14:47:00 JST

~~~~text
Work方法論から「Work Records」という名称と独立した定義を廃止しました。Workドキュメントで原記録を保存・参照するときは、[AOD方法論のRECORDS技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md)を直接使います。

WORK-DOCUMENTSには、原記録を各Work直下の `records/` に置き、Workの終了後も同じ場所で保管することを記しました。取り込み手順やファイル構成の重複記述を削除し、Work方法論内の参照先も更新しました。[WORK-DOCUMENTS開発技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md:29)

ローカルコミットは `237c626` です。
~~~~

## 12　ユーザー　2026-12-06 14:49:29 JST

~~~~text
そしたら、WORKの終了時の処理が現在どのようになっているか知りたい。
~~~~

## 13　AI（進捗）　2026-12-06 14:49:33 JST

~~~~text
Work方法論の終了手順と、そこから参照されるWork Issue・作業文書・実行資源の規則を確認します。終了を判断する条件と、終了時に実際に行う操作を分けてお伝えします。
~~~~

## 14　AI　2026-12-06 14:49:57 JST

~~~~text
現在のWork方法論では、**Workの終了時に、引き受けた成果を確認し、その結果と根拠を後から辿れる状態にしてから、専用の作業環境を片付けます。** 終了手順は `LIFECYCLE.md` に5段階で定められています。[Workを進め、終える](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:43)

1. **達成条件を確認する。** 引き受けた範囲について、何を達成できたかを確かめます。複数のリポジトリを変更した場合は、必要な変更を統合した組み合わせで検証します。未確認・未統合の変更があれば、残件と担当を明示します。
2. **今後も使う知識を引き継ぐ。** 作業中に確定した仕様や制約は、それを今後管理するプロジェクト文書に反映します。
3. **終了時点の結果を残す。** `STATE.md` に成果・残件と、その根拠となる原記録・Issue・PR・コミットへの参照を書き、Workの `INDEX.md` から辿れるようにします。検証出力や引継ぎの合意は、AODのRECORDS技法でそのWorkの `records/` に保存します。Workドキュメントと原記録は終了後も同じ場所に置きます。[Workドキュメントの配置](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/WORKSPACE.md:9)
4. **保存・公開と参照を確認する。** Git上で所定の保存・公開が済み、Work Issueから成果と原記録を開けることを確認します。**修正自体が検証済みでも、記録の公開や参照確認が残っていれば、Workの終了は保留します。**
5. **Work専用の資源を整理する。** 保存を確認した後、不要になった専用のworktreeや検証DBなどを撤去します。残す資源には用途と引受先を明示します。worktreeに未コミットの変更がある場合は、保存先が確認できるまで撤去を保留します。[実行資源の扱い](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/RESOURCES.md:19)・[worktreeの撤去](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/WORKSPACE.md:40)

**別のWorkへ責務を引き継ぐ場合**は、仮決定の手順があります。元のWorkで達成した範囲、引き継ぐ責務、引継ぎ先を記し、新しいWorkで再開できることを確かめます。元のWorkに引き続き担う責務があれば継続します。[新しい契約に脱皮する](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/DIVERGENCE.md:25)

**現在、専用の `[WorkIssue]` をいつ `Close` するかは明文化されていません。** WORK-ISSUE開発技法が終了時に求めているのは、終了後もそのIssueから成果と履歴を辿れることです。通常の報告Issueについては、報告・記録の役割を果たした時点で閉じると別途定めています。[WORK-ISSUE開発技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md:7)
~~~~

## 15　ユーザー　2026-12-06 14:51:41 JST

~~~~text
2~5 は整備したい。　　特に2。
~~~~

## 16　AI（進捗）　2026-12-06 14:51:53 JST

~~~~text
終了手順の2〜5を見直します。特に2について、Workで得た知識をいつプロジェクト文書に反映するのか、何をWorkドキュメントに残すのかを、具体例で区別できるようにします。
~~~~

## 17　AI（質問）　2026-12-06 14:52:21 JST

~~~~text
終了手順2でプロジェクト文書に引き継ぐ対象は、どこまでにしたいですか？
- 確定した仕様・判断と、後の作業で使う確認済みの知見
- プロジェクトが採用した仕様・判断のみ
~~~~

## 18　AI（進捗）　2026-12-06 14:53:39 JST

~~~~text
手順2には、座標ずれの修正を例に入れました。物理エンジンのAPI契約が変わった場合は仕様書を更新し、既存の契約どおりに描画を直した場合は、その段差での検証結果をWorkに残す、という違いです。
~~~~

## 19　ユーザー　2026-12-06 14:54:22 JST

~~~~text
<send_user_message_question_reply>
[{"answer":"既存のAOD技法で管理されたプロジェクト文書が管理している場所を適切に判断して、変更点を変える。　既存のプロジェクト文書に確定した仕様・判断が書いてあってそこが変わっているなら変えるし、既存の文書には記述されていない場合は、　SERA哲学とAOD等に基づいて記述した方が良いと判断すれば記述するしいらないなら記述しない","question":"終了手順2でプロジェクト文書に引き継ぐ対象は、どこまでにしたいですか？","questionItemId":"[\"request_user_input_async\",\"call_da0aba7e8a684e06b333c3132115ddac\",0]"}]
</send_user_message_question_reply>
~~~~

## 20　AI（進捗）　2026-12-06 14:54:40 JST

~~~~text
手順2の起点は、既存のプロジェクト文書が何を管理しているかですね。書かれている仕様・判断が変わったら該当箇所を更新し、まだ書かれていない事項は、SERAとAODに照らして記載の要否を判断する。この順序を本文と例に反映します。
~~~~

## 21　AI　2026-12-06 14:55:34 JST

~~~~text
Workの終了手順2〜5を更新しました。特に手順2は、**今回のWorkで変わった対象を、既存のどのプロジェクト文書が管理しているか**を確かめるところから始めます。[Workの終了手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:43)

- **既に記述がある場合**は、そこに書かれた仕様・判断とWorkの成果を照合します。仕様が変われば該当箇所を更新し、既存の仕様どおりに実装を直した場合や、文書にも反映済みの場合は、一致の確認で完了です。
- **まだ記述がない場合**は、担当者がSERA哲学とAODに照らし、誰がどの場面で使う情報かを考えて記載の要否を判断します。たとえば、描画側が正しく座標変換するために必要なら、API仕様に座標系を追記します。今回の段差で修正を確認した結果は、Workの `STATE.md` と `records/` で足ります。

手順3〜5では、`STATE.md` に達成結果・残件・引継ぎ先を示し、共有先で **Work Issue → `INDEX.md` → `STATE.md` → 成果と根拠** を辿れることを確認してから、専用資源を撤去または引き渡す流れを明記しました。

ローカルコミットは `58fa099` と `76d4da0` です。
~~~~

## 22　ユーザー　2026-12-06 14:57:43 JST

~~~~text
documents/works/<work-type>/<work-name>/ はGit管理対象なので、　WORK終了後不要と判断した場合は　WORKドキュメントは削除したい。　これを5の追加か、6として定義する。　その際には、2で適切に資料を移せている前提なので records 以外は全部そのまま削除して良くて、 records/ だけ適切にリポジトリ本体のrecords に移すようにする。
~~~~

## 23　AI（進捗）　2026-12-06 14:57:48 JST

~~~~text
Workドキュメントの削除は、専用資源の片付けとは判断条件が違うため、独立した手順6として整えます。手順2での文書反映、原記録の移管、削除後のWork Issueの参照先が矛盾しないように、現行の規則を照合します。
~~~~

## 24　AI　2026-12-06 14:59:59 JST

~~~~text
Workの終了手順に、**「6. 終了後もWorkドキュメントを使うか判断する」**を追加しました。引継ぎなどで必要なら、`records/` を含めて現在の場所に残します。[Workの終了手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:58)

不要と判断した場合は、次の順で削除します。

1. 手順2で、今後も使う資料や知識が、それを管理するプロジェクト文書に反映されていることを確認します。
2. Workの `records/` **だけ**をリポジトリ本体の `records/` に移管し、移管先の索引から原記録と添付資料を辿れることを確認します。
3. `INDEX.md`、`STATE.md`、`context/` など、残りはWorkフォルダごと削除します。削除前の最終版はGit履歴から参照できます。[WORK-DOCUMENTSの移管・削除手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md:39)

削除後もWork Issueから成果を辿れるよう、本文の入口を終了時の `INDEX.md` への固定リンクに更新し、原記録を移管した場合は移管先の索引も添える規則にしました。[WORK-ISSUEの参照更新](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md:29)

ローカルコミットは `d652e48` です。
~~~~

## 25　ユーザー　2026-12-06 15:00:28 JST

~~~~text
リポジトリ本体の records/works/<work-type>/<work-name>/　に移す感じで。
~~~~

## 26　AI（進捗）　2026-12-06 15:00:33 JST

~~~~text
移管先を、リポジトリ本体の `records/works/<work-type>/<work-name>/` に統一します。Work側の `records/` の中身がそこにどう対応するかも、具体例で示します。
~~~~

## 27　AI　2026-12-06 15:01:18 JST

~~~~text
Work終了後に作業文書を削除する場合は、Work側の `records/` の**中身**を、リポジトリ本体の `records/works/<work-type>/<work-name>/` 直下へ移管する仕様にしました。[WORK-DOCUMENTSの移管手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md:42)

たとえば `fix/character-position` の原記録の索引は `records/works/fix/character-position/INDEX.md` に移り、Work Issueからもこの索引を参照します。

ローカルコミットは `540a444` です。
~~~~

## 28　ユーザー　2026-12-06 15:04:21 JST

~~~~text
WORK-DOCUMENTS　の子技法として、　WORK-CONTEXT を制定したい。　そしてそこで適切にコンテキストの管理方法を決める。
~~~~

## 29　AI（進捗）　2026-12-06 15:04:25 JST

~~~~text
WORK-DOCUMENTSの `context/` に関する現行規則と、以前の設計案を照合します。合意済みの内容を子技法WORK-CONTEXTにまとめ、AODに委ねる共通手順と、Work固有のコンテキスト管理の範囲を明示します。
~~~~

## 30　AI（進捗）　2026-12-06 15:04:48 JST

~~~~text
既存の設計案には、後任のAIが初めての問いにも対応できるよう、知識を主題ごとに整理する方針があります。WORK-CONTEXTでは、何を残し、どう探し、判断が変わったらどこを更新するかを定めます。フォルダ名や分割の細かさは、各WorkがSERAに照らして決める形を保ちます。
~~~~

## 31　AI　2026-12-06 15:06:09 JST

~~~~text
**WORK-DOCUMENTSの子技法として、WORK-CONTEXTを制定しました。** 一件のWorkで判断に使う知識を `context/` に整理し、元の会話を知らない担当者やAIが、必要なときに必要な範囲を取り出せるようにする技法です。[WORK-CONTEXT開発技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md)

- **何を残すか。** Work固有の前提、判断の理由と適用範囲、確認した事実、未決事項を、主題ごとの本文に書きます。たとえば、セーブの選択に保存IDを使う理由は `context/` に、上書きの検証が残っていることは `STATE.md` に、検証出力の原文は `records/` に置きます。
- **どう探すか。** `context/INDEX.md` からAODのラベルを見て、今回の判断に関係する主題だけを読みます。フォルダ名や分割の細かさは、各Workを担う主体がSERAに照らして決めます。
- **どう更新するか。** 新しい根拠が得られたら、その主題の本文を開き、結論・条件・根拠を更新します。読める内容の範囲や所在が変わったときは、索引のラベルと参照先も直します。

[Work方法論の索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/INDEX.md)と担当交代時の手順からも参照できます。ローカルコミットは `2cd20c9` です。
~~~~

## 32　ユーザー　2026-12-06 15:10:14 JST

~~~~text
Notionというサービスが、異なる複数のAIのコンテキストをNotionで管理するという機能を持っている。CLIでもMCPで可能らしい。　これが　WORK-CONTEXTの参考になるかもしれない。
~~~~

## 33　AI（進捗）　2026-12-06 15:10:18 JST

~~~~text
Notionの公式資料で、CLIとMCPを通じて複数のAIが何を共有できるのかを確認します。そのうえで、Git上のWORK-CONTEXTに既にある仕組みと、取り入れる価値がありそうな点を照合します。
~~~~

## 34　AI　2026-12-06 15:11:40 JST

~~~~text
はい。Notionの仕組みでWORK-CONTEXTの参考になるのは、**異なるAIが同じ知識を読み書きでき、その知識をいつ参照し、いつ更新するかまで決めている点**です。

Notionの公式ガイドでは、プロジェクトについて判断する前に関連情報を探し、継続して使う決定・理由・訂正は、既にその主題を扱っているページに反映します。別のAIは同じページから作業を引き継げます。MCPは外部AIからNotionを読み書きする経路で、公式CLIの `ntn` でもページをMarkdownとして取得・更新できます。[Notionのエージェント運用ガイド](https://developers.notion.com/prompts/setup)・[Notion MCP](https://www.notion.com/ja/help/notion-mcp)・[公式CLIの利用例](https://github.com/makenotion/skills/blob/main/skills/notion-cli/SKILL.md)

**現在のWORK-CONTEXT**には、Work固有の知識を主題別に置くこと、`INDEX.md` のラベルから必要な範囲を選ぶこと、新しい根拠が得られたら該当する本文を更新することが既にあります。Notionを踏まえてもう一歩明示できるのは、**`context/` は、同じWorkに参加する複数のAIが共同で維持する文書群である**という位置づけです。[現行のWORK-CONTEXT開発技法](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md)

たとえば、AI Aが「保存IDの一意性を確認できたのは同一端末内まで」と調べたとします。AI Aは、その条件と根拠を保存IDの本文に残します。後日、別の会話でAI Bが端末間同期を担当するときは、同じ本文から「端末をまたぐ場合は未確認」と把握できます。AI Bが別端末での衝突を確認したら、観測条件と結果を**同じ本文に返す**。これで次の担当者も、両方の会話を読み直さずに判断できます。

**採用案**としては、WORK-CONTEXTの定義に次の一文を加えるのがよいと思います。

> 同じWorkに参加する主体は、判断に必要な知識を、共有された版の `context/` から参照する。後の判断に影響する知識を得た主体は、その知識を扱う本文に、分かったこと・成り立つ条件・根拠を反映する。

この案なら、**何を共有するかはWORK-CONTEXT、どの版をいつ他の担当者に届けるかはWorkの引継ぎ手順**が担います。Git上の既存の仕組みで実現できます。[Workの引継ぎ手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:33)
~~~~

## 35　ユーザー　2026-12-06 15:15:42 JST

~~~~text
適切に採用していく。　また、再開の際に関して　WORK-DOCUMENTS 管理のRECORD も利用して　適切にコンテキストを再開できるようにしたいね。
~~~~

## 36　AI（進捗）　2026-12-06 15:15:49 JST

~~~~text
共有された版の `context/` を複数のAIが参照・更新する方針を、WORK-CONTEXTに反映します。再開時は `STATE.md` で作業地点をつかみ、判断の理由や合意の範囲が曖昧なときに、Workドキュメント内の `records/` から必要な原記録を辿れる手順にします。
~~~~

## 37　AI　2026-12-06 15:17:15 JST

~~~~text
**同じWorkに参加する人やAIが、Gitで共有された `context/` を共同で維持する**方針をWORK-CONTEXTに採用しました。会話の切り替えや担当交代の際には、Workドキュメントの原記録も使って、次の判断に必要な文脈を取り戻します。[WORK-CONTEXTの再開手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md:26)

1. **作業地点をつかむ。** `STATE.md` で確認済みの範囲と次の作業を把握し、`context/` から関係する主題の本文を読みます。判断に十分なら、そのまま再開します。
2. **必要な原記録を確かめる。** 合意の文言や検証条件が判断を左右する場合は、本文の出典リンクか `records/INDEX.md` のラベルから、該当する発言・資料・検証出力を選んで照合します。
3. **分かったことを共有文書に返す。** 後の判断に影響する訂正や補足は、同じ主題の本文に適用範囲と出典を添えて反映します。残件や次の作業も変われば `STATE.md` を更新します。

たとえば「保存IDの一意性は確認済み」と引き継いでも、テスト出力が一台の端末内だけを対象としていたなら、`context/` にその範囲を明記します。後任のAIは既に確認した結果を使い、端末間の検証から再開できます。

ローカルコミットは `5b6aa0d` です。
~~~~

## 38　ユーザー　2026-12-06 15:21:37 JST

~~~~text
そしたら、一旦Work方法論を見返して、AODとかWORK方法論の他のドキュメントと二重定義になっている箇所が無いか調査してみて
~~~~

## 39　AI（進捗）　2026-12-06 15:21:41 JST

~~~~text
Work方法論の現行本文を通して読み、同じ規則を複数箇所で保守する必要がある箇所を調べます。AODの技法をWorkのどこで使うかを示す記述や、手順の入口として必要な案内は、二重定義と区別します。
~~~~

## 40　AI　2026-12-06 15:22:53 JST

~~~~text
`5b6aa0d` 時点のWork方法論9文書を、AODの技法本文と照合しました。**明確に二重管理になっているのは、索引の読み方、Workドキュメントの配置、終了時の原記録の移管先、専用資源の片付けです。** 加えて、旧契約の保存と達成条件の扱いには、どの文書が何を決めるか整理したい境界があります。

### 同じ規則を複数の文書が定めている箇所

| 対象 | 調査結果と整理案 |
|---|---|
| **WORK-CONTEXTの索引・ラベル** | 「直下を案内する」「所在が分からなければ用語で検索する」「必要な根拠を得たら読み終える」「主題を移したらラベルを直す」は、AODのNAVIGATION・Labelが既に定めています。WORK-CONTEXTには、**そのWorkの判断にどの主題を使い、得た知識をどの本文に返すか**と、保存IDのような具体例を残せます。[WORK-CONTEXT](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md:15>)・[NAVIGATION](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-NAVIGATION.md:25>)・[Label](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-LABEL.md:36>) |
| **Workドキュメントの配置** | `documents/works/<work-type>/<work-name>/` とその配下の役割を、WORK-DOCUMENTSとWORKSPACEの両方が規定しています。配置と内部構成の正本はWORK-DOCUMENTSに置き、WORKSPACEのツリーは、管理用リポジトリの作業文書と各リポジトリのworktreeの位置関係を示す範囲に絞れます。[WORK-DOCUMENTS](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md:9>)・[WORKSPACE](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/WORKSPACE.md:9>) |
| **終了後の原記録の移管先** | `records/works/<work-type>/<work-name>/` を、終了手順6、WORK-DOCUMENTS、WORK-ISSUEの3箇所がそれぞれ組み立てています。**パスと移管手順はWORK-DOCUMENTS**、**残すか削除するかの判断は終了手順6**、**実際の移管先の索引をIssue本文に載せる操作はWORK-ISSUE**とすると、パス変更時の修正先が一つになります。[終了手順6](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:58>)・[WORK-DOCUMENTS](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md:38>)・[WORK-ISSUE](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md:29>) |
| **終了時の専用資源の片付け** | 「撤去する」「残す場合は用途・引受先を示す」「共有資源は所有元へ戻す」が、終了手順5とRESOURCESに重なっています。終了手順5には**成果と根拠の共有を確認してから片付ける**という順序を残し、資源ごとの処置はRESOURCES、worktree固有の削除操作はWORKSPACEに集約できます。[終了手順5](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:57>)・[RESOURCES](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/RESOURCES.md:19>)・[WORKSPACE](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/WORKSPACE.md:40>) |

### 先に仕様の判断が必要な箇所

**1. 契約を変更するたびに、旧本文を `records/` に保存するか。**  
仮決定のDIVERGENCE手順は、達成条件を変更するとき、変更前のWorkドキュメント本文と検証結果を `records/` に保存するよう求めています。一方、AODのHistoryは通常の文書改訂をGitで保全し、Versioningは当時の文言そのものを後で照合する必要がある場合に、その版の実物を保全します。両立はしますが、現状のWorkは契約変更のたびに追加保存を必須にしています。**これをWork固有の要件とするか**が判断点です。私は、旧本文は共有済みのGitの版から辿れるようにし、当時の合意・外部資料・検証出力や、原文として保全する必要がある版にRECORDSを使う整理が妥当だと考えます。[DIVERGENCEの仮手順](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/DIVERGENCE.md:20>)・[History](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-HISTORY.md:9>)・[Versioning](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-VERSIONING.md:33>)

**2. Work Issue本文とWork直下の `INDEX.md` の達成条件が食い違ったとき、どこを基準にするか。**  
WORK-ISSUEは達成条件をIssue本文の必須項目とし、WORK-DOCUMENTSは索引にも読み先の判断に必要な範囲で達成条件を示すよう定めています。両方に表示する目的はあります。曖昧なのは、不一致を見つけた担当者が何に照らして直すかです。現行の役割に沿うなら、**Issue本文に現在の契約を示し、索引にはそこから読み先を選ぶための要点を載せる**と明記する案です。[WORK-ISSUEの必須項目](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md:19>)・[WORK-DOCUMENTSの索引](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md:9>)・[契約変更時の更新](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/DIVERGENCE.md:22>)

直前に制定した**原記録を使った再開手順は、WORK-CONTEXTに残すのが適切**です。AODのRECORDSが担うのは原記録の保全と利用です。WORK-CONTEXTが担うのは、再開時に何が不足したら原記録に戻るか、当時の合意や観測が今も適用できるか、確かめた結果をどの主題に返すかです。ここにはWork固有の責務があります。[WORK-CONTEXTの再開手順](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md:26>)・[AODのRECORDS技法](</home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md:81>)
~~~~

## 41　ユーザー　2026-12-06 15:25:26 JST

~~~~text
1. 契約を変更するたびに、旧本文を records/ に保存するか。　　これは確かにあなたの言う砦、Gitがあるのであなたの提案通りでいい。　　2. Work Issue本文とWork直下の INDEX.md の達成条件が食い違ったとき、どこを基準にするか。　これは、食い違った場合はrecords を含めて適切に判断。　判断不可な場合はユーザー判断かな。
~~~~

## 42　AI（進捗）　2026-12-06 15:25:34 JST

~~~~text
契約変更時の旧本文はGit履歴で辿り、当時の原文として保全する必要がある資料にRECORDSを使うよう改めます。達成条件が食い違った場合は、一方を優先せず、原記録を含む根拠から合意を確かめ、判断できない点をユーザーに委ねる手順にします。
~~~~

## 43　AI　2026-12-06 15:27:08 JST

~~~~text
2点をWork方法論に反映しました。

1. **契約変更前のWorkドキュメントは、共有済みのGit履歴から辿ります。** `records/` に保存するのは、当時の合意を示す対話、外部資料、検証出力など、原資料として照合する必要があるものです。[WORK-DOCUMENTSの旧版の扱い](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md:35)
2. **Work Issue本文とWork直下の `INDEX.md` で達成条件が食い違ったら、現在の合意を根拠から確かめます。** `records/` の対話・資料や変更履歴を照合し、合意が確認できれば該当箇所を修正します。提案は見つかっても採否が分からない場合などは、食い違う条件と確認できた根拠をユーザーに示し、その判断を両方に反映します。[WORK-ISSUEの照合手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md:31)

ローカルコミットは `8cdc2de` です。
~~~~

## 44　ユーザー　2026-12-06 15:27:26 JST

~~~~text
pushしｔ
~~~~

## 45　AI（進捗）　2026-12-06 15:27:29 JST

~~~~text
現在のブランチと未送信のコミットを確認し、`origin` の同名ブランチへpushします。
~~~~

## 46　AI　2026-12-06 15:27:43 JST

~~~~text
`refactor/rebuild-dev-artifacts` の10コミットをpushしました。リモートの先頭は [`8cdc2de`](https://github.com/Daiki-Yoshida/dev-artifacts/commit/8cdc2de) です。
~~~~

## 47　ユーザー　2026-12-06 15:32:11 JST

~~~~text
exit
~~~~

## 48　AI　2026-12-06 15:32:13 JST

~~~~text
作業を終了します。
~~~~

## 49　ユーザー　2026-12-06 23:22:21 JST

~~~~text
再開しよう。 WORK方法論の現状を知りたい
~~~~

## 50　AI（進捗）　2026-12-06 23:22:30 JST

~~~~text
現在のブランチとWork方法論の本文を確認し、再開の起点として、制定済みの技法、仮決定の手順、前回の調査で残った論点を整理します。
~~~~

## 51　AI　2026-12-06 23:23:18 JST

~~~~text
Work方法論は、**一件の仕事を立て、複数の人やAIで引き継ぎ、成果を確認して終えるまで**を、日本語の `canon/` に定めた段階です。ローカルとGitHubの `refactor/rebuild-dev-artifacts` はともに `8cdc2de` です。他プロジェクトに渡す `artifacts/` への展開はこれからです。[Work方法論の索引](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/INDEX.md)

### 制定済みの4技法

| 開発技法 | 現在の責務 |
|---|---|
| [WORK-IDENTITY](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-IDENTITY.md) | 誰のどの欲求に応え、一件の仕事としてどこまで引き受けるかを名に表します。その境界は、主体がその時点のコンテキストとSERAに照らして決めます。 |
| [WORK-ISSUE](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md) | 一件のWorkに一つ、`[WorkIssue]` を付けた専用Issueを新設します。本文にはWork Identityと目的、達成条件、作業文書の入口を置きます。契約の変更は本文に反映し、コメントは進捗報告や例外的な連絡に使います。 |
| [WORK-DOCUMENTS](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md) | `documents/works/<work-type>/<work-name>/` で、`INDEX.md` を入口、`STATE.md` を現在地、`context/` をWork固有の知識、`records/` を原記録の置き場とします。原記録の管理にはAODのRECORDS技法を使います。 |
| [WORK-CONTEXT](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md) | WORK-DOCUMENTSの子技法です。同じWorkの担当者やAIが主題別の本文を共同で維持します。再開時は `STATE.md` で作業地点をつかみ、必要な前提を `context/` から選びます。合意や検証条件が曖昧なら、該当する原記録まで戻って確かめます。 |

**終了時の扱い**も定まっています。成果を達成条件と照合し、既存のプロジェクト文書で変更が必要な箇所を更新します。未記載の知識はSERAとAODに照らして記載の要否を判断します。成果と根拠を共有先で確認し、専用資源を整理した後、Workドキュメントを残すか判断します。不要なら、原記録だけをリポジトリ本体の `records/works/<work-type>/<work-name>/` に移管し、残りの作業文書は削除できます。[終了手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:43)

### 前回決めたことと、再開地点

直近で決めたのは、**契約変更前のWorkドキュメントは共有済みのGit履歴から辿ること**と、**Issue本文とWork直下の索引で達成条件が食い違ったら、原記録や変更履歴から合意を確かめ、判断できない場合はユーザーに委ねること**です。両方とも本文に反映済みです。[旧版の扱い](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md:35)・[達成条件の照合](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md:31)

残っているのは次の3点です。

- **二重定義の整理。** 前回の調査で見つかった「索引・ラベルの読み方」「Workドキュメントの配置」「原記録の移管先」「専用資源の片付け」の4箇所は、まだ整理していません。前回の議論をそのまま再開するならここです。
- **仮決定の手順。** 乖離への対処をSERAに照らして選ぶ方針は決定済みです。「実体を修正する」「現在の契約を修正する」「新しい契約に脱皮する」を選んだ**後の具体的な手順**は仮決定です。専用worktreeの配置と実行資源の帰属も暫定です。[乖離への対処](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/DIVERGENCE.md:9)・[作業場所](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/WORKSPACE.md:7)・[実行資源](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/RESOURCES.md:5)
- **Work Issueを閉じる時点。** Work自体の終了手順はありますが、専用の `[WorkIssue]` をどの時点で `Close` するかは、現行本文では未規定です。[WORK-ISSUE](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md)
~~~~

## 52　ユーザー　2026-12-07 01:47:55 JST

~~~~text
Work自体の終了手順に　WORK-ISSUEのCloseも含める設計をして
~~~~

## 53　AI（進捗）　2026-12-07 01:48:07 JST

~~~~text
終了手順とWORK-ISSUEの本文を照合し、`[WorkIssue]` を閉じる条件とタイミングを定めます。作業文書を保持する場合・削除する場合・別のWorkへ責務を引き継ぐ場合のそれぞれで、終了後も成果と根拠を辿れる設計にします。
~~~~

## 54　AI　2026-12-07 01:50:18 JST

~~~~text
Work方法論の終了手順に、第7段階として **「そのWorkの専用Issueを閉じる」** を追加しました。成果の確認、必要な引継ぎ、専用資源と作業文書の整理を済ませ、そのWorkに残る責務がなくなった時点で `[WorkIssue]` を閉じます。GitHub上で `Closed` を確認したところを、Work自体の終了と定めました。[Workの終了手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:59)

WORK-ISSUE開発技法には、閉じる直前の確認を明記しました。Issue本文のWork Identityで対象を特定し、そのIssueから終了時の `STATE.md` を開いて、成果と根拠を辿れることを確かめます。残件を別のWorkへ引き継いだ場合は、引継ぎ先も確認してから元のWork Issueを閉じます。[WORK-ISSUEの終了操作](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md:43)

ローカルコミットは `c6b460c` です。
~~~~

## 55　ユーザー　2026-12-07 02:03:57 JST

~~~~text
7段階で独立した状態にしないで、5段階にに同封してもいいのでは
~~~~

## 56　AI（進捗）　2026-12-07 02:04:03 JST

~~~~text
手順5にCloseを含める場合、作業文書を削除してもIssueから成果を辿れる順序になっているか確認し、終了手順をまとめ直します。
~~~~

## 57　AI　2026-12-07 02:04:43 JST

~~~~text
Work方法論の終了手順を5段階にまとめ、手順5を **「専用資源と作業文書を整理し、Work Issueを閉じる」** としました。[Workの終了手順5](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:57)

作業文書を削除する場合は、原記録を移管し、Issue本文のリンクを削除前の最終版に更新します。そのWorkに残る責務がなく、Issueから成果と根拠を辿れることを確かめてから、専用の `[WorkIssue]` を閉じます。

ローカルコミットは `8132a71` です。
~~~~

## 58　ユーザー　2026-12-07 02:04:50 JST

~~~~text
6段階目を消した？
~~~~

## 59　AI　2026-12-07 02:04:59 JST

~~~~text
はい。旧手順6の「終了後もWorkドキュメントを使うか判断する」は、独立した段階として削除し、手順5の2項目目に移しました。作業文書を残す条件と、削除する場合の原記録の移管手順は残っています。[現在の手順5](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:57)

ご提案は旧手順7のIssue Closeを手順5に含めることでした。旧手順6まで統合したのは私の判断です。
~~~~

## 60　ユーザー　2026-12-07 02:05:50 JST

~~~~text
いや、5段階目にしてOK。　そしたら今の 4段階目ってもっと手前の段階に入れ替えてもいいかもしれない。検討してみて
~~~~

## 61　AI（進捗）　2026-12-07 02:05:55 JST

~~~~text
手順4で何を確かめているかを見直し、成果の検証を前に移せる範囲と、文書更新後に確認が必要な範囲を整理します。
~~~~

## 62　AI　2026-12-07 02:06:17 JST

~~~~text
Work方法論の終了手順では、**現行の手順4のうち「成果と検証記録を共有先で開いて確かめる」部分を、手順1の直後に移す**のがよいと思います。

現行の手順4は、二つのことを確認しています。一つは、統合した成果と検証記録が担当者の手元だけでなく、プロジェクトの共有先に揃っていることです。これは達成条件を確かめた直後に確認できます。もう一つは、Work Issueから `INDEX.md`、終了時の `STATE.md` を経て、その成果と根拠に辿れることです。こちらは `STATE.md` を書いた後に初めて確認できます。作業文書を削除する場合は入口のリンクも変わるため、手順5でIssueを閉じる直前が適切です。[現行の終了手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:43)

**提案する5段階**は次の順序です。

| 段階 | 行うこと |
|---|---|
| 1 | 統合した成果を達成条件と照合し、達成した範囲と、引き継ぐ責務を明らかにする。 |
| 2 | その成果と判断の根拠を共有先で開いて確かめる。検証出力が手元にしかなければ、この時点で共有する。 |
| 3 | 確認した成果をプロジェクト文書と照合し、変更が必要な仕様・判断・手順を反映する。 |
| 4 | 終了時の結果、根拠、必要な引継ぎ先を `STATE.md` に記し、手順3で更新した文書とともに共有先へ反映する。 |
| 5 | 専用資源と作業文書を整理する。最終的なWork Issueのリンクから成果と根拠を辿れることを確かめ、そのIssueを閉じる。 |

この順序なら、たとえば修正は統合済みでも検証記録が担当者の手元にしかない場合、仕様書や終了報告を書き終える前に気づけます。手順5では、後からそのWorkを開く人やAIが、同じ根拠に辿り着けるかを確認します。現時点では検討案です。
~~~~

## 63　ユーザー　2026-12-07 02:07:04 JST

~~~~text
いや、一旦1~4 が纏められるものはないか、別の手順に同封させるべきではないかなど、一旦広い視野で見てみて。
~~~~

## 64　AI（進捗）　2026-12-07 02:07:11 JST

~~~~text
Workの終了手順1〜4を、進行中の検証・記録、参加リポジトリでの統合、終了後も使うプロジェクト文書の管理と照合します。どの作業をいつ済ませられるか、終了時に何を確かめる必要があるかを見ます。
~~~~

## 65　AI　2026-12-07 02:07:37 JST

~~~~text
Work方法論の終了手順を全体で見ると、**現行の1と3はまとめ、2は独立して残し、4は「成果を残す場面」と「Issueを閉じる場面」に分けて組み込む**のがよいと思います。現行の手順5で合意した内容を最後に置くと、終了手順は全体で3段階になります。以下は検討案です。[現行の終了手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:43)

1. **このWorkが何を果たし、何を引き継いだかを確定する。**  
   現行の1と3をまとめます。Workの進行中から検証結果は `STATE.md` に記録され、参加リポジトリの統合時には、実際に組み合わせた版で成果を検証しています。終了時には、その結果をWork全体の達成条件と照合します。根拠が足りなければ該当範囲を検証し、達成したこと、引き継いだ責務と引継ぎ先を、その場で `STATE.md` に反映します。現行4のうち、成果と根拠を共有先で開けることの確認はここに含めます。[進行中の記録](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:25)・[統合時の検証](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:39)

2. **Workが終わった後もプロジェクトで使う知識を、該当する文書に反映する。**  
   現行の2は独立して残します。たとえば「報告された段差で表示ずれが直った」は、このWorkの達成結果として `STATE.md` に残せます。一方、「着地座標をワールド座標で返すようになった」は、今後そのAPIを使う人やAIに届く必要があります。この二つは読み手も保守先も異なるため、同じ「文書更新」にまとめると、Work内に結果を書いただけで引継ぎまで済んだと扱いやすくなります。作業中に仕様書へ反映済みなら、ここでは一致を確かめれば十分です。[プロジェクト文書との照合](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:46)

3. **専用資源と作業文書を整理し、Work Issueを閉じる。**  
   ここは合意済みの現行5です。現行4のうち、**終了後に使うIssueの入口から成果と根拠を辿れるか**という確認は、ここに含めます。作業文書を削除した場合はIssue本文のリンク先が変わるため、整理後にそのリンクを開いて確かめる意味があります。共有先に必要な成果や記録が揃うまでは、手元の原本を保持します。[整理とClose](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:57)

この構成なら、**Workとして果たしたことを確定する判断**と、**プロジェクトに何を残すかの判断**には、それぞれ独立した段階があります。記録と共有の確認は、その結果を使う場面で行えます。
~~~~

## 66　ユーザー　2026-12-07 02:07:48 JST

~~~~text
OK。それで一旦設計してみて
~~~~

## 67　AI（進捗）　2026-12-07 02:07:52 JST

~~~~text
終了手順を合意した3段階に組み直し、WORK-DOCUMENTSやWORK-ISSUEから参照したときも、記録の保全とCloseの順序が一貫するようにします。
~~~~

## 68　AI　2026-12-07 02:09:11 JST

~~~~text
Work方法論の終了手順を、合意した3段階に再構成しました。[Workの終了手順](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/LIFECYCLE.md:43)

1. **Workの成果と引継ぎを確定する。** 作業中・統合時の検証結果を達成条件と照合し、達成した範囲と引継ぎ先を `STATE.md` に記します。共有先で成果と根拠を開けることまで、この段階で確かめます。
2. **プロジェクト文書に必要な変更を反映する。** Work終了後も使う仕様・判断・資料を、その対象を管理する文書に反映します。作業中に更新済みなら、成果との一致を確認すれば十分です。
3. **専用資源と作業文書を整理し、Work Issueを閉じる。** 作業文書を削除する場合は原記録を先に移管します。整理後のIssue本文から終了時の成果・根拠・該当する引継ぎ先を辿れることを確かめ、専用の `[WorkIssue]` を閉じます。

関連技法からの参照も確認しました。ローカルコミットは `ac574e1` です。
~~~~

## 69　ユーザー　2026-12-07 02:15:17 JST

~~~~text
そしたらいったんrecords に記録してcommit/push してほしい
~~~~
