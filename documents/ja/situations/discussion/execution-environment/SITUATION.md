# DIMの環境管理の範囲と隔離

- updated_at: 2026-12-18-06-23-35

```yaml
importance: 4
```

創案者は、[DIM-ENVIRONMENTの採用範囲](../../../../../canon/dev-methodology/development-infrastructure-management/DIM.md#採用条件と採用依存)を当面、[Dockerの採用条件](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#採用条件と採用依存)に該当するプロジェクトに限定した。開発・実行・検証をホストで直接行うと、プロジェクト固有の依存追加やホストへの恒久的な変更が必要になる場合が該当する。他の実行基盤の検討は保留している。

## 決定済みの責務分担

[DIM-ENVIRONMENT](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md)は環境の再現・隔離、資源の保持、任意の時点での一括展開・撤収を扱う。[DIM-CENTER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md)は開発活動の中心を確立し、他の環境に委ねた操作の結果を中心に戻す方法を定める。DIM-DOCKERは環境管理の手順をDockerで実現する。[Dockerによる実現方法の議論](../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-03-environment-and-docker/DIALOGUE.md)

## 隔離と運用に関する未決事項

- **共有資源。** PSMが保守元と[秘密情報へのアクセスを許す範囲](../../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md)を定め、DIMが処理とマウントを構成する。構成を変更したとき、リンクを経由した実際のパスまで含め、読み書きする主体と出力先が許可範囲に収まることをどのように確かめるか。[SCB D4.4](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-4)
- **運用と資源の保持。** [六つの運用案](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/ENVIRONMENT-OPERATIONS.md#未決の六つの提案)は、診断・更新・復旧・既存状態の維持・外部資源の利用・不要資源の解放を扱う。特に一時資源の解放や出力の保持について、どの操作を必須とするか。[Workの資源の帰属](../../../../../canon/dev-methodology/work/RESOURCES.md)

操作の依頼・追加を誰に認めるかは[discussion/project-commands](../project-commands/INDEX.md)で扱う。依存先の導入には[導入権限の共通規則](../../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存)が適用される。

## 再構成での検証結果

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md)で一台のホストを使って行った[撤収検証](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/TEARDOWN.md#2026年12月18日の確認結果)では、Composeで撤収した後も、模擬の補助コンテナが二つ残った。Dockerのラベル値の完全一致で対象を特定すると、稼働中・停止済みの両方を撤去し、並行環境を維持し、再展開後に保存したデータを読み戻せた。[別のマウント検証](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#ホストの依存とデータの置き場所)では、コンテナとボリュームを削除した後もホスト側に出力が残った。

別ホストでの再現、ネイティブエディタとの連携、実際のツールが生成した補助コンテナの撤収は未確認である。

[当初の責務範囲の対話、発言8〜13](../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
