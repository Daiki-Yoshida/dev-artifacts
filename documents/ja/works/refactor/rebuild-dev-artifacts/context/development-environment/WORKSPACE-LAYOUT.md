# ワークスペースの配置と管理ルートの調査結果

- updated_at: 2026-12-14-17-57-01

## ディレクトリ配置案

二つのゲームプロジェクトでは、環境のテストと保守対象のスクリプトを管理リポジトリに置いていた。一方の製品コンポーネントは独自のテスト群を持ち、`scripts/` をゲームコードに使っている。両方の管理リポジトリが `tmp/documents/` の設計資料を追跡している。一時領域の導入時には、既存の追跡対象をプロジェクトのデータとして扱う。

以前の戦略では、単体テストと契約テストを保守元と同じ場所に置き、ランタイムをまたぐテストには独立した最上位の場所を使った。後の検証事例では、分離したチェックアウトを使い、簡易動作確認の結果を `tests/tmp/` に出力していた。創案者は開発者が配置先を指定できる一時ファイルの置き場として、現在のプロジェクトルートの `./tmp/` を選んだ。配置案は保守元リポジトリの `tests/` とテスト用の固定入力のパスも提案している。[以前のテスト配置](https://github.com/Daiki-Yoshida/dev-artifacts/blob/e760eb38841650d60739750953c8342b639ce6f0/artifacts/design-principles/PROJECT_STRUCTURE.md#4-test-file-placement)・[分離したチェックアウトの評価](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/tests/evaluations/project-root-isolated-checkout/2026-10-12-quick1.md#evidence-summary)・[ディレクトリ配置案](../../../../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-LAYOUT.md)

## SIPM-ROOTの根拠

1. **共有の入口から主要なチェックアウトを再構成する。** 通常のディレクトリが親のGitコンテキストを引き継いだり、別リポジトリのチェックアウトが想定パスを占めたりすることがある。こうした事例を[SIPM-ROOT案での配置確認](../../../../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-ROOT.md#配置を確かめ維持する)に反映した。[以前の初期構築の検証事例](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/tests/repositories/multi-repo-bootstrap/README.md#repository-mapping)・[所有の確認](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/tests/repositories/multi-repo-bootstrap/scripts/verify-workspace.sh#L37-L87)
2. **コンポーネント文書の実際の保守元へ案内する。** あるゲームのワークスペースは管理側のREADMEから各コンポーネント固有の指示へ案内する。別の例では、実装を独立したGitで管理し、プロジェクトとコンポーネントの文書を管理ルートに置いている。どちらも[SIPM-ROOT案の所有と配置の規則](../../../../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-ROOT.md#所有と配置を決める)で扱う。[以前の文書の所有規則](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORKSPACE.md#documentation-ownership-in-multi-repository-projects)
