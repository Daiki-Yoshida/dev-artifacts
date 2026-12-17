# 開発基盤管理方法論

- updated_at: 2026-12-18-03-08-43

- [開発基盤管理方法論（DIM方法論）](./DIM.md) — 必要な環境と操作を一緒に整える範囲、PSM・SVとの分担、採用条件の確定範囲を示す。
- [DIM-ENVIRONMENT技法](./TECHNIQUE-DIM-ENVIRONMENT.md) — 開発活動ごとに環境の範囲を決め、別のホストでの再現、並行利用、任意の一括展開・撤収を確かめる。
  - [DIM-DOCKER技法](./TECHNIQUE-DIM-DOCKER.md) — ホストに固有の依存追加や恒久的変更を要する場合にDockerを採用する。構築・資源の識別・共有・隔離・撤収と再展開の手順を示す。
- [DIM-COMMAND技法](./TECHNIQUE-DIM-COMMAND.md) — 開発主体に操作の対象・条件・作用・結果を示し、同じ入口から利用できるようにする案。
  - [DIM-MAKE技法](./TECHNIQUE-DIM-MAKE.md) — Makeのターゲットとスクリプトを組み合わせ、引数と実行結果を受け渡す案。
- [DIM-CI技法](./TECHNIQUE-DIM-CI.md) — ローカルの検証操作をCIから自動実行し、対象の版・実行条件・結果を確かめる案。
