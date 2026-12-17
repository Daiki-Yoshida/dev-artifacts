# PSMと実行時の責務

- updated_at: 2026-12-18-03-13-01

```yaml
importance: 4
```

PSMは保守元・配置・版の対応・ローカルの秘密情報の保護を扱う。[DIMの案](../../../../../canon/dev-methodology/development-infrastructure-management/DIM.md)は実行時の振る舞いと公開操作を扱う。プログラムが共有マウントや保護された入力を使うとき、この分担で許可されたアクセス範囲を守れるか確かめる。

Workは一件の仕事を管理し、文書の扱いをAODに委譲する。マウントでファイルを共有する場合にも同様に分担できるかを検討する。配置を決める主体、アクセスを許可する主体、実行時にコンテナを構成する主体を特定し、それぞれが独立して変更できる範囲を確かめる。

[SCB D4.4](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-4) (`2026-12-16-03-37-38`) を使い、依存先が契約を保って内部を変更したとき、他の責務の履行に何が起きるかを確かめる。[discussion/methodology-abstraction](../methodology-abstraction/INDEX.md) では契約と具象化の関係を検討する。[discussion/execution-environment](../execution-environment/INDEX.md) では、どの構成でも維持・検証するDockerの挙動を追う。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — [責務と抽象度の検討記録](../../../works/refactor/rebuild-dev-artifacts/context/philosophy/METHODOLOGY-BOUNDARIES.md) (`2026-12-16-19-21-17`)に議論の背景と未決事項を整理した。

[対話原文の発言1〜18](../../../../records/dev-methodology-common-rules/2026-12-16-01-relative-abstraction/DIALOGUE.md) · [PSM](../../../../../canon/dev-methodology/project-structure-management/PSM.md) (`2026-12-16-19-20-01`) · [DIM-DOCKER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md) (`2026-12-18-03-08-43`) · [SCB D5.4](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4) (`2026-12-16-03-37-38`)
