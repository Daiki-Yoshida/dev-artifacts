# 開発基盤管理方法論

- updated_at: 2026-12-20-06-59-56

- [開発基盤管理方法論（DIM方法論）](./DIM.md) — 必要な環境と操作を一緒に整える範囲、PSM・DTVとの分担、採用条件の確定範囲を示す。既存の入口を保って単体テストの実行環境を移す例を含む。
- [DIM-ENVIRONMENT技法](./TECHNIQUE-DIM-ENVIRONMENT.md) — 対象の版から環境を再現し、隔離と共有、状態の把握、一時利用と復旧、任意の一括展開・撤収、資源の保全と解放を扱う。
  - [DIM-CENTER技法](./TECHNIQUE-DIM-CENTER.md) — 開発活動の中心を確立し、機能や操作性に応じて他の環境に委ねる操作と、対象・結果の受け渡し方を定める。WSLを中心に、Windows側のゲームエディタ、ADB、デバッガを使う例を示す。
  - [DIM-DOCKER技法](./TECHNIQUE-DIM-DOCKER.md) — ホストにプロジェクト固有の依存追加や恒久的変更を要する場合に採用する。イメージ、マウント、Composeを使い、親技法の手順をDockerで実現する。
- [DIM-PROCEDURE技法](./TECHNIQUE-DIM-PROCEDURE.md) — 入口と担当範囲を把握して使う義務、明示的な指示による例外、必要な手順がないときの対応、手順の公開・命名・保守を扱う。
  - [DIM-MAKE技法](./TECHNIQUE-DIM-MAKE.md) — Makeを利用できる環境で親技法とともに必須。公開ターゲットの命名、各入口の `make help`、コンポーネントやスクリプト群への委譲を示す。
