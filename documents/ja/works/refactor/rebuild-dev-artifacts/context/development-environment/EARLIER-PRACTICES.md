# documents-artifacts時代の開発環境の運用

- updated_at: 2026-12-14-17-57-01

## 過去の版との比較範囲

9月のパックでは `development-environment-strategy/` 配下に5ファイルを公開していた。その後の移行監査は、内容を静的なワークスペースの所有、開発時の実行、操作の安全性、Workの識別を扱う四つの主題に対応付けている。11月の配布物では `project/`、`execution/`、`safety/` からこれらを案内した。監査は再編の内容を説明し、配布した本文は他プロジェクトのAIに何を求めていたかを示す。[以前のパック](https://github.com/Daiki-Yoshida/dev-artifacts/blob/e760eb38841650d60739750953c8342b639ce6f0/artifacts/development-environment-strategy/INDEX.md)・[移行監査](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/project/migration/LEGACY_DEVELOPMENT_ENVIRONMENT_GAP_AUDIT.md)・[配布物の入口](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/INDEX.md)

## 配布した指針での運用

| 場面 | プロジェクトが担う運用 |
| --- | --- |
| ワークスペースを構築する | プロジェクト全体の調整・文書・共有ツールについてGit上の保守元を定める。単一リポジトリなら製品リポジトリが兼ねられる。複数リポジトリならコンポーネントが自身のソースと履歴を持つ。プロジェクトが定める安定した識別子から各チェックアウトを特定する。AIのセッションはプロジェクトルートで始め、目的のチェックアウトに操作を振り分ける。[ワークスペース](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORKSPACE.md)・[単一リポジトリの事例](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/knowledge/subjects/workspace-structure/S001_PROJECT_AND_REPOSITORY_MODEL.md) |
| 実行環境を再現する | Git・認証・実行の調整はホストに置く。プロジェクト固有のランタイム、パッケージ管理、ビルド、テスト、移行はリポジトリが管理する環境で実行する。通常はDocker/Composeで実現した。版または対応範囲、ロックファイル、ホストでの例外、リポジトリをまたぐツールの参照先を管理する。[実行モデル](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/EXECUTION_MODEL.md)・[ツールの依存先](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/knowledge/subjects/workspace-structure/S002_GIT_OWNERSHIP_AND_MULTI_REPOSITORY.md) |
| 並行するチェックアウトを安全に動かす | 共有可能なイメージやキャッシュを再利用する。変更可能なDB、ボリューム、ホストのポートは用途に応じて分離する。バインドマウントした出力をホストの利用者が編集できるようにする。認証情報をイメージ、Git、診断出力から除外する。起動、状態確認、検証、停止、後片付けで同じ資源を特定する。[ホストとコンテナ](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/HOST_AND_CONTAINER.md) |
| 公開コマンドを用意する | 目的、対象、引数、効果を公開する。Makeなどでコマンド名とヘルプを公開する。複雑な選択や実行の調整はスクリプトで扱う。対象が可変なら `DIR` でプロジェクトルートからの相対パスを指定する。受け付ける対象の種類は操作ごとに決まる。コンポーネントのテストとWork全体のサービス起動では指定できるディレクトリの種類が異なり得る。[コマンドとCI](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md) |
| ローカルとCIで検証する | 部分的な確認と、最終確認の共通手順を用意する。CIはランナーを用意し、ローカルの開発者と同じプロジェクトの検証操作を呼ぶ。失敗は終了ステータスと診断情報で報告する。[コマンドとCI](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md#local-and-ci) |
| 環境を導入・移行する | 新規クローン相当の状態から、初期構築、版、対象パス、最小限の確認、最終検証、対象を限定した後片付けを確かめる。既存プロジェクトでは動作中の経路とホストの前提を先に洗い出す。既存コマンドを保ちながら実行の境界を一つずつ移す。[導入と移行](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/ADOPTION_AND_MIGRATION.md) |
| 診断・復旧・統合する | 実際に使うチェックアウト、ランタイム、ポート、マウント、版を示す。サービス停止と永続データ削除を分ける。権限があれば該当資源を復旧し、失敗した操作を再試行する。各変更を保守元のリポジトリで統合し、意図した版の組み合わせを検証する。[診断と復旧](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/safety/DIAGNOSTICS_AND_RECOVERY.md)・[破壊的操作](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/safety/DESTRUCTIVE_OPERATIONS.md)・[統合](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/safety/INTEGRATION_AND_CONFIRMATION.md) |

## 過去の評価で確認できること

- Docker/CIの検証事例では、ローカル開発とCIがリポジトリ管理のアプリコンテナに対して `make verify` を呼んだ。評価者は実行の管理主体と検証の同等性をともに認めた。[Docker/CIの評価](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/tests/evaluations/docker-ci-parity/2026-09-26-devin.md)
- 並行するWorkの検証事例では、起動時にはWorkのCompose設定を使ったが、登録済みの停止コマンドではその一部を省略していた。評価者はDBとポートの分離を認め、終了処理の正しさを認めなかった。公開操作で同一の実資源を特定する必要性を示す事例である。[資源のライフサイクルの評価](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/tests/evaluations/work-runtime-resource-scoping/2026-09-27-devin.md)
- 移行の検証事例で求められたのはテスト実行の変更だった。既存のComposeサービスを再利用し、従来のビルドとデプロイの経路を維持した。評価者は段階的な移行を認め、実行時の根拠については留保を付けた。[移行の評価](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/tests/evaluations/brownfield-execution-adoption/2026-09-29-devin.md)

## 再構成で検討する境界

- Git上の静的な所有とプロジェクトの入口の選択は、Docker・Make・CIから独立して決められる。リポジトリ配置を保ったままテストの実行環境を変更できる。
- 実行環境・公開コマンド・CIは呼び出し元への一つの約束を共同で実現することが多い。たとえば、新しいチェックアウトでローカルとCIから同じ最終確認を実行できる必要がある。EICでは、この操作を成立させる責務を提供側の環境に置く。[EICにおける操作と効果](../../../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#operations-and-effects)
- 現行のWorkのCANONは、一件のWorkで使うチェックアウトの選択、専用worktreeの配置、Project・Work・Runへの資源の帰属、専用資源の引継ぎや撤去を扱う。環境に関する方法論の案では、Workが使う操作をプロジェクトがどう提供するかを定められる。操作の文書化と案内はAODが担う。[Workの作業場所](../../../../../../../canon/dev-methodology/work/WORKSPACE.md)・[Workの資源](../../../../../../../canon/dev-methodology/work/RESOURCES.md)・[AODの範囲](../../../../../../../canon/dev-methodology/ai-oriented-documentation/AOD.md#適用範囲)
- 対象を限定した後片付けと診断は環境の操作を提供する責務に含まれる。以前の安全性の主題では、Git履歴の書き換えやリモートの状態変更など、より広い範囲の活動も扱っていた。それらを別の方法論で扱うかは別途判断する。[以前の安全性の範囲](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/safety/DESTRUCTIVE_OPERATIONS.md#safety-level)
