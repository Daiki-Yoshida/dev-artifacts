# SIPMの責務の再分割

- updated_at: 2026-12-16-03-37-38

```yaml
importance: 4
```

現行のSIPMはROOT・LAYOUT・SECRETS・ENVIRONMENTを含む。創案者はENVIRONMENTがほかの三つと同じ境界に収まるかに疑問を示した。現状のまとまりを維持する案、子技法に分ける案、実行環境・配置・秘密情報の契約に依存するDocker方法論を独立させる案があり、選択は未決である。

Workは一件の仕事を管理し、文書の扱いをAODに委譲する。この例を手掛かりに、Docker側が依存先の内部を規定せずに契約を利用できるかを検討する。例えばマウントでファイルを共有する場合、配置を決める責務、アクセスを許可する責務、実行時にコンテナを構成する責務を特定し、それぞれが独立して変更できるかを確かめる。

[SCB D4.4](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-4) (`2026-12-16-03-37-38`) を使い、依存先が契約を保って内部を変更したとき、他の責務の履行に何が起きるかを確かめる。[discussion/methodology-abstraction](../methodology-abstraction/INDEX.md) では契約と具象化の関係を検討する。[discussion/sipm-execution-environment](../sipm-execution-environment/INDEX.md) では、どの構成でも維持・検証するDockerの挙動を追う。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — [責務と抽象度の検討記録](../../../works/refactor/rebuild-dev-artifacts/context/philosophy/METHODOLOGY-BOUNDARIES.md) (`2026-12-16-03-37-38`)に議論の背景と未決事項を整理した。

[対話原文の発言1〜18](../../../../records/dev-methodology-common-rules/2026-12-16-01-relative-abstraction/DIALOGUE.md) · [SIPM](../../../../../canon/dev-methodology/self-inclusive-project-management/SIPM.md) (`2026-12-15-02-30-07`) · [SIPM-ENVIRONMENT](../../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-ENVIRONMENT.md) (`2026-12-16-01-04-33`) · [SCB D5.4](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4) (`2026-12-16-03-37-38`)
