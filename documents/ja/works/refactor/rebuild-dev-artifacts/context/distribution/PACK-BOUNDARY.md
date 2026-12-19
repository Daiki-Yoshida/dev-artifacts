# 配布範囲の前提

- updated_at: 2026-12-20-08-17-34

創案者は日本語のCANONで哲学と方法論を直接策定する。パックに収める内容を選ぶ際は、選んだ箇所の意味・条件・例外・採否を保つ。執筆時の疑問を解消できるよう、リポジトリの原記録には対話の原文や資料を保全している。[CANONの定義](../../../../../../../canon/CANON.md)・[CANONに関する決定](../../../../../../records/subject-model-redesign/2026-12-06-01-canon-definition-and-naming/INDEX.md)

利用先のAIが参照できるのは配布された `artifacts/` 配下だけである。他の技法に依存する方法論は、パック内で該当手順に辿れるようにする。たとえばWorkを選んだ場合、TECHNIQUE-AOD-RECORDSをどう使うかを辿り、やり取りの原文を保全するために利用先が必要とするものを特定する。マップ生成の例を含める場合は、WorkにSERAを適用する例として提示する。配布範囲は創案者が決める。[自己適用規則](../../../../../SELF-APPLICATION.md#canon原記録配布)・[Workドキュメント](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md)・[乖離の例](../../../../../../../canon/dev-methodology/work/DIVERGENCE.md)

以前の配布物との比較には、再構成前のコミット `8b466a6` を使う。その `artifacts/` のGitツリーは、WorkとAODの調査で参照した改名前の版 `9ba7a43` と同一である。当時の指針から、利用先が何を受け取っていたかを確認できる。今後引き継ぐ契約は現行のCANONに従う。これにはWork終了時の知識の引継ぎ、原記録の移管、最終版の保全と作業文書の撤去も含む。[以前の配布物](https://github.com/Daiki-Yoshida/dev-artifacts/tree/8b466a69f87033a86b602120892d9740f8528ffb/artifacts)・[現行のWorkドキュメントの扱い](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#終了時に作業文書を引き継ぎ撤去する)

配布の確認時は、[インストーラー](../../../../../../../install.sh)が表示した取得元のコミットと配布物のツリーIDを記録する。既定は `main`。別の公開済みの版を確認する場合は `--ref` で指定する。[配布とローカルでの確認](../../../../../DISTRIBUTION.md)
