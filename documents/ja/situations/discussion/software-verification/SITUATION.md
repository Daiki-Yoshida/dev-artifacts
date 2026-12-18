# ソフトウェア検証の範囲

- updated_at: 2026-12-18-14-06-22

```yaml
importance: 4
```

[SVの案](../../../../../canon/dev-methodology/software-verification/INDEX.md)はテストケース、固定入力と初期状態、回帰検証、静的検証を扱う。創案者はプロジェクト構造・開発基盤・検証の分担を支持した。SVと各技法の命名・責務範囲・採用条件・採用依存は検討中である。

現行形式のセーブデータで検証に成功しても、旧形式は未確認のまま残り得る。CIで公開された検証手順を実行する契機の検討は[discussion/continuous-integration](../continuous-integration/INDEX.md)で保留している。SVは互換性の判断に必要な入力・期待する振る舞い・根拠を特定する。[Work](../../../../../canon/dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える)では、その評価とほかの達成条件を合わせて扱う。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md)で[セーブ形式の互換性の例](../../../../../canon/dev-methodology/software-verification/SV.md)を起草した。[分担と仮命名の対話、発言20〜25](../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
