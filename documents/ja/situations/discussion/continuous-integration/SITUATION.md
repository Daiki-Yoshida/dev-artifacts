# DIMにおける継続的インテグレーション

- updated_at: 2026-12-20-08-55-09

```yaml
importance: 1
```

創案者は、DIMで継続的インテグレーション（CI）を独立した技法として制定するかどうかについて、検討の優先度を下げて保留した。自身の開発環境でGitHub Actionsを十分に活用できる準備が整っておらず、ほかのCI環境もまだ構築していないためである。

再検討する際の論点は、どのプロジェクトにCIを求めるか、特定のサービスを指定するか、どの変更を契機にどの版を対象として何を検証するかである。CIが公開手順を利用する際の規則は[DIM-PROCEDURE技法](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md#公開された入口を利用する)に定めている。CIで実行するテスト・検証にも、[DTVの採用条件と採用依存](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#採用条件と採用依存)が適用される。

Work [`refactor/rebuild-dev-artifacts`](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/ja/works/refactor/rebuild-dev-artifacts/INDEX.md)では、[ローカルとCIで同じ検証の入口を使う事例](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/ja/works/refactor/rebuild-dev-artifacts/context/development-environment/EARLIER-PRACTICES.md)を収集した。[設計の対話、発言24〜25](../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
