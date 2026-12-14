# 再構成でのAODの適用

- updated_at: 2026-12-15-00-06-52

チャット全体を読まずにWorkを再開したいという欲求から、案内とラベルをAODに切り出した。文書を作成した後に生じた問いを使って、この構成を確かめる。次のエージェントは関係する主題を見つけ、合意内容を把握し、必要な場合だけ根拠を辿れるか。セーブスロットの例は設計の演習だった。今回の再構成で引き受ける責務に合わせてフォルダを選ぶ。[収録した設計例](../../../../../../records/dev-methodology-work/2026-12-02-01-issue-and-work-documents/files/tmp/dev-artifacts-context/work/WORK-DOCUMENTS-DRAFT.md)・[Workコンテキスト](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md)・[案内とラベル](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md)

[原記録の取り込み](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#秘密情報の抽象化置換)では、利用可能な秘密情報を必ず保管前に置換する。その他の個人・顧客・内部情報は明示的に指定された部分だけを置換する。保管と共有の権限は個別に確認する。権限に制限がある箇所は収録を保留する。周囲の文章を保ち、保護対象の値を開示せずに置換と省略を出典の注記に示す。

## プロジェクトの状況

創案者はセッションや個々のWorkをまたいで重要なことをプロジェクトで保持したいと考えている。[Situation](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)は保留した論点や未充足の欲求を含め、何が起きているかを表す。根拠となるやり取りは既存のプロジェクトやWorkの原記録に保つ。Workは引き受けた仕事を表す。その終了だけでは状況が継続しているかは分からない。

[プロジェクトの入口](../../../../../situations/INDEX.md)で種類ごとの見出しの下に全件のラベルを並べ、各Situationの入口へ直接案内する。[七つの基本分類](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md#situation-typeの基本分類)を使う。どれにも当てはまらない場合に限り、プロジェクト独自の種類を追加できる。発見したことは依頼者に直接報告できる。継続して把握する価値がある場合、調査後に範囲が明確になることも、原因が不明な段階で明確になることもある。同じ状況を再分類するときは同じ一件として扱う。対象範囲と現状を示し、事実と仮説を区別し、利用できる根拠や関連するWorkを参照する。[Workの原記録の移管](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#終了時に作業文書を引き継ぎ撤去する)では現行文書の参照の更新もすでに扱っている。

現行のツリーに存在する一件は、プロジェクトが今も追っている状況を表す。`SITUATION.md` には実際の状態を書く。修正後も経過の確認が必要なことがある。[管理を終えるとき](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md#一件の管理を終える)は、必要な情報を引き継ぎ、以前の版をGitで、根拠となる原記録を既存の保管場所で保全し、一件を削除して参照と訳文を更新する。

[重要度](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md#重要度を記録する)はプロジェクトへの影響を表す。1（Minimal）から5（Critical）で記録し、影響が不明なら `unknown` とする。状況の一覧で各ラベルの説明の先頭にある値（例 `[4]`）と `SITUATION.md` の `importance` を一致させる。根拠やプロジェクトの前提が変われば見直す。対応の優先度は各主体がそのときの状況に応じて決める。影響が小さい前提作業を先に行う必要もあり得る。

プロジェクトを把握したり、次の活動を考えたりする際には、[Situationの一覧](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md#全件のラベルから参照先を選ぶ)を利用できる。全体を知りたいときは全件のラベルを見比べ、必要な詳細を選ぶ。対象が分かっていれば該当する一件を直接参照できる。

[一覧の保守](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md#project-situationsを維持する)では、判明した変化を反映し、継続して追う価値と一件の境界を定期的に見直す。たとえば、SIPMの採用範囲が決まれば、未決の論点として扱っている記述を見直す。

創案者は[委任](../../../../../situations/request/ai-reasoning-methodology/INDEX.md)を今後のAIの思考に関する方法論で扱う予定である。不具合調査の依頼は報告で完了することもある。別途指示を受ければ、調査後にどの現象をまとめるかが明確になった段階で、発見した内容の記録も行える。創案者は、保留した論点をCANONの規則にせずに把握できる例として、[GitHub Issueを使えない場合のWorkの公布](../../../../../situations/discussion/work-announcement-channels/INDEX.md)を挙げた。

## パックの準備

今回のパックでは、NALの重要な例外を含めて残す内容をTECHNIQUE-AOD-COMPOSITIONで定める。その内容をAI向けにどう表現するかはTECHNIQUE-AOD-NOTATIONが定める。CANONでは英語とMarkdownを既定とする。利用先が行う操作に合わせ、エージェントが回答に辿り着くために読む全体を考慮して表現を選ぶ。以前比較したTOONは、反復データ向けの調査候補として残っている。GitはAODの前提である。GitHubの機能を使うAODの操作にはGitHubが必要である。[TECHNIQUE-AOD-COMPOSITION](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-COMPOSITION.md)・[TECHNIQUE-AOD-NOTATION](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md)・[記法の議論](../../../../../../records/dev-methodology-ai-oriented-documentation/2026-12-06-02-notation-standard/INDEX.md)・[AODの依存先](../../../../../../../canon/dev-methodology/ai-oriented-documentation/AOD.md)
