# 検討中の開発環境の操作

- updated_at: 2026-12-16-02-37-23

## 現在の範囲

[SIPM-ENVIRONMENT](../../../../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-ENVIRONMENT.md)は、対象の版に対応する環境の再現、同じホストでの共存、日常の開発支援機能を扱う。[必要なときの一括展開・撤収](./EXECUTION-ENVIRONMENT.md#必要なときに環境を展開撤収する)は提供することが決まっている。実行時期は主体が選ぶ。

議論では、初期構築を `Setup`、一括展開を `Up`、再利用する資源を保持した一括撤収を `Down` と呼んだ。初期構築の手順には一部仕様案がある。これらの呼称は操作の作用を示す。コマンド名やMakeの採用は未決である。

## 未決の六つの提案

| 候補 | 操作の案 |
| --- | --- |
| 状態把握・診断 | `Status` で実際のサービス、バージョン、ポート、マウントを示す。`Diagnose` で障害や対象の版の環境定義との乖離を特定する。[foodcome-fomacの状態表示](https://github.com/Daiki-Yoshida/foodcome-fomac/blob/f7c74eb434eb2939009a72bec65c51b76f2b9404/scripts/status.sh#L5-L56) |
| 更新・追従 | `Update` でイメージ、依存関係、サービス定義の変更を既存環境へ反映する。 |
| 復旧・再構築 | `Recover` で永続データを保持しながら、中断した初期構築を再試行するか、問題がある部分を再構築する。 |
| 操作前の状態の保全 | 一時的な操作では、既に稼働していたサービスを維持し、その操作のために起動した資源を解放する。[money-miraでのワーカー起動](./DOCKER-PRACTICES.md#実行場所と残るファイル) |
| 外部資源の利用 | 操作に必要な機器、ディスプレイ、共有データを接続する。入力が存在しない場合や書き込み可能な場合は、所有元への作用を確認する。[GUIと共有モデル](./DOCKER-BOUNDARIES.md#実際に境界を越えるもの) |
| 不要資源の整理 | `Clean` は対象環境に帰属する不要なイメージ、キャッシュ、ボリューム、ログを扱う。削除は通常の撤収とは別に判断する。 |

## 未決の設計上の論点

これらを一つの技法で扱うか、SIPM-ENVIRONMENTの子技法に分けるか、独立した方法論にするか。[SIPMで構造と運用をまとめた理由](./EXECUTION-ENVIRONMENT.md#プロジェクトが管理する対象)を、[SCBの責務の分割](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4)と[開発技法の規則](../../../../../../../canon/dev-methodology/METHODOLOGY.md#開発技法)に照らして検討する。
