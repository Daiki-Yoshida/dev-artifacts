# 公開コマンドとCI

- updated_at: 2026-12-18-03-11-58

```yaml
importance: 4
```

[DIMの技法案](../../../../../canon/dev-methodology/development-infrastructure-management/INDEX.md)では、公開操作・Make・CIと、操作対象の環境をまとめて扱う。Makeの採用範囲、自動化する検証の選定、新規操作の承認方法は未決である。

PSM-SECRETSは署名を依頼する権限と鍵を読む権限を区別している。共通のコマンド手順でも、プログラムが保護対象の値を使う際にこの区別を保つ必要がある。

[discussion/execution-environment](../execution-environment/INDEX.md) で検討している実行環境は、共通コマンドの振る舞いに関わる。たとえば、確認処理をコンテナ内で実行する場合、Dockerを利用できないホストでそのコマンドはどう振る舞うべきか。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — ローカルとCIで共有する確認手順や複数リポジトリにまたがる操作の事例を整理した。

[プロジェクトが用意する操作](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#プロジェクトが提供する操作に関する議論) (`2026-12-16-19-21-17`) · [署名の例](../../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md#署名を依頼する場合の例) (`2026-12-16-19-20-01`) · [運用事例](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#以前の配布物での根拠) (`2026-12-16-19-21-17`)
