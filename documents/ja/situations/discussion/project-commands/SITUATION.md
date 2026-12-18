# DIMの公開操作とCI

- updated_at: 2026-12-18-09-05-55

```yaml
importance: 4
```

[DIM-CENTER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md)では、他の環境で人がツールを直接操作できる。どの操作にプロジェクト共通の入口も用意し、誰にその追加を認めるか。[DIM-COMMAND技法案](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-COMMAND.md)は、利用者が対象を選び、操作を依頼し、結果を読み取る方法を扱う。

[DIM-ENVIRONMENTの一括展開・撤収](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md#開発環境を任意のタイミングで一括展開撤収できるようにする)では、主体が撤収の時点を選べるようにし、停止する対象と保持する資源を定めている。その操作をMakeで提供するか、どのプロジェクトでCIを必須とするか、CIでどの検証を実行するかは未決である。

たとえば[PSM-SECRETS](../../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md#署名を依頼する場合の例)は、署名を依頼する権限と鍵を読む権限を分けている。依頼者が指定できる対象を許可された成果物に限定し、署名処理と出力先を保護できるかを確かめる。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md)では[ローカルとCIで同じ検証操作を使う事例](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EARLIER-PRACTICES.md)を収集した。結果から何を確認できるかは[discussion/software-verification](../software-verification/INDEX.md)で扱う。

[環境運用の決定](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/ENVIRONMENT-OPERATIONS.md)・[設計の対話、発言24〜25](../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
