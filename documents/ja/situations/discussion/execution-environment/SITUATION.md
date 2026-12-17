# 開発時の実行環境

- updated_at: 2026-12-18-03-13-01

```yaml
importance: 4
```

DIM-DOCKER技法の採用条件はプロジェクトの要求で決まり、初版の実行基盤はDockerである。別のホストでの再現と、同じホスト上での複数プロジェクトの共存を検証する手順を検討する。特に、Docker資源の名前から帰属が分かり、一方の停止や撤去が他方に影響しないことを確認する。各手順がどの要求を満たすかを整理するまで、Dockerを利用できない環境への対応は保留する。

依存先を導入できる範囲と所定の代替手順の扱いは共通規則で定まっている。資源がプロジェクト・Work・一回の実行のどれに帰属するかはWork方法論で定めている。同じホスト上の二つの独立したComposeプロジェクトで、コンテナとボリュームを撤去してもホストの出力が残ることを確認した。一時出力と保存する結果の扱いを手順案で確認する。別のホストでの再現とネイティブエディタとの連携は未検証である。

[一括撤収の検証](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/TEARDOWN.md)で、Composeの管理範囲外に残る補助コンテナを回収し、別環境の稼働と再展開に必要なデータを維持できた。既存のツールだけで動くスクリプトでも、ホストへの作用をDIMがどう扱うべきか検討する。

[開発環境の操作に関する六つの提案](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/ENVIRONMENT-OPERATIONS.md)を具体的な運用に照らして検討する。各実践をどの方法論・技法が引き受けるかは [discussion/psm-responsibilities](../psm-responsibilities/INDEX.md) で追う。

[discussion/project-commands](../project-commands/INDEX.md) では、ローカルとCIで確認処理をどう共有するかを検討している。どの処理を共有するかによって、双方の環境で用意するツールや資源が変わる。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — 環境の制約と資源の利用期間に関する事例を整理した。

[Dockerを選んだ理由](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#創案者がdockerを選んだ理由) (`2026-12-16-19-21-17`) · [採用条件と採用依存](../../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存) (`2026-12-16-19-20-01`) · [Workの実行資源の帰属](../../../../../canon/dev-methodology/work/RESOURCES.md) (`2026-12-13-21-15-19`) · [DIM-DOCKER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#dockerを使った開発手順仕様案) (`2026-12-18-03-08-43`)
