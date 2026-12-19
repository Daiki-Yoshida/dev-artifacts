# 問題発生時の診断・復旧

- updated_at: 2026-12-20-08-55-09

```yaml
importance: unknown
```

創案者は[初回配布に向けた方法論の検討](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/ja/works/refactor/rebuild-dev-artifacts/context/distribution/METHODOLOGY-REVIEW.md#検討順序)で、診断・復旧の共通手順の追加を見送った。[SERAのEIC](../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#safety-and-recovery)が、影響範囲を把握し、何を保護・変更・破棄するかを判断するための考え方を示している。具体的な対処は対象を扱う各方法論に委ねる。たとえば[DIM-ENVIRONMENT技法](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md#中断した操作から復旧する)は中断した環境操作からの復旧を扱う。記録・保全にはAOD、テスト・検証にはDTVを適用する。

複数の領域で同じ対処が抜け落ちる場合に、共通手順が必要かを再検討できる。たとえば購入処理の不具合を修正しても、すでに所持金を失ったプレイヤーへの影響が残ることがある。既存の方法論でその影響の把握と復旧まで扱えるかが検討点となる。
