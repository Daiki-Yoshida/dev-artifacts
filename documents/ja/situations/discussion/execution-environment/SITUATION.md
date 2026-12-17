# DIMの環境管理の範囲と隔離

- updated_at: 2026-12-18-05-44-21

```yaml
importance: 4
```

創案者は、開発・実行・検証を直接行うとプロジェクト固有の依存追加やホストへの恒久的変更が必要になる場合に、[DIM-DOCKER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#採用条件と採用依存)の採用を求めている。再現・隔離・一括撤収の共通手順を親技法に、Docker固有の実現手順を子技法に整理した。Dockerの採用条件を満たさない場合の[DIM-ENVIRONMENT](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md)の採用範囲は未決である。既存のシェルだけでも共有ポートを占有したり、プロセスを残したりし得る。他の実行基盤の検討は創案者が保留している。

PSMが保守元と[アクセスを許す範囲](../../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md)を定め、DIMが実際のマウントと処理を構成する。マウントやコンテナの変更後も、リンクを経由したホスト側の実際のパスまで含め、読み書きを許された主体と出力先が保たれるかを確かめる。一方の内部変更が他方の契約に影響する場合は[SCB D4.4](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-4)に照らす。操作を依頼する側の権限は[discussion/project-commands](../project-commands/INDEX.md)で扱う。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md)の[撤収検証](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/TEARDOWN.md)では、一台のホストで稼働中・停止済みの補助コンテナを撤去し、並行環境を維持し、再展開後にデータを読み戻せた。別ホストでの再現とネイティブエディタ連携は未確認である。[別のマウント検証](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md)では、コンテナとボリュームを削除した後もホスト側に出力が残った。[六つの運用案](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/ENVIRONMENT-OPERATIONS.md)は資源を解放する時期や保持する出力の選択も含めて検討中である。

[責務範囲の対話、発言8〜13](../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)・[Workの資源の帰属](../../../../../canon/dev-methodology/work/RESOURCES.md)・[依存先の導入権限](../../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存)
