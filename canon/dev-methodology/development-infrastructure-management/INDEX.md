# 開発基盤管理方法論

- updated_at: 2026-12-18-06-31-09

- [開発基盤管理方法論（DIM方法論）](./DIM.md) — 必要な環境と操作を一緒に整える範囲、PSM・SVとの分担、採用条件の確定範囲を示す。
- [DIM-ENVIRONMENT技法](./TECHNIQUE-DIM-ENVIRONMENT.md) — 対象の版から環境を構築・更新し、ホストへの影響、資源の帰属と共有、並行利用、任意の一括展開・撤収と再開を管理する。
  - [DIM-CENTER技法](./TECHNIQUE-DIM-CENTER.md) — 開発活動の中心を確立し、機能や操作性に応じて他の環境に委ねる操作と、対象・結果の受け渡し方を定める。WSLを中心に、Windows側のゲームエディタ、ADB、デバッガを使う例を示す。
  - [DIM-DOCKER技法](./TECHNIQUE-DIM-DOCKER.md) — ホストにプロジェクト固有の依存追加や恒久的変更を要する場合に採用する。イメージ、マウント、Composeを使い、親技法の手順をDockerで実現する。
- [DIM-COMMAND技法](./TECHNIQUE-DIM-COMMAND.md) — 開発主体に操作の対象・条件・作用・結果を示し、同じ入口から利用できるようにする案。
  - [DIM-MAKE技法](./TECHNIQUE-DIM-MAKE.md) — Makeのターゲットとスクリプトを組み合わせ、引数と実行結果を受け渡す案。
- [DIM-CI技法](./TECHNIQUE-DIM-CI.md) — ローカルの検証操作をCIから自動実行し、対象の版・実行条件・結果を確かめる案。
