# 開発環境の運用に関する決定

- updated_at: 2026-12-18-07-23-21

[DIM-ENVIRONMENT](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md)が環境に求める状態を定め、[DIM-DOCKER](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md)がDockerでの実現方法を示す。[必要なときの一括展開・撤収](./EXECUTION-ENVIRONMENT.md#必要なときに環境を展開撤収する)の実行時期は主体が選ぶ。複数のセッションにわたって環境を稼働させる場合も、再開時に対象を照合できるようにする。

## 六つの運用上の判断

| 対象 | 決定と根拠 |
| --- | --- |
| 状態把握 | 環境を変更せずに稼働状態や実際の接続先を確認できることを環境管理に含める。原因究明の方法は問題に応じて選ぶ。[foodcome-fomacの状態表示](https://github.com/Daiki-Yoshida/foodcome-fomac/blob/f7c74eb434eb2939009a72bec65c51b76f2b9404/scripts/status.sh#L5-L56) |
| 更新 | 対象の版の環境定義を反映し、実際に動く版を確かめる既存の手順を使う。 |
| 復旧 | 構築・更新・撤収の中断後も、完了した処理と残存資源を特定し、データを保全しながら必要な範囲を再実行できるようにする。 |
| 一時利用 | 操作前の状態から、稼働を維持するもの、停止状態に戻すもの、実行後に解放するものを区別する。[money-miraでのワーカー起動](./DOCKER-PRACTICES.md#実行場所と残るファイル) |
| 外部資源 | [DIM-CENTER](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md)が他の環境への委譲を扱う。DIM-ENVIRONMENTは構築時と共有に影響する変更時に、実際の利用主体と作用先を共有元の許可と照合する。[GUIと共有モデル](./DOCKER-BOUNDARIES.md#実際に境界を越えるもの) |
| 保全と解放 | 帰属不明の資源を保全し、未確認の範囲を示す。保持の目的を終えたデータの削除は通常の撤収と分ける。[撤収の検証](./TEARDOWN.md) |

## 公開操作の検討範囲

各操作をどの入口で提供するか、誰が追加できるか、MakeやCIをどこで使うかは[公開操作とCIの議論](../../../../../situations/discussion/project-commands/INDEX.md)で扱う。
