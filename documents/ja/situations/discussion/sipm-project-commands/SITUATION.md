# 公開コマンドとCI

- updated_at: 2026-12-14-21-22-19

```yaml
importance: 4
```

創案者はプロジェクトが用意したコマンドを通して操作を実行し、その実装をスクリプトで管理する案を示した。Makeの適用範囲、ローカルとCIでの操作の共有方法、新しいコマンドの承認手順は未決である。

SIPM-SECRETSは署名を依頼する権限と鍵を読む権限を区別している。共通のコマンド手順でも、プログラムが保護対象の値を使う際にこの区別を保つ必要がある。

[discussion/sipm-execution-environment](../sipm-execution-environment/INDEX.md) で検討している実行環境は、共通コマンドの振る舞いに関わる。たとえば、確認処理をコンテナ内で実行する場合、Dockerを利用できないホストでそのコマンドはどう振る舞うべきか。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — ローカルとCIで共有する確認手順や複数リポジトリにまたがる操作の事例を整理した。

[プロジェクトが用意する操作](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#プロジェクトが提供する操作に関する議論) (`2026-12-09-03-30-01`) · [署名の例](../../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-SECRETS.md#署名を依頼する場合の例) (`2026-12-13-20-21-02`) · [運用事例](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#以前の配布物での根拠) (`2026-12-09-03-30-01`)
