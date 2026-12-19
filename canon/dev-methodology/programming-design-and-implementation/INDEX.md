# プログラミング設計・実装方法論

- updated_at: 2026-12-20-02-21-09

- [プログラミング設計・実装方法論（PDI方法論）](./PDI.md) — 採用条件と採用依存、設計と実装の関係を示す。SERAに基づき、技法の契約を守りながら、PDIに記載のない手法も含めて実現方法を選ぶ際の判断を扱う。

## 存在と構造

- [PDI-NAMING技法](./TECHNIQUE-PDI-NAMING.md) — 所属先と個々の名前を合わせて、利用箇所で責務や値の違いを読み取れるようにする。
- [PDI-STRUCTURE技法](./TECHNIQUE-PDI-STRUCTURE.md) — 責務の分割・統合をモジュールやレイヤーに反映する。共通化の範囲、複数の委譲先の結果を組み合わせて全体の契約を履行する方法、継承の選択と使い方を示す。

## 契約と依存関係

- [PDI-CONTRACT技法](./TECHNIQUE-PDI-CONTRACT.md) — 提供側と利用側の約束を入口に示す。インターフェイスで契約を実装から独立させ、カプセル化で公開範囲を守る方法を扱う。
- [PDI-DEPENDENCY技法](./TECHNIQUE-PDI-DEPENDENCY.md) — 利用側と提供側の契約を照合し、境界を越えて渡す値や操作をどう対応付けるかを示す。依存性注入と利用期間・解放の分担も扱う。
- [PDI-COMPATIBILITY技法](./TECHNIQUE-PDI-COMPATIBILITY.md) — 異なる版を組み合わせて使うための設計と、変更が利用側・実装側・保存済みデータに及ぼす影響の調べ方を示す。旧契約の継続・移行・終了を扱う。

## 状態と振る舞い

- [PDI-STATE技法](./TECHNIQUE-PDI-STATE.md) — 状態を管理する責務を定め、初期化・復元・更新を通じて値の成立条件を保つ。
- [PDI-EFFECT技法](./TECHNIQUE-PDI-EFFECT.md) — 操作が作用する対象と範囲を定め、実行中や終了後の状態と資源を制御する。
- [PDI-FAILURE技法](./TECHNIQUE-PDI-FAILURE.md) — 操作が完了しなかったときに、原因や既に生じた作用を次の判断に使える形で伝える。
- [PDI-PERFORMANCE技法](./TECHNIQUE-PDI-PERFORMANCE.md) — 利用頻度や規模に応じて性能の悪化を予防する。将来の拡張に備えた余裕を設計に反映し、必要な性能と利用側への保証を保つ方法を示す。

## コードによる表現

- [PDI-EXPRESSION技法](./TECHNIQUE-PDI-EXPRESSION.md) — 処理の意味や成立条件を、式・分岐・コメントで後から読み取れるようにする。
