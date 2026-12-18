# 開発テスト・検証方法論の範囲

- updated_at: 2026-12-18-23-03-47

```yaml
importance: 4
```

[DTVと四技法の採用条件・採用依存](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#採用条件と採用依存)が未決である。どのプロジェクトで採用を必須とし、採用時に何を利用できるようにするかが残る論点である。

## 検討中の案

| 対象 | 採用条件案 | 採用依存案 |
| --- | --- | --- |
| DTV方法論 | すべてのプロジェクトで必須 | 全体に共通の依存先は設けない |
| DTV-TEST・DTV-FIXTURE・DTV-REGRESSION | DTVの条件を継承 | 固有の追加依存なし |
| DTV-SOFTWARE | 開発・保守するソフトウェアを管理対象に含む場合に必須 | 固有の追加依存なし。操作に応じて汎用技法を利用する |

この案では、たとえば文書を開発するプロジェクトが配布用の生成スクリプトも保守する場合、スクリプトのテスト・検証にDTV-SOFTWAREを適用する。個別の操作で使う技法や道具と、採用時に常に必要な依存先の区別は[開発方法論の共通規則](../../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存)に従う。

## 確定した範囲

創案者は、テストと検証を分野横断で扱い、[四技法をDTV直下に置く構成](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#技法の責務と関係)を採用した。テストでは未知の振る舞いも探れる。[検証の対象](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#検証の対象)は、対象が境界の外に対して引き受けた契約である。

創案者は[開発サイクルにテストと検証を組み込む](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#開発サイクルにテストと検証を組み込む)と定めた。実施の契機と範囲は主体が選ぶ。主体はSERAと対象の契約に照らして[検証方法と根拠の十分性を判断し](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#検証方法と根拠の判断)、該当する技法が定める範囲ではその手順に従う。

## 関連する検討と根拠

CIによる自動実行の検討は[discussion/continuous-integration](../continuous-integration/INDEX.md)で保留している。[Work](../../../../../canon/dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える)では、検証結果とほかの達成条件を合わせて扱う。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md)で[配布文書とセーブ形式の互換性の例](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md)を起草した。[分担と仮命名の対話、発言20〜25](../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
