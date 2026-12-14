# 公開コマンドとCI

- updated_at: 2026-12-14-06-24-07

```yaml
importance: 4
```

創案者はプロジェクトが用意したコマンドを通して操作を実行し、その実装をスクリプトで管理する案を示した。Makeの適用範囲、ローカルとCIでの操作の共有方法、新しいコマンドの承認手順は未決である。

SIPM-SECRETSは署名を依頼する権限と鍵を読む権限を区別している。共通のコマンド手順でも、プログラムが保護対象の値を使う際にこの区別を保つ必要がある。

[`refactor/rebuild-dev-artifacts`](../../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — ローカルとCIで共有する確認手順や複数リポジトリにまたがる操作の事例を整理した。

[プロジェクトが用意する操作](../../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#project-provided-operations-under-discussion) (`2026-12-09-03-30-01`) · [署名の例](../../../../knowledge/canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-SECRETS.md#署名を依頼する場合の例) (`2026-12-13-20-21-02`) · [運用事例](../../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#evidence-from-the-earlier-distribution) (`2026-12-09-03-30-01`)
