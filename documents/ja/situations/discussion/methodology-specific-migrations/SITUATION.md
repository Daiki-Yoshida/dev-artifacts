# 各方法論に固有の変更・移行手順

- updated_at: 2026-12-20-08-55-09

```yaml
importance: unknown
```

創案者はプログラミングに[PDI-COMPATIBILITY技法](../../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-COMPATIBILITY.md)を採用し、ほかの開発方法論で固有の変更・移行手順を定めるかは保留した。

再開時には、たとえばAODで文書を移動する場合、PSMで保守元を別のリポジトリへ移す場合、DIMで公開手順を切り替える場合を検討できる。移行の途中でも誰が何を利用できる必要があるか。旧来の入口や参照先をいつまで維持し、どの条件で利用を終えられるか。各方法論の現行の技法を照合し、追加で手順を定める必要が残るかを個別に判断する。

[SCB D6.4](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d6-4)では、旧契約の継続・変更・終了を、その契約の内容と関係、合意に照らして扱う。[`refactor/rebuild-dev-artifacts`](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/ja/works/refactor/rebuild-dev-artifacts/INDEX.md) では[初回配布に向けた方法論の検討](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/ja/works/refactor/rebuild-dev-artifacts/context/distribution/METHODOLOGY-REVIEW.md#検討順序)の一環としてこの論点を扱った。[当初の検討と保留の経緯、対話19〜20件目](../../../../records/dev-methodology-programming-design-and-implementation/2026-12-20-01-pdi-foundations-and-techniques/DIALOGUE.md)
