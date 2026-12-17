# DIMの公開操作とCI

- updated_at: 2026-12-18-03-40-28

```yaml
importance: 4
```

[DIMの技法案](../../../../../canon/dev-methodology/development-infrastructure-management/INDEX.md)では公開操作とその実行環境を結び付けている。創案者はプロジェクトが繰り返し利用できる入口を提供することを求めている。MakeやCIの採用を必須とする範囲、CIが実行する検証、新規操作の追加に承認が必要となる条件は未決である。

たとえば[PSM-SECRETS](../../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md#署名を依頼する場合の例)は、署名を依頼する権限と鍵を読む権限を分けている。依頼者が指定できる対象を許可された成果物に限定し、署名処理と出力先を保護できるかを確かめる。実行する処理と入力は[discussion/execution-environment](../execution-environment/INDEX.md)で扱う。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md)では[ローカルとCIで同じ検証操作を使う事例](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EARLIER-PRACTICES.md)を収集した。結果から何を確認できるかは[discussion/software-verification](../software-verification/INDEX.md)で扱う。

[公開操作の提案](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md)・[設計の対話、発言24〜25](../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
