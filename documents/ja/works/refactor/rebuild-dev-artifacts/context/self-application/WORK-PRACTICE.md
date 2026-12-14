# 検討中のWorkの運用

- updated_at: 2026-12-14-17-57-01

次の六つの事例を現行の日本語のCANONと照合した。いずれにも既存の対処方法があった。共通手順を用意するには、既存の規定とプロジェクト固有の判断だけでは満たせない目的が必要になる。これは議論のための調査結果である。[方法論の適用範囲](../../../../../../../canon/dev-methodology/METHODOLOGY.md#方法論を適用する範囲)・[AJFの必要性](../../../../../../../canon/dev-philosophy/ajf/PHILOSOPHY.md#aon)

## 進行中のWorkの一部を委任する

実現可能性の調査で、実行者は範囲を限定した依頼を受け、条件付きの推奨案を返した。創案者は同じWorkの途中で連絡経路を変更した。SCBによれば、一部を他者が引き受けても、全体の責務は元の主体が保持できる。試作に進んでよいかは合意によって決まる。[SCBの委任](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d2-3)・[SCBの合意](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d3-2)・[以前の適用範囲の指針](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/operation/SCOPE_AND_AUTHORITY.md)

参加者は誰に何を依頼したかを `STATE.md` に記録し、返信を受けたら結論と次の活動を更新する。同じ段落から、元の主体がWorkを続けながら対象の版と確認依頼を別の参加者に共有するライフサイクルの事例に辿れる。[Workの現状](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#workドキュメントに書くこと)・[Work中の確認依頼](../../../../../../../canon/dev-methodology/work/LIFECYCLE.md#作業の一部を依頼する)

## 観測した範囲内で成果を受け入れる

ゲームプロジェクトで実行者が修正とテストを提出した。レビューで、到達できるかを確認したい町自体が存在しなくてもテストが通り得ることが分かった。同じWorkで対象を絞った追加の確認を依頼した。後に統合結果を受け入れたが、終了処理は残っていた。別のプロジェクトでは仮の仕様で機能確認を通過した後、仕様を担う主体から異なる要件が示された。

AJFでは各観測が裏付ける成果との関係を捉え、残る判断を合意に従って割り当てる。実行中の手順には、結果を達成条件と照合し、確認した範囲・根拠・残る活動を記録する規則がすでにある。TECHNIQUE-WORK-CONTEXTでは、一台の端末でのテストと後に生じた複数端末についての問いで同じ限界を例示している。担当主体は追加の根拠を求める場合も含めて、返ってきた成果にこれらの規定を適用できる。[AJFの履行](../../../../../../../canon/dev-philosophy/ajf/PHILOSOPHY.md#fulfilment)・[進行中のWork](../../../../../../../canon/dev-methodology/work/LIFECYCLE.md#作業を進め判断と結果を残す)・[過去の調査結果の確認](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-CONTEXT.md#共有された版から作業を再開する)・[以前の検証指針](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/operation/VERIFICATION_AND_DONE.md)

## 既存の技法を適用するその他の事例

- **指示の訂正。** AIがチェックアウトに関する想定を基に制約を追加した。創案者の説明で意図した方法が明確になった。RTCは訂正と意図の変更を区別する。合意を確認し、影響を受ける作業文書を修正する。以前の指示に従っている人がいればWork Issueで例外として伝達する。元の対話と改訂履歴はAODで保全する。[RTCの訂正](../../../../../../../canon/dev-philosophy/rtc/PHILOSOPHY.md#interpretation-and-correction)・[Work Issueの伝達](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#コメントで伝えること)・[TECHNIQUE-AOD-HISTORY](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-HISTORY.md)
- **独立した主体が担う成果を結び付ける。** 調整用のIssueで複数の実装結果と実環境での未完了の確認を追跡していた。AJFでは合意に従って、組み合わせた成果を引き受けた主体にその責務を置く。担当するWorkに未完了の確認と根拠を記録する。終了手順で、別のWorkが引き受けた残りの責務を明らかにする。並行するWork間の依存をどう表示するかはプロジェクトが決められる。[AJFの部分と全体](../../../../../../../canon/dev-philosophy/ajf/PHILOSOPHY.md#parts-and-whole)・[Workの終了](../../../../../../../canon/dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える)
- **再開場所の一本化。** あるプロジェクトでは、情報が過剰になったIssueを置き換えて同じWorkの連絡を続けた。現行の設計では、契約をIssue本文に、進捗をWorkの現状に、主題別の知識をコンテキストに置いて対処する。[Workドキュメント](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md)
- **チェックアウトの撤去確認。** Gitの登録を解除してもディレクトリがディスクに残ることがある。WorkではWorkが所有する実資源を撤去するか、用途を特定して引き渡す。登録とディレクトリが乖離し得る場合は両方を確認すれば、その環境での結果が分かる。具体的な撤去操作はプロジェクトが担う。[EICの操作と効果](../../../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#operations-and-effects)・[Work資源の後片付け](../../../../../../../canon/dev-methodology/work/RESOURCES.md#同じ対象を起動し検証し停止する)・[ワークスペース](../../../../../../../canon/dev-methodology/work/WORKSPACE.md)
